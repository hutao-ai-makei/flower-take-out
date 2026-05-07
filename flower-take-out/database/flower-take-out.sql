CREATE DATABASE  IF NOT EXISTS `flower_take_out` ;
USE `flower_take_out`;

-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: flower_take_out
-- ------------------------------------------------------
-- Server version	5.7.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `address_book`
--

DROP TABLE IF EXISTS `address_book`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address_book` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `user_id` bigint(20) NOT NULL COMMENT '用户id',
  `consignee` varchar(50) COLLATE utf8_bin DEFAULT NULL COMMENT '收货人',
  `sex` varchar(2) COLLATE utf8_bin DEFAULT NULL COMMENT '性别',
  `phone` varchar(11) COLLATE utf8_bin NOT NULL COMMENT '手机号',
  `province_code` varchar(12) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '省级区划编号',
  `province_name` varchar(32) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '省级名称',
  `city_code` varchar(12) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '市级区划编号',
  `city_name` varchar(32) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '市级名称',
  `district_code` varchar(12) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '区级区划编号',
  `district_name` varchar(32) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '区级名称',
  `detail` varchar(200) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '详细地址',
  `label` varchar(100) CHARACTER SET utf8mb4 DEFAULT NULL COMMENT '标签',
  `is_default` tinyint(1) NOT NULL DEFAULT '0' COMMENT '默认 0 否 1是',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='地址簿';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address_book`
--

