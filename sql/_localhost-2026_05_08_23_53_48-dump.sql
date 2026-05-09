-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: ezio_picture
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT = @@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS = @@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION = @@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE = @@TIME_ZONE */;
/*!40103 SET TIME_ZONE = '+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS = @@UNIQUE_CHECKS, UNIQUE_CHECKS = 0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS = @@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS = 0 */;
/*!40101 SET @OLD_SQL_MODE = @@SQL_MODE, SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES = @@SQL_NOTES, SQL_NOTES = 0 */;

--
-- Table structure for table `picture`
--
USE ezio_picture;
DROP TABLE IF EXISTS `picture`;
/*!40101 SET @saved_cs_client = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `picture`
(
    `id`            bigint                                  NOT NULL AUTO_INCREMENT COMMENT 'id',
    `url`           varchar(512) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片 url',
    `name`          varchar(128) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '图片名称',
    `introduction`  varchar(512) COLLATE utf8mb4_unicode_ci          DEFAULT NULL COMMENT '简介',
    `category`      varchar(64) COLLATE utf8mb4_unicode_ci           DEFAULT NULL COMMENT '分类',
    `tags`          varchar(512) COLLATE utf8mb4_unicode_ci          DEFAULT NULL COMMENT '标签（JSON 数组）',
    `picSize`       bigint                                           DEFAULT NULL COMMENT '图片体积',
    `picWidth`      int                                              DEFAULT NULL COMMENT '图片宽度',
    `picHeight`     int                                              DEFAULT NULL COMMENT '图片高度',
    `picScale`      double                                           DEFAULT NULL COMMENT '图片宽高比例',
    `picFormat`     varchar(32) COLLATE utf8mb4_unicode_ci           DEFAULT NULL COMMENT '图片格式',
    `userId`        bigint                                  NOT NULL COMMENT '创建用户 id',
    `createTime`    datetime                                NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `editTime`      datetime                                NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '编辑时间',
    `updateTime`    datetime                                NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `isDelete`      tinyint                                 NOT NULL DEFAULT '0' COMMENT '是否删除',
    `reviewStatus`  int                                     NOT NULL DEFAULT '0' COMMENT '审核状态：0-待审核; 1-通过; 2-拒绝',
    `reviewMessage` varchar(512) COLLATE utf8mb4_unicode_ci          DEFAULT NULL COMMENT '审核信息',
    `reviewerId`    bigint                                           DEFAULT NULL COMMENT '审核人 ID',
    `reviewTime`    datetime                                         DEFAULT NULL COMMENT '审核时间',
    PRIMARY KEY (`id`),
    KEY `idx_name` (`name`),
    KEY `idx_introduction` (`introduction`),
    KEY `idx_category` (`category`),
    KEY `idx_tags` (`tags`),
    KEY `idx_userId` (`userId`),
    KEY `idx_reviewStatus` (`reviewStatus`)
) ENGINE = InnoDB
  AUTO_INCREMENT = 2049050813896110083
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci COMMENT ='图片';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `picture`
--

LOCK TABLES `picture` WRITE;
/*!40000 ALTER TABLE `picture`
    DISABLE KEYS */;
