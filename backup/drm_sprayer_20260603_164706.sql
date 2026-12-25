-- ===========================================
-- 数据库备份文件
-- 数据库: drm_sprayer
-- 备份时间: 2026-06-03 16:47:10
-- ===========================================

USE `drm_sprayer`;

-- 删除表（如果存在）
DROP TABLE IF EXISTS `device`;

CREATE TABLE `device` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `device_id` varchar(50) NOT NULL COMMENT '设备ID',
  `device_name` varchar(100) DEFAULT NULL COMMENT '设备名称',
  `essential_oil_name` varchar(100) DEFAULT NULL COMMENT '精油名称',
  `essential_oil_level` int(11) DEFAULT '100' COMMENT '精油量(0-100%)',
  `fan_status` tinyint(1) DEFAULT '0' COMMENT '风扇开关: 0=关, 1=开',
  `device_status` tinyint(1) DEFAULT '0' COMMENT '设备开关: 0=关, 1=开',
  `lock_status` tinyint(1) DEFAULT '0' COMMENT '锁定状态: 0=解锁, 1=锁定',
  `fan_speed` int(11) DEFAULT '50' COMMENT '风扇速度(0-100)',
  `current_mode_id` bigint(20) DEFAULT NULL COMMENT '当前工作模式ID',
  `light_status` bit(1) DEFAULT NULL,
  `created_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `device_posture` int(11) DEFAULT NULL,
  `last_pump_reset_time` datetime(6) DEFAULT NULL,
  `liquid_level` int(11) DEFAULT NULL,
  `oil_low_alert` bit(1) DEFAULT NULL,
  `pump_replace_alert` bit(1) DEFAULT NULL,
  `pump_usage_time` int(11) DEFAULT NULL,
  `timer_status` int(11) DEFAULT '0' COMMENT '定时状态：0-关闭，1-开启',
  `child_lock` tinyint(1) DEFAULT '0' COMMENT '童锁状态：true-开启，false-关闭',
  `work_status` int(11) DEFAULT '0' COMMENT '工作状态：0-停止，1-运行',
  `user_id` bigint(20) NOT NULL,
  `model` varchar(255) DEFAULT NULL COMMENT '设备型号，格式：大写字母+3个随机数字',
  `mac_address` varchar(50) DEFAULT NULL COMMENT 'MAC地址（蓝牙+WIFI）',
  `firmware_version` varchar(20) DEFAULT NULL COMMENT '固件版本',
  `software_version` varchar(20) DEFAULT NULL COMMENT '软件版本',
  `network_status` tinyint(1) DEFAULT NULL COMMENT '联网状态：1-已联网，0-未联网',
  `device_type` varchar(20) DEFAULT NULL COMMENT '机型：wifi、bluetooth、wifi_bluetooth',
  `device_picture` varchar(500) DEFAULT NULL COMMENT '设备图片URL',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uk_device_id` (`device_id`) USING BTREE,
  KEY `fk_device_user` (`user_id`),
  KEY `idx_device_id` (`device_id`),
  CONSTRAINT `fk_device_user` FOREIGN KEY (`user_id`) REFERENCES `sys_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='设备信息表';

-- 插入数据
INSERT INTO `device` VALUES (1, 'P205', '喷雾机设备', '柠檬精油', 80, false, false, true, 50, 0, true, 2025-12-30T16:01:37, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 10, 'V882', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(2, 'P206', '测试设备206', '薰衣草', 80, true, true, true, 0, 0, true, 2025-12-31T09:44:44, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 8, 'V264', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(3, 'P207', 'gghhh', 'yhgvgggg', 0, true, true, true, 0, 0, true, 2025-12-31T09:45:26, 2026-05-14T18:49:21, NULL, NULL, 0, false, false, 0, 0, false, 0, 8, 'V676', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(4, 'P208', '测试设备208', '薰衣草', 80, false, false, true, 0, 1, false, 2025-12-31T11:06:01, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 10, 'V586', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(5, 'device_123', '卧室设备', '精油名称', 50, true, true, true, 3, 1, false, 2025-12-31T11:10:51, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 7, 'V905', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(6, 'device_111', '设备名称', '精油名称', 50, false, false, true, 3, 1, false, 2025-12-31T11:11:21, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 10, 'V765', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(7, 'device_222', '设备名称', '精油名称', 50, true, true, true, 3, 1, false, 2025-12-31T11:41:12, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 7, 'V114', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(8, 'device_3', '设备名称', 'Armoa oil', 50, true, false, true, 3, 1, false, 2026-01-08T10:27:31, 2026-05-09T09:26:33, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 9, 'V274', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(9, 'abcd123', '设备名称', '精油名称', 50, true, true, true, 3, 0, true, 2026-01-08T10:30:08, 2026-05-12T21:41:49, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 7, 'V027', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(10, 'sGMJNXN1vsz4', '设备名称', NULL, NULL, false, false, false, 0, NULL, false, 2026-01-08T10:52:28, 2026-04-29T23:57:23, NULL, NULL, 0, false, false, 0, 0, false, 0, 9, 'V313', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(11, 'GLISSHMllsjk', '设备名称', NULL, 0, true, true, true, 0, 0, false, 2026-01-08T11:36:46, 2026-05-14T15:23:11, NULL, NULL, 0, false, false, 0, 0, false, 0, 8, 'V487', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(12, 'SbV79oQyf98g', '设备名称', '精油名称k', 50, false, false, false, 3, 0, false, 2026-01-08T11:38:23, 2026-05-14T17:32:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 8, 'V497', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(13, 'QU5LDitI1Aff', '设备名称', '精油名称', 50, false, false, true, 3, 0, false, 2026-01-08T11:39:22, 2026-04-29T23:44:50, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 9, 'V025', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(14, 'HnHIn9tca4Jh', '设备名称', '精油名称', 50, false, false, false, 3, 0, false, 2026-01-08T11:39:55, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 7, 'V635', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(15, 'I5lPdNWTFWbR', '????', '???', 100, false, true, false, 0, 0, false, 2026-01-08T15:35:05, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 8, 'V099', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(16, 'cTJboo6x3fRI', NULL, NULL, 100, false, false, false, 0, NULL, false, 2026-01-08T15:47:27, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 10, 'V590', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(17, '6lxw9dI0sAfL', NULL, NULL, 100, false, false, false, 0, NULL, false, 2026-01-08T15:49:08, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 10, 'V656', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(18, 'kFxDqkrCk5Pi', NULL, NULL, 100, false, false, true, 0, 0, false, 2026-01-08T15:49:44, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 8, 'V509', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(19, 'pQEy9yqaP7n5', NULL, NULL, 100, false, false, false, 0, 0, true, 2026-01-08T15:51:35, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 9, 'V575', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(20, 'N8uKL32BKv6q', NULL, NULL, 100, true, false, false, 0, 0, true, 2026-01-08T15:56:23, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 9, 'V352', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(21, 'Ys4oaFquxshS', '客厅香薰机1', '薰衣草精油111', 80, true, false, false, 50, 0, false, 2026-01-08T16:15:50, 2026-05-02T20:41:55, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 8, 'V036', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(22, 'UWUPDMzqFJd9', '客厅香薰机1', '薰衣草精油111', 80, true, true, true, 50, 0, false, 2026-01-08T16:15:52, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 9, 'V121', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(23, 'DOZMll5OrOuh', '客厅香薰机1', '薰衣草精油111', 80, false, false, false, 50, NULL, false, 2026-01-08T16:16:02, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 10, 'V500', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(24, 'aaiQmzLa65I0', '客厅香薰机1', '薰衣草精油111', 80, true, false, false, 50, 0, false, 2026-01-09T10:51:30, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 8, 'V138', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(25, 'Sy8ijfPxIlI8', NULL, NULL, 100, false, true, false, 0, 0, false, 2026-01-19T10:15:39, 2026-04-29T15:41:33, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 7, 'V188', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(26, '8MdUjOJIQ6t4', '客厅香薰机1', '薰衣草精油111', 80, false, false, false, 50, 0, false, 2026-02-27T10:18:13, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 9, 'V528', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(27, 'voSPNHxTYwCZ', '客厅香薰机1', '薰衣草精油111', 80, false, false, false, 50, NULL, false, 2026-02-27T15:52:53, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 10, 'V075', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(28, 'U8KbYFDsGeSj', '客厅香薰机1', '2445', 80, true, true, true, 50, 0, true, 2026-02-27T21:48:16, 2026-05-07T19:20:29, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 9, 'V793', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(29, 'FlBCoMSxjC4C', '客厅香薰机1', '薰衣草精油111', 80, true, true, false, 50, 0, false, 2026-02-27T21:49:29, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 8, 'V739', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(30, 'XJ0pTqP4WLMJ', '客厅香薰机1', NULL, NULL, false, false, false, 0, NULL, false, 2026-02-27T21:49:30, 2026-04-29T14:08:37, NULL, NULL, 0, false, false, 0, 0, false, 0, 7, 'V316', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(31, 's7y23180TARE', '客厅香薰机1', '薰衣草精油111', 80, false, false, false, 50, NULL, false, 2026-02-28T21:17:13, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 10, 'V364', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(32, 'asd2K3bC2fR9', '客厅香薰机1', '薰衣草精油111', 80, false, false, false, 50, NULL, false, 2026-03-11T10:37:19, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 10, 'V873', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(33, 'fS8R3s91p2Vv', '客厅香薰机1', NULL, NULL, false, false, false, 0, NULL, false, 2026-03-11T10:38:24, 2026-04-29T14:08:37, NULL, NULL, 0, false, false, 0, 0, false, 0, 8, 'V274', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg'),(34, 'a7ogSoUPj9DT', '客厅香薰机1', '薰衣草精油111', 80, false, false, false, 50, NULL, false, 2026-03-11T14:30:57, 2026-04-29T14:08:37, NULL, NULL, NULL, NULL, NULL, NULL, 0, false, 0, 10, 'V753', NULL, NULL, NULL, NULL, NULL, 'http://www.aromad.cn/uploads/avatars/2026/04/23/device_picture.jpg');

-- 删除表（如果存在）
DROP TABLE IF EXISTS `device_group`;

CREATE TABLE `device_group` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '分组ID',
  `group_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '分组名称',
  `user_id` bigint(20) NOT NULL COMMENT '所属用户ID',
  `description` text COLLATE utf8mb4_unicode_ci COMMENT '分组描述',
  `created_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  `is_default` tinyint(1) DEFAULT '0' COMMENT '是否为默认分组（All分组）',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 插入数据
INSERT INTO `device_group` VALUES (1, '客厅', 7, '客厅设备分组', '2026-04-14 10:59:32.0', '2026-04-14 10:59:32.0', false),(2, 'All', 7, 'All devices', '2026-04-15 10:18:48.0', '2026-04-15 10:18:48.0', true),(3, 'All', 8, 'All devices', '2026-04-15 14:52:25.0', '2026-04-15 14:52:25.0', true),(8, 'All', 9, 'All devices', '2026-04-22 19:21:22.0', '2026-04-22 19:21:22.0', true),(32, '房间', 7, NULL, '2026-04-23 18:50:06.0', '2026-04-23 18:50:06.0', false),(43, '客厅1', 7, NULL, '2026-04-24 15:07:22.0', '2026-04-24 15:07:30.0', false),(44, '浴室', 7, NULL, '2026-04-24 15:07:46.0', '2026-04-24 15:07:46.0', false),(53, '123', 7, NULL, '2026-05-07 20:30:49.0', '2026-05-07 20:30:49.0', false);

-- 删除表（如果存在）
DROP TABLE IF EXISTS `device_group_relation`;

CREATE TABLE `device_group_relation` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '关联ID',
  `device_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '设备ID',
  `group_id` bigint(20) NOT NULL COMMENT '分组ID',
  `user_id` bigint(20) NOT NULL COMMENT '所属用户ID',
  `created_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`id`),
  KEY `group_id` (`group_id`),
  CONSTRAINT `device_group_relation_ibfk_1` FOREIGN KEY (`group_id`) REFERENCES `device_group` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='设备分组关联表';

-- 插入数据
INSERT INTO `device_group_relation` VALUES (34, 'HnHIn9tca4Jh', 44, 7, '2026-04-24 15:09:05.0'),(37, 'Sy8ijfPxIlI8', 32, 7, '2026-04-24 22:30:07.0'),(46, 'device_123', 43, 7, '2026-04-27 15:25:14.0'),(50, 'abcd123', 32, 7, '2026-04-29 13:46:19.0');

-- 删除表（如果存在）
DROP TABLE IF EXISTS `sys_feedback`;

CREATE TABLE `sys_feedback` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `contact` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `create_time` datetime(6) NOT NULL,
  `process_time` datetime(6) DEFAULT NULL,
  `status` int(11) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 插入数据
INSERT INTO `sys_feedback` VALUES (1, 'Tyyyygyggggggggggggggggggggggg', 'hhhhhghh', 2026-04-27T15:07:19.939307, NULL, 0, 8),(2, 'hhhgggghh', 'hhhjjjhgg', 2026-04-27T15:09:56.508796, NULL, 0, 8),(3, 'hhhgggghh', 'hhhjjjhgg', 2026-04-27T15:10:30.599692, NULL, 0, 8),(4, 'hhhgggghh', 'hhhjjjhgg', 2026-04-27T15:10:34.600981, NULL, 0, 8),(5, 'hhhgggghh', 'hhhjjjhgg', 2026-04-27T15:10:49.731368, NULL, 0, 8);

-- 删除表（如果存在）
DROP TABLE IF EXISTS `sys_user`;

CREATE TABLE `sys_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int(11) DEFAULT NULL,
  `last_login_time` datetime(6) DEFAULT NULL,
  `create_time` datetime(6) NOT NULL,
  `update_time` datetime(6) DEFAULT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nickname` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户昵称',
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '用户头像URL',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `UK_ahtq5ew3v0kt1n7hf1sgp7p8l` (`email`) USING BTREE,
  UNIQUE KEY `UK_pulp17fvich5aby4m0kc820h6` (`phone`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci ROW_FORMAT=DYNAMIC;

-- 插入数据
INSERT INTO `sys_user` VALUES (7, '16675590669', NULL, '$2a$10$d6mlA0G41vVqLkyBLJb41OiYNsvcStlqGoYgwZmDyBeYLkwzl5RXa', 1, 2026-05-21T16:58:45.099067, 2026-02-27T10:17:50.034237, 2026-05-21T16:58:45.127780, '16675590669', 'sunshine', 'http://www.aromad.cn/uploads/avatars/2026/04/23/43041fa7-55e7-4285-a8c7-33b1d85bdff7.jpg'),(8, '13332935259', NULL, '$2a$10$tR7LSZ6ajTRa6dS9P0hTxOlQXNxmtYk87kX7cK7e/xJh2FJk4Irfm', 1, 2026-06-03T11:21:05.679772, 2026-02-27T10:21:29.732581, 2026-06-03T11:21:05.680647, '13332935259', '喷雾机', 'http://www.aromad.cn/uploads/avatars/2026/04/22/cb65dca4-5e2a-4ef7-97c6-aac9ff65996e.jpg'),(9, '18928480258', NULL, '$2a$10$NV2mBauP4qg2QZ6VDefaQeFCYd.Dz5FsQ/wRzN4cUMmasDLAouo6K', 1, 2026-05-28T08:53:31.858351, 2026-02-27T21:45:14.369009, 2026-05-28T08:53:31.859167, '18928480258', NULL, NULL),(10, NULL, '1220801918@qq.com', '$2a$10$GQlRiCbKrTmei1hM4pG2juts63hZpy/SIrjsoZIikzZY1pNPEJ4fK', 1, 2026-02-28T21:16:54.703857, 2026-02-28T21:15:58.673102, 2026-02-28T21:16:54.704430, '1220801918@qq.com', NULL, NULL),(11, NULL, 'zzcsl@163.com', '$2a$10$6OnLSYi/.WTqKIvT27UqtOdBqCNS.dnVxGcmuNj0d.egJhXXH9.1.', 1, 2026-03-14T10:23:28.698059, 2026-03-14T10:21:23.038599, 2026-03-14T10:23:28.698433, 'zzcsl@163.com', NULL, NULL),(12, '13560756910', NULL, '$2a$10$1ijWCaITKunC3Rro7i0mFOvCXsYi3HZ0ES9Jy12Wh5c0k8BRS7IxO', 1, 2026-03-14T10:24:58.384325, 2026-03-14T10:24:31.252586, 2026-03-14T10:24:58.384617, '13560756910', NULL, NULL);

-- 删除表（如果存在）
DROP TABLE IF EXISTS `working_mode`;

CREATE TABLE `working_mode` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键ID',
  `device_id` varchar(50) NOT NULL COMMENT '关联设备ID',
  `mode_name` varchar(100) DEFAULT NULL COMMENT '模式名称',
  `week_days` varchar(50) DEFAULT NULL COMMENT '工作周几，逗号分隔',
  `start_time` varchar(5) DEFAULT '00:00' COMMENT '开始时间HH:mm',
  `end_time` varchar(5) DEFAULT '23:59' COMMENT '结束时间HH:mm',
  `run_time` int(11) DEFAULT '300' COMMENT '运行时间(秒)',
  `stop_time` int(11) DEFAULT '900' COMMENT '停止时间(秒)',
  `is_default` tinyint(1) DEFAULT '0' COMMENT '是否默认模式',
  `status` tinyint(1) DEFAULT '1' COMMENT '模式状态: 0=禁用, 1=启用',
  `created_time` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `updated_time` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_device_id` (`device_id`) USING BTREE,
  KEY `idx_working_mode_device_id` (`device_id`),
  KEY `idx_working_mode_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=84 DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='工作模式表';

-- 插入数据
INSERT INTO `working_mode` VALUES (2, '  ', '模式名称', 'Mon,Tue,Wed', '09:00', '17:00', 300, 600, false, true, 2025-12-31T11:14:19, 2026-03-18T11:42:42),(3, 'P207', '工作日模式', '1,2,3,4,5', '06:48', '18:00', 30, 60, false, false, 2026-02-27T10:18:13, 2026-05-14T15:15:28),(8, 'P207', '工作日模式', '1,2,3,4,5', '09:00', '18:00', 30, 60, false, false, 2026-02-27T17:14:12, 2026-05-14T15:17:51),(16, 'SbV79oQyf98g', 'Working Mode 1', '0,1,2,3,4,5,6', '04:05', '08:05', 20, 200, false, true, 2026-03-17T15:51:59, 2026-05-14T17:33:01),(18, 'P206', NULL, NULL, NULL, NULL, NULL, NULL, NULL, true, 2026-03-17T16:15:44, 2026-03-17T16:39:15),(19, 'P206', 'Working Mode 1', '1', '02:2', '02:2', 20, 200, false, false, 2026-03-17T16:15:51, 2026-03-17T16:15:51),(20, 'P206', 'Working Mode 3', '1', '02:2', '02:2', 20, 200, false, false, 2026-03-17T16:23, 2026-03-17T16:23),(21, 'P206', 'Working Mode 4', '1', '10:2', '04:2', 20, 200, false, false, 2026-03-17T16:27:51, 2026-03-17T16:27:51),(22, 'I5lPdNWTFWbR', NULL, '1', '02:2', '02:2', 20, 200, false, false, 2026-03-17T16:44:34, 2026-03-17T16:44:39),(23, 'aaiQmzLa65I0', 'Working Mode 1', '7', '05:08', '09:07', 80, 900, false, true, 2026-03-17T16:46:32, 2026-03-17T17:29:30),(24, 'aaiQmzLa65I0', 'Working Mode 8', '1', '05:10', '02:2', 20, 200, false, true, 2026-03-17T16:47:34, 2026-03-18T11:25:37),(25, 'aaiQmzLa65I0', 'Working Mode 3', '4', '02:2', '02:2', 20, 200, false, true, 2026-03-17T16:47:38, 2026-03-17T16:53:53),(26, 'aaiQmzLa65I0', 'Working Mode 4', '7', '02:2', '04:2', 20, 200, false, false, 2026-03-17T16:47:43, 2026-03-18T11:25:27),(27, 'aaiQmzLa65I0', 'Working Mode 5', '7', '02:2', '02:2', 20, 200, false, false, 2026-03-17T16:47:50, 2026-03-18T17:37:35),(28, 'aaiQmzLa65I0', 'Working Mode 6', '6', '02:2', '02:2', 130, 1100, false, true, 2026-03-17T16:48:07, 2026-03-18T17:37:36),(29, 'aaiQmzLa65I0', 'Working Mode 7', '4', '06:08', '06:05', 50, 1000, false, true, 2026-03-17T16:49:23, 2026-03-18T17:37:37),(30, 'FlBCoMSxjC4C', 'Working Mode 1', '2,3', '07:09', '13:07', 90, 700, false, true, 2026-03-17T17:35:25, 2026-03-18T17:39:24),(31, 'fS8R3s91p2Vv', 'Working Mode 1', '1,2,3', '08:30', '18:00', 85, 555, false, true, 2026-03-17T17:43:56, 2026-04-22T17:12:14),(36, 'sGMJNXN1vsz4', 'Working Mode 1', '0,1,2,3,4', '15:13', '13:13', 180, 1300, false, false, 2026-03-17T19:05:02, 2026-04-27T20:17:11),(37, 'abcd123', 'Working Mode 1', '7', '02:02', '02:02', 30, 200, false, true, 2026-03-17T19:54:41, 2026-03-17T19:55:07),(40, 'fS8R3s91p2Vv', 'Working Mode 4', '0,2,3,5', '22:59', '24:30', 160, 155, false, true, 2026-03-18T14:17:31, 2026-04-16T08:55:39),(46, 'device_3', 'Working Mode 1', '0,1,2,3,4', '10:00', '18:00', 55, 350, false, true, 2026-03-19T23:18:38, 2026-04-24T22:27:31),(48, 'device_123', 'Working Mode 1', '0,5', '16:07', '22:00', 5, 5, false, false, 2026-03-22T13:43:48, 2026-04-24T12:08:57),(51, 'device_123', 'Working Mode 2', '0', '00:00', '00:00', 5, 5, false, true, 2026-03-25T19:17:54, 2026-04-16T21:48:06),(52, 'GLISSHMllsjk', 'Working Mode 1', '0,2,3,5', '08:15', '07:10', 30, 35, false, false, 2026-03-30T14:11:08, 2026-04-16T14:53:37),(54, 'P206', 'Working Mode 1', '0,1,2,5', '24:17', '24:04', 130, 180, false, false, 2026-04-09T20:03:12, 2026-04-09T20:03:12),(56, 'device_3', 'Working Mode 2', '0,1,2,3,4,5', '00:00', '00:00', 5, 5, false, true, 2026-04-14T19:34:42, 2026-04-24T22:30:09),(57, 'GLISSHMllsjk', 'Working Mode 2', '0,2,4,5', '07:29', '24:24', 85, 100, false, true, 2026-04-16T08:49:01, 2026-04-16T14:53:39),(58, 'P206', 'Working Mode 1', '3,4', '00:00', '00:00', 5, 5, false, false, 2026-04-16T14:54:35, 2026-04-16T14:54:35),(59, 'P206', 'Working Mode 1', '3,4,5', '03:03', '00:00', 5, 5, false, false, 2026-04-16T14:54:53, 2026-04-16T14:54:53),(60, 'P206', 'Working Mode 1', '0,3,4', '00:00', '00:00', 5, 5, false, false, 2026-04-16T14:55:20, 2026-04-16T14:55:20),(61, 'P206', 'Working Mode 1', '3', '00:00', '00:00', 5, 5, false, false, 2026-04-16T14:57:15, 2026-04-16T14:57:15),(62, 'device_123', 'Working Mode 3', '3', '00:00', '00:00', 5, 5, false, true, 2026-04-16T15:00:49, 2026-04-16T15:39:32),(63, 'device_123', 'Working Mode 4', '0', '00:00', '00:00', 5, 5, false, true, 2026-04-16T15:07:10, 2026-04-16T15:39:05),(64, 'XJ0pTqP4WLMJ', 'Working Mode 1', '0', '00:00', '00:00', 5, 5, false, false, 2026-04-16T15:07:23, 2026-04-16T15:07:23),(65, 'fS8R3s91p2Vv', 'Working Mode 3', '0,5', '04:00', '20:03', 40, 35, false, false, 2026-04-16T15:08:09, 2026-04-22T17:12:09),(66, 'P206', 'Working Mode 1', '0', '00:00', '00:00', 5, 5, false, false, 2026-04-16T15:08:29, 2026-04-16T15:08:29),(67, 'GLISSHMllsjk', 'Working Mode 3', '0', '00:00', '00:00', 5, 5, false, false, 2026-04-16T15:09:21, 2026-04-16T15:09:21),(68, 'kFxDqkrCk5Pi', 'Working Mode 1', '0', '00:00', '00:00', 5, 5, false, false, 2026-04-16T15:09:30, 2026-04-16T15:09:30),(69, 'P206', 'Working Mode 1', '0', '24:18', '13:20', 225, 25, false, false, 2026-04-17T17:27:42, 2026-04-17T17:27:42),(70, 'P207', '工作模式 3', '0', '00:00', '00:00', 5, 5, false, true, 2026-04-21T10:54:49, 2026-05-14T15:17:53),(72, 'P207', 'Working Mode 4', '0,4', '12:08', '09:11', 115, 145, false, false, 2026-04-24T09:02:02, 2026-04-24T09:02:02),(73, 'HnHIn9tca4Jh', '工作模式 1', '0,1,2', '16:11', '07:05', 5, 5, false, true, 2026-04-24T15:09:58, 2026-04-24T15:10:51),(74, 'HnHIn9tca4Jh', '工作模式 2', '0,3,4,5,6', '20:17', '09:19', 90, 65, false, false, 2026-04-24T15:10:35, 2026-04-24T15:10:52),(75, 'device_3', 'Working Mode 4', '0', '00:00', '00:00', 5, 5, false, false, 2026-04-24T22:30:12, 2026-04-24T22:30:12),(76, 'device_3', 'Working Mode 4', '0,6', '00:00', '00:00', 5, 5, false, false, 2026-04-24T22:30:23, 2026-04-24T22:30:23),(77, 'device_3', 'Working Mode 5', '0', '00:00', '00:00', 5, 5, false, false, 2026-04-24T22:30:25, 2026-04-24T22:30:25),(78, 'device_3', 'Working Mode 6', '0', '00:00', '00:00', 5, 5, false, false, 2026-04-24T22:30:28, 2026-04-24T22:30:28),(79, 'device_3', 'Working Mode 7', '0', '00:00', '00:00', 5, 5, false, false, 2026-04-24T22:30:32, 2026-04-24T22:30:32),(80, 'sGMJNXN1vsz4', 'Working Mode 2', '0,5,6', '06:00', '17:00', 5, 5, false, true, 2026-04-27T20:16:59, 2026-04-27T20:17),(81, 'U8KbYFDsGeSj', 'Working Mode 1', '0', '03:00', '00:00', 5, 5, false, false, 2026-04-28T19:42:46, 2026-05-07T19:21:31),(83, 'U8KbYFDsGeSj', 'Working Mode 2', '0,1,2,3,4', '24:00', '24:00', 5, 5, false, true, 2026-05-07T19:21:21, 2026-05-07T19:21:30);

