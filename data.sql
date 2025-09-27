-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommee
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `admindata`
--

DROP TABLE IF EXISTS `admindata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admindata` (
  `adminid` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `phone_no` varchar(10) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `password` varbinary(255) DEFAULT NULL,
  `agreed` enum('on','off') DEFAULT NULL,
  `address` varchar(50) DEFAULT NULL,
  `profile_img` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`adminid`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone_no` (`phone_no`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admindata`
--

LOCK TABLES `admindata` WRITE;
/*!40000 ALTER TABLE `admindata` DISABLE KEYS */;
INSERT INTO `admindata` VALUES (3,'anusha Baditha','1212121212','anusha@codegnan.com',_binary '$2b$12$dAQHp7lqaSUXT8qIy/fSIeKP/cAZyzB1z/T5vJRJv4JslblpWbeOe','on','vijayawada pb siddhartha nagar ','E4aD9k.png');
/*!40000 ALTER TABLE `admindata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `itemid` binary(16) NOT NULL,
  `item_name` text NOT NULL,
  `item_description` longtext,
  `price` decimal(20,4) DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `category` enum('Home appliances','electronics','fashion','sports','grocery') DEFAULT NULL,
  `item_image` varchar(15) DEFAULT NULL,
  `added_by` int unsigned DEFAULT NULL,
  PRIMARY KEY (`itemid`),
  KEY `added_by` (`added_by`),
  CONSTRAINT `items_ibfk_1` FOREIGN KEY (`added_by`) REFERENCES `admindata` (`adminid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES (_binary 'J\0oîw\ûñ #Lê]\Ê','Lymio Shirt for Men|| Regular Fit Shirt for Men|| Men Stylish Shirt (Tiedite-Shirt)','Material compositionCotton Blend\r\nFit typeRegular Fit\r\nSleeve typeHalf Sleeve\r\nCollar styleSpread Collar\r\nNeck styleCollared Neck\r\nStyleClassic\r\nCountry of OriginIndia',450.0000,4000,'fashion','C9bP7e.jpg',3),(_binary '-\ÂZîv\ûñ #Lê]\Ê','boAt Rockerz 113 (2025 Launch), 40 Hrs Playback, Dual Pair, Fast Charge, Enx Tech, Low Latency, Magnetic Buds, Bluetooth Neckband, Wireless with Mic in Ear Earphones(Active Black)','\r\nBrand	boAt\r\nColour	Active Black\r\nEar Placement	In Ear\r\nForm Factor	In Ear\r\nNoise Control	Environmental Noise Cancellation',799.0000,2000,'electronics','N2iR4v.jpg',3),(_binary '//˝îw\ûñ #Lê]\Ê','Tata Sampann Organic Unpolished Chana Dal, 1kg','Brand	Tata Sampann\r\nItem Weight	1000 Grams\r\nSpeciality	Organic\r\nItem Form	Granule\r\nDiet Type	Vegan\r\nPackage Weight	0.96 Kilograms\r\nVariety	Chickpeas\r\nManufacturer	Tata Sampann\r\nNet Quantity	1000.0 gram',150.0000,2300,'grocery','C5lT5h.jpg',3),(_binary 'áùb<îv\ûñ #Lê]\Ê','Panasonic 23L Convection Microwave Oven(NN-CT353BFDG,Black Mirror, 360¬∞ Heat Wrap, Magic Grill)','Eligible for Free Open Box Inspection Details \r\nBrand	Panasonic\r\nProduct Dimensions	40.5D x 48.6W x 29.2H Centimeters\r\nColour	Black Mirror\r\nCapacity	23 litres\r\nSpecial Feature	Auto',10590.0000,26000,'electronics','Z7bU2i.jpg',3),(_binary '»©\Î—îv\ûñ #Lê]\Ê','SAF Preety Floral Flower and Leaf in Cone Pot 3 Piece UV Textured Multi-Effect Self adheshive Painting 17 Inch X 17 Inch SANFHX141,Multicolour','\r\nSize	12 Inch\r\nProduct Dimensions	30.5L x 30.5W Centimeters\r\nItem Weight	350 Grams\r\nNumber of Items	3\r\nOrientation	screw cap\r\nShape	Hexagonal\r\nTheme	Floral\r\nRecommended Uses For Product	indoor\r\nFrame Type	Unframed\r\nWall art form	Painting',149.0000,456,'Home appliances','K1xX7o.jpg',3);
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `orderid` binary(30) NOT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `item_name` longtext,
  `quantity` int unsigned DEFAULT NULL,
  `total_amount` decimal(20,4) DEFAULT NULL,
  `order_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `item_image` varchar(20) DEFAULT NULL,
  `payment_by` int unsigned DEFAULT NULL,
  PRIMARY KEY (`orderid`),
  KEY `payment_by` (`payment_by`),
  KEY `itemid` (`itemid`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`payment_by`) REFERENCES `userdata` (`userid`) ON DELETE SET NULL,
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (_binary 'order_RLP45zI4mtEwob\0\0\0\0\0\0\0\0\0\0',_binary '-\ÂZîv\ûñ #Lê]\Ê','boAt Rockerz 113 (2025 Launch), 40 Hrs Playback, Dual Pair, Fast Charge, Enx Tech, Low Latency, Magnetic Buds, Bluetooth Neckband, Wireless with Mic in Ear Earphones(Active Black)',1,79900.0000,'2025-09-24 15:49:53','N2iR4v.jpg',1);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `review_id` int NOT NULL AUTO_INCREMENT,
  `review_text` text,
  `rating` enum('1','2','3','4','5') DEFAULT NULL,
  `itemid` binary(16) DEFAULT NULL,
  `userid` int unsigned DEFAULT NULL,
  `comment_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `review_title` text,
  PRIMARY KEY (`review_id`),
  KEY `itemid` (`itemid`),
  KEY `userid` (`userid`),
  CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`itemid`) REFERENCES `items` (`itemid`) ON DELETE SET NULL,
  CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`userid`) REFERENCES `userdata` (`userid`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,'sdfghjk','3',_binary '//˝îw\ûñ #Lê]\Ê',1,'2025-09-26 16:19:20','asdefrgtjk'),(2,'fggf','2',_binary 'J\0oîw\ûñ #Lê]\Ê',1,'2025-09-27 15:43:41','ghg');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `userdata`
--

DROP TABLE IF EXISTS `userdata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `userdata` (
  `userid` int unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `phone_no` varchar(10) DEFAULT NULL,
  `address` text,
  `usergender` enum('male','female') DEFAULT NULL,
  `useremail` varchar(50) NOT NULL,
  `password` varbinary(255) NOT NULL,
  PRIMARY KEY (`userid`),
  UNIQUE KEY `useremail` (`useremail`),
  UNIQUE KEY `phone_no` (`phone_no`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `userdata`
--

LOCK TABLES `userdata` WRITE;
/*!40000 ALTER TABLE `userdata` DISABLE KEYS */;
INSERT INTO `userdata` VALUES (1,'anusha','1234512345','vijayawada pb siddhartha nagar ','female','anusha@codegnan.com',_binary '$2b$12$.8TZUFAx9L.Sc1RtAWaENurRRAh6KH9Ev3Pks3Tmwr1wWW3tZ1lbm');
/*!40000 ALTER TABLE `userdata` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-27 15:54:05
