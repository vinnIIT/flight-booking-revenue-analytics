-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: flight_analytics_db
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
-- Table structure for table `airlines`
--

DROP TABLE IF EXISTS `airlines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `airlines` (
  `airline_id` int NOT NULL AUTO_INCREMENT,
  `airline_name` varchar(100) NOT NULL,
  `airline_code` varchar(5) NOT NULL,
  `country` varchar(50) NOT NULL,
  PRIMARY KEY (`airline_id`),
  UNIQUE KEY `airline_code` (`airline_code`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `airlines`
--

LOCK TABLES `airlines` WRITE;
/*!40000 ALTER TABLE `airlines` DISABLE KEYS */;
INSERT INTO `airlines` VALUES (1,'Emirates','EK','United Arab Emirates'),(2,'Air India','AI','India'),(3,'IndiGo','6E','India'),(4,'Qatar Airways','QR','Qatar'),(5,'Singapore Airlines','SQ','Singapore'),(6,'British Airways','BA','United Kingdom'),(7,'Lufthansa','LH','Germany'),(8,'Etihad Airways','EY','United Arab Emirates'),(9,'Turkish Airlines','TK','Turkey'),(10,'Cathay Pacific','CX','Hong Kong'),(11,'Qantas','QF','Australia'),(12,'American Airlines','AA','United States'),(13,'Delta Air Lines','DL','United States'),(14,'United Airlines','UA','United States'),(15,'Air France','AF','France'),(16,'KLM Royal Dutch Airlines','KL','Netherlands'),(17,'Swiss International Air Lines','LX','Switzerland'),(18,'Virgin Atlantic','VS','United Kingdom'),(19,'Japan Airlines','JL','Japan'),(20,'All Nippon Airways','NH','Japan'),(21,'Malaysia Airlines','MH','Malaysia'),(22,'Thai Airways','TG','Thailand'),(23,'Korean Air','KE','South Korea'),(24,'Asiana Airlines','OZ','South Korea'),(25,'China Southern Airlines','CZ','China'),(26,'China Eastern Airlines','MU','China'),(27,'Air Canada','AC','Canada'),(28,'SriLankan Airlines','UL','Sri Lanka'),(29,'Oman Air','WY','Oman'),(30,'Air New Zealand','NZ','New Zealand');
/*!40000 ALTER TABLE `airlines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `airports`
--

DROP TABLE IF EXISTS `airports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `airports` (
  `airport_code` varchar(3) NOT NULL,
  `airport_name` varchar(100) NOT NULL,
  `city` varchar(50) NOT NULL,
  `country` varchar(50) NOT NULL,
  PRIMARY KEY (`airport_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `airports`
--