INSERT INTO `picture`
VALUES (2042248750184919042,
        'https://eziohe-picture-1420298409.cos.ap-chengdu.myqcloud.com//public/2038848470692974594/2026-04-09_qQMJhXt07nC0nfoG.png',
        '主程序运行流程图', NULL, NULL, '[\"热门\"]', 82736, 809, 831, 0.97, 'PNG', 2038848470692974594,
        '2026-04-09 22:30:19', '2026-04-09 22:30:19', '2026-04-13 19:19:04', 0, 0, NULL, NULL, NULL),
       (2042326032823975938,
        'https://eziohe-picture-1420298409.cos.ap-chengdu.myqcloud.com//public/2038848470692974594/2026-04-10_7uI2dNQq0GEDOKjD.png',
        '蓝牙通信中断服务流程图', NULL, NULL, '[\"高清\"]', 57489, 629, 811, 0.78, 'PNG', 2038848470692974594,
        '2026-04-10 03:37:25', '2026-04-10 03:37:25', '2026-04-13 19:19:04', 0, 0, NULL, NULL, NULL),
       (2042326198121496577,
        'https://eziohe-picture-1420298409.cos.ap-chengdu.myqcloud.com//public/2038848470692974594/2026-04-10_ZDaxHspVzKh707km.png',
        '主程序运行流程图111', '咕咕嘎嘎', '表情包', '[\"背景\"]', 82736, 809, 831, 0.97, 'PNG', 2038848470692974594,
        '2026-04-10 03:38:04', '2026-04-14 00:42:23', '2026-04-14 00:42:22', 0, 0, NULL, NULL, NULL),
       (2042333265913806850,
        'https://eziohe-picture-1420298409.cos.ap-chengdu.myqcloud.com//public/2038848470692974594/2026-04-10_XXiLFJdYR5LCbOPY.png',
        '0fc0b3dd-50a1-4b37-8c0f-0e08f0f424e3', NULL, '模板', '[\"生活\"]', 284606, 1915, 1653, 1.16, 'PNG',
        2038848470692974594, '2026-04-10 04:06:09', '2026-04-10 04:06:09', '2026-04-14 00:30:23', 1, 0, NULL, NULL,
        NULL),
       (2042334609798168578,
        'https://eziohe-picture-1420298409.cos.ap-chengdu.myqcloud.com//public/2038848470692974594/2026-04-10_OK7dVqRZy9aQPAMp.png',
        '测试名称', '测试简介', '测试分类', '[\"测试标签1\",\"测试标签2\"]', 284606, 1915, 1653, 1.16, 'PNG',
        2038848470692974594, '2026-04-10 04:11:30', '2026-04-10 04:19:40', '2026-04-23 18:06:16', 0, 2,
        '管理员操作拒绝', 2038848470692974594, '2026-04-23 18:06:16'),
       (2042336712687976449,
        'https://eziohe-picture-1420298409.cos.ap-chengdu.myqcloud.com//public/2038848470692974594/2026-04-10_PpuqIHXGjrmigSaT.png',
        '阿发发发', '我去服务器', '劝我放弃放弃', '[\"凤飞\"]', 284606, 1915, 1653, 1.16, 'PNG', 2038848470692974594,
        '2026-04-10 04:19:51', '2026-04-10 14:00:33', '2026-04-23 18:29:25', 0, 1, '管理员操作通过',
        2038848470692974594, '2026-04-23 18:29:25'),
       (2042339029252407298,
        'https://eziohe-picture-1420298409.cos.ap-chengdu.myqcloud.com//public/2038848470692974594/2026-04-10_rCzXyOKTJYkK0Pef.png',
        '0fc0b3dd-50a1-4b37-8c0f-0e08f0f424e3', NULL, NULL, NULL, 284606, 1915, 1653, 1.16, 'PNG', 2038848470692974594,
        '2026-04-10 04:29:04', '2026-04-10 04:29:16', '2026-04-14 00:30:15', 1, 0, NULL, NULL, NULL),
       (2049015974862123009,
        'https://eziohe-picture-1420298409.cos.ap-chengdu.myqcloud.com//public/2038848470692974594/2026-04-28_mA9sbAlVdGmnvieM.jpg',
        '吃狗屎', NULL, NULL, NULL, 34326, 592, 592, 1, 'JPEG', 2038848470692974594, '2026-04-28 14:40:51',
        '2026-04-28 14:40:51', '2026-04-28 14:40:51', 0, 0, NULL, NULL, NULL),
       (2049022382747754498,
        'https://eziohe-picture-1420298409.cos.ap-chengdu.myqcloud.com//public/2038848470692974594/2026-04-28_WRVyXYZU3xqLWFud.',
        'u=2360392441,458783078&fm=253&app=138&f=JPEG?w=800&h=1788', NULL, NULL, NULL, 152225, 800, 1788, 0.45, 'JPEG',
        2038848470692974594, '2026-04-28 15:06:19', '2026-04-28 15:06:19', '2026-04-28 15:06:19', 0, 0, NULL, NULL,
        NULL),
       (2049023165149028354,
        'https://eziohe-picture-1420298409.cos.ap-chengdu.myqcloud.com//public/2038848470692974594/2026-04-28_MX5m7cxds5lItwDC.',
        'logo', NULL, NULL, NULL, 5667, 376, 376, 1, 'PNG', 2038848470692974594, '2026-04-28 15:09:26',
        '2026-04-28 15:09:26', '2026-04-28 15:09:26', 0, 0, NULL, NULL, NULL),
       (2049050263263686657,
        'https://eziohe-picture-1420298409.cos.ap-chengdu.myqcloud.com//public/2038848470692974594/2026-04-28_ZSUCA8HhWG3McHuw.png',
        '屏幕截图(19)', NULL, NULL, NULL, 646871, 1920, 1080, 1.78, 'PNG', 2038848470692974594, '2026-04-28 16:57:06',
        '2026-04-28 16:57:06', '2026-04-28 16:57:06', 0, 0, NULL, NULL, NULL),
       (2049050813896110082,
        'https://eziohe-picture-1420298409.cos.ap-chengdu.myqcloud.com//public/2038848470692974594/2026-04-28_ic2Ix3uTey840Q9r.',
        'logo', NULL, NULL, NULL, 5667, 376, 376, 1, 'PNG', 2038848470692974594, '2026-04-28 16:59:18',
        '2026-04-28 16:59:18', '2026-04-28 16:59:18', 0, 0, NULL, NULL, NULL);
