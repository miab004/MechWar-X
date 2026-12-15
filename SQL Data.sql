-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: mydb
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `agreement info`
--

DROP TABLE IF EXISTS `agreement info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `agreement info` (
  `OrderID` int NOT NULL AUTO_INCREMENT,
  `FinalCost` decimal(10,2) NOT NULL,
  `Status` varchar(45) NOT NULL,
  `StartTime` datetime NOT NULL,
  `EndTime` datetime NOT NULL,
  `Client Info_ClientID` int NOT NULL,
  `Mech_MechID` int NOT NULL,
  PRIMARY KEY (`OrderID`),
  KEY `fk_Agreement Info_Client Info1_idx` (`Client Info_ClientID`),
  KEY `fk_Agreement Info_Mech1_idx` (`Mech_MechID`),
  CONSTRAINT `fk_Agreement Info_Client Info1` FOREIGN KEY (`Client Info_ClientID`) REFERENCES `client info` (`ClientID`),
  CONSTRAINT `fk_Agreement Info_Mech1` FOREIGN KEY (`Mech_MechID`) REFERENCES `mech` (`MechID`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agreement info`
--

LOCK TABLES `agreement info` WRITE;
/*!40000 ALTER TABLE `agreement info` DISABLE KEYS */;
INSERT INTO `agreement info` VALUES (1,9800.00,'Match Booked','2026-11-19 09:00:00','2026-11-25 18:00:00',2,3),(5,2700.00,'Match Booked','2026-11-16 09:00:00','2026-11-18 18:00:00',1,5),(6,2250.00,'Match Booked','2026-11-16 09:00:00','2026-11-18 18:00:00',1,7);
/*!40000 ALTER TABLE `agreement info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `battle garage`
--

DROP TABLE IF EXISTS `battle garage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `battle garage` (
  `Garage ID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(45) NOT NULL,
  `Address` varchar(45) NOT NULL,
  `CrewPhoneNumber` varchar(45) NOT NULL,
  PRIMARY KEY (`Garage ID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `battle garage`
--

LOCK TABLES `battle garage` WRITE;
/*!40000 ALTER TABLE `battle garage` DISABLE KEYS */;
INSERT INTO `battle garage` VALUES (1,'Alpha Pit','Grid A-12 / X45-Y12','555-0101'),(2,'Delta Bay','Grid D-03 / X88-Y40','555-0102');
/*!40000 ALTER TABLE `battle garage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `client info`
--

DROP TABLE IF EXISTS `client info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `client info` (
  `ClientID` int NOT NULL,
  `FirstName` varchar(45) NOT NULL,
  `LastName` varchar(45) NOT NULL,
  `Email` varchar(45) NOT NULL,
  `PhoneNumber` varchar(45) NOT NULL,
  `CorporateAddress` varchar(45) NOT NULL,
  `LicenseVerify` varchar(45) NOT NULL,
  `LicenseExpiration` date NOT NULL,
  PRIMARY KEY (`ClientID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client info`
--

LOCK TABLES `client info` WRITE;
/*!40000 ALTER TABLE `client info` DISABLE KEYS */;
INSERT INTO `client info` VALUES (1,'Nori','Vargas','nori@mechwar.test','555-0201','12 Orbit Way','LIC-AAA-111','2030-12-31'),(2,'Mia','Balda','mia@mechwar.test','555-0202','90 Nova st','LIC-BBB-222','2031-06-30'),(3,'Catluver','Sponsor','cat@mechwar.test','555-0203','5 Ember Ave','LIC-CCC-333','2031-03-15');
/*!40000 ALTER TABLE `client info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maintenance log`
--

DROP TABLE IF EXISTS `maintenance log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maintenance log` (
  `MaintenanceID` int NOT NULL AUTO_INCREMENT,
  `MaintenanceType` varchar(45) DEFAULT NULL,
  `Status` varchar(45) DEFAULT NULL,
  `ReportDateTime` datetime DEFAULT NULL,
  `Description` text,
  `AssignedCrew` varchar(45) DEFAULT NULL,
  `AdditionalNotes` text,
  `RepairCompleted` datetime DEFAULT NULL,
  `Mech_MechID` int NOT NULL,
  `Battle Garage_Garage ID` int NOT NULL,
  `Pit Crew_ChiefID` int NOT NULL,
  PRIMARY KEY (`MaintenanceID`),
  KEY `fk_Maintenance Log_Mech1_idx` (`Mech_MechID`),
  KEY `fk_Maintenance Log_Battle Garage1_idx` (`Battle Garage_Garage ID`),
  KEY `fk_Maintenance Log_Pit Crew1_idx` (`Pit Crew_ChiefID`),
  CONSTRAINT `fk_Maintenance Log_Battle Garage1` FOREIGN KEY (`Battle Garage_Garage ID`) REFERENCES `battle garage` (`Garage ID`),
  CONSTRAINT `fk_Maintenance Log_Mech1` FOREIGN KEY (`Mech_MechID`) REFERENCES `mech` (`MechID`),
  CONSTRAINT `fk_Maintenance Log_Pit Crew1` FOREIGN KEY (`Pit Crew_ChiefID`) REFERENCES `pit crew` (`StaffID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maintenance log`
--

LOCK TABLES `maintenance log` WRITE;
/*!40000 ALTER TABLE `maintenance log` DISABLE KEYS */;
INSERT INTO `maintenance log` VALUES (2,'Critical','Repaired','2026-11-15 21:12:31','Unstable','Rex Calder','Repaired by Mark on 2024-04-10','2026-11-15 21:18:51',6,2,1);
/*!40000 ALTER TABLE `maintenance log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mech`
--

DROP TABLE IF EXISTS `mech`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mech` (
  `MechID` int NOT NULL AUTO_INCREMENT,
  `SerialNumber` varchar(45) NOT NULL,
  `Manufacturer` varchar(45) NOT NULL,
  `Model` varchar(45) NOT NULL,
  `AssemblyYear` int NOT NULL,
  `Color` varchar(45) NOT NULL,
  `DailyRentalRate` decimal(10,2) NOT NULL,
  `MechType` varchar(45) NOT NULL,
  `CombatHours` int NOT NULL,
  `Battle Garage_Garage ID` int NOT NULL,
  PRIMARY KEY (`MechID`),
  UNIQUE KEY `MechID_UNIQUE` (`MechID`),
  UNIQUE KEY `SerialNumber_UNIQUE` (`SerialNumber`),
  KEY `fk_Mech_Battle Garage1_idx` (`Battle Garage_Garage ID`),
  CONSTRAINT `fk_Mech_Battle Garage1` FOREIGN KEY (`Battle Garage_Garage ID`) REFERENCES `battle garage` (`Garage ID`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mech`
--

LOCK TABLES `mech` WRITE;
/*!40000 ALTER TABLE `mech` DISABLE KEYS */;
INSERT INTO `mech` VALUES (3,'CH-9879','Titanforge','TF-Ranger 9',2057,'Neon Blue',750.00,'1',0,1),(4,'CH-0001','Titanforge','TF-Scout 1',2041,'Crimson',500.00,'1',0,1),(5,'CH-0002','Titanforge','TF-Brawl 7',2042,'Black',900.00,'2',0,1),(6,'CH-0003','Ironclad','IC-Siege 3',2040,'Gunmetal',1400.00,'3',0,2),(7,'CH-0004','Ironclad','IC-Jugg X',2043,'White',2200.00,'4',0,2);
/*!40000 ALTER TABLE `mech` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pit crew`
--

DROP TABLE IF EXISTS `pit crew`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pit crew` (
  `StaffID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(45) NOT NULL,
  `PhoneNumber` varchar(45) NOT NULL,
  `Email` varchar(45) NOT NULL,
  `Battle Garage_Garage ID` int NOT NULL,
  PRIMARY KEY (`StaffID`),
  KEY `fk_Pit Crew_Battle Garage_idx` (`Battle Garage_Garage ID`),
  CONSTRAINT `fk_Pit Crew_Battle Garage` FOREIGN KEY (`Battle Garage_Garage ID`) REFERENCES `battle garage` (`Garage ID`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pit crew`
--

LOCK TABLES `pit crew` WRITE;
/*!40000 ALTER TABLE `pit crew` DISABLE KEYS */;
INSERT INTO `pit crew` VALUES (1,'Rex Calder','555-0111','rex@league.test',1),(2,'Mina Ortiz','555-0112','mina@league.test',1),(3,'Jun Park','555-0121','jun@league.test',2),(4,'Tia Brooks','555-0122','tia@league.test',2);
/*!40000 ALTER TABLE `pit crew` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-15 21:25:45
