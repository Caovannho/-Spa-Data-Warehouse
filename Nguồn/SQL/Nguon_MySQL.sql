-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: beauty_db
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `appointment`
--

DROP TABLE IF EXISTS `appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment` (
  `appointmentID` int NOT NULL AUTO_INCREMENT,
  `Customer_customerID` int NOT NULL,
  `Employee_employeeID` int NOT NULL,
  `servicetype` int NOT NULL,
  `booktime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `starttime` datetime NOT NULL,
  PRIMARY KEY (`appointmentID`),
  KEY `fk_Customer_has_Employee_Employees1_idx` (`Employee_employeeID`),
  KEY `fk_Customer_has_Employee_Customer_idx` (`Customer_customerID`),
  KEY `fk_Appointment_Service1_idx` (`servicetype`),
  KEY `Appointment_booktime_idx` (`booktime`),
  KEY `Appointment_starttime_idx` (`starttime`),
  CONSTRAINT `fk_Appointment_Service1` FOREIGN KEY (`servicetype`) REFERENCES `service` (`serviceID`),
  CONSTRAINT `fk_Customers_has_Employees_Customers` FOREIGN KEY (`Customer_customerID`) REFERENCES `customer` (`customerID`),
  CONSTRAINT `fk_Customers_has_Employees_Employees1` FOREIGN KEY (`Employee_employeeID`) REFERENCES `employee` (`employeeID`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment`
--

LOCK TABLES `appointment` WRITE;
/*!40000 ALTER TABLE `appointment` DISABLE KEYS */;
INSERT INTO `appointment` VALUES (1,1,1,1,'2026-04-07 14:21:12','2022-04-19 12:30:00'),(2,2,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(3,3,1,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(4,4,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(5,5,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(6,6,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(7,7,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(8,8,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(9,9,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(10,10,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(11,11,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(12,1,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(13,12,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(14,5,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(15,13,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(16,14,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(17,15,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(18,16,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(19,17,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(20,18,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(21,2,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(22,19,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00'),(23,20,2,1,'2026-04-07 14:21:12','2022-05-21 12:30:00');
/*!40000 ALTER TABLE `appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `customerID` int NOT NULL AUTO_INCREMENT,
  `firstname` varchar(45) NOT NULL,
  `lastname` varchar(45) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`customerID`),
  KEY `Customer_firstname_lastname_idx` (`firstname`,`lastname`),
  CONSTRAINT `chk_phone_email_null` CHECK (((`phone` is not null) or (`email` is not null)))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'Mirka','Lestinen','0453217785','mirkkuu@outlook.com'),(2,'Pekka','Kirjavainen','0507833148',NULL),(3,'Marko','Pälvi','0509629577','marko.palvi@outlook.com'),(4,'Liisa','Laulavainen','0442955531','lissulaivavainen@gmail.com'),(5,'Kaja','Konttinen','0453159972','kaja.konttinen92@luukku.com'),(6,'Kaisa','Helminen','0458843215','kaisuli.helminen@gmail.com'),(7,'Vertti','Ovaskainen',NULL,'kikkakakkonen@gmail.com'),(8,'Laura','Ryhtinen','0456969421','laura.ryhtinen@outlook.com'),(9,'Unto','Ruotsalainen','0508263779','unto.ruotsalainen@windowslive.com'),(10,'Merja','Marjanen','0509873843','marjailija_73@gmail.com'),(11,'Vilma','Haavisto','0444626714','vilma_haavisto@outlook.com'),(12,'Kaisa','Kanto','0440102305','kaisa.kantooo@gmail.com'),(13,'Tiia','Tervanen','0455037625','tirkku@outlook.com'),(14,'Ari','Arohonka','0507410034','artsa.arohonka@gmail.com'),(15,'Mikko','Linkola',NULL,'mikkomallikas@luukku.com'),(16,'Pekka','Aario','0447657032','aario.kutsuu@gmail.com'),(17,'Lilli','Hiekkala','0502834759','lilli.hiekkala102@gmail.com'),(18,'Orvokki','Soini','0448087351','orvokki.soini@outlook.com'),(19,'Elina','Karikoski','0509182503','e.karikoski@gmail.com'),(20,'Aino','Ilvessalo','0505578801','aino.ilkku@outlook.com');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `employeeID` int NOT NULL AUTO_INCREMENT,
  `firstname` varchar(45) NOT NULL,
  `lastname` varchar(45) NOT NULL,
  `phone` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `street` varchar(45) NOT NULL,
  `zipcode` varchar(45) NOT NULL,
  `city` varchar(45) NOT NULL,
  `payrate` decimal(4,2) NOT NULL,
  PRIMARY KEY (`employeeID`),
  KEY `Employee_firstname_lastname_idx` (`firstname`,`lastname`),
  KEY `Employee_payrate_idx` (`payrate`),
  CONSTRAINT `chk_payrate` CHECK ((`payrate` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,'Marja','Tukkava','0507722822','marja.tukkava@gmail.com','Keskuskatu 1 B 4','44150','Äänekoski',11.50),(2,'Tino','Varvio','0447102039','tinozki@outlook.com','Ratakuja 7 A 7','40200','Jyväskylä',12.50),(3,'Venla','Tuisku','0501357901','venla.tuiskuu@gmail.com','Terveyskatu 3 as 2','44100','Äänekoski',12.76),(4,'Kirsikka','Oravanmäki','0406758410','oravanmäki_kirsikka@gmail.com','Piippulanmäki','40270','Jyväskylä',11.57),(5,'Hilma','Hipsukka','0404459923','hilma7777@luukku.com','Kauppakatu 1 C 6','44100','Äänekoski',13.10);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `productID` int NOT NULL AUTO_INCREMENT,
  `productname` varchar(128) NOT NULL,
  `manufacturer` varchar(128) NOT NULL,
  `stock` int NOT NULL,
  `productdescription` varchar(1024) NOT NULL,
  `category` int NOT NULL,
  `productprice` decimal(6,2) NOT NULL,
  `sellingprice` decimal(6,2) GENERATED ALWAYS AS (((`productprice` * 1.24) * 3.33)) VIRTUAL,
  PRIMARY KEY (`productID`),
  KEY `fk_Product_ProductGroup1_idx` (`category`),
  KEY `Product_stock_idx` (`stock`),
  KEY `Product_productprice_idx` (`productprice`),
  KEY `Product_sellingprice_idx` (`sellingprice`),
  CONSTRAINT `fk_Product_Productgroup1` FOREIGN KEY (`category`) REFERENCES `productgroup` (`productgroupID`),
  CONSTRAINT `chk_productprice` CHECK ((`productprice` >= 0)),
  CONSTRAINT `chk_stock` CHECK ((`stock` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` (`productID`, `productname`, `manufacturer`, `stock`, `productdescription`, `category`, `productprice`) VALUES (1,'DS Color Shampoo','Sim Sensitive',30,'Shampoo värjätyille hiuksille. Pidentää värin kestoa.',1,6.55),(2,'DS Color Conditioner','Sim Sensitive',25,'Hoitoaine värjätyille hiuksille. Pidentää värin kestoa.',1,6.55),(3,'DS Blond Shampoo','Sim Sensitive',30,'Sävyttävä shampoo luonnostaan vaaleille sekä vaalennetuille hiuksille.',2,6.55),(4,'DS Blond Conditioner','Sim Sensitive',30,'Sävyttävä hoitoaine luonnostaan vaaleille sekä vaalennetuille hiuksille.',2,6.55),(5,'DS Hair Serum','Sim Sensitive',30,'Hajusteeton hoitoseerumi kuiville ja vaurioituneille hiuksille.',3,7.65),(6,'DS Dry Shampoo','Sim Sensitive',25,'Kuivashampoo. Sitoo epäpuhtauksia ja poistaa rasvaisuuden tuntua tehden hiukset kuohkeiksi.',5,7.10),(7,'DS Intensive Moisture Mask 250ml','Sim Sensitive',30,'Tehohoito kuiville ja vaurioituneille hiuksille. Ravitsee ja kosteuttaa intensiivisesti.',3,9.73),(8,'DS Leave-in Conditioner 200ml','Sim Sensitive',30,'Tehokkaasti kosteuttava hoitosuihku kaikille hiustyypeille.',3,8.33),(9,'SensiDO Simplex Bonder Re-Bonding Shampoo 250ml','Sim Sensitive',15,'Rakennepaikkaava shampoo. Rakennepaikkaa, kosteuttaa, suojaa sekä vahvistaa vaurioituneita hiuksia.',2,10.90),(10,'SensiDO Simplex Bonder Conditioning Mask 250ml','Sim Sensitive',15,'Rakennepaikkaava hoitoaine. Rakennepaikkaa, kosteuttaa, suojaa sekä vahvistaa vaurioituneita hiuksia.',2,10.90),(11,'Hairways Wash & Shave 3 in 1 100ml','Hairways',25,'Kosteuttava shampoo, raikas suihkusaippua ja parranajogeeli kaikki yhdessä tuotteessa.',4,3.95),(12,'Hairways Hair Styling Cream 2 in 1 100ml','Hairways',30,'2 in 1 muotoiluvoide. Monipuolinen, antaa hiuksiin rakennetta sekä vahvaa, joustavaa tukea.',4,3.95),(13,'Hairways Hair Wax 50ml','Hairways',20,'Hiusvaha. Lisää rakennetta, pitoa sekä kiiltoa hiuksiin. Raikas piparmintun tuoksu.',4,3.95),(14,'Moyra Cuticle Rasperry Pink 15ml','Kinnunen Oy',30,'Kynsinauhaöljy rakennekynsien, manikyyrin tai geelilakkauksen viimeistelyyn. Kosteuttaa ja hoitaa kuivia kynsinauhoja.',6,2.40),(15,'Moyra Cuticle Red Apple 15ml','Kinnunen Oy',30,'Kynsinauhaöljy rakennekynsien, manikyyrin tai geelilakkauksen viimeistelyyn. Kosteuttaa ja hoitaa kuivia kynsinauhoja.',6,2.40),(16,'Hair Styling Accessory Gold','Stradivarius',15,'Kultainen hiusklipsi.',7,3.99),(17,'Hair Accessory 3 Pack Gold/White','Sweet Deluxe',15,'Kultainen ja valkoinen hiuspinni.',7,9.00),(18,'FGDIOLA Hairband Gold','Fire & Glory',15,'Kultainen hiuspanta.',7,5.00);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productgroup`
--

DROP TABLE IF EXISTS `productgroup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productgroup` (
  `productgroupID` int NOT NULL AUTO_INCREMENT,
  `groupname` varchar(128) NOT NULL,
  `groupdescription` varchar(1024) NOT NULL,
  PRIMARY KEY (`productgroupID`),
  KEY `ProductGroup_groupname_idx` (`groupname`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productgroup`
--

LOCK TABLES `productgroup` WRITE;
/*!40000 ALTER TABLE `productgroup` DISABLE KEYS */;
INSERT INTO `productgroup` VALUES (1,'Värjätyille hiuksille','Shampoot, hoitoaineet ja muut hiustuotteet, jotka sopivat värjätyille hiuksille.'),(2,'Blondeille tuotteille','Shampoot, hoitoaineet ja muut hiustuotteet, jotka sopivat luonnostaan vaaleille tai vaalennetuille hiuksille.'),(3,'Naamiot ja hoitotuotteet','Naamiot ja hoitotuotteet ravitsevat sekä hoitavat hiuksia.'),(4,'Miesten tuotteet','Miehille tarkoitetut shampoot ja hiusmuotoilutuotteet.'),(5,'Kuivashampoot ja hiuspuuterit','Tuovat rakennetta ja tekstuuria.'),(6,'Kynsien kotihoitotuotteet','Kotihoitotuotteet geelikynsille.'),(7,'Hiuskorut ja -koristeet','Hiusten koristeluun ja tyylittelyyn tarkoitetut tuotteet.');
/*!40000 ALTER TABLE `productgroup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `purchase`
--

DROP TABLE IF EXISTS `purchase`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `purchase` (
  `purchaseID` int NOT NULL AUTO_INCREMENT,
  `Customer_customerID` int NOT NULL,
  `Product_productID` int NOT NULL,
  `purchasedate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `quantity` int NOT NULL,
  PRIMARY KEY (`purchaseID`),
  KEY `fk_Customer_has_Product_Products1_idx` (`Product_productID`),
  KEY `fk_Customer_has_Product_Customer1_idx` (`Customer_customerID`),
  KEY `Purchase_purchasedate_idx` (`purchasedate`),
  KEY `Purchase_quantity_idx` (`quantity`),
  CONSTRAINT `fk_Customers_has_Products_Customers1` FOREIGN KEY (`Customer_customerID`) REFERENCES `customer` (`customerID`),
  CONSTRAINT `fk_Customers_has_Products_Products1` FOREIGN KEY (`Product_productID`) REFERENCES `product` (`productID`),
  CONSTRAINT `chk_quantity` CHECK ((`quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `purchase`
--

LOCK TABLES `purchase` WRITE;
/*!40000 ALTER TABLE `purchase` DISABLE KEYS */;
INSERT INTO `purchase` VALUES (1,2,11,'2026-04-07 14:21:12',1),(2,2,13,'2026-04-07 14:21:12',1),(3,4,3,'2026-04-07 14:21:12',1),(4,5,17,'2026-04-07 14:21:12',2),(5,5,8,'2026-04-07 14:21:12',1),(6,11,5,'2026-04-07 14:21:12',1),(7,12,6,'2026-04-07 14:21:12',2),(8,14,13,'2026-04-07 14:21:12',2),(9,17,18,'2026-04-07 14:21:12',3),(10,19,9,'2026-04-07 14:21:12',1),(11,19,10,'2026-04-07 14:21:12',1),(12,20,1,'2026-04-07 14:21:12',1);
/*!40000 ALTER TABLE `purchase` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service`
--

DROP TABLE IF EXISTS `service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service` (
  `serviceID` int NOT NULL AUTO_INCREMENT,
  `servicename` varchar(128) NOT NULL,
  `serviceprice` decimal(6,2) NOT NULL,
  `serviceduration` time NOT NULL,
  PRIMARY KEY (`serviceID`),
  KEY `Service_servicename_idx` (`servicename`),
  KEY `Service_serviceprice_idx` (`serviceprice`),
  KEY `Service_serviceduration_idx` (`serviceduration`),
  CONSTRAINT `chk_serviceprice` CHECK ((`serviceprice` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service`
--

LOCK TABLES `service` WRITE;
/*!40000 ALTER TABLE `service` DISABLE KEYS */;
INSERT INTO `service` VALUES (1,'Naisten hiusten leikkaus',45.00,'00:45:00'),(2,'Miesten hiusten leikkaus',30.00,'00:30:00'),(3,'Hiusten värjäys',73.00,'01:15:00'),(4,'Vaalennus tai värin korjaus',60.00,'01:00:00'),(5,'Permanentti',97.00,'01:40:00'),(6,'Hiusten hoitokäsittelyt',30.00,'00:30:00'),(7,'Sinettipidennykset',200.00,'03:00:00'),(8,'Teippipidennykset',200.00,'03:00:00'),(9,'Ripsien ja kulmien värjäys',30.00,'00:30:00'),(10,'Kulmien laminointi ja värjäys',60.00,'01:00:00'),(11,'Ripsien kestotaivutus',80.00,'01:20:00'),(12,'Kulmien muotoilu ja värjäys',15.00,'00:15:00'),(13,'Uudet rakennekynnet',78.00,'01:30:00'),(14,'Rakennekynsien huolto',69.00,'01:20:00'),(15,'Geelilakkaus',58.00,'01:00:00');
/*!40000 ALTER TABLE `service` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-07 21:35:36
