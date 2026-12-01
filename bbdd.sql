-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: biblioteca_inacap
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
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
INSERT INTO `auth_group` VALUES (1,'Lector');
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',3,'add_permission'),(6,'Can change permission',3,'change_permission'),(7,'Can delete permission',3,'delete_permission'),(8,'Can view permission',3,'view_permission'),(9,'Can add group',2,'add_group'),(10,'Can change group',2,'change_group'),(11,'Can delete group',2,'delete_group'),(12,'Can view group',2,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add libro',9,'add_libro'),(26,'Can change libro',9,'change_libro'),(27,'Can delete libro',9,'delete_libro'),(28,'Can view libro',9,'view_libro'),(29,'Can add auditoria',7,'add_auditoria'),(30,'Can change auditoria',7,'change_auditoria'),(31,'Can delete auditoria',7,'delete_auditoria'),(32,'Can view auditoria',7,'view_auditoria'),(33,'Can add ejemplar',8,'add_ejemplar'),(34,'Can change ejemplar',8,'change_ejemplar'),(35,'Can delete ejemplar',8,'delete_ejemplar'),(36,'Can view ejemplar',8,'view_ejemplar'),(37,'Can add perfil lector',11,'add_perfillector'),(38,'Can change perfil lector',11,'change_perfillector'),(39,'Can delete perfil lector',11,'delete_perfillector'),(40,'Can view perfil lector',11,'view_perfillector'),(41,'Can add prestamo',12,'add_prestamo'),(42,'Can change prestamo',12,'change_prestamo'),(43,'Can delete prestamo',12,'delete_prestamo'),(44,'Can view prestamo',12,'view_prestamo'),(45,'Can add multa',10,'add_multa'),(46,'Can change multa',10,'change_multa'),(47,'Can delete multa',10,'delete_multa'),(48,'Can view multa',10,'view_multa'),(49,'Can add reserva',14,'add_reserva'),(50,'Can change reserva',14,'change_reserva'),(51,'Can delete reserva',14,'delete_reserva'),(52,'Can view reserva',14,'view_reserva'),(53,'Can add resena',13,'add_resena'),(54,'Can change resena',13,'change_resena'),(55,'Can delete resena',13,'delete_resena'),(56,'Can view resena',13,'view_resena');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1200000$43VRRZ7CX5fwJA18eKjY32$E2KCQi6Nf9o9332TfMXAGApWIG9qZeSL8cIN/hwyCgA=','2026-11-10 22:11:15.318274',0,'maxifajardo','maximiliano','fajardo','maxi@gmail.com',0,1,'2026-11-10 22:11:14.478241'),(2,'pbkdf2_sha256$1200000$WHzWLRPWjMd4cqllMJc39s$fWILOcFCKy3kaHpLLjod0jgnwzuAN2dyFbc+btV5QzE=','2026-11-11 01:07:28.403815',0,'benja','benjamin','fajardo','benja@gmail.com',0,1,'2026-11-10 22:21:42.183763'),(3,'pbkdf2_sha256$1200000$b2Ry2k3hUcnf6w8z3A87WM$9Hgy3X0RY+5oBMoxhAoztpENfKlmfD9scoGCsNR7IRY=','2026-11-11 01:08:08.140785',1,'maxi','','','maxi@gmail.com',1,1,'2026-11-10 22:22:55.794750'),(4,'pbkdf2_sha256$1200000$9oKxql6SRiMOVsYsCk0arP$KORdw3GnFfOFQaityf3muzuP4Z69SoeR3Ki+laYGMl4=','2026-11-10 23:39:15.997440',0,'pacheco','luis','pacheco','luis@gmail.com',0,1,'2026-11-10 22:42:52.293268');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
INSERT INTO `auth_user_groups` VALUES (1,1,1),(2,2,1),(3,4,1);
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `biblioteca_auditoria`
--