LOCK TABLES `airports` WRITE;
/*!40000 ALTER TABLE `airports` DISABLE KEYS */;
INSERT INTO `airports` VALUES ('AKL','Auckland Airport','Auckland','New Zealand'),('AMD','Sardar Vallabhbhai Patel International Airport','Ahmedabad','India'),('AMS','Amsterdam Schiphol Airport','Amsterdam','Netherlands'),('ARN','Stockholm Arlanda Airport','Stockholm','Sweden'),('ATH','Athens International Airport','Athens','Greece'),('AUH','Zayed International Airport','Abu Dhabi','United Arab Emirates'),('BKK','Suvarnabhumi Airport','Bangkok','Thailand'),('BLR','Kempegowda International Airport','Bengaluru','India'),('BOM','Chhatrapati Shivaji Maharaj International Airport','Mumbai','India'),('CCU','Netaji Subhas Chandra Bose International Airport','Kolkata','India'),('CDG','Charles de Gaulle Airport','Paris','France'),('CGK','Soekarno-Hatta International Airport','Jakarta','Indonesia'),('COK','Cochin International Airport','Kochi','India'),('CPH','Copenhagen Airport','Copenhagen','Denmark'),('DEL','Indira Gandhi International Airport','New Delhi','India'),('DFW','Dallas/Fort Worth International Airport','Dallas','United States'),('DOH','Hamad International Airport','Doha','Qatar'),('DUB','Dublin Airport','Dublin','Ireland'),('DXB','Dubai International Airport','Dubai','United Arab Emirates'),('EZE','Ministro Pistarini International Airport','Buenos Aires','Argentina'),('FCO','Leonardo da Vinci Airport','Rome','Italy'),('FRA','Frankfurt Airport','Frankfurt','Germany'),('GOI','Manohar International Airport','Goa','India'),('GRU','São Paulo–Guarulhos International Airport','São Paulo','Brazil'),('HEL','Helsinki Airport','Helsinki','Finland'),('HKG','Hong Kong International Airport','Hong Kong','Hong Kong'),('HND','Haneda Airport','Tokyo','Japan'),('HYD','Rajiv Gandhi International Airport','Hyderabad','India'),('ICN','Incheon International Airport','Seoul','South Korea'),('IST','Istanbul Airport','Istanbul','Turkey'),('JAI','Jaipur International Airport','Jaipur','India'),('JFK','John F. Kennedy International Airport','New York','United States'),('KUL','Kuala Lumpur International Airport','Kuala Lumpur','Malaysia'),('KWI','Kuwait International Airport','Kuwait City','Kuwait'),('LAX','Los Angeles International Airport','Los Angeles','United States'),('LHR','Heathrow Airport','London','United Kingdom'),('MAA','Chennai International Airport','Chennai','India'),('MAD','Adolfo Suárez Madrid-Barajas Airport','Madrid','Spain'),('MCT','Muscat International Airport','Muscat','Oman'),('MEX','Mexico City International Airport','Mexico City','Mexico'),('ORD','O Hare International Airport','Chicago','United States'),('OSL','Oslo Airport','Oslo','Norway'),('PEK','Beijing Capital International Airport','Beijing','China'),('SFO','San Francisco International Airport','San Francisco','United States'),('SIN','Singapore Changi Airport','Singapore','Singapore'),('SYD','Sydney Kingsford Smith Airport','Sydney','Australia'),('VIE','Vienna International Airport','Vienna','Austria'),('YVR','Vancouver International Airport','Vancouver','Canada'),('YYZ','Toronto Pearson International Airport','Toronto','Canada'),('ZRH','Zurich Airport','Zurich','Switzerland');
/*!40000 ALTER TABLE `airports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `passenger_id` int NOT NULL,
  `flight_id` int NOT NULL,
  `booking_date` date NOT NULL,
  `travel_date` date NOT NULL,
  `seat_class` varchar(20) DEFAULT NULL,
  `ticket_price_paid` decimal(10,2) NOT NULL,
  PRIMARY KEY (`booking_id`),
  KEY `passenger_id` (`passenger_id`),
  KEY `flight_id` (`flight_id`),
  CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`passenger_id`) REFERENCES `passengers` (`passenger_id`),
  CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`flight_id`) REFERENCES `flights` (`flight_id`),
  CONSTRAINT `bookings_chk_1` CHECK ((`seat_class` in (_utf8mb4'Economy',_utf8mb4'Business',_utf8mb4'First')))
) ENGINE=InnoDB AUTO_INCREMENT=276 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES (1,1,1,'2026-07-01','2026-08-01','Economy',25000.00),(2,2,2,'2026-07-02','2026-08-01','Business',45000.00),(3,3,3,'2026-07-03','2026-08-01','First',95000.00),(4,4,4,'2026-07-03','2026-08-02','Economy',65000.00),(5,5,5,'2026-07-04','2026-08-02','Business',52000.00),(6,6,6,'2026-07-05','2026-08-03','Economy',6500.00),(7,7,7,'2026-07-05','2026-08-03','Business',22000.00),(8,8,8,'2026-07-06','2026-08-03','First',90000.00),(9,9,9,'2026-07-07','2026-08-04','Economy',48000.00),(10,10,10,'2026-07-07','2026-08-04','Business',24000.00),(11,11,11,'2026-07-08','2026-08-05','Economy',5500.00),(12,12,12,'2026-07-08','2026-08-05','Business',5000.00),(13,13,13,'2026-07-09','2026-08-05','Economy',6000.00),(14,14,14,'2026-07-09','2026-08-06','Economy',5800.00),(15,15,15,'2026-07-10','2026-08-06','Business',17000.00),(16,16,16,'2026-07-10','2026-08-07','Economy',26000.00),(17,17,17,'2026-07-11','2026-08-07','Business',42000.00),(18,18,18,'2026-07-11','2026-08-07','First',125000.00),(19,19,19,'2026-07-12','2026-08-08','Economy',30000.00),(20,20,20,'2026-07-12','2026-08-08','Business',18000.00),(21,21,21,'2026-07-13','2026-08-09','Economy',26000.00),(22,22,22,'2026-07-13','2026-08-09','Business',24000.00),(23,23,23,'2026-07-14','2026-08-09','First',98000.00),(24,24,24,'2026-07-14','2026-08-10','Business',47000.00),(25,25,25,'2026-07-15','2026-08-10','Economy',35000.00),(26,26,26,'2026-07-15','2026-08-11','Economy',48000.00),(27,27,27,'2026-07-16','2026-08-11','Business',52000.00),(28,28,28,'2026-07-16','2026-08-11','Economy',45000.00),(29,29,29,'2026-07-17','2026-08-12','Business',56000.00),(30,30,30,'2026-07-17','2026-08-12','Economy',38000.00),(31,31,31,'2026-07-18','2026-08-13','Economy',22000.00),(32,32,32,'2026-07-18','2026-08-13','Business',26000.00),(33,33,33,'2026-07-19','2026-08-13','First',105000.00),(34,34,34,'2026-07-19','2026-08-13','Economy',33000.00),(35,35,35,'2026-07-20','2026-08-14','Business',29000.00),(36,36,36,'2026-07-20','2026-08-14','Economy',27000.00),(37,37,37,'2026-07-21','2026-08-14','Business',35000.00),(38,38,38,'2026-07-21','2026-08-14','First',115000.00),(39,39,39,'2026-07-22','2026-08-15','Economy',26000.00),(40,40,40,'2026-07-22','2026-08-15','Business',42000.00),(41,41,41,'2026-07-23','2026-08-16','Economy',21000.00),(42,42,42,'2026-07-23','2026-08-16','Business',37000.00),(43,43,43,'2026-07-24','2026-08-16','Economy',31000.00),(44,44,44,'2026-07-24','2026-08-16','First',118000.00),(45,45,45,'2026-07-25','2026-08-17','Business',45000.00),(46,46,46,'2026-07-25','2026-08-17','Economy',26000.00),(47,47,47,'2026-07-26','2026-08-17','Business',39000.00),(48,48,48,'2026-07-26','2026-08-18','Economy',30000.00),(49,49,49,'2026-07-27','2026-08-18','Business',47000.00),(50,50,50,'2026-07-27','2026-08-18','First',120000.00),(51,51,51,'2026-07-28','2026-08-19','Economy',28000.00),(52,52,52,'2026-07-28','2026-08-19','Business',35000.00),(53,53,53,'2026-07-29','2026-08-19','Economy',24000.00),(54,54,54,'2026-07-29','2026-08-20','Business',41000.00),(55,55,55,'2026-07-30','2026-08-20','First',130000.00),(56,56,56,'2026-07-30','2026-08-21','Economy',25000.00),(57,57,57,'2026-07-31','2026-08-21','Business',39000.00),(58,58,58,'2026-07-31','2026-08-21','Economy',32000.00),(59,59,59,'2026-08-01','2026-08-22','Business',44000.00),(60,60,60,'2026-08-01','2026-08-22','Economy',28000.00),(61,61,61,'2026-08-02','2026-08-23','Economy',26000.00),(62,62,62,'2026-08-02','2026-08-23','Business',41000.00),(63,63,63,'2026-08-03','2026-08-23','First',122000.00),(64,64,64,'2026-08-03','2026-08-24','Economy',35000.00),(65,65,65,'2026-08-04','2026-08-24','Business',39000.00),(66,66,66,'2026-08-04','2026-08-25','Economy',29000.00),(67,67,67,'2026-08-05','2026-08-25','Business',46000.00),(68,68,68,'2026-08-05','2026-08-25','Economy',27000.00),(69,69,69,'2026-08-06','2026-08-26','Business',43000.00),(70,70,70,'2026-08-06','2026-08-26','First',126000.00),(71,71,71,'2026-08-07','2026-08-27','Economy',26000.00),(72,72,72,'2026-08-07','2026-08-27','Business',40000.00),(73,73,73,'2026-08-08','2026-08-27','Economy',30000.00),(74,74,74,'2026-08-08','2026-08-28','Business',42000.00),(75,75,75,'2026-08-09','2026-08-28','First',135000.00),(76,76,76,'2026-08-09','2026-08-29','Economy',27000.00),(77,77,77,'2026-08-10','2026-08-29','Business',43000.00),(78,78,78,'2026-08-10','2026-08-29','First',128000.00),(79,79,79,'2026-08-11','2026-08-30','Economy',36000.00),(80,80,80,'2026-08-11','2026-08-30','Business',41000.00),(81,81,81,'2026-08-12','2026-08-31','Economy',29000.00),(82,82,82,'2026-08-12','2026-08-31','Business',38000.00),(83,83,83,'2026-08-13','2026-08-31','Economy',31000.00),(84,84,84,'2026-08-13','2026-09-01','First',132000.00),(85,85,85,'2026-08-14','2026-09-01','Business',47000.00),(86,86,86,'2026-08-14','2026-09-02','Economy',26000.00),(87,87,87,'2026-08-15','2026-09-02','Business',39000.00),(88,88,88,'2026-08-15','2026-09-02','Economy',34000.00),(89,89,89,'2026-08-16','2026-09-03','Business',44000.00),(90,90,90,'2026-08-16','2026-09-03','First',136000.00),(91,91,91,'2026-08-17','2026-09-04','Economy',28000.00),(92,92,92,'2026-08-17','2026-09-04','Business',42000.00),(93,93,93,'2026-08-18','2026-09-04','Economy',30000.00),(94,94,94,'2026-08-18','2026-09-05','Business',45000.00),(95,95,95,'2026-08-19','2026-09-05','First',140000.00),(96,96,96,'2026-08-19','2026-09-06','Economy',25000.00),(97,97,97,'2026-08-20','2026-09-06','Business',41000.00),(98,98,98,'2026-08-20','2026-09-06','Economy',33000.00),(99,99,99,'2026-08-21','2026-09-07','Business',46000.00),(100,100,100,'2026-08-21','2026-09-07','First',145000.00),(101,1,25,'2026-08-22','2026-09-08','Economy',35000.00),(102,2,48,'2026-08-22','2026-09-08','Business',47000.00),(103,3,72,'2026-08-23','2026-09-09','Economy',39000.00),(104,4,15,'2026-08-23','2026-09-09','Business',17000.00),(105,5,89,'2026-08-24','2026-09-10','First',150000.00),(106,6,37,'2026-08-24','2026-09-10','Economy',28000.00),(107,7,53,'2026-08-25','2026-09-11','Business',42000.00),(108,8,69,'2026-08-25','2026-09-11','Economy',36000.00),(109,9,84,'2026-08-26','2026-09-12','Business',48000.00),(110,10,91,'2026-08-26','2026-09-12','First',138000.00),(111,11,16,'2026-08-27','2026-09-13','Economy',26000.00),(112,12,22,'2026-08-27','2026-09-13','Business',24000.00),(113,13,38,'2026-08-28','2026-09-14','Economy',32000.00),(114,14,44,'2026-08-28','2026-09-14','Business',50000.00),(115,15,57,'2026-08-29','2026-09-15','First',148000.00),(116,16,61,'2026-08-29','2026-09-15','Economy',27000.00),(117,17,74,'2026-08-30','2026-09-16','Business',43000.00),(118,18,82,'2026-08-30','2026-09-16','Economy',34000.00),(119,19,95,'2026-08-31','2026-09-17','Business',47000.00),(120,20,7,'2026-08-31','2026-09-17','First',141000.00),(121,21,30,'2026-09-01','2026-09-18','Economy',31000.00),(122,22,54,'2026-09-01','2026-09-18','Business',45000.00),(123,23,78,'2026-09-02','2026-09-19','Economy',37000.00),(124,24,99,'2026-09-02','2026-09-19','Business',49000.00),(125,25,12,'2026-09-03','2026-09-20','First',146000.00),(126,26,33,'2026-09-03','2026-09-20','Economy',29000.00),(127,27,46,'2026-09-04','2026-09-21','Business',41000.00),(128,28,58,'2026-09-04','2026-09-21','Economy',32000.00),(129,29,70,'2026-09-05','2026-09-22','Business',44000.00),(130,30,87,'2026-09-05','2026-09-22','First',143000.00),(131,31,5,'2026-09-06','2026-09-23','Economy',25000.00),(132,32,18,'2026-09-06','2026-09-23','Business',68000.00),(133,33,41,'2026-09-07','2026-09-24','Economy',28000.00),(134,34,63,'2026-09-07','2026-09-24','Business',43000.00),(135,35,96,'2026-09-08','2026-09-25','First',149000.00),(136,36,11,'2026-09-08','2026-09-25','Economy',26000.00),(137,37,27,'2026-09-09','2026-09-26','Business',39000.00),(138,38,49,'2026-09-09','2026-09-26','Economy',31000.00),(139,39,66,'2026-09-10','2026-09-27','Business',46000.00),(140,40,93,'2026-09-10','2026-09-27','First',152000.00),(141,41,14,'2026-09-11','2026-09-28','Economy',27000.00),(142,42,36,'2026-09-11','2026-09-28','Business',42000.00),(143,43,59,'2026-09-12','2026-09-29','Economy',33000.00),(144,44,81,'2026-09-12','2026-09-29','Business',47000.00),(145,45,100,'2026-09-13','2026-09-30','First',155000.00),(146,46,13,'2026-09-13','2026-10-01','Economy',28000.00),(147,47,24,'2026-09-14','2026-10-01','Business',46000.00),(148,48,35,'2026-09-14','2026-10-02','Economy',31000.00),(149,49,47,'2026-09-15','2026-10-02','Business',43000.00),(150,50,59,'2026-09-15','2026-10-03','First',148000.00),(151,51,71,'2026-09-16','2026-10-03','Economy',29000.00),(152,52,83,'2026-09-16','2026-10-04','Business',47000.00),(153,53,94,'2026-09-17','2026-10-04','Economy',34000.00),(154,54,6,'2026-09-17','2026-10-05','Business',25000.00),(155,55,17,'2026-09-18','2026-10-05','First',145000.00),(156,56,28,'2026-09-18','2026-10-06','Economy',30000.00),(157,57,39,'2026-09-19','2026-10-06','Business',42000.00),(158,58,51,'2026-09-19','2026-10-07','Economy',33000.00),(159,59,62,'2026-09-20','2026-10-07','Business',45000.00),(160,60,73,'2026-09-20','2026-10-08','First',152000.00),(161,61,85,'2026-09-21','2026-10-08','Economy',27000.00),(162,62,97,'2026-09-21','2026-10-09','Business',44000.00),(163,63,9,'2026-09-22','2026-10-09','Economy',32000.00),(164,64,20,'2026-09-22','2026-10-10','Business',39000.00),(165,65,31,'2026-09-23','2026-10-10','First',149000.00),(166,66,42,'2026-09-23','2026-10-11','Economy',28000.00),(167,67,54,'2026-09-24','2026-10-11','Business',46000.00),(168,68,65,'2026-09-24','2026-10-12','Economy',30000.00),(169,69,76,'2026-09-25','2026-10-12','Business',43000.00),(170,70,88,'2026-09-25','2026-10-13','First',151000.00),(171,71,99,'2026-09-26','2026-10-13','Economy',29000.00),(172,72,10,'2026-09-26','2026-10-14','Business',42000.00),(173,73,21,'2026-09-27','2026-10-14','Economy',33000.00),(174,74,32,'2026-09-27','2026-10-15','Business',47000.00),(175,75,43,'2026-09-28','2026-10-15','First',154000.00),(176,76,55,'2026-09-28','2026-10-16','Economy',31000.00),(177,77,67,'2026-09-29','2026-10-16','Business',45000.00),(178,78,79,'2026-09-29','2026-10-17','Economy',34000.00),(179,79,90,'2026-09-30','2026-10-17','Business',49000.00),(180,80,2,'2026-09-30','2026-10-18','First',147000.00),(181,81,15,'2026-10-01','2026-10-18','Economy',27000.00),(182,82,26,'2026-10-01','2026-10-19','Business',41000.00),(183,83,37,'2026-10-02','2026-10-19','Economy',32000.00),(184,84,48,'2026-10-02','2026-10-20','Business',46000.00),(185,85,60,'2026-10-03','2026-10-20','First',153000.00),(186,86,72,'2026-10-03','2026-10-21','Economy',30000.00),(187,87,84,'2026-10-04','2026-10-21','Business',44000.00),(188,88,95,'2026-10-04','2026-10-22','Economy',33000.00),(189,89,7,'2026-10-05','2026-10-22','Business',42000.00),(190,90,19,'2026-10-05','2026-10-23','First',150000.00),(191,91,30,'2026-10-06','2026-10-23','Economy',28000.00),(192,92,41,'2026-10-06','2026-10-24','Business',43000.00),(193,93,52,'2026-10-07','2026-10-24','Economy',31000.00),(194,94,64,'2026-10-07','2026-10-25','Business',47000.00),(195,95,75,'2026-10-08','2026-10-25','First',156000.00),(196,96,86,'2026-10-08','2026-10-26','Economy',29000.00),(197,97,98,'2026-10-09','2026-10-26','Business',45000.00),(198,98,11,'2026-10-09','2026-10-27','Economy',32000.00),(199,99,23,'2026-10-10','2026-10-27','Business',48000.00),(200,100,34,'2026-10-10','2026-10-28','First',158000.00),(201,1,45,'2026-10-11','2026-10-28','Economy',26000.00),(202,2,56,'2026-10-11','2026-10-29','Business',41000.00),(203,3,68,'2026-10-12','2026-10-29','Economy',34000.00),(204,4,80,'2026-10-12','2026-10-30','Business',46000.00),(205,5,92,'2026-10-13','2026-10-30','First',154000.00),(206,6,4,'2026-10-13','2026-10-31','Economy',27000.00),(207,7,16,'2026-10-14','2026-10-31','Business',42000.00),(208,8,27,'2026-10-14','2026-11-01','Economy',30000.00),(209,9,38,'2026-10-15','2026-11-01','Business',45000.00),(210,10,50,'2026-10-15','2026-11-02','First',152000.00),(211,11,61,'2026-10-16','2026-11-02','Economy',28000.00),(212,12,74,'2026-10-16','2026-11-03','Business',43000.00),(213,13,87,'2026-10-17','2026-11-03','Economy',32000.00),(214,14,100,'2026-10-17','2026-11-04','Business',47000.00),(215,15,12,'2026-10-18','2026-11-04','First',155000.00),(216,16,25,'2026-10-18','2026-11-05','Economy',29000.00),(217,17,36,'2026-10-19','2026-11-05','Business',44000.00),(218,18,49,'2026-10-19','2026-11-06','Economy',33000.00),(219,19,58,'2026-10-20','2026-11-06','Business',46000.00),(220,20,70,'2026-10-20','2026-11-07','First',150000.00),(221,21,81,'2026-10-21','2026-11-07','Economy',31000.00),(222,22,93,'2026-10-21','2026-11-08','Business',47000.00),(223,23,5,'2026-10-22','2026-11-08','Economy',25000.00),(224,24,18,'2026-10-22','2026-11-09','Business',68000.00),(225,25,29,'2026-10-23','2026-11-09','First',160000.00),(226,26,40,'2026-10-23','2026-11-10','Economy',32000.00),(227,27,53,'2026-10-24','2026-11-10','Business',44000.00),(228,28,66,'2026-10-24','2026-11-11','Economy',30000.00),(229,29,77,'2026-10-25','2026-11-11','Business',48000.00),(230,30,90,'2026-10-25','2026-11-12','First',158000.00),(231,31,1,'2026-10-26','2026-11-12','Economy',25000.00),(232,32,14,'2026-10-26','2026-11-13','Business',45000.00),(233,33,26,'2026-10-27','2026-11-13','Economy',31000.00),(234,34,39,'2026-10-27','2026-11-14','Business',47000.00),(235,35,52,'2026-10-28','2026-11-14','First',154000.00),(236,36,65,'2026-10-28','2026-11-15','Economy',29000.00),(237,37,78,'2026-10-29','2026-11-15','Business',46000.00),(238,38,91,'2026-10-29','2026-11-16','Economy',33000.00),(239,39,3,'2026-10-30','2026-11-16','Business',70000.00),(240,40,17,'2026-10-30','2026-11-17','First',165000.00),(241,41,31,'2026-10-31','2026-11-17','Economy',28000.00),(242,42,44,'2026-10-31','2026-11-18','Business',43000.00),(243,43,57,'2026-11-01','2026-11-18','Economy',31000.00),(244,44,69,'2026-11-01','2026-11-19','Business',47000.00),(245,45,82,'2026-11-02','2026-11-19','First',159000.00),(246,46,94,'2026-11-02','2026-11-20','Economy',30000.00),(247,47,7,'2026-11-03','2026-11-20','Business',42000.00),(248,48,20,'2026-11-03','2026-11-21','Economy',28000.00),(249,49,33,'2026-11-04','2026-11-21','Business',45000.00),(250,50,46,'2026-11-04','2026-11-22','First',162000.00),(251,51,59,'2026-11-05','2026-11-22','Economy',32000.00),(252,52,72,'2026-11-05','2026-11-23','Business',44000.00),(253,53,85,'2026-11-06','2026-11-23','Economy',31000.00),(254,54,97,'2026-11-06','2026-11-24','Business',47000.00),(255,55,10,'2026-11-07','2026-11-24','First',156000.00),(256,56,22,'2026-11-07','2026-11-25','Economy',27000.00),(257,57,35,'2026-11-08','2026-11-25','Business',42000.00),(258,58,48,'2026-11-08','2026-11-26','Economy',30000.00),(259,59,61,'2026-11-09','2026-11-26','Business',45000.00),(260,60,74,'2026-11-09','2026-11-27','First',160000.00),(261,61,87,'2026-11-10','2026-11-27','Economy',29000.00),(262,62,99,'2026-11-10','2026-11-28','Business',46000.00),(263,63,12,'2026-11-11','2026-11-28','Economy',31000.00),(264,64,24,'2026-11-11','2026-11-29','Business',44000.00),(265,65,37,'2026-11-12','2026-11-29','First',155000.00),(266,66,50,'2026-11-12','2026-11-30','Economy',32000.00),(267,67,63,'2026-11-13','2026-11-30','Business',47000.00),(268,68,76,'2026-11-13','2026-12-01','Economy',30000.00),(269,69,89,'2026-11-14','2026-12-01','Business',45000.00),(270,70,2,'2026-11-14','2026-12-02','First',158000.00),(271,71,15,'2026-11-15','2026-12-02','Economy',28000.00),(272,72,28,'2026-11-15','2026-12-03','Business',42000.00),(273,73,41,'2026-11-16','2026-12-03','Economy',31000.00),(274,74,54,'2026-11-16','2026-12-04','Business',47000.00),(275,75,67,'2026-11-17','2026-12-04','First',162000.00);
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flight_schedules`
--

DROP TABLE IF EXISTS `flight_schedules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flight_schedules` (
  `schedule_id` int NOT NULL AUTO_INCREMENT,
  `flight_id` int NOT NULL,
  `departure_time` datetime NOT NULL,
  `arrival_time` datetime NOT NULL,
  `available_seats` int NOT NULL,
  `status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`schedule_id`),
  KEY `flight_id` (`flight_id`),
  CONSTRAINT `flight_schedules_ibfk_1` FOREIGN KEY (`flight_id`) REFERENCES `flights` (`flight_id`),
  CONSTRAINT `flight_schedules_chk_1` CHECK ((`status` in (_utf8mb4'On-Time',_utf8mb4'Delayed',_utf8mb4'Cancelled')))
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flight_schedules`
--

LOCK TABLES `flight_schedules` WRITE;
/*!40000 ALTER TABLE `flight_schedules` DISABLE KEYS */;
INSERT INTO `flight_schedules` VALUES (1,1,'2026-08-01 06:00:00','2026-08-01 08:30:00',45,'On-Time'),(2,2,'2026-08-01 07:00:00','2026-08-01 11:30:00',28,'On-Time'),(3,3,'2026-08-01 09:00:00','2026-08-01 17:00:00',0,'Cancelled'),(4,4,'2026-08-02 10:00:00','2026-08-02 20:00:00',15,'Delayed'),(5,5,'2026-08-02 12:00:00','2026-08-02 18:30:00',80,'On-Time'),(6,6,'2026-08-03 06:30:00','2026-08-03 09:00:00',60,'On-Time'),(7,7,'2026-08-03 08:00:00','2026-08-03 12:30:00',50,'On-Time'),(8,8,'2026-08-03 11:00:00','2026-08-03 20:00:00',22,'Delayed'),(9,9,'2026-08-04 05:30:00','2026-08-04 12:30:00',30,'On-Time'),(10,10,'2026-08-04 14:00:00','2026-08-04 20:00:00',95,'On-Time'),(11,11,'2026-08-05 07:00:00','2026-08-05 09:30:00',70,'On-Time'),(12,12,'2026-08-05 10:00:00','2026-08-05 12:30:00',35,'Delayed'),(13,13,'2026-08-05 13:00:00','2026-08-05 15:30:00',110,'On-Time'),(14,14,'2026-08-06 06:00:00','2026-08-06 09:00:00',55,'On-Time'),(15,15,'2026-08-06 17:00:00','2026-08-06 20:30:00',18,'Delayed'),(16,16,'2026-08-07 08:00:00','2026-08-07 12:00:00',90,'On-Time'),(17,17,'2026-08-07 09:30:00','2026-08-07 15:00:00',42,'On-Time'),(18,18,'2026-08-07 18:00:00','2026-08-08 02:00:00',12,'Delayed'),(19,19,'2026-08-08 05:00:00','2026-08-08 10:00:00',98,'On-Time'),(20,20,'2026-08-08 15:00:00','2026-08-08 18:30:00',75,'On-Time'),(21,21,'2026-08-09 07:30:00','2026-08-09 11:00:00',58,'On-Time'),(22,22,'2026-08-09 10:30:00','2026-08-09 14:30:00',40,'Delayed'),(23,23,'2026-08-09 16:00:00','2026-08-09 23:00:00',48,'On-Time'),(24,24,'2026-08-10 06:15:00','2026-08-10 11:45:00',65,'On-Time'),(25,25,'2026-08-10 20:00:00','2026-08-11 04:30:00',10,'Delayed'),(26,26,'2026-08-11 07:00:00','2026-08-11 12:00:00',62,'On-Time'),(27,27,'2026-08-11 09:30:00','2026-08-11 17:30:00',40,'Delayed'),(28,28,'2026-08-11 13:00:00','2026-08-11 19:30:00',85,'On-Time'),(29,29,'2026-08-12 06:15:00','2026-08-12 10:30:00',95,'On-Time'),(30,30,'2026-08-12 15:00:00','2026-08-12 21:00:00',12,'Delayed'),(31,31,'2026-08-13 05:30:00','2026-08-13 08:30:00',70,'On-Time'),(32,32,'2026-08-13 08:00:00','2026-08-13 11:00:00',52,'On-Time'),(33,33,'2026-08-13 11:00:00','2026-08-13 15:30:00',0,'Cancelled'),(34,34,'2026-08-13 17:00:00','2026-08-13 22:30:00',46,'Delayed'),(35,35,'2026-08-14 06:00:00','2026-08-14 09:30:00',110,'On-Time'),(36,36,'2026-08-14 09:00:00','2026-08-14 12:00:00',67,'On-Time'),(37,37,'2026-08-14 12:00:00','2026-08-14 18:00:00',39,'Delayed'),(38,38,'2026-08-14 16:00:00','2026-08-15 00:30:00',25,'On-Time'),(39,39,'2026-08-15 07:00:00','2026-08-15 13:30:00',89,'On-Time'),(40,40,'2026-08-15 14:00:00','2026-08-15 19:30:00',18,'Delayed'),(41,41,'2026-08-16 06:00:00','2026-08-16 09:00:00',74,'On-Time'),(42,42,'2026-08-16 08:30:00','2026-08-16 12:30:00',55,'On-Time'),(43,43,'2026-08-16 13:00:00','2026-08-16 18:00:00',30,'Delayed'),(44,44,'2026-08-16 18:30:00','2026-08-17 01:00:00',0,'Cancelled'),(45,45,'2026-08-17 07:00:00','2026-08-17 10:30:00',98,'On-Time'),(46,46,'2026-08-17 10:00:00','2026-08-17 14:00:00',44,'On-Time'),(47,47,'2026-08-17 15:00:00','2026-08-17 22:00:00',22,'Delayed'),(48,48,'2026-08-18 06:30:00','2026-08-18 11:00:00',78,'On-Time'),(49,49,'2026-08-18 12:00:00','2026-08-18 18:30:00',65,'On-Time'),(50,50,'2026-08-18 20:00:00','2026-08-19 04:00:00',15,'Delayed'),(51,51,'2026-08-19 06:00:00','2026-08-19 10:00:00',85,'On-Time'),(52,52,'2026-08-19 09:30:00','2026-08-19 14:00:00',42,'Delayed'),(53,53,'2026-08-19 13:00:00','2026-08-19 18:30:00',68,'On-Time'),(54,54,'2026-08-20 06:45:00','2026-08-20 11:00:00',35,'On-Time'),(55,55,'2026-08-20 15:00:00','2026-08-20 20:30:00',0,'Cancelled'),(56,56,'2026-08-21 07:00:00','2026-08-21 11:30:00',74,'On-Time'),(57,57,'2026-08-21 10:00:00','2026-08-21 16:00:00',20,'Delayed'),(58,58,'2026-08-21 14:30:00','2026-08-21 19:30:00',60,'On-Time'),(59,59,'2026-08-22 05:30:00','2026-08-22 09:00:00',98,'On-Time'),(60,60,'2026-08-22 17:00:00','2026-08-22 23:30:00',12,'Delayed'),(61,61,'2026-08-23 06:15:00','2026-08-23 10:30:00',90,'On-Time'),(62,62,'2026-08-23 08:30:00','2026-08-23 13:30:00',58,'On-Time'),(63,63,'2026-08-23 12:00:00','2026-08-23 17:30:00',45,'Delayed'),(64,64,'2026-08-24 07:00:00','2026-08-24 12:00:00',76,'On-Time'),(65,65,'2026-08-24 18:00:00','2026-08-25 01:30:00',8,'Delayed'),(66,66,'2026-08-25 06:30:00','2026-08-25 10:00:00',82,'On-Time'),(67,67,'2026-08-25 09:30:00','2026-08-25 14:30:00',64,'On-Time'),(68,68,'2026-08-25 15:00:00','2026-08-25 20:30:00',38,'Delayed'),(69,69,'2026-08-26 05:45:00','2026-08-26 10:15:00',55,'On-Time'),(70,70,'2026-08-26 19:00:00','2026-08-27 02:30:00',16,'Delayed'),(71,71,'2026-08-27 07:00:00','2026-08-27 11:30:00',92,'On-Time'),(72,72,'2026-08-27 10:00:00','2026-08-27 15:30:00',48,'On-Time'),(73,73,'2026-08-27 13:30:00','2026-08-27 19:30:00',27,'Delayed'),(74,74,'2026-08-28 08:00:00','2026-08-28 13:00:00',71,'On-Time'),(75,75,'2026-08-28 18:30:00','2026-08-29 01:30:00',0,'Cancelled'),(76,76,'2026-08-29 06:00:00','2026-08-29 10:30:00',84,'On-Time'),(77,77,'2026-08-29 09:30:00','2026-08-29 15:00:00',39,'Delayed'),(78,78,'2026-08-29 13:00:00','2026-08-29 18:00:00',67,'On-Time'),(79,79,'2026-08-30 07:00:00','2026-08-30 11:30:00',95,'On-Time'),(80,80,'2026-08-30 16:30:00','2026-08-30 22:30:00',18,'Delayed'),(81,81,'2026-08-31 05:30:00','2026-08-31 10:00:00',73,'On-Time'),(82,82,'2026-08-31 09:00:00','2026-08-31 13:30:00',44,'On-Time'),(83,83,'2026-08-31 12:30:00','2026-08-31 18:30:00',26,'Delayed'),(84,84,'2026-09-01 06:15:00','2026-09-01 10:45:00',82,'On-Time'),(85,85,'2026-09-01 17:00:00','2026-09-01 23:00:00',0,'Cancelled'),(86,86,'2026-09-02 07:00:00','2026-09-02 12:00:00',91,'On-Time'),(87,87,'2026-09-02 10:30:00','2026-09-02 16:30:00',34,'Delayed'),(88,88,'2026-09-02 15:00:00','2026-09-02 20:30:00',63,'On-Time'),(89,89,'2026-09-03 06:00:00','2026-09-03 10:00:00',58,'On-Time'),(90,90,'2026-09-03 18:30:00','2026-09-04 01:00:00',14,'Delayed'),(91,91,'2026-09-04 07:30:00','2026-09-04 12:30:00',88,'On-Time'),(92,92,'2026-09-04 11:00:00','2026-09-04 16:30:00',46,'On-Time'),(93,93,'2026-09-04 14:00:00','2026-09-04 20:30:00',31,'Delayed'),(94,94,'2026-09-05 08:00:00','2026-09-05 13:30:00',79,'On-Time'),(95,95,'2026-09-05 19:00:00','2026-09-06 02:00:00',11,'Delayed'),(96,96,'2026-09-06 06:30:00','2026-09-06 11:00:00',86,'On-Time'),(97,97,'2026-09-06 09:30:00','2026-09-06 15:30:00',49,'On-Time'),(98,98,'2026-09-06 13:00:00','2026-09-06 19:30:00',24,'Delayed'),(99,99,'2026-09-07 07:00:00','2026-09-07 12:00:00',76,'On-Time'),(100,100,'2026-09-07 18:00:00','2026-09-08 01:30:00',0,'Cancelled');
/*!40000 ALTER TABLE `flight_schedules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flights`
--

DROP TABLE IF EXISTS `flights`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flights` (
  `flight_id` int NOT NULL AUTO_INCREMENT,
  `flight_number` varchar(10) NOT NULL,
  `airline_id` int NOT NULL,
  `origin_airport` varchar(3) NOT NULL,
  `destination_airport` varchar(3) NOT NULL,
  `total_seats` int NOT NULL,
  `base_price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`flight_id`),
  UNIQUE KEY `flight_number` (`flight_number`),
  KEY `airline_id` (`airline_id`),
  KEY `origin_airport` (`origin_airport`),
  KEY `destination_airport` (`destination_airport`),
  CONSTRAINT `flights_ibfk_1` FOREIGN KEY (`airline_id`) REFERENCES `airlines` (`airline_id`),
  CONSTRAINT `flights_ibfk_2` FOREIGN KEY (`origin_airport`) REFERENCES `airports` (`airport_code`),
  CONSTRAINT `flights_ibfk_3` FOREIGN KEY (`destination_airport`) REFERENCES `airports` (`airport_code`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flights`
--

LOCK TABLES `flights` WRITE;
/*!40000 ALTER TABLE `flights` DISABLE KEYS */;
INSERT INTO `flights` VALUES (1,'EK501',1,'DXB','BOM',300,25000.00),(2,'EK502',1,'DXB','DEL',300,26000.00),(3,'EK503',1,'DXB','LHR',350,48000.00),(4,'EK504',1,'DXB','JFK',350,72000.00),(5,'EK505',1,'DXB','SIN',300,33000.00),(6,'AI101',2,'DEL','BOM',180,6500.00),(7,'AI102',2,'DEL','BLR',180,6200.00),(8,'AI103',2,'DEL','DXB',250,23000.00),(9,'AI104',2,'BOM','LHR',300,47000.00),(10,'AI105',2,'DEL','JFK',320,69000.00),(11,'6E201',3,'DEL','HYD',180,5200.00),(12,'6E202',3,'BOM','BLR',180,5400.00),(13,'6E203',3,'DEL','GOI',180,4800.00),(14,'6E204',3,'CCU','DEL',180,6100.00),(15,'6E205',3,'MAA','BOM',180,5900.00),(16,'QR301',4,'DOH','DEL',320,25000.00),(17,'QR302',4,'DOH','LHR',350,45000.00),(18,'QR303',4,'DOH','SIN',300,31000.00),(19,'QR304',4,'DOH','JFK',350,70000.00),(20,'QR305',4,'DOH','FRA',320,42000.00),(21,'SQ401',5,'SIN','DEL',300,26000.00),(22,'SQ402',5,'SIN','BOM',300,25000.00),(23,'SQ403',5,'SIN','SYD',300,36000.00),(24,'SQ404',5,'SIN','HND',300,28000.00),(25,'SQ405',5,'SIN','LHR',350,56000.00),(26,'BA501',6,'LHR','DEL',300,45000.00),(27,'BA502',6,'LHR','JFK',320,52000.00),(28,'BA503',6,'LHR','DXB',300,39000.00),(29,'BA504',6,'LHR','FRA',220,18000.00),(30,'BA505',6,'LHR','AMS',220,17000.00),(31,'LH601',7,'FRA','DEL',300,43000.00),(32,'LH602',7,'FRA','LHR',220,19000.00),(33,'LH603',7,'FRA','JFK',320,54000.00),(34,'LH604',7,'FRA','DXB',280,36000.00),(35,'LH605',7,'FRA','SIN',300,46000.00),(36,'EY701',8,'AUH','DEL',300,24000.00),(37,'EY702',8,'AUH','BOM',300,23000.00),(38,'EY703',8,'AUH','LHR',350,47000.00),(39,'EY704',8,'AUH','JFK',350,71000.00),(40,'EY705',8,'AUH','SYD',320,68000.00),(41,'TK801',9,'IST','DEL',280,26000.00),(42,'TK802',9,'IST','LHR',300,32000.00),(43,'TK803',9,'IST','FRA',250,21000.00),(44,'TK804',9,'IST','JFK',330,61000.00),(45,'TK805',9,'IST','DXB',240,22000.00),(46,'CX901',10,'HKG','SIN',280,18000.00),(47,'CX902',10,'HKG','HND',300,22000.00),(48,'CX903',10,'HKG','SYD',320,42000.00),(49,'CX904',10,'HKG','LHR',350,52000.00),(50,'CX905',10,'HKG','JFK',350,69000.00),(51,'QF1001',11,'SYD','SIN',300,34000.00),(52,'QF1002',11,'SYD','LAX',350,78000.00),(53,'QF1003',11,'SYD','HND',300,42000.00),(54,'QF1004',11,'SYD','AKL',220,18000.00),(55,'QF1005',11,'SYD','DXB',320,69000.00),(56,'AA1101',12,'JFK','LAX',320,22000.00),(57,'AA1102',12,'JFK','ORD',250,14000.00),(58,'AA1103',12,'JFK','DFW',280,18000.00),(59,'AA1104',12,'LAX','SFO',180,8000.00),(60,'AA1105',12,'LAX','HND',320,65000.00),(61,'DL1201',13,'JFK','YYZ',250,15000.00),(62,'DL1202',13,'JFK','AMS',300,52000.00),(63,'DL1203',13,'LAX','SYD',350,82000.00),(64,'DL1204',13,'ORD','LHR',320,56000.00),(65,'DL1205',13,'DFW','MEX',220,17000.00),(66,'UA1301',14,'SFO','JFK',320,23000.00),(67,'UA1302',14,'SFO','LHR',320,59000.00),(68,'UA1303',14,'ORD','FRA',300,47000.00),(69,'UA1304',14,'LAX','HKG',320,62000.00),(70,'UA1305',14,'JFK','YVR',220,15000.00),(71,'AF1401',15,'CDG','DEL',300,43000.00),(72,'AF1402',15,'CDG','JFK',320,51000.00),(73,'AF1403',15,'CDG','FCO',220,16000.00),(74,'AF1404',15,'CDG','MAD',220,17000.00),(75,'AF1405',15,'CDG','DXB',300,39000.00),(76,'KL1501',16,'AMS','DEL',300,42000.00),(77,'KL1502',16,'AMS','JFK',320,50000.00),(78,'KL1503',16,'AMS','DXB',300,38000.00),(79,'KL1504',16,'AMS','SIN',300,46000.00),(80,'KL1505',16,'AMS','FCO',220,17000.00),(81,'LX1601',17,'ZRH','LHR',220,18000.00),(82,'LX1602',17,'ZRH','DEL',300,43000.00),(83,'LX1603',17,'ZRH','JFK',320,52000.00),(84,'LX1604',17,'ZRH','DXB',300,39000.00),(85,'LX1605',17,'ZRH','FRA',220,16000.00),(86,'VS1701',18,'LHR','JFK',320,53000.00),(87,'VS1702',18,'LHR','DEL',300,44000.00),(88,'VS1703',18,'LHR','DXB',300,38000.00),(89,'VS1704',18,'LHR','HKG',320,61000.00),(90,'VS1705',18,'LHR','SIN',320,49000.00),(91,'JL1801',19,'HND','SIN',300,28000.00),(92,'JL1802',19,'HND','ICN',220,17000.00),(93,'JL1803',19,'HND','SYD',320,45000.00),(94,'JL1804',19,'HND','JFK',350,72000.00),(95,'JL1805',19,'HND','DEL',300,42000.00),(96,'NH1901',20,'HND','LAX',320,70000.00),(97,'NH1902',20,'HND','BKK',300,26000.00),(98,'NH1903',20,'HND','KUL',280,23000.00),(99,'NH1904',20,'HND','PEK',280,21000.00),(100,'NH1905',20,'HND','DXB',320,48000.00);
/*!40000 ALTER TABLE `flights` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `passengers`
--

DROP TABLE IF EXISTS `passengers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passengers` (
  `passenger_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `age` tinyint unsigned NOT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `email` varchar(100) NOT NULL,
  `loyalty_member` tinyint(1) DEFAULT '0',
  `nationality` varchar(50) NOT NULL,
  PRIMARY KEY (`passenger_id`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `passengers_chk_1` CHECK ((`age` between 0 and 99))
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passengers`
--

LOCK TABLES `passengers` WRITE;
/*!40000 ALTER TABLE `passengers` DISABLE KEYS */;
INSERT INTO `passengers` VALUES (1,'Aarav','Sharma',24,'Male','aarav.sharma@gmail.com',1,'Indian'),(2,'Emma','Watson',32,'Female','emma.watson@gmail.com',0,'British'),(3,'Mohammed','Ali',38,'Male','mohammed.ali@gmail.com',1,'Emirati'),(4,'John','Smith',41,'Male','john.smith@gmail.com',0,'American'),(5,'Ananya','Iyer',27,'Female','ananya.iyer@gmail.com',1,'Indian'),(6,'Liam','Brown',29,'Male','liam.brown@gmail.com',0,'Australian'),(7,'Sophia','Miller',26,'Female','sophia.miller@gmail.com',1,'Canadian'),(8,'Daniel','Wilson',35,'Male','daniel.wilson@gmail.com',0,'British'),(9,'Olivia','Taylor',31,'Female','olivia.taylor@gmail.com',1,'American'),(10,'Noah','Davis',22,'Male','noah.davis@gmail.com',0,'American'),(11,'Haruto','Tanaka',28,'Male','haruto.tanaka@gmail.com',1,'Japanese'),(12,'Yuki','Sato',25,'Female','yuki.sato@gmail.com',0,'Japanese'),(13,'Min','Kim',30,'Female','min.kim@gmail.com',1,'South Korean'),(14,'Jihoon','Park',33,'Male','jihoon.park@gmail.com',0,'South Korean'),(15,'Wei','Zhang',36,'Male','wei.zhang@gmail.com',1,'Chinese'),(16,'Mei','Lin',24,'Female','mei.lin@gmail.com',0,'Chinese'),(17,'Carlos','Garcia',40,'Male','carlos.garcia@gmail.com',1,'Spanish'),(18,'Maria','Lopez',34,'Female','maria.lopez@gmail.com',0,'Spanish'),(19,'Ahmed','Hassan',45,'Male','ahmed.hassan@gmail.com',1,'Egyptian'),(20,'Fatima','Khan',29,'Female','fatima.khan@gmail.com',1,'Indian'),(21,'Rohan','Verma',26,'Male','rohan.verma@gmail.com',0,'Indian'),(22,'Priya','Patel',23,'Female','priya.patel@gmail.com',1,'Indian'),(23,'Lucas','Martin',37,'Male','lucas.martin@gmail.com',0,'French'),(24,'Chloe','Dubois',28,'Female','chloe.dubois@gmail.com',1,'French'),(25,'Ethan','Johnson',39,'Male','ethan.johnson@gmail.com',0,'Canadian'),(26,'Aisha','Rahman',31,'Female','aisha.rahman@gmail.com',1,'Bangladeshi'),(27,'Omar','Farooq',42,'Male','omar.farooq@gmail.com',0,'Pakistani'),(28,'Sara','Ahmed',27,'Female','sara.ahmed@gmail.com',1,'Emirati'),(29,'Ali','Khan',35,'Male','ali.khan@gmail.com',1,'Pakistani'),(30,'Zara','Iqbal',24,'Female','zara.iqbal@gmail.com',0,'Pakistani'),(31,'David','Miller',46,'Male','david.miller@gmail.com',1,'American'),(32,'Emily','Clark',33,'Female','emily.clark@gmail.com',0,'American'),(33,'James','Anderson',29,'Male','james.anderson@gmail.com',1,'Canadian'),(34,'Charlotte','Hall',26,'Female','charlotte.hall@gmail.com',0,'British'),(35,'Benjamin','Scott',38,'Male','benjamin.scott@gmail.com',1,'Australian'),(36,'Aditi','Sharma',22,'Female','aditi.sharma@gmail.com',1,'Indian'),(37,'Rahul','Singh',28,'Male','rahul.singh@gmail.com',0,'Indian'),(38,'Karan','Malhotra',36,'Male','karan.malhotra@gmail.com',1,'Indian'),(39,'Neha','Gupta',25,'Female','neha.gupta@gmail.com',1,'Indian'),(40,'Sneha','Kapoor',30,'Female','sneha.kapoor@gmail.com',0,'Indian'),(41,'Vikas','Yadav',34,'Male','vikas.yadav@gmail.com',1,'Indian'),(42,'Nikhil','Joshi',27,'Male','nikhil.joshi@gmail.com',0,'Indian'),(43,'Meera','Nair',32,'Female','meera.nair@gmail.com',1,'Indian'),(44,'Arjun','Reddy',29,'Male','arjun.reddy@gmail.com',0,'Indian'),(45,'Divya','Menon',31,'Female','divya.menon@gmail.com',1,'Indian'),(46,'Chen','Wei',37,'Male','chen.wei@gmail.com',1,'Chinese'),(47,'Li','Xiao',24,'Female','li.xiao@gmail.com',0,'Chinese'),(48,'Hiroshi','Yamada',41,'Male','hiroshi.yamada@gmail.com',1,'Japanese'),(49,'Aiko','Suzuki',28,'Female','aiko.suzuki@gmail.com',1,'Japanese'),(50,'Jisoo','Lee',30,'Female','jisoo.lee@gmail.com',0,'South Korean'),(51,'Minho','Choi',33,'Male','minho.choi@gmail.com',1,'South Korean'),(52,'Nur','Aisyah',26,'Female','nur.aisyah@gmail.com',0,'Malaysian'),(53,'Ahmad','Razak',39,'Male','ahmad.razak@gmail.com',1,'Malaysian'),(54,'Siti','Noor',23,'Female','siti.noor@gmail.com',0,'Malaysian'),(55,'Tan','Jun',35,'Male','tan.jun@gmail.com',1,'Singaporean'),(56,'Rachel','Green',34,'Female','rachel.green@gmail.com',1,'American'),(57,'Ross','Geller',37,'Male','ross.geller@gmail.com',0,'American'),(58,'Monica','Geller',35,'Female','monica.geller@gmail.com',1,'American'),(59,'Chandler','Bing',36,'Male','chandler.bing@gmail.com',1,'American'),(60,'Joey','Tribbiani',34,'Male','joey.tribbiani@gmail.com',0,'American'),(61,'Phoebe','Buffay',33,'Female','phoebe.buffay@gmail.com',1,'American'),(62,'Michael','Jordan',45,'Male','michael.jordan@gmail.com',1,'American'),(63,'Robert','King',38,'Male','robert.king@gmail.com',0,'Canadian'),(64,'Anna','White',27,'Female','anna.white@gmail.com',1,'Canadian'),(65,'Thomas','Moore',40,'Male','thomas.moore@gmail.com',0,'British'),(66,'Laura','Hill',29,'Female','laura.hill@gmail.com',1,'British'),(67,'George','Walker',43,'Male','george.walker@gmail.com',0,'British'),(68,'Oliver','Young',28,'Male','oliver.young@gmail.com',1,'Australian'),(69,'Amelia','King',26,'Female','amelia.king@gmail.com',0,'Australian'),(70,'Jack','Turner',31,'Male','jack.turner@gmail.com',1,'New Zealander'),(71,'Sophie','Adams',24,'Female','sophie.adams@gmail.com',0,'New Zealander'),(72,'Henry','Evans',39,'Male','henry.evans@gmail.com',1,'Irish'),(73,'Grace','Collins',28,'Female','grace.collins@gmail.com',0,'Irish'),(74,'Louis','Martin',42,'Male','louis.martin@gmail.com',1,'French'),(75,'Camille','Bernard',30,'Female','camille.bernard@gmail.com',1,'French'),(76,'Marco','Rossi',36,'Male','marco.rossi@gmail.com',1,'Italian'),(77,'Giulia','Ferrari',29,'Female','giulia.ferrari@gmail.com',0,'Italian'),(78,'Carlos','Sanchez',41,'Male','carlos.sanchez@gmail.com',1,'Spanish'),(79,'Isabella','Ruiz',25,'Female','isabella.ruiz@gmail.com',0,'Spanish'),(80,'Hans','Muller',44,'Male','hans.muller@gmail.com',1,'German'),(81,'Emma','Schmidt',31,'Female','emma.schmidt@gmail.com',1,'German'),(82,'Peter','Novak',35,'Male','peter.novak@gmail.com',0,'Swiss'),(83,'Julia','Meier',27,'Female','julia.meier@gmail.com',1,'Swiss'),(84,'Ahmed','Omar',38,'Male','ahmed.omar@gmail.com',1,'Egyptian'),(85,'Noura','Saeed',29,'Female','noura.saeed@gmail.com',0,'Emirati'),(86,'Yousef','Alamri',34,'Male','yousef.alamri@gmail.com',1,'Saudi'),(87,'Layla','Hassan',26,'Female','layla.hassan@gmail.com',0,'Saudi'),(88,'Hassan','Ali',32,'Male','hassan.ali@gmail.com',1,'Omani'),(89,'Mariam','Salim',24,'Female','mariam.salim@gmail.com',0,'Omani'),(90,'Samuel','Brown',37,'Male','samuel.brown@gmail.com',1,'South African'),(91,'Olivia','Wilson',28,'Female','olivia.wilson@gmail.com',0,'South African'),(92,'Daniel','Silva',33,'Male','daniel.silva@gmail.com',1,'Brazilian'),(93,'Fernanda','Costa',27,'Female','fernanda.costa@gmail.com',1,'Brazilian'),(94,'Mateo','Lopez',30,'Male','mateo.lopez@gmail.com',0,'Mexican'),(95,'Valeria','Gomez',25,'Female','valeria.gomez@gmail.com',1,'Mexican'),(96,'Diego','Ramirez',36,'Male','diego.ramirez@gmail.com',0,'Argentinian'),(97,'Sofia','Fernandez',29,'Female','sofia.fernandez@gmail.com',1,'Argentinian'),(98,'Lucas','Pereira',40,'Male','lucas.pereira@gmail.com',1,'Brazilian'),(99,'Natalie','Wood',31,'Female','natalie.wood@gmail.com',0,'Canadian'),(100,'Victor','Hugo',45,'Male','victor.hugo@gmail.com',1,'French');
/*!40000 ALTER TABLE `passengers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int NOT NULL,
  `payment_date` date NOT NULL,
  `payment_method` varchar(30) DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`),
  CONSTRAINT `payments_chk_1` CHECK ((`payment_method` in (_utf8mb4'UPI',_utf8mb4'Credit Card',_utf8mb4'Debit Card',_utf8mb4'Net Banking',_utf8mb4'Wallet'))),
  CONSTRAINT `payments_chk_2` CHECK ((`payment_status` in (_utf8mb4'Paid',_utf8mb4'Pending',_utf8mb4'Failed',_utf8mb4'Refunded')))
) ENGINE=InnoDB AUTO_INCREMENT=352 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,'2026-07-01','UPI','Paid',NULL),(2,2,'2026-07-02','Credit Card','Paid',NULL),(3,3,'2026-07-03','Debit Card','Paid',NULL),(4,4,'2026-07-03','Net Banking','Paid',NULL),(5,5,'2026-07-04','Wallet','Paid',NULL),(6,6,'2026-07-05','UPI','Paid',NULL),(7,7,'2026-07-05','Credit Card','Paid',NULL),(8,8,'2026-07-06','Debit Card','Paid',NULL),(9,9,'2026-07-07','Wallet','Paid',NULL),(10,10,'2026-07-07','UPI','Paid',NULL),(11,11,'2026-07-08','Credit Card','Paid',NULL),(12,12,'2026-07-08','Net Banking','Paid',NULL),(13,13,'2026-07-09','Debit Card','Paid',NULL),(14,14,'2026-07-09','UPI','Pending',NULL),(15,15,'2026-07-10','Wallet','Paid',NULL),(16,16,'2026-07-10','Credit Card','Paid',NULL),(17,17,'2026-07-11','Debit Card','Paid',NULL),(18,18,'2026-07-11','Net Banking','Paid',NULL),(19,19,'2026-07-12','UPI','Paid',NULL),(20,20,'2026-07-12','Wallet','Refunded',NULL),(21,21,'2026-07-13','Credit Card','Paid',NULL),(22,22,'2026-07-13','Debit Card','Paid',NULL),(23,23,'2026-07-14','Net Banking','Paid',NULL),(24,24,'2026-07-14','Wallet','Paid',NULL),(25,25,'2026-07-15','UPI','Paid',NULL),(26,26,'2026-07-15','Credit Card','Paid',NULL),(27,27,'2026-07-16','Debit Card','Paid',NULL),(28,28,'2026-07-16','Wallet','Pending',NULL),(29,29,'2026-07-17','UPI','Paid',NULL),(30,30,'2026-07-17','Credit Card','Paid',NULL),(31,31,'2026-07-18','Debit Card','Paid',NULL),(32,32,'2026-07-18','Net Banking','Paid',NULL),(33,33,'2026-07-19','Wallet','Paid',NULL),(34,34,'2026-07-19','UPI','Paid',NULL),(35,35,'2026-07-20','Credit Card','Paid',NULL),(36,36,'2026-07-20','Debit Card','Refunded',NULL),(37,37,'2026-07-21','UPI','Paid',NULL),(38,38,'2026-07-21','Wallet','Paid',NULL),(39,39,'2026-07-22','Net Banking','Paid',NULL),(40,40,'2026-07-22','Credit Card','Paid',NULL),(41,41,'2026-07-23','Debit Card','Paid',NULL),(42,42,'2026-07-23','Wallet','Pending',NULL),(43,43,'2026-07-24','UPI','Paid',NULL),(44,44,'2026-07-24','Credit Card','Paid',NULL),(45,45,'2026-07-25','Net Banking','Paid',NULL),(46,46,'2026-07-25','Debit Card','Paid',NULL),(47,47,'2026-07-26','Wallet','Paid',NULL),(48,48,'2026-07-26','UPI','Refunded',NULL),(49,49,'2026-07-27','Credit Card','Paid',NULL),(50,50,'2026-07-27','Debit Card','Paid',NULL),(51,51,'2026-07-28','Wallet','Paid',NULL),(52,52,'2026-07-28','UPI','Paid',NULL),(53,53,'2026-07-29','Credit Card','Paid',NULL),(54,54,'2026-07-29','Net Banking','Pending',NULL),(55,55,'2026-07-30','Debit Card','Paid',NULL),(56,56,'2026-07-30','Wallet','Paid',NULL),(57,57,'2026-07-31','UPI','Paid',NULL),(58,58,'2026-07-31','Credit Card','Paid',NULL),(59,59,'2026-08-01','Debit Card','Refunded',NULL),(60,60,'2026-08-01','Net Banking','Paid',NULL),(61,61,'2026-08-02','Wallet','Paid',NULL),(62,62,'2026-08-02','UPI','Paid',NULL),(63,63,'2026-08-03','Credit Card','Paid',NULL),(64,64,'2026-08-03','Debit Card','Paid',NULL),(65,65,'2026-08-04','Net Banking','Pending',NULL),(66,66,'2026-08-04','Wallet','Paid',NULL),(67,67,'2026-08-05','UPI','Paid',NULL),(68,68,'2026-08-05','Credit Card','Paid',NULL),(69,69,'2026-08-06','Debit Card','Paid',NULL),(70,70,'2026-08-06','Wallet','Paid',NULL),(71,71,'2026-08-07','UPI','Paid',NULL),(72,72,'2026-08-07','Credit Card','Paid',NULL),(73,73,'2026-08-08','Net Banking','Paid',NULL),(74,74,'2026-08-08','Debit Card','Refunded',NULL),(75,75,'2026-08-09','Wallet','Paid',NULL),(76,1,'2026-07-01','UPI','Paid',NULL),(77,2,'2026-07-02','Credit Card','Paid',NULL),(78,3,'2026-07-03','Debit Card','Paid',NULL),(79,4,'2026-07-03','Net Banking','Paid',NULL),(80,5,'2026-07-04','Wallet','Paid',NULL),(81,6,'2026-07-05','UPI','Paid',NULL),(82,7,'2026-07-05','Credit Card','Paid',NULL),(83,8,'2026-07-06','Debit Card','Paid',NULL),(84,9,'2026-07-07','Wallet','Paid',NULL),(85,10,'2026-07-07','UPI','Paid',NULL),(86,11,'2026-07-08','Credit Card','Paid',NULL),(87,12,'2026-07-08','Net Banking','Paid',NULL),(88,13,'2026-07-09','Debit Card','Paid',NULL),(89,14,'2026-07-09','UPI','Pending',NULL),(90,15,'2026-07-10','Wallet','Paid',NULL),(91,16,'2026-07-10','Credit Card','Paid',NULL),(92,17,'2026-07-11','Debit Card','Paid',NULL),(93,18,'2026-07-11','Net Banking','Paid',NULL),(94,19,'2026-07-12','UPI','Paid',NULL),(95,20,'2026-07-12','Wallet','Refunded',NULL),(96,21,'2026-07-13','Credit Card','Paid',NULL),(97,22,'2026-07-13','Debit Card','Paid',NULL),(98,23,'2026-07-14','Net Banking','Paid',NULL),(99,24,'2026-07-14','Wallet','Paid',NULL),(100,25,'2026-07-15','UPI','Paid',NULL),(101,26,'2026-07-15','Credit Card','Paid',NULL),(102,27,'2026-07-16','Debit Card','Paid',NULL),(103,28,'2026-07-16','Wallet','Pending',NULL),(104,29,'2026-07-17','UPI','Paid',NULL),(105,30,'2026-07-17','Credit Card','Paid',NULL),(106,31,'2026-07-18','Debit Card','Paid',NULL),(107,32,'2026-07-18','Net Banking','Paid',NULL),(108,33,'2026-07-19','Wallet','Paid',NULL),(109,34,'2026-07-19','UPI','Paid',NULL),(110,35,'2026-07-20','Credit Card','Paid',NULL),(111,36,'2026-07-20','Debit Card','Refunded',NULL),(112,37,'2026-07-21','UPI','Paid',NULL),(113,38,'2026-07-21','Wallet','Paid',NULL),(114,39,'2026-07-22','Net Banking','Paid',NULL),(115,40,'2026-07-22','Credit Card','Paid',NULL),(116,41,'2026-07-23','Debit Card','Paid',NULL),(117,42,'2026-07-23','Wallet','Pending',NULL),(118,43,'2026-07-24','UPI','Paid',NULL),(119,44,'2026-07-24','Credit Card','Paid',NULL),(120,45,'2026-07-25','Net Banking','Paid',NULL),(121,46,'2026-07-25','Debit Card','Paid',NULL),(122,47,'2026-07-26','Wallet','Paid',NULL),(123,48,'2026-07-26','UPI','Refunded',NULL),(124,49,'2026-07-27','Credit Card','Paid',NULL),(125,50,'2026-07-27','Debit Card','Paid',NULL),(126,51,'2026-07-28','Wallet','Paid',NULL),(127,52,'2026-07-28','UPI','Paid',NULL),(128,53,'2026-07-29','Credit Card','Paid',NULL),(129,54,'2026-07-29','Net Banking','Pending',NULL),(130,55,'2026-07-30','Debit Card','Paid',NULL),(131,56,'2026-07-30','Wallet','Paid',NULL),(132,57,'2026-07-31','UPI','Paid',NULL),(133,58,'2026-07-31','Credit Card','Paid',NULL),(134,59,'2026-08-01','Debit Card','Refunded',NULL),(135,60,'2026-08-01','Net Banking','Paid',NULL),(136,61,'2026-08-02','Wallet','Paid',NULL),(137,62,'2026-08-02','UPI','Paid',NULL),(138,63,'2026-08-03','Credit Card','Paid',NULL),(139,64,'2026-08-03','Debit Card','Paid',NULL),(140,65,'2026-08-04','Net Banking','Pending',NULL),(141,66,'2026-08-04','Wallet','Paid',NULL),(142,67,'2026-08-05','UPI','Paid',NULL),(143,68,'2026-08-05','Credit Card','Paid',NULL),(144,69,'2026-08-06','Debit Card','Paid',NULL),(145,70,'2026-08-06','Wallet','Paid',NULL),(146,71,'2026-08-07','UPI','Paid',NULL),(147,72,'2026-08-07','Credit Card','Paid',NULL),(148,73,'2026-08-08','Net Banking','Paid',NULL),(149,74,'2026-08-08','Debit Card','Refunded',NULL),(150,75,'2026-08-09','Wallet','Paid',NULL),(151,76,'2026-08-09','UPI','Paid',NULL),(152,77,'2026-08-10','Credit Card','Paid',NULL),(153,78,'2026-08-10','Debit Card','Paid',NULL),(154,79,'2026-08-11','Wallet','Paid',NULL),(155,80,'2026-08-11','Net Banking','Paid',NULL),(156,81,'2026-08-12','UPI','Pending',NULL),(157,82,'2026-08-12','Credit Card','Paid',NULL),(158,83,'2026-08-13','Debit Card','Paid',NULL),(159,84,'2026-08-13','Wallet','Refunded',NULL),(160,85,'2026-08-14','Net Banking','Paid',NULL),(161,86,'2026-08-14','UPI','Paid',NULL),(162,87,'2026-08-15','Credit Card','Paid',NULL),(163,88,'2026-08-15','Debit Card','Paid',NULL),(164,89,'2026-08-16','Wallet','Paid',NULL),(165,90,'2026-08-16','Net Banking','Pending',NULL),(166,91,'2026-08-17','UPI','Paid',NULL),(167,92,'2026-08-17','Credit Card','Paid',NULL),(168,93,'2026-08-18','Debit Card','Refunded',NULL),(169,94,'2026-08-18','Wallet','Paid',NULL),(170,95,'2026-08-19','Net Banking','Paid',NULL),(171,96,'2026-08-19','UPI','Paid',NULL),(172,97,'2026-08-20','Credit Card','Paid',NULL),(173,98,'2026-08-20','Debit Card','Paid',NULL),(174,99,'2026-08-21','Wallet','Paid',NULL),(175,100,'2026-08-21','Net Banking','Paid',NULL),(176,101,'2026-08-22','UPI','Pending',NULL),(177,102,'2026-08-22','Credit Card','Paid',NULL),(178,103,'2026-08-23','Debit Card','Paid',NULL),(179,104,'2026-08-23','Wallet','Paid',NULL),(180,105,'2026-08-24','Net Banking','Refunded',NULL),(181,106,'2026-08-24','UPI','Paid',NULL),(182,107,'2026-08-25','Credit Card','Paid',NULL),(183,108,'2026-08-25','Debit Card','Paid',NULL),(184,109,'2026-08-26','Wallet','Paid',NULL),(185,110,'2026-08-26','Net Banking','Paid',NULL),(186,111,'2026-08-27','UPI','Paid',NULL),(187,112,'2026-08-27','Credit Card','Pending',NULL),(188,113,'2026-08-28','Debit Card','Paid',NULL),(189,114,'2026-08-28','Wallet','Paid',NULL),(190,115,'2026-08-29','Net Banking','Paid',NULL),(191,116,'2026-08-29','UPI','Refunded',NULL),(192,117,'2026-08-30','Credit Card','Paid',NULL),(193,118,'2026-08-30','Debit Card','Paid',NULL),(194,119,'2026-08-31','Wallet','Paid',NULL),(195,120,'2026-08-31','Net Banking','Paid',NULL),(196,121,'2026-09-01','UPI','Paid',NULL),(197,122,'2026-09-01','Credit Card','Paid',NULL),(198,123,'2026-09-02','Debit Card','Pending',NULL),(199,124,'2026-09-02','Wallet','Paid',NULL),(200,125,'2026-09-03','Net Banking','Paid',NULL),(201,126,'2026-09-03','UPI','Paid',NULL),(202,127,'2026-09-04','Credit Card','Paid',NULL),(203,128,'2026-09-04','Debit Card','Refunded',NULL),(204,129,'2026-09-05','Wallet','Paid',NULL),(205,130,'2026-09-05','Net Banking','Paid',NULL),(206,131,'2026-09-06','UPI','Paid',NULL),(207,132,'2026-09-06','Credit Card','Paid',NULL),(208,133,'2026-09-07','Debit Card','Paid',NULL),(209,134,'2026-09-07','Wallet','Pending',NULL),(210,135,'2026-09-08','Net Banking','Paid',NULL),(211,136,'2026-09-08','UPI','Paid',NULL),(212,137,'2026-09-09','Credit Card','Paid',NULL),(213,138,'2026-09-09','Debit Card','Paid',NULL),(214,139,'2026-09-10','Wallet','Refunded',NULL),(215,140,'2026-09-10','Net Banking','Paid',NULL),(216,141,'2026-09-11','UPI','Paid',NULL),(217,142,'2026-09-11','Credit Card','Paid',NULL),(218,143,'2026-09-12','Debit Card','Paid',NULL),(219,144,'2026-09-12','Wallet','Paid',NULL),(220,145,'2026-09-13','Net Banking','Pending',NULL),(221,146,'2026-09-13','UPI','Paid',NULL),(222,147,'2026-09-14','Credit Card','Paid',NULL),(223,148,'2026-09-14','Debit Card','Paid',NULL),(224,149,'2026-09-15','Wallet','Paid',NULL),(225,150,'2026-09-15','Net Banking','Refunded',NULL);
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_airline_revenue`
--

DROP TABLE IF EXISTS `vw_airline_revenue`;
/*!50001 DROP VIEW IF EXISTS `vw_airline_revenue`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_airline_revenue` AS SELECT 
 1 AS `airline_name`,
 1 AS `Total_Revenue`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_booking_details`
--

DROP TABLE IF EXISTS `vw_booking_details`;
/*!50001 DROP VIEW IF EXISTS `vw_booking_details`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_booking_details` AS SELECT 
 1 AS `booking_id`,
 1 AS `first_name`,
 1 AS `last_name`,
 1 AS `flight_number`,
 1 AS `travel_date`,
 1 AS `seat_class`,
 1 AS `ticket_price_paid`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_passenger_spending`
--

DROP TABLE IF EXISTS `vw_passenger_spending`;
/*!50001 DROP VIEW IF EXISTS `vw_passenger_spending`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_passenger_spending` AS SELECT 
 1 AS `passenger_id`,
 1 AS `first_name`,
 1 AS `last_name`,
 1 AS `age`,
 1 AS `nationality`,
 1 AS `Total_Spent`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vw_airline_revenue`
--

/*!50001 DROP VIEW IF EXISTS `vw_airline_revenue`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_airline_revenue` AS select `a`.`airline_name` AS `airline_name`,sum(`b`.`ticket_price_paid`) AS `Total_Revenue` from ((`airlines` `a` join `flights` `f` on((`a`.`airline_id` = `f`.`airline_id`))) join `bookings` `b` on((`f`.`flight_id` = `b`.`flight_id`))) group by `a`.`airline_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_booking_details`
--

/*!50001 DROP VIEW IF EXISTS `vw_booking_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_booking_details` AS select `b`.`booking_id` AS `booking_id`,`p`.`first_name` AS `first_name`,`p`.`last_name` AS `last_name`,`f`.`flight_number` AS `flight_number`,`b`.`travel_date` AS `travel_date`,`b`.`seat_class` AS `seat_class`,`b`.`ticket_price_paid` AS `ticket_price_paid` from ((`bookings` `b` join `passengers` `p` on((`b`.`passenger_id` = `p`.`passenger_id`))) join `flights` `f` on((`b`.`flight_id` = `f`.`flight_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_passenger_spending`
--

/*!50001 DROP VIEW IF EXISTS `vw_passenger_spending`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_passenger_spending` AS select `p`.`passenger_id` AS `passenger_id`,`p`.`first_name` AS `first_name`,`p`.`last_name` AS `last_name`,`p`.`age` AS `age`,`p`.`nationality` AS `nationality`,sum(`b`.`ticket_price_paid`) AS `Total_Spent` from (`passengers` `p` join `bookings` `b` on((`p`.`passenger_id` = `b`.`passenger_id`))) group by `p`.`passenger_id`,`p`.`first_name`,`p`.`last_name`,`p`.`age`,`p`.`nationality` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-12  8:50:47