/*!40000 ALTER TABLE `picture`
    ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user`
(
    `id`           bigint                                  NOT NULL AUTO_INCREMENT COMMENT 'id',
    `userAccount`  varchar(256) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
    `userPassword` varchar(512) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
    `userName`     varchar(256) COLLATE utf8mb4_unicode_ci          DEFAULT NULL COMMENT '用户昵称',
    `userAvatar`   varchar(1024) COLLATE utf8mb4_unicode_ci         DEFAULT NULL COMMENT '用户头像',
    `userProfile`  varchar(512) COLLATE utf8mb4_unicode_ci          DEFAULT NULL COMMENT '用户简介',
    `userRole`     varchar(256) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user' COMMENT '用户角色：user/admin',
    `editTime`     datetime                                NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '编辑时间',
    `createTime`   datetime                                NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    `updateTime`   datetime                                NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    `isDelete`     tinyint                                 NOT NULL DEFAULT '0' COMMENT '是否删除',
    PRIMARY KEY (`id`),
    UNIQUE KEY `uk_userAccount` (`userAccount`),
    KEY `idx_userName` (`userName`)
) ENGINE = InnoDB
  AUTO_INCREMENT = 2040418750561349635
  DEFAULT CHARSET = utf8mb4
  COLLATE = utf8mb4_unicode_ci COMMENT ='用户';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user`
    DISABLE KEYS */;
INSERT INTO `user`
VALUES (2038848470692974594, 'EzioHe', 'cc4cc7f1c079c491db1b137aed61ce9b', '无名1',
        'https://www.codefather.cn/logo.png', NULL, 'admin', '2026-03-31 13:18:50', '2026-03-31 13:18:50',
        '2026-04-05 01:14:37', 0),
       (2038875816003182594, 'EzioHe222', 'cc4cc7f1c079c491db1b137aed61ce9b', '无名2', NULL, NULL, 'user',
        '2026-03-31 15:07:29', '2026-03-31 15:07:29', '2026-04-05 01:14:37', 0),
       (2039968091642859522, 'EzioHe333', 'cc4cc7f1c079c491db1b137aed61ce9b', '无名3', NULL, NULL, 'user',
        '2026-04-03 15:27:48', '2026-04-03 15:27:48', '2026-04-05 01:14:37', 0),
       (2039968130234650626, 'EzioHe444', 'cc4cc7f1c079c491db1b137aed61ce9b', '无名4', NULL, NULL, 'user',
        '2026-04-03 15:27:57', '2026-04-03 15:27:57', '2026-04-05 01:14:37', 0),
       (2040418750561349634, 'EzioHe555', 'cc4cc7f1c079c491db1b137aed61ce9b', '无名5', NULL, NULL, 'user',
        '2026-04-04 21:18:33', '2026-04-04 21:18:33', '2026-04-05 01:32:29', 1);
/*!40000 ALTER TABLE `user`
    ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE = @OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE = @OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS = @OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS = @OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT = @OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS = @OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION = @OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES = @OLD_SQL_NOTES */;

-- Dump completed on 2026-05-08 23:53:49