LOCK TABLES `address_book` WRITE;
/*!40000 ALTER TABLE `address_book` DISABLE KEYS */;
INSERT INTO `address_book` VALUES (2,1,'沈s','0','15588047635','11','北京市','1101','市辖区','110102','西城区','nij11wdsad','1',1);
/*!40000 ALTER TABLE `address_book` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `type` int(11) DEFAULT NULL COMMENT '类型   1 商品分类 2 套餐分类',
  `name` varchar(32) COLLATE utf8_bin NOT NULL COMMENT '分类名称',
  `sort` int(11) NOT NULL DEFAULT '0' COMMENT '顺序',
  `status` int(11) DEFAULT NULL COMMENT '分类状态 0:禁用，1:启用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint(20) DEFAULT NULL COMMENT '创建人',
  `update_user` bigint(20) DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_category_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='商品及套餐分类';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (23,1,'生日花束',1,1,'2026-03-14 16:13:49','2026-03-14 16:14:18',1,1),(24,1,'情人节',2,1,'2026-03-14 16:28:04','2026-03-15 10:45:49',1,1),(25,1,'粉色系',3,1,'2026-03-14 16:28:13','2026-03-15 10:45:53',1,1),(26,1,'混搭花束',4,1,'2026-03-14 16:28:28','2026-03-14 16:29:22',1,1),(27,1,'女神节',5,1,'2026-03-14 16:28:42','2026-03-15 10:45:56',1,1),(28,1,'红色系',6,1,'2026-03-14 16:28:59','2026-03-15 10:45:59',1,1),(29,1,'花篮',7,1,'2026-03-14 16:29:08','2026-03-14 16:29:25',1,1),(30,1,'开业花篮',8,1,'2026-03-14 16:29:16','2026-03-14 16:29:26',1,1);
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dish`
--

DROP TABLE IF EXISTS `dish`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dish` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) COLLATE utf8_bin NOT NULL COMMENT '商品名称',
  `category_id` bigint(20) NOT NULL COMMENT '商品分类id',
  `price` decimal(10,2) DEFAULT NULL COMMENT '商品价格',
  `image` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '图片',
  `description` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '描述信息',
  `status` int(11) DEFAULT '1' COMMENT '0 停售 1 起售',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint(20) DEFAULT NULL COMMENT '创建人',
  `update_user` bigint(20) DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_dish_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='商品';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dish`
--

LOCK TABLES `dish` WRITE;
/*!40000 ALTER TABLE `dish` DISABLE KEYS */;
INSERT INTO `dish` VALUES (68,'粉色系',25,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/8959726b-6db3-49f6-9056-f2020da768b6.jpg','',1,'2026-03-14 16:30:34','2026-03-15 10:46:21',1,1),(69,'戴安娜',25,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/ed280abf-d32a-450e-b3f9-3d827bf2bcb2.jpg','',1,'2026-03-14 16:31:16','2026-03-15 10:46:20',1,1),(70,'粉色系2',25,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/890baa91-9a79-41c6-b5b7-d42361528e49.jpg','',1,'2026-03-14 16:31:33','2026-03-15 10:46:19',1,1),(72,'粉色系3',25,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/7e5850dc-70d4-4d10-aade-67d4f86af340.jpg','',1,'2026-03-14 16:31:50','2026-03-15 10:46:17',1,1),(73,'开业大麦花篮',30,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/aead517e-d322-408c-8317-202367d7ae0b.jpg','',1,'2026-03-14 16:32:25','2026-03-15 10:46:16',1,1),(74,'开业花篮1',30,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/61040fd2-14f9-424a-8df1-e24c70d83a96.jpg','',1,'2026-03-14 16:32:43','2026-03-15 10:46:15',1,1),(75,'开业花篮2',30,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/aee31ff9-1282-4d42-a2e6-63cf18edc10d.jpg','',1,'2026-03-14 16:33:03','2026-03-15 10:46:14',1,1),(76,'开业花篮3',30,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/8c877098-8827-425b-829b-56574ac9d1cf.jpg','',1,'2026-03-14 16:33:22','2026-03-15 10:46:14',1,1),(77,'多巴胺',26,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/07e462ef-5461-4180-8934-bfa41e379eca.jpg','',1,'2026-03-14 16:33:37','2026-03-15 10:46:12',1,1),(78,'多巴胺2',26,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/fea5e257-4a8f-4694-abae-04d03945ccc3.jpg','',1,'2026-03-14 16:34:38','2026-03-15 10:46:06',1,1),(79,'玫瑰1',28,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/63cfa09d-f199-43ff-85cc-398f29114113.jpg','',1,'2026-03-14 16:35:08','2026-03-15 10:46:06',1,1),(80,'玫瑰',24,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/c332d944-07f8-49c4-876f-bc4a757c0d4f.jpg','',1,'2026-03-14 16:35:19','2026-03-15 10:46:05',1,1),(81,'玫瑰3',24,99.00,'https://flower-take-out.oss-cn-qingdao.aliyuncs.com/ce038693-2629-4196-b8cd-06885410aa5a.jpg','',1,'2026-03-14 16:37:03','2026-03-15 10:46:04',1,1);
/*!40000 ALTER TABLE `dish` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dish_flavor`
--

DROP TABLE IF EXISTS `dish_flavor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dish_flavor` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `dish_id` bigint(20) NOT NULL COMMENT '商品',
  `name` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '口味名称',
  `value` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '口味数据list',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='商品口味关系表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dish_flavor`
--

LOCK TABLES `dish_flavor` WRITE;
/*!40000 ALTER TABLE `dish_flavor` DISABLE KEYS */;
INSERT INTO `dish_flavor` VALUES (1,10,'包装颜色','[\"复古牛皮纸\",\"韩式粉色纱网\",\"简约白色卡纸\"]'),(104,10,'包装颜色','[\"复古牛皮纸\",\"韩式粉色纱网\",\"简约白色卡纸\"]'),(105,10,'包装颜色','[\"复古牛皮纸\",\"韩式粉色纱网\",\"简约白色卡纸\"]'),(106,10,'贺卡内容','[\"生日快乐\",\"开业大吉\",\"不加贺卡\"]'),(107,11,'是否加配草','[\"加满天星\",\"加尤加利叶\",\"纯花束\"]');
/*!40000 ALTER TABLE `dish_flavor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) COLLATE utf8_bin NOT NULL COMMENT '姓名',
  `username` varchar(32) COLLATE utf8_bin NOT NULL COMMENT '用户名',
  `password` varchar(64) COLLATE utf8_bin NOT NULL COMMENT '密码',
  `phone` varchar(11) COLLATE utf8_bin NOT NULL COMMENT '手机号',
  `sex` varchar(2) COLLATE utf8_bin NOT NULL COMMENT '性别',
  `id_number` varchar(18) COLLATE utf8_bin NOT NULL COMMENT '身份证号',
  `status` int(11) NOT NULL DEFAULT '1' COMMENT '状态 0:禁用，1:启用',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint(20) DEFAULT NULL COMMENT '创建人',
  `update_user` bigint(20) DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='员工信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,'wangqi','admin','e10adc3949ba59abbe56e057f20f883e','13312345678','0','222333444555666777',1,'2022-02-15 15:51:20','2026-02-24 19:52:04',10,1),(2,'测试员工','test001','e10adc3949ba59abbe56e057f20f883e','13800000000','1','123456',1,'2026-02-21 17:04:09','2026-02-21 17:04:09',10,10),(4,'李四','lisi','e10adc3949ba59abbe56e057f20f883e','13212345678','1','371326200308130815',1,'2026-02-21 17:15:08','2026-02-21 17:15:08',10,10),(9,'王五','wangwu','e10adc3949ba59abbe56e057f20f883e','13212345678','1','371326200308130812',0,'2026-02-22 14:16:02','2026-02-25 15:29:30',10,1),(10,'刘六','liuliu','e10adc3949ba59abbe56e057f20f883e','13212345690','1','371326200308130812',1,'2026-02-22 14:21:33','2026-02-25 15:29:06',1,1);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_detail`
--

DROP TABLE IF EXISTS `order_detail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_detail` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '名字',
  `image` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '图片',
  `order_id` bigint(20) NOT NULL COMMENT '订单id',
  `dish_id` bigint(20) DEFAULT NULL COMMENT '商品id',
  `setmeal_id` bigint(20) DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) COLLATE utf8_bin DEFAULT NULL COMMENT '口味',
  `number` int(11) NOT NULL DEFAULT '1' COMMENT '数量',
  `amount` decimal(10,2) NOT NULL COMMENT '金额',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='订单明细表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_detail`
--

LOCK TABLES `order_detail` WRITE;
/*!40000 ALTER TABLE `order_detail` DISABLE KEYS */;
INSERT INTO `order_detail` VALUES (1,'蜀味水煮草鱼','https://flower-itcast.oss-cn-beijing.aliyuncs.com/a6953d5a-4c18-4b30-9319-4926ee77261f.png',3,53,NULL,'不要葱,不辣',1,38.00),(2,'1112','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/5819c6a1-155f-45f2-9824-4eae51b419af.jpg',3,NULL,4,NULL,1,1112.00),(3,'清蒸鲈鱼','https://flower-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png',4,58,NULL,NULL,1,98.00),(4,'清蒸鲈鱼','https://flower-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png',5,58,NULL,NULL,1,98.00),(5,'清蒸鲈鱼','https://flower-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png',6,58,NULL,NULL,1,98.00),(6,'清蒸鲈鱼','https://flower-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png',7,58,NULL,NULL,1,98.00),(7,'清蒸鲈鱼','https://flower-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png',8,58,NULL,NULL,1,98.00),(8,'清蒸鲈鱼','https://flower-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png',9,58,NULL,NULL,1,98.00),(9,'清蒸鲈鱼','https://flower-itcast.oss-cn-beijing.aliyuncs.com/c18b5c67-3b71-466c-a75a-e63c6449f21c.png',10,58,NULL,NULL,1,98.00),(10,'玫瑰3','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/ce038693-2629-4196-b8cd-06885410aa5a.jpg',11,81,NULL,NULL,1,99.00),(11,'多巴胺','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/07e462ef-5461-4180-8934-bfa41e379eca.jpg',12,77,NULL,NULL,1,99.00),(12,'多巴胺2','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/fea5e257-4a8f-4694-abae-04d03945ccc3.jpg',13,78,NULL,NULL,1,99.00),(13,'多巴胺2','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/fea5e257-4a8f-4694-abae-04d03945ccc3.jpg',14,78,NULL,NULL,1,99.00),(14,'玫瑰3','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/ce038693-2629-4196-b8cd-06885410aa5a.jpg',15,81,NULL,NULL,2,99.00),(15,'玫瑰','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/c332d944-07f8-49c4-876f-bc4a757c0d4f.jpg',15,80,NULL,NULL,2,99.00),(16,'玫瑰3','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/ce038693-2629-4196-b8cd-06885410aa5a.jpg',16,81,NULL,NULL,1,99.00),(17,'玫瑰3','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/ce038693-2629-4196-b8cd-06885410aa5a.jpg',17,81,NULL,NULL,1,99.00),(18,'开业花篮3','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/8c877098-8827-425b-829b-56574ac9d1cf.jpg',18,76,NULL,NULL,1,99.00),(19,'开业花篮2','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/aee31ff9-1282-4d42-a2e6-63cf18edc10d.jpg',18,75,NULL,NULL,1,99.00),(20,'开业花篮1','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/61040fd2-14f9-424a-8df1-e24c70d83a96.jpg',18,74,NULL,NULL,1,99.00),(21,'开业大麦花篮','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/aead517e-d322-408c-8317-202367d7ae0b.jpg',18,73,NULL,NULL,1,99.00),(22,'开业花篮3','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/8c877098-8827-425b-829b-56574ac9d1cf.jpg',19,76,NULL,'',1,99.00),(23,'玫瑰3','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/ce038693-2629-4196-b8cd-06885410aa5a.jpg',20,81,NULL,'',1,99.00),(24,'玫瑰3','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/ce038693-2629-4196-b8cd-06885410aa5a.jpg',21,81,NULL,'',1,99.00),(25,'粉色系3','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/7e5850dc-70d4-4d10-aade-67d4f86af340.jpg',22,72,NULL,'',1,99.00),(26,'玫瑰3','https://flower-take-out.oss-cn-qingdao.aliyuncs.com/ce038693-2629-4196-b8cd-06885410aa5a.jpg',23,81,NULL,'',1,99.00);
/*!40000 ALTER TABLE `order_detail` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `number` varchar(50) COLLATE utf8_bin DEFAULT NULL COMMENT '订单号',
  `status` int(11) NOT NULL DEFAULT '1' COMMENT '订单状态 1待付款 2待接单 3已接单 4派送中 5已完成 6已取消 7退款',
  `user_id` bigint(20) NOT NULL COMMENT '下单用户',
  `address_book_id` bigint(20) NOT NULL COMMENT '地址id',
  `order_time` datetime NOT NULL COMMENT '下单时间',
  `checkout_time` datetime DEFAULT NULL COMMENT '结账时间',
  `pay_method` int(11) NOT NULL DEFAULT '1' COMMENT '支付方式 1微信,2支付宝',
  `pay_status` tinyint(4) NOT NULL DEFAULT '0' COMMENT '支付状态 0未支付 1已支付 2退款',
  `amount` decimal(10,2) NOT NULL COMMENT '实收金额',
  `remark` varchar(100) COLLATE utf8_bin DEFAULT NULL COMMENT '备注',
  `phone` varchar(11) COLLATE utf8_bin DEFAULT NULL COMMENT '手机号',
  `address` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '地址',
  `user_name` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '用户名称',
  `consignee` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '收货人',
  `cancel_reason` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '订单取消原因',
  `rejection_reason` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '订单拒绝原因',
  `cancel_time` datetime DEFAULT NULL COMMENT '订单取消时间',
  `estimated_delivery_time` datetime DEFAULT NULL COMMENT '预计送达时间',
  `delivery_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '配送状态  1立即送出  0选择具体时间',
  `delivery_time` datetime DEFAULT NULL COMMENT '送达时间',
  `pack_amount` int(11) DEFAULT NULL COMMENT '打包费',
  `tableware_number` int(11) DEFAULT NULL COMMENT '餐具数量',
  `tableware_status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '餐具数量状态  1按餐量提供  0选择具体数量',
  `rider_id` bigint(20) DEFAULT NULL COMMENT '关联骑手ID',
  PRIMARY KEY (`id`),
  KEY `idx_orders_rider_id` (`rider_id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='订单表';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'1772506791582',6,1,2,'2026-03-03 10:59:52',NULL,1,0,45.00,'','15588047635',NULL,NULL,'沈s','订单超时，自动取消',NULL,NULL,'2026-03-03 11:59:00',1,NULL,1,0,1,NULL),(3,'1772507142600',6,1,2,'2026-03-03 11:05:43',NULL,1,0,1158.00,'','15588047635',NULL,NULL,'沈s','订单超时，自动取消',NULL,NULL,'2026-03-03 12:05:00',1,NULL,2,0,1,NULL),(4,'1772516746690',6,1,2,'2026-03-03 13:45:47',NULL,1,0,105.00,'','15588047635',NULL,NULL,'沈s','订单超时，自动取消',NULL,NULL,'2026-03-03 14:45:00',1,NULL,1,0,1,NULL),(5,'1772590512478',6,1,2,'2026-03-04 10:15:12',NULL,1,0,105.00,'','15588047635',NULL,NULL,'沈s','用户取消',NULL,'2026-03-04 10:15:38','2026-03-04 11:15:00',1,NULL,1,0,1,NULL),(6,'1772592807528',6,1,2,'2026-03-04 10:53:28',NULL,1,0,105.00,'','15588047635',NULL,NULL,'沈s','商品已销售完，暂时无法接单',NULL,'2026-03-04 10:59:12','2026-03-04 11:53:00',1,NULL,1,0,1,NULL),(7,'1772885568875',6,1,2,'2026-03-07 20:12:49',NULL,1,0,105.00,'','15588047635',NULL,NULL,'沈s','订单超时，自动取消',NULL,NULL,'2026-03-07 21:12:00',1,NULL,1,0,1,NULL),(8,'1772886774290',5,1,2,'2026-03-07 20:32:54','2026-03-07 20:32:56',1,1,105.00,'','15588047635',NULL,NULL,'沈s',NULL,NULL,NULL,'2026-03-07 21:32:00',1,'2026-03-07 20:33:32',1,0,1,NULL),(9,'1773320647771',5,1,2,'2026-03-12 21:04:08','2026-03-12 21:04:10',1,1,105.00,'','15588047635',NULL,NULL,'沈s',NULL,NULL,NULL,'2026-03-12 22:04:00',1,'2026-03-14 16:21:30',1,0,1,NULL),(10,'1773321199719',6,1,2,'2026-03-12 21:13:20','2026-03-12 21:13:22',1,1,105.00,'','15588047635',NULL,NULL,'沈s',NULL,'订单量较多，暂时无法接单','2026-03-14 16:21:24','2026-03-12 22:13:00',1,NULL,1,0,1,NULL),(11,'1773581325171',5,1,2,'2026-03-15 21:28:45','2026-03-15 21:28:48',1,1,106.00,'','15588047635',NULL,NULL,'沈s',NULL,NULL,NULL,'2026-03-15 22:28:00',1,'2026-03-15 21:36:54',1,0,1,NULL),(12,'1773581704971',5,1,2,'2026-03-15 21:35:05','2026-03-15 21:35:07',1,1,106.00,'','15588047635',NULL,NULL,'沈s',NULL,NULL,NULL,'2026-03-15 22:35:00',1,'2026-03-17 19:33:39',1,0,1,NULL),(13,'1773583472742',5,1,2,'2026-03-15 22:04:33','2026-03-15 22:04:39',1,1,106.00,'','15588047635',NULL,NULL,'沈s',NULL,NULL,NULL,'2026-03-15 23:04:00',1,'2026-03-17 19:33:38',1,0,1,NULL),(14,'1773633348685',5,1,2,'2026-03-16 11:55:49','2026-03-16 11:55:52',1,1,106.00,'','15588047635',NULL,NULL,'沈s',NULL,NULL,NULL,'2026-03-16 12:55:00',1,'2026-03-17 21:10:04',1,0,1,NULL),(15,'1773751809650',6,1,2,'2026-03-17 20:50:10',NULL,1,0,406.00,'','15588047635','nij11wdsad',NULL,'沈s','订单超时，自动取消',NULL,NULL,'2026-03-17 21:50:00',0,NULL,4,0,0,NULL),(16,'1773752306076',5,1,2,'2026-03-17 20:58:26','2026-03-17 20:58:28',1,1,106.00,'','15588047635','nij11wdsad',NULL,'沈s',NULL,NULL,NULL,'2026-03-17 21:58:00',0,'2026-03-17 21:10:05',1,0,0,NULL),(17,'1773832413483',5,1,2,'2026-03-18 19:13:33','2026-03-18 19:13:35',1,1,106.00,'','15588047635','nij11wdsad',NULL,'沈s',NULL,NULL,NULL,'2026-03-18 20:13:00',0,'2026-03-21 12:39:08',1,0,0,NULL),(18,'1773832854050',4,1,2,'2026-03-18 19:20:54','2026-03-18 19:21:54',1,1,406.00,'','15588047635','nij11wdsad',NULL,'沈s',NULL,NULL,NULL,'2026-03-18 20:20:00',0,NULL,4,0,0,NULL),(19,'1774067870684',4,1,2,'2026-03-21 12:37:51','2026-03-21 12:37:53',1,1,106.00,'','15588047635','nij11wdsad',NULL,'沈s',NULL,NULL,NULL,'2026-03-21 13:37:00',0,NULL,1,0,0,NULL),(20,'1774067994418',3,1,2,'2026-03-21 12:39:54','2026-03-21 12:39:56',1,1,106.00,'','15588047635','nij11wdsad',NULL,'沈s',NULL,NULL,NULL,'2026-03-21 13:39:00',0,NULL,1,0,0,NULL),(21,'1774068200853',5,1,2,'2026-03-21 12:43:21','2026-03-21 12:43:23',1,1,106.00,'','15588047635','nij11wdsad',NULL,'沈s',NULL,NULL,NULL,'2026-03-21 13:43:00',0,'2026-03-21 13:05:11',1,0,0,2),(22,'1774068739641',4,1,2,'2026-03-21 12:52:20','2026-03-21 12:52:22',1,1,106.00,'','15588047635','nij11wdsad',NULL,'沈s',NULL,NULL,NULL,'2026-03-21 13:52:00',0,NULL,1,0,0,NULL),(23,'1774069412581',2,1,2,'2026-03-21 13:03:33','2026-03-21 13:03:34',1,1,106.00,'','15588047635','nij11wdsad',NULL,'沈s',NULL,NULL,NULL,'2026-03-21 14:03:00',0,NULL,1,0,0,NULL);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rider`
--

DROP TABLE IF EXISTS `rider`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rider` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) COLLATE utf8_bin NOT NULL COMMENT '骑手姓名',
  `phone` varchar(11) COLLATE utf8_bin NOT NULL COMMENT '手机号(用于登录账号)',
  `password` varchar(64) COLLATE utf8_bin NOT NULL COMMENT '密码(建议MD5加密)',
  `id_number` varchar(18) COLLATE utf8_bin DEFAULT NULL COMMENT '身份证号',
  `status` int(11) DEFAULT '1' COMMENT '账号状态 0:禁用 1:启用',
  `create_time` datetime DEFAULT NULL COMMENT '注册时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint(20) DEFAULT NULL COMMENT '创建人ID',
  `update_user` bigint(20) DEFAULT NULL COMMENT '修改人ID',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='骑手信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rider`
--

LOCK TABLES `rider` WRITE;
/*!40000 ALTER TABLE `rider` DISABLE KEYS */;
INSERT INTO `rider` VALUES (1,'小张骑手','13800138000','e10adc3949ba59abbe56e057f20f883e',NULL,1,'2026-03-14 13:19:00','2026-03-14 13:19:00',NULL,NULL),(2,'沈豪','15588047635','e10adc3949ba59abbe56e057f20f883e',NULL,1,'2026-03-15 15:09:14','2026-03-15 15:09:14',NULL,NULL),(3,'shen','13800000000','e10adc3949ba59abbe56e057f20f883e',NULL,1,'2026-03-15 15:27:37','2026-03-15 15:27:37',NULL,NULL);
/*!40000 ALTER TABLE `rider` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `setmeal`
--

DROP TABLE IF EXISTS `setmeal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `setmeal` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `category_id` bigint(20) NOT NULL COMMENT '商品分类id',
  `name` varchar(32) COLLATE utf8_bin NOT NULL COMMENT '套餐名称',
  `price` decimal(10,2) NOT NULL COMMENT '套餐价格',
  `status` int(11) DEFAULT '1' COMMENT '售卖状态 0:停售 1:起售',
  `description` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '描述信息',
  `image` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '图片',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  `create_user` bigint(20) DEFAULT NULL COMMENT '创建人',
  `update_user` bigint(20) DEFAULT NULL COMMENT '修改人',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_setmeal_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='套餐';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `setmeal`
--

LOCK TABLES `setmeal` WRITE;
/*!40000 ALTER TABLE `setmeal` DISABLE KEYS */;
/*!40000 ALTER TABLE `setmeal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `setmeal_dish`
--

DROP TABLE IF EXISTS `setmeal_dish`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `setmeal_dish` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `setmeal_id` bigint(20) DEFAULT NULL COMMENT '套餐id',
  `dish_id` bigint(20) DEFAULT NULL COMMENT '商品id',
  `name` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '商品名称 （冗余字段）',
  `price` decimal(10,2) DEFAULT NULL COMMENT '商品单价（冗余字段）',
  `copies` int(11) DEFAULT NULL COMMENT '商品份数',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='套餐商品关系';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `setmeal_dish`
--

LOCK TABLES `setmeal_dish` WRITE;
/*!40000 ALTER TABLE `setmeal_dish` DISABLE KEYS */;
/*!40000 ALTER TABLE `setmeal_dish` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shopping_cart`
--

DROP TABLE IF EXISTS `shopping_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shopping_cart` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `name` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '商品名称',
  `image` varchar(255) COLLATE utf8_bin DEFAULT NULL COMMENT '图片',
  `user_id` bigint(20) NOT NULL COMMENT '主键',
  `dish_id` bigint(20) DEFAULT NULL COMMENT '商品id',
  `setmeal_id` bigint(20) DEFAULT NULL COMMENT '套餐id',
  `dish_flavor` varchar(50) COLLATE utf8_bin DEFAULT NULL COMMENT '口味',
  `number` int(11) NOT NULL DEFAULT '1' COMMENT '数量',
  `amount` decimal(10,2) NOT NULL COMMENT '金额',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='购物车';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shopping_cart`
--

LOCK TABLES `shopping_cart` WRITE;
/*!40000 ALTER TABLE `shopping_cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `shopping_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '主键',
  `openid` varchar(45) COLLATE utf8_bin DEFAULT NULL COMMENT '微信用户唯一标识',
  `name` varchar(32) COLLATE utf8_bin DEFAULT NULL COMMENT '姓名',
  `phone` varchar(11) COLLATE utf8_bin DEFAULT NULL COMMENT '手机号',
  `sex` varchar(2) COLLATE utf8_bin DEFAULT NULL COMMENT '性别',
  `id_number` varchar(18) COLLATE utf8_bin DEFAULT NULL COMMENT '身份证号',
  `avatar` varchar(500) COLLATE utf8_bin DEFAULT NULL COMMENT '头像',
  `create_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='用户信息';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'o2yaO64ZZMf6Hb2HRes1fZLY0BXE',NULL,NULL,NULL,NULL,NULL,'2026-02-28 17:35:45');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-26 20:34:03
