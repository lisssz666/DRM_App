package com.cgnpc.drm.service;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * 设备固件升级服务
 * 读取 bin 固件文件，按协议组装成一帧一帧的数据，通过 MQTT 依次下发给设备。
 *
 * 帧格式（已用实际帧数据校验）：
 * 帧头(7字节) + 数据区(每帧235字节) + 校验(2字节，CRC16/MODBUS 低字节在前)
 * 帧头固定为：20 21 00 F0 50 00 00
 */
@Service
public class FirmwareUpgradeService {

    private static final Logger logger = LoggerFactory.getLogger(FirmwareUpgradeService.class);

    /** 固定帧头：20 21 00 F0 50 00 00（命令、地址、长度等字段按设备协议固定） */
    private static final byte[] FRAME_HEADER = {(byte) 0x20, (byte) 0x21, (byte) 0x00, (byte) 0xF0, (byte) 0x50, (byte) 0x00, (byte) 0x00};

    /** 每帧携带的固件数据长度 */
    private static final int DATA_LENGTH = 235;

    /** 默认帧间隔（毫秒） */
    private static final long DEFAULT_INTERVAL_MS = 100L;

    /** 固件 bin 文件存放目录 */
    @Value("${firmware.path:./firmware}")
    private String firmwarePath;

    @Autowired
    private MQTTService mqttService;

    /** 单线程顺序发送，保证帧按顺序下发 */
    private final ExecutorService executorService = Executors.newSingleThreadExecutor();

    /** 是否正在升级（同一时间只允许一个升级任务，避免帧交叉） */
    private volatile boolean upgrading = false;

    /**
     * 开始升级：立即返回本次升级信息，实际下发在后台线程执行
     *
     * @param deviceId   设备ID
     * @param fileName   固件文件名，为空时取固件目录下第一个 .bin 文件
     * @param intervalMs 帧间隔（毫秒），为空时使用默认 100ms
     * @return 升级概要信息
     */
    public Map<String, Object> startUpgrade(String deviceId, String fileName, Long intervalMs) throws IOException {
        if (upgrading) {
            throw new IllegalStateException("已有升级任务正在进行，请稍后再试");
        }

        File firmwareFile = resolveFirmwareFile(fileName);
        byte[] firmware = Files.readAllBytes(firmwareFile.toPath());
        final long interval = (intervalMs != null && intervalMs > 0) ? intervalMs : DEFAULT_INTERVAL_MS;
        final String topic = "spray/" + deviceId + "/update";
        final int frameCount = (firmware.length + DATA_LENGTH - 1) / DATA_LENGTH;

        Map<String, Object> result = new LinkedHashMap<>();
        result.put("deviceId", deviceId);
        result.put("file", firmwareFile.getName());
        result.put("fileSize", firmware.length);
        result.put("frameCount", frameCount);
        result.put("intervalMs", interval);
        result.put("topic", topic);

        logger.info("准备升级固件: 设备ID={}, 文件={}, 大小={}字节, 总帧数={}, 帧间隔={}ms, 主题={}",
                deviceId, firmwareFile.getName(), firmware.length, frameCount, interval, topic);

        upgrading = true;
        executorService.submit(() -> sendFrames(topic, firmware, interval, frameCount));
        return result;
    }

    /**
     * 逐帧下发固件数据
     */
    private void sendFrames(String topic, byte[] firmware, long intervalMs, int frameCount) {
        long startTime = System.currentTimeMillis();
        logger.info("========== 开始传输数据, 总大小: {} 字节, 总帧数: {} ==========", firmware.length, frameCount);

        try {
            for (int i = 0; i < frameCount; i++) {
                int offset = i * DATA_LENGTH;
                int length = Math.min(DATA_LENGTH, firmware.length - offset);
                byte[] data = Arrays.copyOfRange(firmware, offset, offset + length);
                byte[] frame = buildFrame(data);

                logger.info("第 {} 帧地址：{} 数据长度：{} 帧数据：{}", i + 1, offset, frame.length, toHex(frame));
                mqttService.publishRaw(topic, frame);

                if (i < frameCount - 1) {
                    Thread.sleep(intervalMs);
                }
            }
            logger.info("========== 传输完成, 共 {} 帧, 耗时 {} ms ==========",
                    frameCount, System.currentTimeMillis() - startTime);
        } catch (InterruptedException e) {
            logger.error("固件传输被中断, 已发送到第 {} 帧", frameCount);
            Thread.currentThread().interrupt();
        } catch (Exception e) {
            logger.error("固件传输失败: {}", e.getMessage(), e);
        } finally {
            upgrading = false;
        }
    }

    /**
     * 组装一帧数据：帧头 + 数据 + CRC16/MODBUS（低字节在前）
     */
    private byte[] buildFrame(byte[] data) {
        byte[] frame = new byte[FRAME_HEADER.length + data.length + 2];
        System.arraycopy(FRAME_HEADER, 0, frame, 0, FRAME_HEADER.length);
        System.arraycopy(data, 0, frame, FRAME_HEADER.length, data.length);

        int crc = crc16Modbus(frame, 0, FRAME_HEADER.length + data.length);
        frame[frame.length - 2] = (byte) (crc & 0xFF);
        frame[frame.length - 1] = (byte) ((crc >> 8) & 0xFF);
        return frame;
    }

    /**
     * CRC16/MODBUS：多项式 0xA001（0x8005 反转），初值 0xFFFF
     */
    private int crc16Modbus(byte[] data, int offset, int length) {
        int crc = 0xFFFF;
        for (int i = offset; i < offset + length; i++) {
            crc ^= data[i] & 0xFF;
            for (int j = 0; j < 8; j++) {
                if ((crc & 0x0001) != 0) {
                    crc = (crc >>> 1) ^ 0xA001;
                } else {
                    crc >>>= 1;
                }
            }
        }
        return crc & 0xFFFF;
    }

    /**
     * 查找固件文件：指定文件名优先，否则取目录下第一个 .bin
     */
    private File resolveFirmwareFile(String fileName) throws IOException {
        File dir = new File(firmwarePath);
        if (!dir.isDirectory()) {
            throw new IOException("固件目录不存在: " + dir.getAbsolutePath());
        }
        if (fileName != null && !fileName.trim().isEmpty()) {
            File file = new File(dir, fileName.trim());
            if (!file.isFile()) {
                throw new IOException("固件文件不存在: " + file.getAbsolutePath());
            }
            return file;
        }
        File[] bins = dir.listFiles((d, name) -> name.toLowerCase().endsWith(".bin"));
        if (bins == null || bins.length == 0) {
            throw new IOException("固件目录下没有 .bin 文件: " + dir.getAbsolutePath());
        }
        return bins[0];
    }

    /**
     * 字节数组转十六进制字符串（空格分隔），方便日志排查
     */
    private String toHex(byte[] data) {
        StringBuilder sb = new StringBuilder();
        for (byte b : data) {
            sb.append(String.format("%02X ", b));
        }
        return sb.toString().trim();
    }
}