DROP TABLE IF EXISTS `biblioteca_auditoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biblioteca_auditoria` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `accion` varchar(100) NOT NULL,
  `detalle` longtext NOT NULL,
  `ip` char(39) DEFAULT NULL,
  `fecha` datetime(6) NOT NULL,
  `actor_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `biblioteca_auditoria_actor_id_e3816b9e_fk_auth_user_id` (`actor_id`),
  CONSTRAINT `biblioteca_auditoria_actor_id_e3816b9e_fk_auth_user_id` FOREIGN KEY (`actor_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biblioteca_auditoria`
--

LOCK TABLES `biblioteca_auditoria` WRITE;
/*!40000 ALTER TABLE `biblioteca_auditoria` DISABLE KEYS */;
INSERT INTO `biblioteca_auditoria` VALUES (1,'Crear ejemplar','ABC104','127.0.0.1','2026-11-10 22:37:00.788514',3),(2,'Crear ejemplar','ABC122','127.0.0.1','2026-11-10 22:37:37.520843',3),(3,'Crear ejemplar','ABC123','127.0.0.1','2026-11-10 22:44:05.252038',3),(4,'Crear ejemplar','ABC204','127.0.0.1','2026-11-10 22:44:21.450697',3),(5,'Registrar devolución','Préstamo 1; estado danado','127.0.0.1','2026-11-10 23:11:27.080060',3),(6,'Emitir multa','Usuario 2: $2000 - por tonto','127.0.0.1','2026-11-10 23:12:42.260319',3),(7,'Registrar devolución','Préstamo 2; estado danado','127.0.0.1','2026-11-10 23:43:13.103440',3),(8,'Registrar devolución','Préstamo 3; estado danado','127.0.0.1','2026-11-10 23:46:59.349674',3);
/*!40000 ALTER TABLE `biblioteca_auditoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `biblioteca_ejemplar`
--

DROP TABLE IF EXISTS `biblioteca_ejemplar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biblioteca_ejemplar` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `codigo` varchar(40) NOT NULL,
  `estado` varchar(15) NOT NULL,
  `ubicacion` varchar(100) NOT NULL,
  `observacion` varchar(250) NOT NULL,
  `libro_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo` (`codigo`),
  KEY `biblioteca_ejemplar_libro_id_be75ba6c_fk_biblioteca_libro_id` (`libro_id`),
  CONSTRAINT `biblioteca_ejemplar_libro_id_be75ba6c_fk_biblioteca_libro_id` FOREIGN KEY (`libro_id`) REFERENCES `biblioteca_libro` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biblioteca_ejemplar`
--

LOCK TABLES `biblioteca_ejemplar` WRITE;
/*!40000 ALTER TABLE `biblioteca_ejemplar` DISABLE KEYS */;
INSERT INTO `biblioteca_ejemplar` VALUES (1,'ABC104','danado','bodega','tapa dura',1),(2,'ABC122','disponible','bodega','tapa blanda',2),(3,'ABC123','danado','bodega','tapa dura',7),(4,'ABC204','danado','bodega','tapa blanda',4);
/*!40000 ALTER TABLE `biblioteca_ejemplar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `biblioteca_libro`
--

