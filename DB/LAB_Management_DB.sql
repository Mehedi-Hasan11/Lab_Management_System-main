-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: lab_management_system
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `floors`
--

DROP TABLE IF EXISTS `floors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `floors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `floors`
--

LOCK TABLES `floors` WRITE;
/*!40000 ALTER TABLE `floors` DISABLE KEYS */;
INSERT INTO `floors` VALUES (1,'Floor 1','Ground floor computer labs','2025-10-30 07:35:33'),(2,'Floor 2','First floor advanced labs','2025-10-30 07:35:33'),(3,'Floor 3','Second floor research labs','2025-10-30 07:35:33'),(4,'Floor 4','Third floor project labs','2025-10-30 07:35:33');
/*!40000 ALTER TABLE `floors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `labs`
--

DROP TABLE IF EXISTS `labs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `labs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `floor_id` int NOT NULL,
  `capacity` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `floor_id` (`floor_id`),
  CONSTRAINT `labs_ibfk_1` FOREIGN KEY (`floor_id`) REFERENCES `floors` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `labs`
--

LOCK TABLES `labs` WRITE;
/*!40000 ALTER TABLE `labs` DISABLE KEYS */;
INSERT INTO `labs` VALUES (1,'Lab 101',1,10,'2025-10-30 07:35:33'),(2,'Lab 102',1,8,'2025-10-30 07:35:33'),(3,'Lab 103',1,8,'2025-10-30 07:35:33'),(4,'Lab 104',1,8,'2025-10-30 07:35:33'),(5,'Lab 201',2,8,'2025-10-30 07:35:33'),(6,'Lab 202',2,8,'2025-10-30 07:35:33'),(7,'Lab 203',2,8,'2025-10-30 07:35:33'),(8,'Lab 301',3,8,'2025-10-30 07:35:33'),(9,'Lab 302',3,8,'2025-10-30 07:35:33'),(10,'Lab 303',3,8,'2025-10-30 07:35:33'),(11,'Lab 304',3,8,'2025-10-30 07:35:33'),(12,'Lab 305',3,8,'2025-10-30 07:35:33'),(13,'Lab 401',4,8,'2025-10-30 07:35:33'),(14,'Lab 402',4,8,'2025-10-30 07:35:33');
/*!40000 ALTER TABLE `labs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pcs`
--

DROP TABLE IF EXISTS `pcs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pcs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pc_name` varchar(100) NOT NULL,
  `lab_id` int NOT NULL,
  `status` enum('Active','Problem','Maintenance') DEFAULT 'Active',
  `processor` varchar(255) DEFAULT NULL,
  `memory` varchar(50) DEFAULT NULL,
  `storage` varchar(50) DEFAULT NULL,
  `os` varchar(100) DEFAULT NULL,
  `last_maintenance` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `lab_id` (`lab_id`),
  CONSTRAINT `pcs_ibfk_1` FOREIGN KEY (`lab_id`) REFERENCES `labs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=115 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pcs`
--

LOCK TABLES `pcs` WRITE;
/*!40000 ALTER TABLE `pcs` DISABLE KEYS */;
INSERT INTO `pcs` VALUES (1,'PC-101-01',1,'Active','Intel Core i5-10400','8GB','512GB SSD','Windows 10 Pro','2024-10-01','2025-10-30 07:35:33'),(2,'PC-101-02',1,'Active','Intel Core i5-10400','8GB','512GB SSD','Windows 10 Pro','2024-10-01','2025-10-30 07:35:33'),(3,'PC-101-03',1,'Problem','Intel Core i5-10400','8GB','512GB SSD','Windows 10 Pro','2024-09-15','2025-10-30 07:35:33'),(4,'PC-101-04',1,'Active','Intel Core i5-10400','8GB','512GB SSD','Windows 10 Pro','2024-10-01','2025-10-30 07:35:33'),(5,'PC-101-05',1,'Active','Intel Core i5-10400','8GB','512GB SSD','Windows 10 Pro','2024-10-01','2025-10-30 07:35:33'),(6,'PC-101-06',1,'Active','Intel Core i5-10400','8GB','512GB SSD','Windows 10 Pro','2024-10-01','2025-10-30 07:35:33'),(7,'PC-101-07',1,'Active','Intel Core i5-10400','8GB','512GB SSD','Windows 10 Pro','2024-10-01','2025-10-30 07:35:33'),(8,'PC-101-08',1,'Active','Intel Core i5-10400','8GB','512GB SSD','Windows 10 Pro','2024-10-01','2025-10-30 07:35:33'),(9,'PC-102-01',2,'Active','Intel Core i7-11700','16GB','1TB SSD','Windows 11 Pro','2024-10-05','2025-10-30 07:35:33'),(10,'PC-102-02',2,'Active','Intel Core i7-11700','16GB','1TB SSD','Windows 11 Pro','2024-10-05','2025-10-30 07:35:33'),(11,'PC-102-03',2,'Active','Intel Core i7-11700','16GB','1TB SSD','Windows 11 Pro','2024-10-05','2025-10-30 07:35:33'),(12,'PC-102-04',2,'Active','Intel Core i7-11700','16GB','1TB SSD','Windows 11 Pro','2024-10-05','2025-10-30 07:35:33'),(13,'PC-102-05',2,'Active','Intel Core i7-11700','16GB','1TB SSD','Windows 11 Pro','2024-10-05','2025-10-30 07:35:33'),(14,'PC-102-06',2,'Active','Intel Core i7-11700','16GB','1TB SSD','Windows 11 Pro','2024-10-05','2025-10-30 07:35:33'),(15,'PC-102-07',2,'Active','Intel Core i7-11700','16GB','1TB SSD','Windows 11 Pro','2024-10-05','2025-10-30 07:35:33'),(16,'PC-102-08',2,'Active','Intel Core i7-11700','16GB','1TB SSD','Windows 11 Pro','2024-10-05','2025-10-30 07:35:33'),(17,'PC-103-01',3,'Problem','AMD Ryzen 5 5600X','16GB','512GB SSD','Ubuntu 22.04','2024-09-20','2025-10-30 07:35:33'),(18,'PC-103-02',3,'Active','AMD Ryzen 5 5600X','16GB','512GB SSD','Ubuntu 22.04','2024-10-10','2025-10-30 07:35:33'),(19,'PC-103-03',3,'Problem','AMD Ryzen 5 5600X','16GB','512GB SSD','Ubuntu 22.04','2024-09-20','2025-10-30 07:35:33'),(20,'PC-103-04',3,'Active','AMD Ryzen 5 5600X','16GB','512GB SSD','Ubuntu 22.04','2024-10-10','2025-10-30 07:35:33'),(21,'PC-103-05',3,'Active','AMD Ryzen 5 5600X','16GB','512GB SSD','Ubuntu 22.04','2024-10-10','2025-10-30 07:35:33'),(22,'PC-103-06',3,'Active','AMD Ryzen 5 5600X','16GB','512GB SSD','Ubuntu 22.04','2024-10-10','2025-10-30 07:35:33'),(23,'PC-103-07',3,'Active','AMD Ryzen 5 5600X','16GB','512GB SSD','Ubuntu 22.04','2024-10-10','2025-10-30 07:35:33'),(24,'PC-103-08',3,'Active','AMD Ryzen 5 5600X','16GB','512GB SSD','Ubuntu 22.04','2024-10-10','2025-10-30 07:35:33'),(25,'PC-104-01',4,'Active','Intel Core i5-12400','8GB','256GB SSD','Windows 10 Pro','2024-10-12','2025-10-30 07:35:33'),(26,'PC-104-02',4,'Active','Intel Core i5-12400','8GB','256GB SSD','Windows 10 Pro','2024-10-12','2025-10-30 07:35:33'),(27,'PC-104-03',4,'Active','Intel Core i5-12400','8GB','256GB SSD','Windows 10 Pro','2024-10-12','2025-10-30 07:35:33'),(28,'PC-104-04',4,'Active','Intel Core i5-12400','8GB','256GB SSD','Windows 10 Pro','2024-10-12','2025-10-30 07:35:33'),(29,'PC-104-05',4,'Active','Intel Core i5-12400','8GB','256GB SSD','Windows 10 Pro','2024-10-12','2025-10-30 07:35:33'),(30,'PC-104-06',4,'Active','Intel Core i5-12400','8GB','256GB SSD','Windows 10 Pro','2024-10-12','2025-10-30 07:35:33'),(31,'PC-104-07',4,'Active','Intel Core i5-12400','8GB','256GB SSD','Windows 10 Pro','2024-10-12','2025-10-30 07:35:33'),(32,'PC-104-08',4,'Active','Intel Core i5-12400','8GB','256GB SSD','Windows 10 Pro','2024-10-12','2025-10-30 07:35:33'),(33,'PC-201-01',5,'Active','Intel Core i7-12700','32GB','1TB NVMe','Windows 11 Pro','2024-10-08','2025-10-30 07:35:33'),(34,'PC-201-02',5,'Active','Intel Core i7-12700','32GB','1TB NVMe','Windows 11 Pro','2024-10-08','2025-10-30 07:35:33'),(35,'PC-201-03',5,'Active','Intel Core i7-12700','32GB','1TB NVMe','Windows 11 Pro','2024-10-08','2025-10-30 07:35:33'),(36,'PC-201-04',5,'Active','Intel Core i7-12700','32GB','1TB NVMe','Windows 11 Pro','2024-10-08','2025-10-30 07:35:33'),(37,'PC-201-05',5,'Active','Intel Core i7-12700','32GB','1TB NVMe','Windows 11 Pro','2024-10-08','2025-10-30 07:35:33'),(38,'PC-201-06',5,'Active','Intel Core i7-12700','32GB','1TB NVMe','Windows 11 Pro','2024-10-08','2025-10-30 07:35:33'),(39,'PC-201-07',5,'Active','Intel Core i7-12700','32GB','1TB NVMe','Windows 11 Pro','2024-10-08','2025-10-30 07:35:33'),(40,'PC-201-08',5,'Problem','Intel Core i7-12700','32GB','1TB NVMe','Windows 11 Pro','2024-09-28','2025-10-30 07:35:33'),(41,'PC-202-01',6,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-15','2025-10-30 07:35:33'),(42,'PC-202-02',6,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-15','2025-10-30 07:35:33'),(43,'PC-202-03',6,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-15','2025-10-30 07:35:33'),(44,'PC-202-04',6,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-15','2025-10-30 07:35:33'),(45,'PC-202-05',6,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-15','2025-10-30 07:35:33'),(46,'PC-202-06',6,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-15','2025-10-30 07:35:33'),(47,'PC-202-07',6,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-15','2025-10-30 07:35:33'),(48,'PC-202-08',6,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-15','2025-10-30 07:35:33'),(49,'PC-203-01',7,'Active','Intel Core i5-11400','8GB','512GB SSD','Windows 10 Pro','2024-10-03','2025-10-30 07:35:33'),(50,'PC-203-02',7,'Active','Intel Core i5-11400','8GB','512GB SSD','Windows 10 Pro','2024-10-03','2025-10-30 07:35:33'),(51,'PC-203-03',7,'Active','Intel Core i5-11400','8GB','512GB SSD','Windows 10 Pro','2024-10-03','2025-10-30 07:35:33'),(52,'PC-203-04',7,'Active','Intel Core i5-11400','8GB','512GB SSD','Windows 10 Pro','2024-10-03','2025-10-30 07:35:33'),(53,'PC-203-05',7,'Active','Intel Core i5-11400','8GB','512GB SSD','Windows 10 Pro','2024-10-03','2025-10-30 07:35:33'),(54,'PC-203-06',7,'Active','Intel Core i5-11400','8GB','512GB SSD','Windows 10 Pro','2024-10-03','2025-10-30 07:35:33'),(55,'PC-203-07',7,'Active','Intel Core i5-11400','8GB','512GB SSD','Windows 10 Pro','2024-10-03','2025-10-30 07:35:33'),(56,'PC-203-08',7,'Active','Intel Core i5-11400','8GB','512GB SSD','Windows 10 Pro','2024-10-03','2025-10-30 07:35:33'),(57,'PC-301-01',8,'Active','Intel Core i9-12900K','64GB','2TB NVMe','Windows 11 Pro','2024-10-18','2025-10-30 07:35:33'),(58,'PC-301-02',8,'Active','Intel Core i9-12900K','64GB','2TB NVMe','Windows 11 Pro','2024-10-18','2025-10-30 07:35:33'),(59,'PC-301-03',8,'Problem','Intel Core i9-12900K','64GB','2TB NVMe','Windows 11 Pro','2024-09-25','2025-10-30 07:35:33'),(60,'PC-301-04',8,'Active','Intel Core i9-12900K','64GB','2TB NVMe','Windows 11 Pro','2024-10-18','2025-10-30 07:35:33'),(61,'PC-301-05',8,'Active','Intel Core i9-12900K','64GB','2TB NVMe','Windows 11 Pro','2024-10-18','2025-10-30 07:35:33'),(62,'PC-301-06',8,'Problem','Intel Core i9-12900K','64GB','2TB NVMe','Windows 11 Pro','2024-09-25','2025-10-30 07:35:33'),(63,'PC-301-07',8,'Active','Intel Core i9-12900K','64GB','2TB NVMe','Windows 11 Pro','2024-10-18','2025-10-30 07:35:33'),(64,'PC-301-08',8,'Active','Intel Core i9-12900K','64GB','2TB NVMe','Windows 11 Pro','2024-10-18','2025-10-30 07:35:33'),(65,'PC-302-01',9,'Active','AMD Ryzen 9 5950X','32GB','1TB SSD','Ubuntu 22.04','2024-10-20','2025-10-30 07:35:33'),(66,'PC-302-02',9,'Problem','AMD Ryzen 9 5950X','32GB','1TB SSD','Ubuntu 22.04','2024-09-30','2025-10-30 07:35:33'),(67,'PC-302-03',9,'Active','AMD Ryzen 9 5950X','32GB','1TB SSD','Ubuntu 22.04','2024-10-20','2025-10-30 07:35:33'),(68,'PC-302-04',9,'Active','AMD Ryzen 9 5950X','32GB','1TB SSD','Ubuntu 22.04','2024-10-20','2025-10-30 07:35:33'),(69,'PC-302-05',9,'Active','AMD Ryzen 9 5950X','32GB','1TB SSD','Ubuntu 22.04','2024-10-20','2025-10-30 07:35:33'),(70,'PC-302-06',9,'Active','AMD Ryzen 9 5950X','32GB','1TB SSD','Ubuntu 22.04','2024-10-20','2025-10-30 07:35:33'),(71,'PC-302-07',9,'Active','AMD Ryzen 9 5950X','32GB','1TB SSD','Ubuntu 22.04','2024-10-20','2025-10-30 07:35:33'),(72,'PC-302-08',9,'Active','AMD Ryzen 9 5950X','32GB','1TB SSD','Ubuntu 22.04','2024-10-20','2025-10-30 07:35:33'),(73,'PC-303-01',10,'Active','Intel Core i7-11700K','16GB','1TB SSD','Windows 10 Pro','2024-10-07','2025-10-30 07:35:33'),(74,'PC-303-02',10,'Active','Intel Core i7-11700K','16GB','1TB SSD','Windows 10 Pro','2024-10-07','2025-10-30 07:35:33'),(75,'PC-303-03',10,'Active','Intel Core i7-11700K','16GB','1TB SSD','Windows 10 Pro','2024-10-07','2025-10-30 07:35:33'),(76,'PC-303-04',10,'Active','Intel Core i7-11700K','16GB','1TB SSD','Windows 10 Pro','2024-10-07','2025-10-30 07:35:33'),(77,'PC-303-05',10,'Active','Intel Core i7-11700K','16GB','1TB SSD','Windows 10 Pro','2024-10-07','2025-10-30 07:35:33'),(78,'PC-303-06',10,'Active','Intel Core i7-11700K','16GB','1TB SSD','Windows 10 Pro','2024-10-07','2025-10-30 07:35:33'),(79,'PC-303-07',10,'Problem','Intel Core i7-11700K','16GB','1TB SSD','Windows 10 Pro','2024-09-18','2025-10-30 07:35:33'),(80,'PC-303-08',10,'Active','Intel Core i7-11700K','16GB','1TB SSD','Windows 10 Pro','2024-10-07','2025-10-30 07:35:33'),(81,'PC-304-01',11,'Active','AMD Ryzen 5 5600','16GB','512GB SSD','Ubuntu 20.04','2024-10-11','2025-10-30 07:35:33'),(82,'PC-304-02',11,'Active','AMD Ryzen 5 5600','16GB','512GB SSD','Ubuntu 20.04','2024-10-11','2025-10-30 07:35:33'),(83,'PC-304-03',11,'Active','AMD Ryzen 5 5600','16GB','512GB SSD','Ubuntu 20.04','2024-10-11','2025-10-30 07:35:33'),(84,'PC-304-04',11,'Active','AMD Ryzen 5 5600','16GB','512GB SSD','Ubuntu 20.04','2024-10-11','2025-10-30 07:35:33'),(85,'PC-304-05',11,'Active','AMD Ryzen 5 5600','16GB','512GB SSD','Ubuntu 20.04','2024-10-11','2025-10-30 07:35:33'),(86,'PC-304-06',11,'Problem','AMD Ryzen 5 5600','16GB','512GB SSD','Ubuntu 20.04','2024-09-22','2025-10-30 07:35:33'),(87,'PC-304-07',11,'Active','AMD Ryzen 5 5600','16GB','512GB SSD','Ubuntu 20.04','2024-10-11','2025-10-30 07:35:33'),(88,'PC-304-08',11,'Active','AMD Ryzen 5 5600','16GB','512GB SSD','Ubuntu 20.04','2024-10-11','2025-10-30 07:35:33'),(89,'PC-305-01',12,'Active','Intel Core i5-10400','8GB','256GB SSD','Windows 10 Pro','2024-10-14','2025-10-30 07:35:33'),(90,'PC-305-02',12,'Active','Intel Core i5-10400','8GB','256GB SSD','Windows 10 Pro','2024-10-14','2025-10-30 07:35:33'),(91,'PC-305-03',12,'Active','Intel Core i5-10400','8GB','256GB SSD','Windows 10 Pro','2024-10-14','2025-10-30 07:35:33'),(92,'PC-305-04',12,'Active','Intel Core i5-10400','8GB','256GB SSD','Windows 10 Pro','2024-10-14','2025-10-30 07:35:33'),(93,'PC-305-05',12,'Active','Intel Core i5-10400','8GB','256GB SSD','Windows 10 Pro','2024-10-14','2025-10-30 07:35:33'),(94,'PC-305-06',12,'Active','Intel Core i5-10400','8GB','256GB SSD','Windows 10 Pro','2024-10-14','2025-10-30 07:35:33'),(95,'PC-305-07',12,'Active','Intel Core i5-10400','8GB','256GB SSD','Windows 10 Pro','2024-10-14','2025-10-30 07:35:33'),(96,'PC-305-08',12,'Problem','Intel Core i5-10400','8GB','256GB SSD','Windows 10 Pro','2024-09-19','2025-10-30 07:35:33'),(97,'PC-401-01',13,'Active','Intel Core i7-12700K','32GB','1TB NVMe','Windows 11 Pro','2024-10-22','2025-10-30 07:35:33'),(98,'PC-401-02',13,'Active','Intel Core i7-12700K','32GB','1TB NVMe','Windows 11 Pro','2024-10-22','2025-10-30 07:35:33'),(99,'PC-401-03',13,'Active','Intel Core i7-12700K','32GB','1TB NVMe','Windows 11 Pro','2024-10-22','2025-10-30 07:35:33'),(100,'PC-401-04',13,'Active','Intel Core i7-12700K','32GB','1TB NVMe','Windows 11 Pro','2024-10-22','2025-10-30 07:35:33'),(101,'PC-401-05',13,'Active','Intel Core i7-12700K','32GB','1TB NVMe','Windows 11 Pro','2024-10-22','2025-10-30 07:35:33'),(102,'PC-401-06',13,'Active','Intel Core i7-12700K','32GB','1TB NVMe','Windows 11 Pro','2024-10-22','2025-10-30 07:35:33'),(103,'PC-401-07',13,'Active','Intel Core i7-12700K','32GB','1TB NVMe','Windows 11 Pro','2024-10-22','2025-10-30 07:35:33'),(104,'PC-401-08',13,'Active','Intel Core i7-12700K','32GB','1TB NVMe','Windows 11 Pro','2024-10-22','2025-10-30 07:35:33'),(105,'PC-402-01',14,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-24','2025-10-30 07:35:33'),(106,'PC-402-02',14,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-24','2025-10-30 07:35:33'),(107,'PC-402-03',14,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-24','2025-10-30 07:35:33'),(108,'PC-402-04',14,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-24','2025-10-30 07:35:33'),(109,'PC-402-05',14,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-24','2025-10-30 07:35:33'),(110,'PC-402-06',14,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-24','2025-10-30 07:35:33'),(111,'PC-402-07',14,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-24','2025-10-30 07:35:33'),(112,'PC-402-08',14,'Active','AMD Ryzen 7 5800X','16GB','512GB SSD','Ubuntu 22.04','2024-10-24','2025-10-30 07:35:33');
/*!40000 ALTER TABLE `pcs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `problems`
--

DROP TABLE IF EXISTS `problems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `problems` (
  `id` int NOT NULL AUTO_INCREMENT,
  `pc_id` int NOT NULL,
  `description` text NOT NULL,
  `severity` enum('Low','Medium','High','Critical') DEFAULT 'Medium',
  `status` enum('Open','In Progress','Resolved') DEFAULT 'Open',
  `reported_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `resolved_date` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pc_id` (`pc_id`),
  CONSTRAINT `problems_ibfk_1` FOREIGN KEY (`pc_id`) REFERENCES `pcs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `problems`
--

LOCK TABLES `problems` WRITE;
/*!40000 ALTER TABLE `problems` DISABLE KEYS */;
INSERT INTO `problems` VALUES (1,3,'Monitor not displaying properly','High','Open','2024-10-20 03:30:00',NULL),(2,19,'Keyboard keys sticking','Low','Open','2024-10-21 05:15:00',NULL),(3,27,'Hard drive making noise','High','Open','2024-10-19 08:20:00',NULL),(4,40,'RAM not detected','Critical','Open','2024-10-22 02:45:00',NULL),(5,67,'System overheating','High','Open','2024-10-21 10:30:00',NULL),(6,70,'USB ports not working','Medium','Resolved','2024-10-23 04:00:00','2025-10-30 10:51:01'),(7,86,'Graphics card driver issues','Medium','Open','2024-10-20 07:45:00',NULL),(8,94,'Network adapter not connecting','Medium','Resolved','2024-10-24 03:15:00','2025-10-30 10:50:56'),(9,104,'BIOS settings reset randomly','High','Open','2024-10-22 06:30:00',NULL);
/*!40000 ALTER TABLE `problems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','technician','teacher') DEFAULT 'admin',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin','admin@lab.com','$2b$10$m/HccpBp0XRNkWHlCW880.wgVzdVFJrkHkjqxOa0qTyLfwstD0stS','admin','2025-10-30 07:35:32'),(4,'munna','munna@gmail.com','$2b$10$FcZLn3.NoKGUyIRQfTOFo.WVBWYvPlUcHWUw4cpKKkykgZpKycE0q','admin','2025-10-30 11:28:34');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-30 17:30:36
