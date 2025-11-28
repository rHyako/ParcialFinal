-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: localhost    Database: salonbelleza
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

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
-- Table structure for table `cita`
--

DROP TABLE IF EXISTS `cita`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cita` (
  `id_cita` int(11) NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `estado` enum('PENDIENTE','CONFIRMADA','CANCELADA','REALIZADA') DEFAULT 'PENDIENTE',
  `metodoPago` enum('EFECTIVO','TARJETA','TRANSFERENCIA','OTRO') DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `idCliente` int(11) NOT NULL,
  `idEmpleado` int(11) NOT NULL,
  PRIMARY KEY (`id_cita`),
  KEY `fk_cita_cliente` (`idCliente`),
  KEY `fk_cita_empleado` (`idEmpleado`),
  CONSTRAINT `fk_cita_cliente` FOREIGN KEY (`idCliente`) REFERENCES `cliente` (`idCliente`) ON DELETE CASCADE,
  CONSTRAINT `fk_cita_empleado` FOREIGN KEY (`idEmpleado`) REFERENCES `empleado` (`idEmpleado`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cita`
--

LOCK TABLES `cita` WRITE;
/*!40000 ALTER TABLE `cita` DISABLE KEYS */;
INSERT INTO `cita` VALUES (1,'2025-09-21','10:00:00','CONFIRMADA','EFECTIVO',120000.00,1,5),(2,'2025-10-17','11:00:00','CONFIRMADA','TARJETA',20000.00,6,7),(3,'2025-09-21','09:30:00','REALIZADA','TRANSFERENCIA',50000.00,3,3),(4,'2025-11-10','14:00:00','CANCELADA','EFECTIVO',40000.00,4,4),(5,'2025-09-22','10:30:00','CONFIRMADA','TARJETA',60000.00,5,5),(6,'2025-09-22','12:00:00','PENDIENTE','EFECTIVO',35000.00,6,8),(7,'2025-09-23','15:00:00','REALIZADA','TRANSFERENCIA',45000.00,7,1),(8,'2025-09-23','16:30:00','CONFIRMADA','TARJETA',55000.00,8,5);
/*!40000 ALTER TABLE `cita` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `idCliente` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(100) NOT NULL,
  `contrasena` varchar(255) NOT NULL DEFAULT '123456',
  `rol` enum('CLIENTE','ADMIN') DEFAULT 'CLIENTE',
  PRIMARY KEY (`idCliente`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Juan Perez','3012345678','juanperez@gmail.com','$2a$10$gyNVytuy/oaPRNzh0eZl2uy7ftiMZ9nXoR/qUNjka.c0rhbFk5qty','CLIENTE'),(2,'Ana Gomez','3159876543','anagomez@gmail.com','$2b$12$lqmPulrYrh2k5tU/PzNZQuTp/it7ljoWCGUOOEDm1pD9XOmgmZO7y','CLIENTE'),(3,'Luis Rodriguez','3021123344','luisrodriguez@gmail.com','$2b$12$Ygnbw6bO6zKUGlZ0qq3JhO0cm.GV7XyF3AC/7GOUxsri/PJZnGWm2','CLIENTE'),(4,'Carla Martinez','3152233445','carlamartinez@gmail.com','$2b$12$sUN3aViG73SybI2WYk5mQO.FLIAJ6AXhlsnwmmmTOvIOsb8hOaIbi','CLIENTE'),(5,'Diego Lopez','3013344556','diegolopez@gmail.com','$2b$12$1UPjtlHhXnMSY.w7WAcKquzV/5ffths/44Niqjti1LsaLyoFOURle','CLIENTE'),(6,'Sofia Ramirez','3154455667','sofiaramirez@gmail.com','$2b$12$D5fnOxsCcW4iRdtkbIQUwuUV6rEAzpyQoa/o1ZRn6cW6ab/.robqe','CLIENTE'),(7,'Andres Torres','3015566778','andrestorres@gmail.com','$2b$12$rtwff6ap40faalyykJK8J.8goATXKFJnKWB3o7E/otAydcByWV8by','CLIENTE'),(8,'Laura Fernandez','3156677889','laurafernandez@gmail.com','$2b$12$lssTYuqWn1Xl4SqTkFYXzesRWdCvZePPFS6h5njCW/FFvPBRjMOiS','CLIENTE'),(18,'Admin General','3000000000','admin@salon.com','$2b$10$dbDF8bn8HZp9/Ekq6IWCLOmnRLer5M8/pRsWE0JZBJlkjrYumM9Xe','ADMIN'),(19,'Test User','3000000000','test@demo.com','$2a$10$HjK0kLXAY9S6cPkIq4YPD.6Z31y5JeLe/k1AAL/kQN0fdXDRk8g6G','ADMIN');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detallecita`
--

DROP TABLE IF EXISTS `detallecita`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detallecita` (
  `idDetalle` int(11) NOT NULL AUTO_INCREMENT,
  `idCita` int(11) NOT NULL,
  `idServicio` int(11) NOT NULL,
  `cantidad` int(11) DEFAULT 1,
  `subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`idDetalle`),
  KEY `fk_detallecita_cita` (`idCita`),
  KEY `fk_detallecita_servicio` (`idServicio`),
  CONSTRAINT `fk_detallecita_cita` FOREIGN KEY (`idCita`) REFERENCES `cita` (`id_cita`) ON DELETE CASCADE,
  CONSTRAINT `fk_detallecita_servicio` FOREIGN KEY (`idServicio`) REFERENCES `servicio` (`idServicio`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detallecita`
--

LOCK TABLES `detallecita` WRITE;
/*!40000 ALTER TABLE `detallecita` DISABLE KEYS */;
INSERT INTO `detallecita` VALUES (1,1,13,1,120000.00),(2,2,2,1,20000.00),(3,3,3,1,50000.00),(4,4,5,1,60000.00),(5,5,5,1,60000.00),(6,6,6,1,35000.00),(7,7,7,1,45000.00),(8,8,8,1,55000.00);
/*!40000 ALTER TABLE `detallecita` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleado`
--

DROP TABLE IF EXISTS `empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleado` (
  `idEmpleado` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `especialidad` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`idEmpleado`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleado`
--

LOCK TABLES `empleado` WRITE;
/*!40000 ALTER TABLE `empleado` DISABLE KEYS */;
INSERT INTO `empleado` VALUES (1,'Miguel Sanchez','Peluqueria'),(2,'Carolina Ruiz','Manicure'),(3,'Fernando Castillo','Maquillaje'),(4,'Daniela Vargas','Spa Facial'),(5,'Alejandro Morales','Peluqueria'),(6,'Valeria Gutierrez','Manicure'),(7,'Jorge Herrera','Masajes'),(8,'Natalia Rojas','Depilacion');
/*!40000 ALTER TABLE `empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factura`
--

DROP TABLE IF EXISTS `factura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factura` (
  `idFactura` int(11) NOT NULL AUTO_INCREMENT,
  `fecha` date NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `idCita` int(11) NOT NULL,
  PRIMARY KEY (`idFactura`),
  UNIQUE KEY `idCita` (`idCita`),
  CONSTRAINT `fk_factura_cita` FOREIGN KEY (`idCita`) REFERENCES `cita` (`id_cita`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factura`
--

LOCK TABLES `factura` WRITE;
/*!40000 ALTER TABLE `factura` DISABLE KEYS */;
INSERT INTO `factura` VALUES (1,'2025-09-20',25000.00,1),(2,'2025-09-20',20000.00,2),(3,'2025-09-21',50000.00,3),(4,'2025-09-21',40000.00,4),(5,'2025-09-22',60000.00,5),(6,'2025-09-22',35000.00,6),(7,'2025-09-23',45000.00,7),(8,'2025-09-23',55000.00,8);
/*!40000 ALTER TABLE `factura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servicio`
--

DROP TABLE IF EXISTS `servicio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicio` (
  `idServicio` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `duracion` int(11) NOT NULL,
  PRIMARY KEY (`idServicio`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicio`
--

LOCK TABLES `servicio` WRITE;
/*!40000 ALTER TABLE `servicio` DISABLE KEYS */;
INSERT INTO `servicio` VALUES (1,'Corte de Cabello',25000.00,45),(2,'Manicure',20000.00,30),(3,'Maquillaje Social',50000.00,60),(4,'Limpieza Facial',40000.00,50),(5,'Masaje Relajante',60000.00,60),(6,'Depilacion Piernas',35000.00,40),(7,'Peinado Especial',45000.00,50),(8,'Tratamiento Capilar',55000.00,70),(9,'Maquillaje de labios',15000.00,30),(10,'Decoloracion de Cabello',150000.00,60),(11,'Diseño de Cejas',18000.00,20),(12,'Pedicure Spa',35000.00,45),(13,'Keratina Capilar',120000.00,60),(14,'Uñas Acrílicas',70000.00,60),(15,'Tinte de Cabello',80000.00,120);
/*!40000 ALTER TABLE `servicio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'salonbelleza'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-27 22:50:05
