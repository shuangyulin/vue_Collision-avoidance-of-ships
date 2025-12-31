-- MySQL dump 10.13  Distrib 5.7.31, for Linux (x86_64)
--
-- Host: localhost    Database: django5824700g
-- ------------------------------------------------------
-- Server version	5.7.31

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `django5824700g`
--

/*!40000 DROP DATABASE IF EXISTS `django5824700g`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `django5824700g` /*!40100 DEFAULT CHARACTER SET utf8mb4 */;

USE `django5824700g`;

--
-- Table structure for table `chuanboxinxi`
--

DROP TABLE IF EXISTS `chuanboxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chuanboxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chuanbobianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '船舶编号',
  `chuanbomingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '船舶名称',
  `chuanbotupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '船舶图片',
  `chuanboxiangqing` longtext COLLATE utf8mb4_unicode_ci COMMENT '船舶详情',
  `zhuangzaishuliang` int(11) DEFAULT NULL COMMENT '装载数量',
  `dengjishijian` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '登记时间',
  `longitude` double DEFAULT NULL COMMENT '经度',
  `latitude` double DEFAULT NULL COMMENT '纬度',
  `fulladdress` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`),
  UNIQUE KEY `chuanbobianhao` (`chuanbobianhao`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='船舶信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chuanboxinxi`
--

LOCK TABLES `chuanboxinxi` WRITE;
/*!40000 ALTER TABLE `chuanboxinxi` DISABLE KEYS */;
INSERT INTO `chuanboxinxi` VALUES (1,'2025-03-23 06:50:21','1111111111','船舶名称1','upload/chuanboxinxi_chuanbotupian1.jpg,upload/chuanboxinxi_chuanbotupian2.jpg,upload/chuanboxinxi_chuanbotupian3.jpg','船舶详情1',1,'登记时间1',1,1,'宇宙银河系地球1号'),(2,'2025-03-23 06:50:21','2222222222','船舶名称2','upload/chuanboxinxi_chuanbotupian2.jpg,upload/chuanboxinxi_chuanbotupian3.jpg,upload/chuanboxinxi_chuanbotupian4.jpg','船舶详情2',2,'登记时间2',2,2,'宇宙银河系地球2号'),(3,'2025-03-23 06:50:21','3333333333','船舶名称3','upload/chuanboxinxi_chuanbotupian3.jpg,upload/chuanboxinxi_chuanbotupian4.jpg,upload/chuanboxinxi_chuanbotupian5.jpg','船舶详情3',3,'登记时间3',3,3,'宇宙银河系地球3号'),(4,'2025-03-23 06:50:21','4444444444','船舶名称4','upload/chuanboxinxi_chuanbotupian4.jpg,upload/chuanboxinxi_chuanbotupian5.jpg,upload/chuanboxinxi_chuanbotupian6.jpg','船舶详情4',4,'登记时间4',4,4,'宇宙银河系地球4号'),(5,'2025-03-23 06:50:21','5555555555','船舶名称5','upload/chuanboxinxi_chuanbotupian5.jpg,upload/chuanboxinxi_chuanbotupian6.jpg,upload/chuanboxinxi_chuanbotupian7.jpg','船舶详情5',5,'登记时间5',5,5,'宇宙银河系地球5号'),(6,'2025-03-23 06:50:21','6666666666','船舶名称6','upload/chuanboxinxi_chuanbotupian6.jpg,upload/chuanboxinxi_chuanbotupian7.jpg,upload/chuanboxinxi_chuanbotupian8.jpg','船舶详情6',6,'登记时间6',6,6,'宇宙银河系地球6号'),(7,'2025-03-23 06:50:21','7777777777','船舶名称7','upload/chuanboxinxi_chuanbotupian7.jpg,upload/chuanboxinxi_chuanbotupian8.jpg,upload/chuanboxinxi_chuanbotupian1.jpg','船舶详情7',7,'登记时间7',7,7,'宇宙银河系地球7号'),(8,'2025-03-23 06:50:21','8888888888','船舶名称8','upload/chuanboxinxi_chuanbotupian8.jpg,upload/chuanboxinxi_chuanbotupian1.jpg,upload/chuanboxinxi_chuanbotupian2.jpg','船舶详情8',8,'登记时间8',8,8,'宇宙银河系地球8号');
/*!40000 ALTER TABLE `chuanboxinxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chuanyuan`
--

DROP TABLE IF EXISTS `chuanyuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chuanyuan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '账号',
  `mima` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `xingbie` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '性别',
  `shouji` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '手机',
  `touxiang` longtext COLLATE utf8mb4_unicode_ci COMMENT '头像',
  PRIMARY KEY (`id`),
  UNIQUE KEY `zhanghao` (`zhanghao`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='船员';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chuanyuan`
--

LOCK TABLES `chuanyuan` WRITE;
/*!40000 ALTER TABLE `chuanyuan` DISABLE KEYS */;
INSERT INTO `chuanyuan` VALUES (11,'2025-03-23 06:50:21','账号1','123456','姓名1','男','13823888881','upload/chuanyuan_touxiang1.jpg'),(12,'2025-03-23 06:50:21','账号2','123456','姓名2','男','13823888882','upload/chuanyuan_touxiang2.jpg'),(13,'2025-03-23 06:50:21','账号3','123456','姓名3','男','13823888883','upload/chuanyuan_touxiang3.jpg'),(14,'2025-03-23 06:50:21','账号4','123456','姓名4','男','13823888884','upload/chuanyuan_touxiang4.jpg'),(15,'2025-03-23 06:50:21','账号5','123456','姓名5','男','13823888885','upload/chuanyuan_touxiang5.jpg'),(16,'2025-03-23 06:50:21','账号6','123456','姓名6','男','13823888886','upload/chuanyuan_touxiang6.jpg'),(17,'2025-03-23 06:50:21','账号7','123456','姓名7','男','13823888887','upload/chuanyuan_touxiang7.jpg'),(18,'2025-03-23 06:50:21','账号8','123456','姓名8','男','13823888888','upload/chuanyuan_touxiang8.jpg');
/*!40000 ALTER TABLE `chuanyuan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chuhangjilu`
--

DROP TABLE IF EXISTS `chuhangjilu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chuhangjilu` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chuanbobianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '船舶编号',
  `chuanbomingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '船舶名称',
  `chuanbotupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '船舶图片',
  `chuhangshijian` datetime NOT NULL COMMENT '出航时间',
  `chuhangxiangqing` longtext COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '出航详情',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `longitude` double DEFAULT NULL COMMENT '经度',
  `latitude` double DEFAULT NULL COMMENT '纬度',
  `fulladdress` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='出航记录';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chuhangjilu`
--

LOCK TABLES `chuhangjilu` WRITE;
/*!40000 ALTER TABLE `chuhangjilu` DISABLE KEYS */;
INSERT INTO `chuhangjilu` VALUES (1,'2025-03-23 06:50:21','船舶编号1','船舶名称1','upload/chuhangjilu_chuanbotupian1.jpg,upload/chuhangjilu_chuanbotupian2.jpg,upload/chuhangjilu_chuanbotupian3.jpg','2025-03-23 14:50:21','出航详情1','账号1','姓名1',1,1,'宇宙银河系地球1号'),(2,'2025-03-23 06:50:21','船舶编号2','船舶名称2','upload/chuhangjilu_chuanbotupian2.jpg,upload/chuhangjilu_chuanbotupian3.jpg,upload/chuhangjilu_chuanbotupian4.jpg','2025-03-23 14:50:21','出航详情2','账号2','姓名2',2,2,'宇宙银河系地球2号'),(3,'2025-03-23 06:50:21','船舶编号3','船舶名称3','upload/chuhangjilu_chuanbotupian3.jpg,upload/chuhangjilu_chuanbotupian4.jpg,upload/chuhangjilu_chuanbotupian5.jpg','2025-03-23 14:50:21','出航详情3','账号3','姓名3',3,3,'宇宙银河系地球3号'),(4,'2025-03-23 06:50:21','船舶编号4','船舶名称4','upload/chuhangjilu_chuanbotupian4.jpg,upload/chuhangjilu_chuanbotupian5.jpg,upload/chuhangjilu_chuanbotupian6.jpg','2025-03-23 14:50:21','出航详情4','账号4','姓名4',4,4,'宇宙银河系地球4号'),(5,'2025-03-23 06:50:21','船舶编号5','船舶名称5','upload/chuhangjilu_chuanbotupian5.jpg,upload/chuhangjilu_chuanbotupian6.jpg,upload/chuhangjilu_chuanbotupian7.jpg','2025-03-23 14:50:21','出航详情5','账号5','姓名5',5,5,'宇宙银河系地球5号'),(6,'2025-03-23 06:50:21','船舶编号6','船舶名称6','upload/chuhangjilu_chuanbotupian6.jpg,upload/chuhangjilu_chuanbotupian7.jpg,upload/chuhangjilu_chuanbotupian8.jpg','2025-03-23 14:50:21','出航详情6','账号6','姓名6',6,6,'宇宙银河系地球6号'),(7,'2025-03-23 06:50:21','船舶编号7','船舶名称7','upload/chuhangjilu_chuanbotupian7.jpg,upload/chuhangjilu_chuanbotupian8.jpg,upload/chuhangjilu_chuanbotupian1.jpg','2025-03-23 14:50:21','出航详情7','账号7','姓名7',7,7,'宇宙银河系地球7号'),(8,'2025-03-23 06:50:21','船舶编号8','船舶名称8','upload/chuhangjilu_chuanbotupian8.jpg,upload/chuhangjilu_chuanbotupian1.jpg,upload/chuhangjilu_chuanbotupian2.jpg','2025-03-23 14:50:21','出航详情8','账号8','姓名8',8,8,'宇宙银河系地球8号');
/*!40000 ALTER TABLE `chuhangjilu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(100) NOT NULL COMMENT '配置参数名称',
  `value` varchar(100) DEFAULT NULL COMMENT '配置参数值',
  `url` varchar(500) DEFAULT NULL COMMENT 'url',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COMMENT='配置文件';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES (1,'picture1','upload/picture1.jpg',NULL),(2,'picture2','upload/picture2.jpg',NULL),(3,'picture3','upload/picture3.jpg',NULL);
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `guijifenxi`
--

DROP TABLE IF EXISTS `guijifenxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `guijifenxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chuanbobianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '船舶编号',
  `chuanbomingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '船舶名称',
  `zhoubianhuanjing` longtext COLLATE utf8mb4_unicode_ci COMMENT '周边环境',
  `dingweishijian` datetime DEFAULT NULL COMMENT '定位时间',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `longitude` double DEFAULT NULL COMMENT '经度',
  `latitude` double DEFAULT NULL COMMENT '纬度',
  `fulladdress` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='轨迹分析';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `guijifenxi`
--

LOCK TABLES `guijifenxi` WRITE;
/*!40000 ALTER TABLE `guijifenxi` DISABLE KEYS */;
INSERT INTO `guijifenxi` VALUES (1,'2025-03-23 06:50:21','船舶编号1','船舶名称1','upload/guijifenxi_zhoubianhuanjing1.jpg,upload/guijifenxi_zhoubianhuanjing2.jpg,upload/guijifenxi_zhoubianhuanjing3.jpg','2025-03-23 14:50:21','账号1','姓名1',1,1,'宇宙银河系地球1号'),(2,'2025-03-23 06:50:21','船舶编号2','船舶名称2','upload/guijifenxi_zhoubianhuanjing2.jpg,upload/guijifenxi_zhoubianhuanjing3.jpg,upload/guijifenxi_zhoubianhuanjing4.jpg','2025-03-23 14:50:21','账号2','姓名2',2,2,'宇宙银河系地球2号'),(3,'2025-03-23 06:50:21','船舶编号3','船舶名称3','upload/guijifenxi_zhoubianhuanjing3.jpg,upload/guijifenxi_zhoubianhuanjing4.jpg,upload/guijifenxi_zhoubianhuanjing5.jpg','2025-03-23 14:50:21','账号3','姓名3',3,3,'宇宙银河系地球3号'),(4,'2025-03-23 06:50:21','船舶编号4','船舶名称4','upload/guijifenxi_zhoubianhuanjing4.jpg,upload/guijifenxi_zhoubianhuanjing5.jpg,upload/guijifenxi_zhoubianhuanjing6.jpg','2025-03-23 14:50:21','账号4','姓名4',4,4,'宇宙银河系地球4号'),(5,'2025-03-23 06:50:21','船舶编号5','船舶名称5','upload/guijifenxi_zhoubianhuanjing5.jpg,upload/guijifenxi_zhoubianhuanjing6.jpg,upload/guijifenxi_zhoubianhuanjing7.jpg','2025-03-23 14:50:21','账号5','姓名5',5,5,'宇宙银河系地球5号'),(6,'2025-03-23 06:50:21','船舶编号6','船舶名称6','upload/guijifenxi_zhoubianhuanjing6.jpg,upload/guijifenxi_zhoubianhuanjing7.jpg,upload/guijifenxi_zhoubianhuanjing8.jpg','2025-03-23 14:50:21','账号6','姓名6',6,6,'宇宙银河系地球6号'),(7,'2025-03-23 06:50:21','船舶编号7','船舶名称7','upload/guijifenxi_zhoubianhuanjing7.jpg,upload/guijifenxi_zhoubianhuanjing8.jpg,upload/guijifenxi_zhoubianhuanjing1.jpg','2025-03-23 14:50:21','账号7','姓名7',7,7,'宇宙银河系地球7号'),(8,'2025-03-23 06:50:21','船舶编号8','船舶名称8','upload/guijifenxi_zhoubianhuanjing8.jpg,upload/guijifenxi_zhoubianhuanjing1.jpg,upload/guijifenxi_zhoubianhuanjing2.jpg','2025-03-23 14:50:21','账号8','姓名8',8,8,'宇宙银河系地球8号');
/*!40000 ALTER TABLE `guijifenxi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `username` varchar(100) NOT NULL COMMENT '用户名',
  `password` varchar(100) NOT NULL COMMENT '密码',
  `image` varchar(200) DEFAULT NULL COMMENT '头像',
  `role` varchar(100) DEFAULT '管理员' COMMENT '角色',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '新增时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COMMENT='管理员表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin','admin','upload/image1.jpg','管理员','2025-03-23 06:50:21');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `yujingxinxi`
--

DROP TABLE IF EXISTS `yujingxinxi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `yujingxinxi` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `addtime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  `chuanbobianhao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '船舶编号',
  `chuanbomingcheng` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '船舶名称',
  `yujingtupian` longtext COLLATE utf8mb4_unicode_ci COMMENT '预警图片',
  `fengxiandengji` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '风险等级',
  `fengxianpinggu` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '风险评估',
  `yujingneirong` longtext COLLATE utf8mb4_unicode_ci COMMENT '预警内容',
  `yujingshijian` datetime DEFAULT NULL COMMENT '预警时间',
  `zhanghao` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '账号',
  `xingming` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '姓名',
  `longitude` double DEFAULT NULL COMMENT '经度',
  `latitude` double DEFAULT NULL COMMENT '纬度',
  `fulladdress` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '地址',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='预警信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yujingxinxi`
--

LOCK TABLES `yujingxinxi` WRITE;
/*!40000 ALTER TABLE `yujingxinxi` DISABLE KEYS */;
INSERT INTO `yujingxinxi` VALUES (1,'2025-03-23 06:50:21','船舶编号1','船舶名称1','upload/yujingxinxi_yujingtupian1.jpg,upload/yujingxinxi_yujingtupian2.jpg,upload/yujingxinxi_yujingtupian3.jpg','★★★★★','风险评估1','预警内容1','2025-03-23 14:50:21','账号1','姓名1',1,1,'宇宙银河系地球1号'),(2,'2025-03-23 06:50:21','船舶编号2','船舶名称2','upload/yujingxinxi_yujingtupian2.jpg,upload/yujingxinxi_yujingtupian3.jpg,upload/yujingxinxi_yujingtupian4.jpg','★★★★★','风险评估2','预警内容2','2025-03-23 14:50:21','账号2','姓名2',2,2,'宇宙银河系地球2号'),(3,'2025-03-23 06:50:21','船舶编号3','船舶名称3','upload/yujingxinxi_yujingtupian3.jpg,upload/yujingxinxi_yujingtupian4.jpg,upload/yujingxinxi_yujingtupian5.jpg','★★★★★','风险评估3','预警内容3','2025-03-23 14:50:21','账号3','姓名3',3,3,'宇宙银河系地球3号'),(4,'2025-03-23 06:50:21','船舶编号4','船舶名称4','upload/yujingxinxi_yujingtupian4.jpg,upload/yujingxinxi_yujingtupian5.jpg,upload/yujingxinxi_yujingtupian6.jpg','★★★★★','风险评估4','预警内容4','2025-03-23 14:50:21','账号4','姓名4',4,4,'宇宙银河系地球4号'),(5,'2025-03-23 06:50:21','船舶编号5','船舶名称5','upload/yujingxinxi_yujingtupian5.jpg,upload/yujingxinxi_yujingtupian6.jpg,upload/yujingxinxi_yujingtupian7.jpg','★★★★★','风险评估5','预警内容5','2025-03-23 14:50:21','账号5','姓名5',5,5,'宇宙银河系地球5号'),(6,'2025-03-23 06:50:21','船舶编号6','船舶名称6','upload/yujingxinxi_yujingtupian6.jpg,upload/yujingxinxi_yujingtupian7.jpg,upload/yujingxinxi_yujingtupian8.jpg','★★★★★','风险评估6','预警内容6','2025-03-23 14:50:21','账号6','姓名6',6,6,'宇宙银河系地球6号'),(7,'2025-03-23 06:50:21','船舶编号7','船舶名称7','upload/yujingxinxi_yujingtupian7.jpg,upload/yujingxinxi_yujingtupian8.jpg,upload/yujingxinxi_yujingtupian1.jpg','★★★★★','风险评估7','预警内容7','2025-03-23 14:50:21','账号7','姓名7',7,7,'宇宙银河系地球7号'),(8,'2025-03-23 06:50:21','船舶编号8','船舶名称8','upload/yujingxinxi_yujingtupian8.jpg,upload/yujingxinxi_yujingtupian1.jpg,upload/yujingxinxi_yujingtupian2.jpg','★★★★★','风险评估8','预警内容8','2025-03-23 14:50:21','账号8','姓名8',8,8,'宇宙银河系地球8号');
/*!40000 ALTER TABLE `yujingxinxi` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-03-24 19:19:27
