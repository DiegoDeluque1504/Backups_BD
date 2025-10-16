-- MySQL dump 10.13  Distrib 8.0.43, for Linux (x86_64)
--
-- Host: localhost    Database: dbeaver_restaurantdb
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `dbeaver_restaurantdb`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `dbeaver_restaurantdb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `dbeaver_restaurantdb`;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `state` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Hamburguesas','Activo'),(2,'Pizzas','Activo'),(3,'Bebidas','Activo'),(4,'Postres','Activo'),(5,'Ensaladas','Activo');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deliveries`
--

DROP TABLE IF EXISTS `deliveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deliveries` (
  `id` int NOT NULL AUTO_INCREMENT,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  `delivery_person_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `delivery_person_id` (`delivery_person_id`),
  CONSTRAINT `deliveries_ibfk_1` FOREIGN KEY (`delivery_person_id`) REFERENCES `delivery_persons` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=103 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deliveries`
--

LOCK TABLES `deliveries` WRITE;
/*!40000 ALTER TABLE `deliveries` DISABLE KEYS */;
INSERT INTO `deliveries` VALUES (1,'Calle 123 #45-67','3001112233','Juan Prez',5.00,1),(2,'Carrera 10 #20-30','3002223344','Ana Gmez',6.50,2),(3,'Av. Siempre Viva 742','3003334455','Pedro Lpez',7.00,3),(4,'Calle 50 #12-34','3004445566','Marta Rodrguez',5.50,4),(5,'Calle 80 #25-16','3005556677','Andrs Daz',6.00,5),(6,'Carrera 15 #40-22','3006667788','Laura Mndez',7.50,1),(7,'Calle 60 #30-50','3007778899','Sofa Torres',5.00,2),(8,'Carrera 7 #15-12','3008889900','Diego Ruiz',6.00,3),(9,'Calle 20 #5-40','3011112233','Camila Herrera',5.50,4),(10,'Carrera 25 #18-10','3012223344','Felipe Martnez',7.00,5),(11,'Calle 100 #12-30','3013334455','Valentina Prez',5.50,1),(12,'Av. Central #50-15','3014445566','Carlos Ramrez',6.00,2),(13,'Calle 45 #30-22','3015556677','Juliana Castro',7.00,3),(14,'Carrera 60 #18-10','3016667788','Manuel Ortega',6.50,4),(15,'Calle 70 #40-12','3017778899','Paula Morales',5.00,5),(16,'Carrera 90 #12-34','3018889900','David Moreno',6.50,1),(17,'Calle 110 #22-45','3021112233','Alejandra Vargas',7.00,2),(18,'Carrera 35 #15-25','3022223344','Ricardo Snchez',5.50,3),(19,'Calle 140 #45-67','3023334455','Catalina Lpez',6.00,4),(20,'Carrera 100 #10-12','3024445566','Esteban Rojas',5.50,5),(21,'Calle 200 #45-67','3025556677','María González',5.50,1),(22,'Carrera 25 #30-15','3026667788','Roberto Sánchez',6.00,2),(23,'Av. Norte #12-34','3027778899','Carolina Pérez',7.50,3),(24,'Calle 85 #22-10','3028889900','Javier Rodríguez',5.00,4),(25,'Carrera 40 #18-25','3029990011','Patricia López',6.50,5),(26,'Calle 120 #33-44','3031112233','Fernando Martínez',7.00,1),(27,'Carrera 55 #27-19','3032223344','Gabriela Torres',5.50,2),(28,'Av. Sur #88-12','3033334455','Ricardo Díaz',6.00,3),(29,'Calle 95 #14-28','3034445566','Adriana Castro',7.50,4),(30,'Carrera 70 #23-45','3035556677','Oscar Herrera',5.00,5),(31,'Calle 150 #38-50','3036667788','Lucía Mendoza',6.50,1),(32,'Carrera 85 #32-11','3037778899','Sergio Rojas',7.00,2),(33,'Av. Este #45-67','3038889900','Daniela Vargas',5.50,3),(34,'Calle 180 #19-33','3041112233','Andrés Morales',6.00,4),(35,'Carrera 95 #44-22','3042223344','Camila Ortega',7.50,5),(36,'Calle 130 #26-48','3043334455','Héctor Ramírez',5.00,1),(37,'Carrera 110 #37-14','3044445566','Valeria Paredes',6.50,2),(38,'Av. Oeste #72-29','3045556677','Raúl Quintana',7.00,3),(39,'Calle 160 #41-55','3046667788','Isabel Salazar',5.50,4),(40,'Carrera 120 #16-38','3047778899','Mauricio Vega',6.00,5),(41,'Calle 170 #29-42','3048889900','Natalia Ríos',7.50,1),(42,'Carrera 130 #21-47','3051112233','Pablo Campos',5.00,2),(43,'Av. Central Norte #55-18','3052223344','Elena Núñez',6.50,3),(44,'Calle 190 #34-26','3053334455','Gustavo Peña',7.00,4),(45,'Carrera 140 #39-51','3054445566','Rosa Flores',5.50,5),(46,'Calle 210 #47-63','3055556677','Luis García',6.00,1),(47,'Carrera 150 #28-42','3056667788','Carmen Reyes',7.50,2),(48,'Av. Principal #66-24','3057778899','Jorge Silva',5.00,3),(49,'Calle 220 #31-59','3058889900','Teresa Medina',6.50,4),(50,'Carrera 160 #45-17','3061112233','Alberto Cruz',7.00,5),(51,'Calle 230 #52-38','3062223344','Monica Guerrero',5.50,1),(52,'Carrera 170 #33-26','3063334455','Federico Ponce',6.00,2),(53,'Av. Secundaria #78-41','3064445566','Alicia Rivas',7.50,3),(54,'Calle 240 #44-22','3065556677','Rodrigo Sosa',5.00,4),(55,'Carrera 180 #27-49','3066667788','Beatriz Acosta',6.50,5),(56,'Calle 250 #39-15','3067778899','Santiago Mora',7.00,1),(57,'Carrera 190 #46-31','3068889900','Verónica León',5.50,2),(58,'Av. Terciaria #82-57','3071112233','Hugo Rangel',6.00,3),(59,'Calle 260 #28-44','3072223344','Lorena Fuentes',7.50,4),(60,'Carrera 200 #35-19','3073334455','Renato Paz',5.00,5),(61,'Calle 270 #41-33','3074445566','Silvia Cortés',6.50,1),(62,'Carrera 210 #22-48','3075556677','Felipe Montes',7.00,2),(63,'Av. Cuarta #91-26','3076667788','Claudia Valencia',5.50,3),(64,'Calle 280 #36-52','3077778899','Mario Andrade',6.00,4),(65,'Carrera 220 #43-27','3078889900','Diana Pacheco',7.50,5),(66,'Calle 290 #49-14','3081112233','Samuel Cordero',5.00,1),(67,'Carrera 230 #38-21','3082223344','Ruth Escobar',6.50,2),(68,'Av. Quinta #95-39','3083334455','Victor Tamayo',7.00,3),(69,'Calle 300 #25-47','3084445566','Olga Bustos',5.50,4),(70,'Carrera 240 #31-35','3085556677','Eduardo Zúñiga',6.00,5),(71,'Calle 310 #42-29','3086667788','Gladys Carrillo',7.50,1),(72,'Carrera 250 #47-13','3087778899','Alfonso Vásquez',5.00,2),(73,'Av. Sexta #88-46','3088889900','Rosa María Ayala',6.50,3),(74,'Calle 320 #33-18','3091112233','Gerardo Cárdenas',7.00,4),(75,'Carrera 260 #24-42','3092223344','Liliana Franco',5.50,5),(76,'Calle 330 #48-25','3093334455','Ricardo Parra',6.00,1),(77,'Carrera 270 #39-31','3094445566','Sara Beltrán',7.50,2),(78,'Av. Séptima #74-53','3095556677','Moisés Gutiérrez',5.00,3),(79,'Calle 340 #26-39','3096667788','Julia Rueda',6.50,4),(80,'Carrera 280 #45-17','3097778899','César Miranda',7.00,5),(81,'Calle 350 #37-24','3098889900','Margarita Navarro',5.50,1),(82,'Carrera 290 #28-46','3101112244','Humberto Solís',6.00,2),(83,'Av. Octava #69-28','3102223355','Estela Prieto',7.50,3),(84,'Calle 360 #44-32','3103334466','Leonardo Cabrera',5.00,4),(85,'Carrera 300 #35-19','3104445577','Rosa Elena Mejía',6.50,5),(86,'Calle 370 #29-41','3105556688','Joaquín Suárez',7.00,1),(87,'Carrera 310 #46-23','3106667799','Tania Castillo',5.50,2),(88,'Av. Novena #83-37','3107778800','Fabián Lara',6.00,3),(89,'Calle 380 #32-28','3108889911','Luz Ángela Osorio',7.50,4),(90,'Carrera 320 #41-15','3109990022','Armando Aguirre',5.00,5),(91,'Calle 390 #47-33','3110001133','Clara Inés Molina',6.50,1),(92,'Carrera 330 #26-49','3111112244','Alfredo Bernal',7.00,2),(93,'Av. Décima #77-44','3112223355','Marina Duarte',5.50,3),(94,'Calle 400 #38-22','3113334466','Rigoberto Caicedo',6.00,4),(95,'Carrera 340 #43-36','3114445577','Yolanda Peralta',7.50,5),(96,'Calle 410 #25-47','3115556688','Wilson Cifuentes',5.00,1),(97,'Carrera 350 #34-21','3116667799','Nancy Cardona',6.50,2),(98,'Av. Once #92-35','3117778800','Óscar Fernando Roa',7.00,3),(99,'Calle 420 #46-29','3118889911','Mercedes Correa',5.50,4),(100,'Carrera 360 #27-43','3119990022','Hernán Jiménez',6.00,5),(101,'Calle 260 #98-56','3207743217','Diego De Luque',10.00,2);
/*!40000 ALTER TABLE `deliveries` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `ai_deliveries_audit` AFTER INSERT ON `deliveries` FOR EACH ROW BEGIN
  SET @from_deliveries_trigger = 1;
  INSERT INTO deliveries_audit (delivery_id, action_type, after_data)
  VALUES (
    NEW.id,
    'INSERT',
    JSON_OBJECT(
      'id', NEW.id,
      'address', NEW.address,
      'phone', NEW.phone,
      'customer_name', NEW.customer_name,
      'cost', NEW.cost,
      'delivery_person_id', NEW.delivery_person_id
    )
  );
  SET @from_deliveries_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `au_deliveries_audit` AFTER UPDATE ON `deliveries` FOR EACH ROW BEGIN
  SET @from_deliveries_trigger = 1;
  INSERT INTO deliveries_audit (delivery_id, action_type, before_data, after_data)
  VALUES (
    NEW.id,
    'UPDATE',
    JSON_OBJECT('id', OLD.id, 'address', OLD.address, 'phone', OLD.phone, 'customer_name', OLD.customer_name, 'cost', OLD.cost, 'delivery_person_id', OLD.delivery_person_id),
    JSON_OBJECT('id', NEW.id, 'address', NEW.address, 'phone', NEW.phone, 'customer_name', NEW.customer_name, 'cost', NEW.cost, 'delivery_person_id', NEW.delivery_person_id)
  );
  SET @from_deliveries_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `ad_deliveries_audit` AFTER DELETE ON `deliveries` FOR EACH ROW BEGIN
  SET @from_deliveries_trigger = 1;
  INSERT INTO deliveries_audit (delivery_id, action_type, before_data)
  VALUES (
    OLD.id,
    'DELETE',
    JSON_OBJECT('id', OLD.id, 'address', OLD.address, 'phone', OLD.phone, 'customer_name', OLD.customer_name, 'cost', OLD.cost, 'delivery_person_id', OLD.delivery_person_id)
  );
  SET @from_deliveries_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `deliveries_audit`
--

DROP TABLE IF EXISTS `deliveries_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `deliveries_audit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `delivery_id` int NOT NULL,
  `action_type` enum('INSERT','UPDATE','DELETE') NOT NULL,
  `changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `changed_by` varchar(255) NOT NULL DEFAULT 'Admin',
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_delivery_id` (`delivery_id`),
  KEY `idx_changed_at` (`changed_at`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deliveries_audit`
--

LOCK TABLES `deliveries_audit` WRITE;
/*!40000 ALTER TABLE `deliveries_audit` DISABLE KEYS */;
INSERT INTO `deliveries_audit` VALUES (1,101,'INSERT','2025-10-16 02:24:16','Admin',NULL,'{\"id\": 101, \"cost\": 10.00, \"phone\": \"3207743217\", \"address\": \"Calle 260 #98-56\", \"customer_name\": \"Diego De Luque\", \"delivery_person_id\": 2}'),(2,102,'INSERT','2025-10-16 02:27:07','Admin',NULL,'{\"id\": 102, \"cost\": 12.00, \"phone\": \"3105152527\", \"address\": \"Calle 270 #99-57\", \"customer_name\": \"Armando De Luque\", \"delivery_person_id\": 3}'),(3,102,'UPDATE','2025-10-16 02:28:00','Admin','{\"id\": 102, \"cost\": 12.00, \"phone\": \"3105152527\", \"address\": \"Calle 270 #99-57\", \"customer_name\": \"Armando De Luque\", \"delivery_person_id\": 3}','{\"id\": 102, \"cost\": 12.00, \"phone\": \"3105152527\", \"address\": \"Calle 270 #99-57\", \"customer_name\": \"Armando Castillo\", \"delivery_person_id\": 3}'),(4,102,'DELETE','2025-10-16 02:29:46','Admin','{\"id\": 102, \"cost\": 12.00, \"phone\": \"3105152527\", \"address\": \"Calle 270 #99-57\", \"customer_name\": \"Armando Castillo\", \"delivery_person_id\": 3}',NULL);
/*!40000 ALTER TABLE `deliveries_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `bii_deliveries_audit_guard` BEFORE INSERT ON `deliveries_audit` FOR EACH ROW BEGIN
  IF COALESCE(@from_deliveries_trigger, 0) <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INSERT solo desde triggers de deliveries.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `biu_deliveries_audit_block` BEFORE UPDATE ON `deliveries_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'deliveries_audit es inmutable.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `bid_deliveries_audit_block` BEFORE DELETE ON `deliveries_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'deliveries_audit es inmutable.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `delivery_persons`
--

DROP TABLE IF EXISTS `delivery_persons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delivery_persons` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `delivery_persons`
--

LOCK TABLES `delivery_persons` WRITE;
/*!40000 ALTER TABLE `delivery_persons` DISABLE KEYS */;
INSERT INTO `delivery_persons` VALUES (1,'Carlos Torres','3101112233','Activo'),(2,'Marta Ruiz','3102223344','Activo'),(3,'Andrs Daz','3103334455','Inactivo'),(4,'Paula Gmez','3104445566','Activo'),(5,'Felipe Castro','3105556677','Activo');
/*!40000 ALTER TABLE `delivery_persons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dishes`
--

DROP TABLE IF EXISTS `dishes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dishes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `category_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `dishes_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dishes`
--

LOCK TABLES `dishes` WRITE;
/*!40000 ALTER TABLE `dishes` DISABLE KEYS */;
INSERT INTO `dishes` VALUES (1,'Hamburguesa Clsica','Pan artesanal, carne 150g, queso cheddar',20.50,1),(2,'Hamburguesa Doble','Doble carne 150g, queso cheddar y tocineta',28.00,1),(3,'Hamburguesa BBQ','Carne 200g, salsa BBQ y aros de cebolla',25.00,1),(4,'Hamburguesa Vegana','Carne de lentejas, pan integral',22.00,1),(5,'Pizza Margarita','Masa delgada, queso mozzarella, albahaca',30.00,2),(6,'Pizza Pepperoni','Queso mozzarella, pepperoni',32.00,2),(7,'Pizza Cuatro Quesos','Mozzarella, parmesano, azul y gouda',35.00,2),(8,'Pizza Hawaiana','Queso, jamn y pia',33.00,2),(9,'Pizza Vegetariana','Queso, championes, pimientos y maz',31.00,2),(10,'Pizza Pollo Championes','Pollo desmechado, championes',34.00,2),(11,'Coca-Cola 350ml','Bebida gaseosa',5.00,3),(12,'Sprite 350ml','Bebida gaseosa',5.00,3),(13,'Agua sin gas','Agua embotellada 600ml',4.00,3),(14,'Jugo de Naranja','Jugo natural exprimido',8.00,3),(15,'Jugo de Mango','Jugo natural en agua',8.00,3),(16,'Cheesecake','Tarta de queso con fresa',12.00,4),(17,'Brownie con Helado','Brownie caliente con helado de vainilla',15.00,4),(18,'Helado de Chocolate','2 bolas de helado artesanal',10.00,4),(19,'Flan de Caramelo','Flan casero con salsa de caramelo',9.00,4),(20,'Ensalada Csar','Lechuga, pollo, aderezo Csar',18.00,5),(21,'Ensalada Griega','Tomate, pepino, queso feta, aceitunas',19.00,5),(22,'Ensalada de Atn','Atn, lechuga, huevo cocido',20.00,5),(23,'Ensalada Tropical','Frutas, pollo, salsa dulce',21.00,5),(24,'Pizza Suprema','Combinacin de carnes y vegetales',36.00,2),(25,'Hamburguesa Mexicana','Carne, guacamole, nachos',27.00,1),(26,'Pizza de Carne','Res desmechada, queso mozzarella',34.00,2),(27,'Hamburguesa con Championes','Carne, championes, queso suizo',26.00,1),(28,'Pizza BBQ Pollo','Pollo BBQ, queso mozzarella',33.00,2),(29,'Malteada de Fresa','Con helado y leche',12.00,3),(30,'Malteada de Chocolate','Con helado y leche',12.00,3);
/*!40000 ALTER TABLE `dishes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dishes_ingredients`
--

DROP TABLE IF EXISTS `dishes_ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dishes_ingredients` (
  `dish_id` int NOT NULL,
  `ingredient_id` int NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  PRIMARY KEY (`dish_id`,`ingredient_id`),
  KEY `ingredient_id` (`ingredient_id`),
  CONSTRAINT `dishes_ingredients_ibfk_1` FOREIGN KEY (`dish_id`) REFERENCES `dishes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `dishes_ingredients_ibfk_2` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredients` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dishes_ingredients`
--

LOCK TABLES `dishes_ingredients` WRITE;
/*!40000 ALTER TABLE `dishes_ingredients` DISABLE KEYS */;
INSERT INTO `dishes_ingredients` VALUES (1,1,1.00),(1,2,150.00),(1,3,30.00),(2,1,1.00),(2,2,300.00),(2,3,40.00),(2,4,20.00),(3,2,200.00),(3,5,30.00),(3,6,50.00),(4,7,20.00),(4,8,30.00),(5,9,40.00),(5,13,80.00),(6,9,40.00),(6,13,80.00),(7,13,60.00),(7,14,20.00),(7,15,20.00),(8,12,50.00),(8,13,80.00);
/*!40000 ALTER TABLE `dishes_ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingredients`
--

DROP TABLE IF EXISTS `ingredients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `unit_measure` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredients`
--

LOCK TABLES `ingredients` WRITE;
/*!40000 ALTER TABLE `ingredients` DISABLE KEYS */;
INSERT INTO `ingredients` VALUES (1,'Pan','Pan artesanal para hamburguesas','unidad'),(2,'Carne de res','Carne molida 150g','gramos'),(3,'Queso cheddar','Queso amarillo en lonchas','gramos'),(4,'Tocineta','Tiras de tocineta ahumada','gramos'),(5,'Salsa BBQ','Salsa barbacoa casera','ml'),(6,'Cebolla','Cebolla en rodajas o aros','gramos'),(7,'Lechuga','Lechuga fresca','hojas'),(8,'Tomate','Rodajas de tomate','unidad'),(9,'Pepperoni','Rodajas de pepperoni','gramos'),(10,'Pollo','Pollo desmechado','gramos'),(11,'Championes','Championes frescos','gramos'),(12,'Pia','Trozo de pia en cubos','gramos'),(13,'Queso mozzarella','Queso blanco para pizzas','gramos'),(14,'Queso parmesano','Queso rallado','gramos'),(15,'Queso azul','Queso fuerte para pizzas','gramos');
/*!40000 ALTER TABLE `ingredients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_details`
--

DROP TABLE IF EXISTS `order_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `dish_id` int NOT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `dish_id` (`dish_id`),
  CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`dish_id`) REFERENCES `dishes` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=201 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_details`
--

LOCK TABLES `order_details` WRITE;
/*!40000 ALTER TABLE `order_details` DISABLE KEYS */;
INSERT INTO `order_details` VALUES (1,1,1,2),(2,1,11,1),(3,2,2,1),(4,2,12,2),(5,3,5,1),(6,3,13,2),(7,4,6,2),(8,4,14,1),(9,5,7,1),(10,5,15,2),(11,6,8,2),(12,6,16,1),(13,7,9,1),(14,7,17,2),(15,8,10,2),(16,8,18,1),(17,9,19,1),(18,9,20,2),(19,10,21,2),(20,10,22,1),(21,11,23,1),(22,11,24,2),(23,12,25,2),(24,12,26,1),(25,13,27,1),(26,13,28,2),(27,14,29,2),(28,14,30,1),(29,15,1,1),(30,15,2,1),(31,16,3,2),(32,16,4,1),(33,17,5,1),(34,17,6,2),(35,18,7,2),(36,18,8,1),(37,19,9,1),(38,19,10,2),(39,20,11,2),(40,20,12,1),(41,21,3,1),(42,21,11,2),(43,21,16,1),(44,22,4,2),(45,22,12,1),(46,22,17,1),(47,23,5,1),(48,23,13,1),(49,23,18,2),(50,24,6,2),(51,24,14,1),(52,24,19,1),(53,25,7,1),(54,25,15,2),(55,25,20,1),(56,26,8,1),(57,26,11,1),(58,26,21,2),(59,27,9,2),(60,27,12,1),(61,27,22,1),(62,28,10,1),(63,28,13,2),(64,28,23,1),(65,29,1,2),(66,29,14,1),(67,29,24,1),(68,30,2,1),(69,30,15,1),(70,30,25,2),(71,31,3,2),(72,31,11,1),(73,31,26,1),(74,32,4,1),(75,32,12,2),(76,32,27,1),(77,33,5,1),(78,33,13,1),(79,33,28,2),(80,34,6,2),(81,34,14,1),(82,34,29,1),(83,35,7,1),(84,35,15,2),(85,35,30,1),(86,36,8,1),(87,36,11,1),(88,36,1,2),(89,37,9,2),(90,37,12,1),(91,37,2,1),(92,38,10,1),(93,38,13,2),(94,38,3,1),(95,39,1,1),(96,39,14,1),(97,39,4,2),(98,40,2,2),(99,40,15,1),(100,40,5,1),(101,41,3,1),(102,41,11,2),(103,41,6,1),(104,42,4,2),(105,42,12,1),(106,42,7,1),(107,43,5,1),(108,43,13,1),(109,43,8,2),(110,44,6,2),(111,44,14,1),(112,44,9,1),(113,45,7,1),(114,45,15,2),(115,45,10,1),(116,46,8,1),(117,46,11,1),(118,46,16,2),(119,47,9,2),(120,47,12,1),(121,47,17,1),(122,48,10,1),(123,48,13,2),(124,48,18,1),(125,49,1,1),(126,49,14,1),(127,49,19,2),(128,50,2,2),(129,50,15,1),(130,50,20,1),(131,51,3,1),(132,51,11,2),(133,51,21,1),(134,52,4,2),(135,52,12,1),(136,52,22,1),(137,53,5,1),(138,53,13,1),(139,53,23,2),(140,54,6,2),(141,54,14,1),(142,54,24,1),(143,55,7,1),(144,55,15,2),(145,55,25,1),(146,56,8,1),(147,56,11,1),(148,56,26,2),(149,57,9,2),(150,57,12,1),(151,57,27,1),(152,58,10,1),(153,58,13,2),(154,58,28,1),(155,59,1,1),(156,59,14,1),(157,59,29,2),(158,60,2,2),(159,60,15,1),(160,60,30,1),(161,61,3,1),(162,61,11,2),(163,61,1,1),(164,62,4,2),(165,62,12,1),(166,62,2,1),(167,63,5,1),(168,63,13,1),(169,63,3,2),(170,64,6,2),(171,64,14,1),(172,64,4,1),(173,65,7,1),(174,65,15,2),(175,65,5,1),(176,66,8,1),(177,66,11,1),(178,66,6,2),(179,67,9,2),(180,67,12,1),(181,67,7,1),(182,68,10,1),(183,68,13,2),(184,68,8,1),(185,69,1,1),(186,69,14,1),(187,69,9,2),(188,70,2,2),(189,70,15,1),(190,70,10,1),(191,71,3,1),(192,71,11,2),(193,71,16,1),(194,72,4,2),(195,72,12,1),(196,72,17,1),(197,73,5,1),(198,73,13,1),(199,73,18,2),(200,74,6,2);
/*!40000 ALTER TABLE `order_details` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `ai_order_details_audit` AFTER INSERT ON `order_details` FOR EACH ROW BEGIN
  SET @from_order_details_trigger = 1;
  INSERT INTO order_details_audit (detail_id, action_type, after_data)
  VALUES (
    NEW.id,
    'INSERT',
    JSON_OBJECT(
      'id', NEW.id,
      'order_id', NEW.order_id,
      'dish_id', NEW.dish_id,
      'quantity', NEW.quantity
    )
  );
  SET @from_order_details_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `au_order_details_audit` AFTER UPDATE ON `order_details` FOR EACH ROW BEGIN
  SET @from_order_details_trigger = 1;
  INSERT INTO order_details_audit (detail_id, action_type, before_data, after_data)
  VALUES (
    NEW.id,
    'UPDATE',
    JSON_OBJECT('id', OLD.id, 'order_id', OLD.order_id, 'dish_id', OLD.dish_id, 'quantity', OLD.quantity),
    JSON_OBJECT('id', NEW.id, 'order_id', NEW.order_id, 'dish_id', NEW.dish_id, 'quantity', NEW.quantity)
  );
  SET @from_order_details_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `ad_order_details_audit` AFTER DELETE ON `order_details` FOR EACH ROW BEGIN
  SET @from_order_details_trigger = 1;
  INSERT INTO order_details_audit (detail_id, action_type, before_data)
  VALUES (
    OLD.id,
    'DELETE',
    JSON_OBJECT('id', OLD.id, 'order_id', OLD.order_id, 'dish_id', OLD.dish_id, 'quantity', OLD.quantity)
  );
  SET @from_order_details_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `order_details_audit`
--

DROP TABLE IF EXISTS `order_details_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_details_audit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `detail_id` int NOT NULL,
  `action_type` enum('INSERT','UPDATE','DELETE') NOT NULL,
  `changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `changed_by` varchar(255) NOT NULL DEFAULT 'Admin',
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_detail_id` (`detail_id`),
  KEY `idx_changed_at` (`changed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_details_audit`
--

LOCK TABLES `order_details_audit` WRITE;
/*!40000 ALTER TABLE `order_details_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `order_details_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `bii_order_details_audit_guard` BEFORE INSERT ON `order_details_audit` FOR EACH ROW BEGIN
  IF COALESCE(@from_order_details_trigger, 0) <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INSERT solo desde triggers de order_details.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `biu_order_details_audit_block` BEFORE UPDATE ON `order_details_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'order_details_audit es inmutable.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `bid_order_details_audit_block` BEFORE DELETE ON `order_details_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'order_details_audit es inmutable.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_date` datetime NOT NULL,
  `status` varchar(50) DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `table_id` int DEFAULT NULL,
  `delivery_id` int DEFAULT NULL,
  `order_type` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `table_id` (`table_id`),
  KEY `delivery_id` (`delivery_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`table_id`) REFERENCES `tables` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`delivery_id`) REFERENCES `deliveries` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'2025-01-10 12:30:00','Completado',45.50,1,NULL,'Local'),(2,'2025-01-10 13:00:00','Completado',60.00,2,NULL,'Local'),(3,'2025-01-11 19:45:00','Pendiente',33.00,NULL,1,'Delivery'),(4,'2025-01-12 20:15:00','Completado',28.00,3,NULL,'Local'),(5,'2025-01-12 21:00:00','Cancelado',50.00,NULL,2,'Delivery'),(6,'2025-01-13 12:10:00','Completado',72.00,4,NULL,'Local'),(7,'2025-01-13 14:20:00','Pendiente',18.00,NULL,3,'Delivery'),(8,'2025-01-14 18:30:00','Completado',100.00,5,NULL,'Local'),(9,'2025-01-15 20:10:00','Completado',85.00,NULL,4,'Delivery'),(10,'2025-01-16 12:40:00','Pendiente',40.00,6,NULL,'Local'),(11,'2025-01-16 13:15:00','Completado',90.00,NULL,5,'Delivery'),(12,'2025-01-17 19:00:00','Completado',55.00,7,NULL,'Local'),(13,'2025-01-18 20:20:00','Pendiente',63.00,NULL,6,'Delivery'),(14,'2025-01-19 21:10:00','Completado',70.00,8,NULL,'Local'),(15,'2025-01-20 12:00:00','Pendiente',44.00,NULL,7,'Delivery'),(16,'2025-01-20 13:30:00','Completado',120.00,9,NULL,'Local'),(17,'2025-01-21 18:10:00','Completado',85.00,NULL,8,'Delivery'),(18,'2025-01-22 19:30:00','Pendiente',95.00,10,NULL,'Local'),(19,'2025-01-23 20:50:00','Completado',110.00,NULL,9,'Delivery'),(20,'2025-01-24 21:00:00','Completado',150.00,1,NULL,'Local'),(21,'2025-01-25 12:15:00','Completado',65.00,2,NULL,'Local'),(22,'2025-01-25 13:30:00','Pendiente',42.50,NULL,21,'Delivery'),(23,'2025-01-26 14:45:00','Completado',88.00,3,NULL,'Local'),(24,'2025-01-26 15:20:00','Completado',55.50,NULL,22,'Delivery'),(25,'2025-01-27 16:10:00','Pendiente',72.00,4,NULL,'Local'),(26,'2025-01-27 17:35:00','Completado',38.00,NULL,23,'Delivery'),(27,'2025-01-28 18:40:00','Completado',95.50,5,NULL,'Local'),(28,'2025-01-28 19:15:00','Pendiente',61.00,NULL,24,'Delivery'),(29,'2025-01-29 20:30:00','Completado',47.50,6,NULL,'Local'),(30,'2025-01-29 21:05:00','Completado',82.00,NULL,25,'Delivery'),(31,'2025-01-30 12:50:00','Pendiente',68.50,7,NULL,'Local'),(32,'2025-01-30 13:25:00','Completado',53.00,NULL,26,'Delivery'),(33,'2025-01-31 14:40:00','Completado',76.50,8,NULL,'Local'),(34,'2025-01-31 15:55:00','Pendiente',44.00,NULL,27,'Delivery'),(35,'2025-02-01 16:20:00','Completado',89.00,9,NULL,'Local'),(36,'2025-02-01 17:45:00','Completado',57.50,NULL,28,'Delivery'),(37,'2025-02-02 18:10:00','Pendiente',63.00,10,NULL,'Local'),(38,'2025-02-02 19:35:00','Completado',48.50,NULL,29,'Delivery'),(39,'2025-02-03 20:50:00','Completado',71.00,1,NULL,'Local'),(40,'2025-02-03 21:25:00','Pendiente',86.50,NULL,30,'Delivery'),(41,'2025-02-04 12:30:00','Completado',54.00,2,NULL,'Local'),(42,'2025-02-04 13:45:00','Completado',79.50,NULL,31,'Delivery'),(43,'2025-02-05 14:20:00','Pendiente',45.50,3,NULL,'Local'),(44,'2025-02-05 15:40:00','Completado',67.00,NULL,32,'Delivery'),(45,'2025-02-06 16:55:00','Completado',92.50,4,NULL,'Local'),(46,'2025-02-06 17:30:00','Pendiente',58.00,NULL,33,'Delivery'),(47,'2025-02-07 18:45:00','Completado',74.50,5,NULL,'Local'),(48,'2025-02-07 19:20:00','Completado',49.00,NULL,34,'Delivery'),(49,'2025-02-08 20:35:00','Pendiente',83.50,6,NULL,'Local'),(50,'2025-02-08 21:10:00','Completado',59.50,NULL,35,'Delivery'),(51,'2025-02-09 12:25:00','Completado',77.00,7,NULL,'Local'),(52,'2025-02-09 13:50:00','Pendiente',46.50,NULL,36,'Delivery'),(53,'2025-02-10 14:15:00','Completado',64.00,8,NULL,'Local'),(54,'2025-02-10 15:30:00','Completado',91.50,NULL,37,'Delivery'),(55,'2025-02-11 16:45:00','Pendiente',52.00,9,NULL,'Local'),(56,'2025-02-11 17:20:00','Completado',78.50,NULL,38,'Delivery'),(57,'2025-02-12 18:35:00','Completado',43.50,10,NULL,'Local'),(58,'2025-02-12 19:40:00','Pendiente',69.00,NULL,39,'Delivery'),(59,'2025-02-13 20:55:00','Completado',94.50,1,NULL,'Local'),(60,'2025-02-13 21:30:00','Completado',56.00,NULL,40,'Delivery'),(61,'2025-02-14 12:40:00','Pendiente',73.50,2,NULL,'Local'),(62,'2025-02-14 13:55:00','Completado',50.50,NULL,41,'Delivery'),(63,'2025-02-15 14:20:00','Completado',85.00,3,NULL,'Local'),(64,'2025-02-15 15:45:00','Pendiente',62.50,NULL,42,'Delivery'),(65,'2025-02-16 16:10:00','Completado',47.00,4,NULL,'Local'),(66,'2025-02-16 17:35:00','Completado',80.50,NULL,43,'Delivery'),(67,'2025-02-17 18:50:00','Pendiente',65.50,5,NULL,'Local'),(68,'2025-02-17 19:25:00','Completado',42.00,NULL,44,'Delivery'),(69,'2025-02-18 20:40:00','Completado',87.50,6,NULL,'Local'),(70,'2025-02-18 21:15:00','Pendiente',53.50,NULL,45,'Delivery'),(71,'2025-02-19 12:50:00','Completado',70.00,7,NULL,'Local'),(72,'2025-02-19 13:35:00','Completado',48.50,NULL,46,'Delivery'),(73,'2025-02-20 14:40:00','Pendiente',75.50,8,NULL,'Local'),(74,'2025-02-20 15:55:00','Completado',90.00,NULL,47,'Delivery'),(75,'2025-02-21 16:20:00','Completado',55.50,9,NULL,'Local'),(76,'2025-02-21 17:45:00','Pendiente',81.50,NULL,48,'Delivery'),(77,'2025-02-22 18:10:00','Completado',44.00,10,NULL,'Local'),(78,'2025-02-22 19:35:00','Completado',66.50,NULL,49,'Delivery'),(79,'2025-02-23 20:50:00','Pendiente',93.00,1,NULL,'Local'),(80,'2025-02-23 21:25:00','Completado',57.00,NULL,50,'Delivery'),(81,'2025-02-24 12:30:00','Completado',74.50,2,NULL,'Local'),(82,'2025-02-24 13:45:00','Pendiente',51.50,NULL,51,'Delivery'),(83,'2025-02-25 14:20:00','Completado',68.00,3,NULL,'Local'),(84,'2025-02-25 15:40:00','Completado',45.50,NULL,52,'Delivery'),(85,'2025-02-26 16:55:00','Pendiente',82.50,4,NULL,'Local'),(86,'2025-02-26 17:30:00','Completado',59.00,NULL,53,'Delivery'),(87,'2025-02-27 18:45:00','Completado',76.50,5,NULL,'Local'),(88,'2025-02-27 19:20:00','Pendiente',43.00,NULL,54,'Delivery'),(89,'2025-02-28 20:35:00','Completado',89.50,6,NULL,'Local'),(90,'2025-02-28 21:10:00','Completado',54.50,NULL,55,'Delivery'),(91,'2025-03-01 12:25:00','Pendiente',71.00,7,NULL,'Local'),(92,'2025-03-01 13:50:00','Completado',49.50,NULL,56,'Delivery'),(93,'2025-03-02 14:15:00','Completado',84.00,8,NULL,'Local'),(94,'2025-03-02 15:30:00','Pendiente',60.50,NULL,57,'Delivery'),(95,'2025-03-03 16:45:00','Completado',46.00,9,NULL,'Local'),(96,'2025-03-03 17:20:00','Completado',79.50,NULL,58,'Delivery'),(97,'2025-03-04 18:35:00','Pendiente',64.50,10,NULL,'Local'),(98,'2025-03-04 19:40:00','Completado',41.00,NULL,59,'Delivery'),(99,'2025-03-05 20:55:00','Completado',86.50,1,NULL,'Local'),(100,'2025-03-05 21:30:00','Pendiente',52.50,NULL,60,'Delivery');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `ai_orders_audit` AFTER INSERT ON `orders` FOR EACH ROW BEGIN
  SET @from_orders_trigger = 1;
  INSERT INTO orders_audit (order_id, action_type, after_data)
  VALUES (
    NEW.id,
    'INSERT',
    JSON_OBJECT(
      'id', NEW.id,
      'order_date', NEW.order_date,
      'status', NEW.status,
      'total', NEW.total,
      'table_id', NEW.table_id,
      'delivery_id', NEW.delivery_id,
      'order_type', NEW.order_type
    )
  );
  SET @from_orders_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `au_orders_audit` AFTER UPDATE ON `orders` FOR EACH ROW BEGIN
  SET @from_orders_trigger = 1;
  INSERT INTO orders_audit (order_id, action_type, before_data, after_data)
  VALUES (
    NEW.id,
    'UPDATE',
    JSON_OBJECT(
      'id', OLD.id,
      'order_date', OLD.order_date,
      'status', OLD.status,
      'total', OLD.total,
      'table_id', OLD.table_id,
      'delivery_id', OLD.delivery_id,
      'order_type', OLD.order_type
    ),
    JSON_OBJECT(
      'id', NEW.id,
      'order_date', NEW.order_date,
      'status', NEW.status,
      'total', NEW.total,
      'table_id', NEW.table_id,
      'delivery_id', NEW.delivery_id,
      'order_type', NEW.order_type
    )
  );
  SET @from_orders_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `ad_orders_audit` AFTER DELETE ON `orders` FOR EACH ROW BEGIN
  SET @from_orders_trigger = 1;
  INSERT INTO orders_audit (order_id, action_type, before_data)
  VALUES (
    OLD.id,
    'DELETE',
    JSON_OBJECT(
      'id', OLD.id,
      'order_date', OLD.order_date,
      'status', OLD.status,
      'total', OLD.total,
      'table_id', OLD.table_id,
      'delivery_id', OLD.delivery_id,
      'order_type', OLD.order_type
    )
  );
  SET @from_orders_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `orders_audit`
--

DROP TABLE IF EXISTS `orders_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_audit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `action_type` enum('INSERT','UPDATE','DELETE') NOT NULL,
  `changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `changed_by` varchar(255) NOT NULL DEFAULT 'Admin',
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_order_id` (`order_id`),
  KEY `idx_changed_at` (`changed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_audit`
--

LOCK TABLES `orders_audit` WRITE;
/*!40000 ALTER TABLE `orders_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `bii_orders_audit_guard` BEFORE INSERT ON `orders_audit` FOR EACH ROW BEGIN
  IF COALESCE(@from_orders_trigger, 0) <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INSERT en orders_audit solo desde triggers de orders.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `biu_orders_audit_block` BEFORE UPDATE ON `orders_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'orders_audit es inmutable: UPDATE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `bid_orders_audit_block` BEFORE DELETE ON `orders_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'orders_audit es inmutable: DELETE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `orders_promotions`
--

DROP TABLE IF EXISTS `orders_promotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_promotions` (
  `order_id` int NOT NULL,
  `promotion_id` int NOT NULL,
  `discount_applied` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`order_id`,`promotion_id`),
  KEY `promotion_id` (`promotion_id`),
  CONSTRAINT `orders_promotions_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `orders_promotions_ibfk_2` FOREIGN KEY (`promotion_id`) REFERENCES `promotions` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_promotions`
--

LOCK TABLES `orders_promotions` WRITE;
/*!40000 ALTER TABLE `orders_promotions` DISABLE KEYS */;
INSERT INTO `orders_promotions` VALUES (1,1,20.00),(2,2,30.00),(3,3,10.00),(4,4,15.00),(5,5,12.00),(6,6,25.00),(7,7,5.00),(8,8,100.00),(9,9,18.00),(10,10,24.00),(11,1,15.00),(12,2,20.00),(13,3,8.00),(14,4,12.00),(15,5,10.00),(16,6,18.00),(17,7,6.00),(18,8,22.00),(19,9,14.00),(20,10,16.00),(21,1,18.50),(22,2,25.00),(23,3,12.50),(24,4,16.00),(25,5,14.50),(26,6,20.00),(27,7,8.50),(28,8,28.00),(29,9,17.00),(30,10,19.50),(31,1,20.00),(32,2,27.50),(33,3,15.00),(34,4,18.50),(35,5,16.00),(36,6,22.50),(37,7,10.00),(38,8,32.00),(39,9,19.50),(40,10,21.00),(41,1,16.50),(42,2,23.00),(43,3,11.50),(44,4,14.00),(45,5,12.50),(46,6,17.00),(47,7,7.50),(48,8,26.00),(49,9,15.50),(50,10,17.00),(51,1,19.00),(52,2,26.50),(53,3,14.00),(54,4,17.50),(55,5,15.00),(56,6,21.50),(57,7,9.00),(58,8,30.00),(59,9,18.50),(60,10,20.00),(61,1,21.50),(62,2,29.00),(63,3,16.50),(64,4,20.00),(65,5,17.50),(66,6,24.00),(67,7,11.50),(68,8,34.00),(69,9,21.00),(70,10,23.50),(71,1,17.00),(72,2,24.50),(73,3,13.00),(74,4,16.50),(75,5,14.00),(76,6,19.50),(77,7,8.00),(78,8,28.50),(79,9,16.00),(80,10,18.50),(81,1,20.50),(82,2,28.00),(83,3,15.50),(84,4,19.00),(85,5,16.50),(86,6,23.00),(87,7,10.50),(88,8,31.50),(89,9,19.00),(90,10,21.50),(91,1,22.00),(92,2,30.50),(93,3,17.00),(94,4,20.50),(95,5,18.00),(96,6,25.50),(97,7,12.00),(98,8,35.00),(99,9,22.50),(100,10,24.00);
/*!40000 ALTER TABLE `orders_promotions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `method` varchar(50) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `order_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=102 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,'Efectivo',45.50,'2025-01-10','Pagado',1),(2,'Tarjeta',60.00,'2025-01-10','Pagado',2),(3,'Efectivo',33.00,'2025-01-11','Pendiente',3),(4,'Efectivo',28.00,'2025-01-12','Pagado',4),(5,'Tarjeta',50.00,'2025-01-12','Cancelado',5),(6,'Efectivo',72.00,'2025-01-13','Pagado',6),(7,'Tarjeta',18.00,'2025-01-13','Pendiente',7),(8,'Efectivo',100.00,'2025-01-14','Pagado',8),(9,'Efectivo',85.00,'2025-01-15','Pagado',9),(10,'Tarjeta',40.00,'2025-01-16','Pendiente',10),(11,'Efectivo',90.00,'2025-01-16','Pagado',11),(12,'Efectivo',55.00,'2025-01-17','Pagado',12),(13,'Tarjeta',63.00,'2025-01-18','Pendiente',13),(14,'Efectivo',70.00,'2025-01-19','Pagado',14),(15,'Efectivo',44.00,'2025-01-20','Pendiente',15),(16,'Tarjeta',120.00,'2025-01-20','Pagado',16),(17,'Efectivo',85.00,'2025-01-21','Pagado',17),(18,'Tarjeta',95.00,'2025-01-22','Pendiente',18),(19,'Efectivo',110.00,'2025-01-23','Pagado',19),(20,'Tarjeta',150.00,'2025-01-24','Pagado',20),(21,'Tarjeta',65.00,'2025-01-25','Pagado',21),(22,'Efectivo',42.50,'2025-01-25','Pendiente',22),(23,'Efectivo',88.00,'2025-01-26','Pagado',23),(24,'Tarjeta',55.50,'2025-01-26','Pagado',24),(25,'Efectivo',72.00,'2025-01-27','Pendiente',25),(26,'Tarjeta',38.00,'2025-01-27','Pagado',26),(27,'Efectivo',95.50,'2025-01-28','Pagado',27),(28,'Tarjeta',61.00,'2025-01-28','Pendiente',28),(29,'Efectivo',47.50,'2025-01-29','Pagado',29),(30,'Tarjeta',82.00,'2025-01-29','Pagado',30),(31,'Efectivo',68.50,'2025-01-30','Pendiente',31),(32,'Tarjeta',53.00,'2025-01-30','Pagado',32),(33,'Efectivo',76.50,'2025-01-31','Pagado',33),(34,'Tarjeta',44.00,'2025-01-31','Pendiente',34),(35,'Efectivo',89.00,'2025-02-01','Pagado',35),(36,'Tarjeta',57.50,'2025-02-01','Pagado',36),(37,'Efectivo',63.00,'2025-02-02','Pendiente',37),(38,'Tarjeta',48.50,'2025-02-02','Pagado',38),(39,'Efectivo',71.00,'2025-02-03','Pagado',39),(40,'Tarjeta',86.50,'2025-02-03','Pendiente',40),(41,'Efectivo',54.00,'2025-02-04','Pagado',41),(42,'Tarjeta',79.50,'2025-02-04','Pagado',42),(43,'Efectivo',45.50,'2025-02-05','Pendiente',43),(44,'Tarjeta',67.00,'2025-02-05','Pagado',44),(45,'Efectivo',92.50,'2025-02-06','Pagado',45),(46,'Tarjeta',58.00,'2025-02-06','Pendiente',46),(47,'Efectivo',74.50,'2025-02-07','Pagado',47),(48,'Tarjeta',49.00,'2025-02-07','Pagado',48),(49,'Efectivo',83.50,'2025-02-08','Pendiente',49),(50,'Tarjeta',59.50,'2025-02-08','Pagado',50),(51,'Efectivo',77.00,'2025-02-09','Pagado',51),(52,'Tarjeta',46.50,'2025-02-09','Pendiente',52),(53,'Efectivo',64.00,'2025-02-10','Pagado',53),(54,'Tarjeta',91.50,'2025-02-10','Pagado',54),(55,'Efectivo',52.00,'2025-02-11','Pendiente',55),(56,'Tarjeta',78.50,'2025-02-11','Pagado',56),(57,'Efectivo',43.50,'2025-02-12','Pagado',57),(58,'Tarjeta',69.00,'2025-02-12','Pendiente',58),(59,'Efectivo',94.50,'2025-02-13','Pagado',59),(60,'Tarjeta',56.00,'2025-02-13','Pagado',60),(61,'Efectivo',73.50,'2025-02-14','Pendiente',61),(62,'Tarjeta',50.50,'2025-02-14','Pagado',62),(63,'Efectivo',85.00,'2025-02-15','Pagado',63),(64,'Tarjeta',62.50,'2025-02-15','Pendiente',64),(65,'Efectivo',47.00,'2025-02-16','Pagado',65),(66,'Tarjeta',80.50,'2025-02-16','Pagado',66),(67,'Efectivo',65.50,'2025-02-17','Pendiente',67),(68,'Tarjeta',42.00,'2025-02-17','Pagado',68),(69,'Efectivo',87.50,'2025-02-18','Pagado',69),(70,'Tarjeta',53.50,'2025-02-18','Pendiente',70),(71,'Efectivo',70.00,'2025-02-19','Pagado',71),(72,'Tarjeta',48.50,'2025-02-19','Pagado',72),(73,'Efectivo',75.50,'2025-02-20','Pendiente',73),(74,'Tarjeta',90.00,'2025-02-20','Pagado',74),(75,'Efectivo',55.50,'2025-02-21','Pagado',75),(76,'Tarjeta',81.50,'2025-02-21','Pendiente',76),(77,'Efectivo',44.00,'2025-02-22','Pagado',77),(78,'Tarjeta',66.50,'2025-02-22','Pagado',78),(79,'Efectivo',93.00,'2025-02-23','Pendiente',79),(80,'Tarjeta',57.00,'2025-02-23','Pagado',80),(81,'Efectivo',74.50,'2025-02-24','Pagado',81),(82,'Tarjeta',51.50,'2025-02-24','Pendiente',82),(83,'Efectivo',68.00,'2025-02-25','Pagado',83),(84,'Tarjeta',45.50,'2025-02-25','Pagado',84),(85,'Efectivo',82.50,'2025-02-26','Pendiente',85),(86,'Tarjeta',59.00,'2025-02-26','Pagado',86),(87,'Efectivo',76.50,'2025-02-27','Pagado',87),(88,'Tarjeta',43.00,'2025-02-27','Pendiente',88),(89,'Efectivo',89.50,'2025-02-28','Pagado',89),(90,'Tarjeta',54.50,'2025-02-28','Pagado',90),(91,'Efectivo',71.00,'2025-03-01','Pendiente',91),(92,'Tarjeta',49.50,'2025-03-01','Pagado',92),(93,'Efectivo',84.00,'2025-03-02','Pagado',93),(94,'Tarjeta',60.50,'2025-03-02','Pendiente',94),(95,'Efectivo',46.00,'2025-03-03','Pagado',95),(96,'Tarjeta',79.50,'2025-03-03','Pagado',96),(97,'Efectivo',64.50,'2025-03-04','Pendiente',97),(98,'Tarjeta',41.00,'2025-03-04','Pagado',98),(99,'Efectivo',86.50,'2025-03-05','Pagado',99),(100,'Tarjeta',52.50,'2025-03-05','Pendiente',100);
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `ai_payments_audit` AFTER INSERT ON `payments` FOR EACH ROW BEGIN
  SET @from_payments_trigger = 1;

  INSERT INTO payments_audit (payment_id, actionPay, before_data, after_data)
  VALUES (
    NEW.id,
    'INSERT',
    NULL,
    JSON_OBJECT(
      'id', NEW.id,
      'method', NEW.method,
      'amount', NEW.amount,
      'payment_date', NEW.payment_date,
      'status', NEW.status,
      'order_id', NEW.order_id
    )
  );

  SET @from_payments_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `au_payments_audit` AFTER UPDATE ON `payments` FOR EACH ROW BEGIN
  SET @from_payments_trigger = 1;

  INSERT INTO payments_audit (payment_id, actionPay, before_data, after_data)
  VALUES (
    NEW.id,
    'UPDATE',
    JSON_OBJECT(
      'id', OLD.id,
      'method', OLD.method,
      'amount', OLD.amount,
      'payment_date', OLD.payment_date,
      'status', OLD.status,
      'order_id', OLD.order_id
    ),
    JSON_OBJECT(
      'id', NEW.id,
      'method', NEW.method,
      'amount', NEW.amount,
      'payment_date', NEW.payment_date,
      'status', NEW.status,
      'order_id', NEW.order_id
    )
  );

  SET @from_payments_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `ad_payments_audit` AFTER DELETE ON `payments` FOR EACH ROW BEGIN
  SET @from_payments_trigger = 1;

  INSERT INTO payments_audit (payment_id, actionPay, before_data, after_data)
  VALUES (
    OLD.id,
    'DELETE',
    JSON_OBJECT(
      'id', OLD.id,
      'method', OLD.method,
      'amount', OLD.amount,
      'payment_date', OLD.payment_date,
      'status', OLD.status,
      'order_id', OLD.order_id
    ),
    NULL
  );

  SET @from_payments_trigger = NULL;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `payments_audit`
--

DROP TABLE IF EXISTS `payments_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments_audit` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` bigint NOT NULL,
  `actionPay` enum('UPDATE','DELETE','INSERT') NOT NULL,
  `changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `changed_by` varchar(255) NOT NULL DEFAULT 'Admin',
  `before_data` json DEFAULT NULL,
  `after_data` json DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments_audit`
--

LOCK TABLES `payments_audit` WRITE;
/*!40000 ALTER TABLE `payments_audit` DISABLE KEYS */;
INSERT INTO `payments_audit` VALUES (1,101,'INSERT','2025-10-16 02:35:56','Admin',NULL,'{\"id\": 101, \"amount\": 50.00, \"method\": \"Tarjeta\", \"status\": \"Pagado\", \"order_id\": null, \"payment_date\": \"2025-01-10\"}'),(2,101,'UPDATE','2025-10-16 02:36:50','Admin','{\"id\": 101, \"amount\": 50.00, \"method\": \"Tarjeta\", \"status\": \"Pagado\", \"order_id\": null, \"payment_date\": \"2025-01-10\"}','{\"id\": 101, \"amount\": 52.00, \"method\": \"Tarjeta\", \"status\": \"Pagado\", \"order_id\": null, \"payment_date\": \"2025-01-10\"}'),(3,101,'DELETE','2025-10-16 02:37:31','Admin','{\"id\": 101, \"amount\": 52.00, \"method\": \"Tarjeta\", \"status\": \"Pagado\", \"order_id\": null, \"payment_date\": \"2025-01-10\"}',NULL);
/*!40000 ALTER TABLE `payments_audit` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `bii_payments_audit_guard_insert` BEFORE INSERT ON `payments_audit` FOR EACH ROW BEGIN
  IF COALESCE(@from_payments_trigger, 0) <> 1 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'INSERT en payments_audit solo permitido desde triggers de payments.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `biu_payments_audit_block_update` BEFORE UPDATE ON `payments_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'payments_audit es inmutable: UPDATE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`diego15`@`%`*/ /*!50003 TRIGGER `bid_payments_audit_block_delete` BEFORE DELETE ON `payments_audit` FOR EACH ROW BEGIN
  SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'payments_audit es inmutable: DELETE prohibido.';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `promotions`
--

DROP TABLE IF EXISTS `promotions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `discount` decimal(5,2) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotions`
--

LOCK TABLES `promotions` WRITE;
/*!40000 ALTER TABLE `promotions` DISABLE KEYS */;
INSERT INTO `promotions` VALUES (1,'Promo 2x1 Hamburguesas','Compra 1 hamburguesa y recibe otra gratis',50.00,'2025-01-01','2025-02-01'),(2,'Promo Pizza Grande','Pizza grande a mitad de precio',50.00,'2025-03-01','2025-03-31'),(3,'Promo Bebidas','Todas las bebidas al 30% de descuento',30.00,'2025-04-01','2025-04-30'),(4,'Promo Postres','2 postres por el precio de 1',50.00,'2025-05-01','2025-05-15'),(5,'Promo Ensaladas','20% de descuento en ensaladas',20.00,'2025-06-01','2025-06-30'),(6,'Promo Familiar','Pizza + 2 bebidas + postre',25.00,'2025-07-01','2025-07-15'),(7,'Promo Estudiantes','15% de descuento presentando carn',15.00,'2025-08-01','2025-08-31'),(8,'Promo Cumpleaos','Postre gratis por cumpleaos',100.00,'2025-09-01','2025-09-01'),(9,'Promo Fin de Semana','30% en pizzas los domingos',30.00,'2025-10-01','2025-10-31'),(10,'Promo Navidad','20% en todo el men',20.00,'2025-12-01','2025-12-31');
/*!40000 ALTER TABLE `promotions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tables`
--

DROP TABLE IF EXISTS `tables`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tables` (
  `id` int NOT NULL AUTO_INCREMENT,
  `table_number` int NOT NULL,
  `capacity` int DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tables`
--

LOCK TABLES `tables` WRITE;
/*!40000 ALTER TABLE `tables` DISABLE KEYS */;
INSERT INTO `tables` VALUES (1,1,4,'Libre'),(2,2,2,'Ocupada'),(3,3,6,'Reservada'),(4,4,4,'Libre'),(5,5,8,'Libre'),(6,6,2,'Ocupada'),(7,7,6,'Libre'),(8,8,4,'Reservada'),(9,9,2,'Libre'),(10,10,4,'Ocupada');
/*!40000 ALTER TABLE `tables` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'dbeaver_restaurantdb'
--

--
-- Dumping routines for database 'dbeaver_restaurantdb'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_deliveries_by_name` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`diego15`@`%` PROCEDURE `sp_deliveries_by_name`(IN prefix VARCHAR(50))
BEGIN
    SELECT id, customer_name, phone
    FROM deliveries
    WHERE customer_name LIKE CONCAT(prefix, '%');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_orders_between` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`diego15`@`%` PROCEDURE `sp_orders_between`(IN start_date DATE, IN end_date DATE)
BEGIN
    SELECT id, order_date, total
    FROM orders
    WHERE order_date BETWEEN start_date AND end_date;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_tables_libres` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`diego15`@`%` PROCEDURE `sp_tables_libres`()
BEGIN
  SELECT id, table_number, status
  FROM `tables`
  WHERE status = 'Libre';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-16  5:47:22