DROP TABLE IF EXISTS `biblioteca_libro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biblioteca_libro` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `isbn` varchar(20) NOT NULL,
  `titulo` varchar(180) NOT NULL,
  `autor` varchar(140) NOT NULL,
  `categoria` varchar(80) NOT NULL,
  `editorial` varchar(120) NOT NULL,
  `año` smallint unsigned DEFAULT NULL,
  `descripcion` longtext NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `creado` datetime(6) NOT NULL,
  `precio` int NOT NULL,
  `stock` int NOT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `isbn` (`isbn`),
  KEY `biblioteca_libro_titulo_ea30ce4e` (`titulo`),
  CONSTRAINT `biblioteca_libro_año_09ebf0e3_check` CHECK ((`año` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biblioteca_libro`
--

LOCK TABLES `biblioteca_libro` WRITE;
/*!40000 ALTER TABLE `biblioteca_libro` DISABLE KEYS */;
INSERT INTO `biblioteca_libro` VALUES (1,'9780547928227','El Señor de los Anillos: La Comunidad del Anillo','J.R.R. Tolkien','Fantasía Épica','',NULL,'',1,'2026-11-10 22:33:15.911415',18990,12,'img/señor_anillo.jpg'),(2,'9780441172719','Dune','Frank Herbert','Ciencia Ficción','',NULL,'',1,'2026-11-10 22:33:15.920342',16500,10,'img/dune.jpg'),(3,'9780441569595','Neuromante','William Gibson','Cyberpunk','',NULL,'',1,'2026-11-10 22:33:15.927168',14990,8,NULL),(4,'9788478884450','Harry Potter y la Piedra Filosofal','J.K. Rowling','Fantasía Juvenil','',NULL,'',1,'2026-11-10 22:33:15.933428',13990,15,NULL),(5,'9785551500305','Fundación','Isaac Asimov','Ciencia Ficción','',NULL,'',1,'2026-11-10 22:33:15.939846',15200,7,NULL),(6,'9780765350649','Elantris','Brandon Sanderson','Fantasía Moderna','',NULL,'',1,'2026-11-10 22:33:15.946256',21990,9,NULL),(7,'9780307887443','Ready Player One','Ernest Cline','Cultura Pop / Sci-Fi','',NULL,'',1,'2026-11-10 22:33:15.951947',12500,14,'img/player_one.jpg'),(8,'9781401248192','Watchmen','Alan Moore','Novela Gráfica','',NULL,'',1,'2026-11-10 22:33:15.957413',24990,6,NULL),(9,'9780765350380','El Imperio Final (Nacidos de la Bruma)','Brandon Sanderson','Fantasía Épica','',NULL,'',1,'2026-11-10 22:33:15.963037',20990,11,'img/nacidos.jpg'),(10,'9780345391803','Guía del Autoestopista Galáctico','Douglas Adams','Ciencia Ficción Humorística','',NULL,'',1,'2026-11-10 22:33:15.970181',11990,8,NULL);
/*!40000 ALTER TABLE `biblioteca_libro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `biblioteca_multa`
--

DROP TABLE IF EXISTS `biblioteca_multa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biblioteca_multa` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `motivo` varchar(220) NOT NULL,
  `monto` int NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `pagada` tinyint(1) NOT NULL,
  `lector_id` int NOT NULL,
  `prestamo_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `biblioteca_multa_lector_id_0f7c78cc_fk_auth_user_id` (`lector_id`),
  KEY `biblioteca_multa_prestamo_id_f1c1317a_fk_biblioteca_prestamo_id` (`prestamo_id`),
  CONSTRAINT `biblioteca_multa_lector_id_0f7c78cc_fk_auth_user_id` FOREIGN KEY (`lector_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `biblioteca_multa_prestamo_id_f1c1317a_fk_biblioteca_prestamo_id` FOREIGN KEY (`prestamo_id`) REFERENCES `biblioteca_prestamo` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biblioteca_multa`
--

LOCK TABLES `biblioteca_multa` WRITE;
/*!40000 ALTER TABLE `biblioteca_multa` DISABLE KEYS */;
INSERT INTO `biblioteca_multa` VALUES (1,'Ejemplar devuelto dañado; revisar sanción aplicada.',0,'2026-11-10 23:11:27.078756',0,2,1),(2,'por tonto',2000,'2026-11-10 23:12:42.255434',0,2,1),(3,'Ejemplar devuelto dañado; revisar sanción aplicada.',0,'2026-11-10 23:43:13.101685',0,4,2),(4,'Ejemplar devuelto dañado; revisar sanción aplicada.',5000,'2026-11-10 23:46:59.348402',0,2,3);
/*!40000 ALTER TABLE `biblioteca_multa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `biblioteca_perfillector`
--

DROP TABLE IF EXISTS `biblioteca_perfillector`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biblioteca_perfillector` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombres` varchar(80) NOT NULL,
  `apellidos` varchar(100) NOT NULL,
  `rut` varchar(12) NOT NULL,
  `telefono` varchar(16) NOT NULL,
  `fecha_registro` datetime(6) NOT NULL,
  `usuario_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rut` (`rut`),
  UNIQUE KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `biblioteca_perfillector_usuario_id_f8b7aa2f_fk_auth_user_id` FOREIGN KEY (`usuario_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biblioteca_perfillector`
--

LOCK TABLES `biblioteca_perfillector` WRITE;
/*!40000 ALTER TABLE `biblioteca_perfillector` DISABLE KEYS */;
INSERT INTO `biblioteca_perfillector` VALUES (1,'maximiliano','fajardo','21556502-5','+56999999999','2026-11-10 22:11:15.296195',1),(2,'benjamin','fajardo','21556100-3','+56999999998','2026-11-10 22:21:42.978146',2),(3,'luis','pacheco','101001000-6','+56999999997','2026-11-10 22:42:53.081826',4);
/*!40000 ALTER TABLE `biblioteca_perfillector` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `biblioteca_prestamo`
--

DROP TABLE IF EXISTS `biblioteca_prestamo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biblioteca_prestamo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `inicio` datetime(6) NOT NULL,
  `vencimiento` date NOT NULL,
  `devolucion` datetime(6) DEFAULT NULL,
  `estado` varchar(12) NOT NULL,
  `renovaciones` smallint unsigned NOT NULL,
  `ejemplar_id` bigint NOT NULL,
  `lector_id` int NOT NULL,
  `registrado_por_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `biblioteca_prestamo_ejemplar_id_bb55ff1d_fk_bibliotec` (`ejemplar_id`),
  KEY `biblioteca_prestamo_lector_id_c48c43e7_fk_auth_user_id` (`lector_id`),
  KEY `biblioteca_prestamo_registrado_por_id_73359658_fk_auth_user_id` (`registrado_por_id`),
  CONSTRAINT `biblioteca_prestamo_ejemplar_id_bb55ff1d_fk_bibliotec` FOREIGN KEY (`ejemplar_id`) REFERENCES `biblioteca_ejemplar` (`id`),
  CONSTRAINT `biblioteca_prestamo_lector_id_c48c43e7_fk_auth_user_id` FOREIGN KEY (`lector_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `biblioteca_prestamo_registrado_por_id_73359658_fk_auth_user_id` FOREIGN KEY (`registrado_por_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `biblioteca_prestamo_chk_1` CHECK ((`renovaciones` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biblioteca_prestamo`
--

LOCK TABLES `biblioteca_prestamo` WRITE;
/*!40000 ALTER TABLE `biblioteca_prestamo` DISABLE KEYS */;
INSERT INTO `biblioteca_prestamo` VALUES (1,'2026-11-10 23:00:10.534678','2026-11-17','2026-11-10 23:11:27.074428','devuelto',0,1,2,3),(2,'2026-11-10 23:10:29.323865','2026-11-17','2026-11-10 23:43:13.097267','devuelto',0,4,4,3),(3,'2026-11-10 23:46:54.618172','2026-11-17','2026-11-10 23:46:59.341159','devuelto',0,3,2,3);
/*!40000 ALTER TABLE `biblioteca_prestamo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `biblioteca_resena`
--

DROP TABLE IF EXISTS `biblioteca_resena`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biblioteca_resena` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `puntuacion` smallint unsigned NOT NULL,
  `comentario` longtext NOT NULL,
  `fecha` datetime(6) NOT NULL,
  `lector_id` int NOT NULL,
  `libro_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `una_resena_por_lector_libro` (`libro_id`,`lector_id`),
  KEY `biblioteca_resena_lector_id_40fdaa77_fk_auth_user_id` (`lector_id`),
  CONSTRAINT `biblioteca_resena_lector_id_40fdaa77_fk_auth_user_id` FOREIGN KEY (`lector_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `biblioteca_resena_libro_id_0cb5dc93_fk_biblioteca_libro_id` FOREIGN KEY (`libro_id`) REFERENCES `biblioteca_libro` (`id`),
  CONSTRAINT `biblioteca_resena_chk_1` CHECK ((`puntuacion` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biblioteca_resena`
--

LOCK TABLES `biblioteca_resena` WRITE;
/*!40000 ALTER TABLE `biblioteca_resena` DISABLE KEYS */;
INSERT INTO `biblioteca_resena` VALUES (1,5,'muy bueno muy bueno muy bueno muy bueno muy bueno muy bueno muy bueno','2026-11-11 00:02:37.928576',2,9);
/*!40000 ALTER TABLE `biblioteca_resena` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `biblioteca_reserva`
--

DROP TABLE IF EXISTS `biblioteca_reserva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `biblioteca_reserva` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `fecha` datetime(6) NOT NULL,
  `estado` varchar(15) NOT NULL,
  `lector_id` int NOT NULL,
  `libro_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `biblioteca_reserva_lector_id_054f8144_fk_auth_user_id` (`lector_id`),
  KEY `biblioteca_reserva_libro_id_b356f2b1_fk_biblioteca_libro_id` (`libro_id`),
  CONSTRAINT `biblioteca_reserva_lector_id_054f8144_fk_auth_user_id` FOREIGN KEY (`lector_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `biblioteca_reserva_libro_id_b356f2b1_fk_biblioteca_libro_id` FOREIGN KEY (`libro_id`) REFERENCES `biblioteca_libro` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `biblioteca_reserva`
--

LOCK TABLES `biblioteca_reserva` WRITE;
/*!40000 ALTER TABLE `biblioteca_reserva` DISABLE KEYS */;
INSERT INTO `biblioteca_reserva` VALUES (1,'2026-11-10 22:34:09.284140','aprobada',2,1),(2,'2026-11-10 22:51:31.374782','aprobada',4,4),(3,'2026-11-10 23:46:38.149037','aprobada',2,7);
/*!40000 ALTER TABLE `biblioteca_reserva` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(2,'auth','group'),(3,'auth','permission'),(4,'auth','user'),(7,'biblioteca','auditoria'),(8,'biblioteca','ejemplar'),(9,'biblioteca','libro'),(10,'biblioteca','multa'),(11,'biblioteca','perfillector'),(12,'biblioteca','prestamo'),(13,'biblioteca','resena'),(14,'biblioteca','reserva'),(5,'contenttypes','contenttype'),(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2026-11-10 22:05:11.589945'),(2,'auth','0001_initial','2026-11-10 22:05:12.457386'),(3,'admin','0001_initial','2026-11-10 22:05:12.644616'),(4,'admin','0002_logentry_remove_auto_add','2026-11-10 22:05:12.653265'),(5,'admin','0003_logentry_add_action_flag_choices','2026-11-10 22:05:12.661169'),(6,'contenttypes','0002_remove_content_type_name','2026-11-10 22:05:12.799917'),(7,'auth','0002_alter_permission_name_max_length','2026-11-10 22:05:12.875651'),(8,'auth','0003_alter_user_email_max_length','2026-11-10 22:05:12.898722'),(9,'auth','0004_alter_user_username_opts','2026-11-10 22:05:12.907318'),(10,'auth','0005_alter_user_last_login_null','2026-11-10 22:05:12.971928'),(11,'auth','0006_require_contenttypes_0002','2026-11-10 22:05:12.975692'),(12,'auth','0007_alter_validators_add_error_messages','2026-11-10 22:05:12.983497'),(13,'auth','0008_alter_user_username_max_length','2026-11-10 22:05:13.063201'),(14,'auth','0009_alter_user_last_name_max_length','2026-11-10 22:05:13.140430'),(15,'auth','0010_alter_group_name_max_length','2026-11-10 22:05:13.160007'),(16,'auth','0011_update_proxy_permissions','2026-11-10 22:05:13.169484'),(17,'auth','0012_alter_user_first_name_max_length','2026-11-10 22:05:13.245304'),(18,'biblioteca','0001_initial','2026-11-10 22:05:14.721538'),(19,'sessions','0001_initial','2026-11-10 22:05:14.766169'),(20,'biblioteca','0002_rename_anio_libro_año_libro_precio_libro_stock','2026-11-10 22:32:29.093196'),(21,'biblioteca','0003_libro_imagen_alter_multa_monto','2026-11-11 00:23:13.944349');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-10 23:35:24
