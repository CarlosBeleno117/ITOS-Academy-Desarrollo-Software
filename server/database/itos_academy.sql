CREATE DATABASE  IF NOT EXISTS `itos_academy` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `itos_academy`;
-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: itos_academy
-- ------------------------------------------------------
-- Server version	8.4.0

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
-- Table structure for table `avances`
--

DROP TABLE IF EXISTS `avances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `avances` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `curso_id` int NOT NULL,
  `porcentaje` tinyint unsigned DEFAULT '0',
  `estado` varchar(50) COLLATE utf8mb4_spanish_ci NOT NULL DEFAULT 'Pendiente',
  `materiales_revisados` tinyint(1) DEFAULT '0',
  `evaluacion_presentada` tinyint(1) DEFAULT '0',
  `fecha_limite` date DEFAULT NULL,
  `ciclo_repeticion` int NOT NULL DEFAULT '1',
  `fecha_actualizacion` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `reintento_habilitado` tinyint(1) DEFAULT '0',
  `reintento_habilitado_por` int DEFAULT NULL,
  `fecha_habilitacion_reintento` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_avance_usuario_curso` (`usuario_id`,`curso_id`),
  KEY `fk_avance_curso` (`curso_id`),
  CONSTRAINT `fk_avance_curso` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_avance_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chk_porcentaje_avance` CHECK ((`porcentaje` in (0,50,80,100)))
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `avances`
--

LOCK TABLES `avances` WRITE;
/*!40000 ALTER TABLE `avances` DISABLE KEYS */;
INSERT INTO `avances` VALUES (1,5,1,100,'Completado',1,1,'2026-02-17',1,'2026-02-14 21:30:00',0,NULL,NULL),(2,6,4,100,'Completado',1,1,'2026-02-19',1,'2026-02-18 20:45:00',0,NULL,NULL),(3,5,2,100,'Completado',1,1,'2026-03-13',1,'2026-03-11 15:20:00',0,NULL,NULL),(4,6,5,100,'Completado',1,1,'2026-03-16',1,'2026-03-14 19:10:00',0,NULL,NULL),(5,7,1,100,'Completado',1,1,'2026-03-24',1,'2026-03-20 14:40:00',0,NULL,NULL),(6,4,3,100,'Completado',1,1,'2026-03-24',1,'2026-03-22 22:00:00',0,NULL,NULL),(7,5,3,100,'Completado',1,1,'2026-04-14',1,'2026-04-10 16:15:00',0,NULL,NULL),(8,6,2,100,'Completado',1,1,'2026-04-15',1,'2026-04-12 21:25:00',0,NULL,NULL),(9,7,2,100,'Completado',1,1,'2026-04-17',1,'2026-04-15 18:35:00',0,NULL,NULL),(10,4,2,100,'Completado',1,1,'2026-04-21',1,'2026-04-18 13:50:00',0,NULL,NULL),(11,3,4,100,'Completado',1,1,'2026-04-22',1,'2026-04-20 17:30:00',0,NULL,NULL),(12,2,5,100,'Completado',1,1,'2026-04-24',1,'2026-04-23 22:45:00',0,NULL,NULL),(13,5,5,100,'Completado',1,1,'2026-05-13',1,'2026-05-12 14:00:00',0,NULL,NULL),(14,6,1,100,'Completado',1,1,'2026-05-21',1,'2026-05-16 20:30:00',0,NULL,NULL),(15,7,5,100,'Completado',1,1,'2026-05-18',1,'2026-05-17 16:00:00',0,NULL,NULL),(16,4,1,100,'Completado',1,1,'2026-05-26',1,'2026-05-23 21:15:00',0,NULL,NULL),(17,5,4,50,'En progreso',1,0,'2026-05-27',1,'2026-05-24 15:00:00',0,NULL,NULL),(18,6,3,0,'Pendiente',0,0,'2026-05-30',1,'2026-05-24 16:30:00',0,NULL,NULL),(19,7,3,80,'Evaluacion no aprobada',1,1,'2026-05-31',1,'2026-05-25 19:00:00',0,NULL,NULL),(20,5,6,50,'Pendiente',1,0,'2026-06-17',1,'2026-06-05 02:43:32',0,NULL,NULL),(26,3,1,0,'Pendiente',0,0,'2026-06-19',1,'2026-06-05 02:44:47',0,NULL,NULL),(27,2,1,100,'Completado',1,1,'2026-06-19',1,'2026-06-05 02:51:06',0,NULL,NULL),(29,6,6,100,'Completado',1,1,'2026-06-17',1,'2026-06-05 03:08:35',0,NULL,NULL),(31,8,6,50,'Pendiente',1,0,'2026-06-17',1,'2026-06-05 03:32:12',0,NULL,NULL),(32,2,6,100,'Completado',1,1,'2026-06-17',1,'2026-06-05 03:49:05',0,NULL,NULL),(33,4,6,100,'Completado',1,1,'2026-06-17',1,'2026-06-05 03:52:17',0,NULL,NULL),(35,9,1,100,'Completado',1,1,'2026-06-20',1,'2026-06-06 04:06:39',0,NULL,NULL),(36,9,6,100,'Completado',1,1,'2026-11-19',1,'2026-11-08 00:34:56',1,1,'2026-11-07 19:34:31'),(37,10,6,100,'Completado',1,1,'2026-12-24',1,'2026-12-14 03:01:49',0,NULL,NULL);
/*!40000 ALTER TABLE `avances` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cursos`
--

DROP TABLE IF EXISTS `cursos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cursos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `titulo` varchar(150) COLLATE utf8mb4_spanish_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_spanish_ci,
  `area` enum('IT','RRHH','BPO','Billing','PEO','Implementacion') COLLATE utf8mb4_spanish_ci NOT NULL,
  `duracion_horas` decimal(4,1) NOT NULL,
  `dias_para_finalizar` int DEFAULT '7',
  `responsable_id` int DEFAULT NULL,
  `estado` enum('Disponible','Inactivo') COLLATE utf8mb4_spanish_ci DEFAULT 'Disponible',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_curso_responsable` (`responsable_id`),
  CONSTRAINT `fk_curso_responsable` FOREIGN KEY (`responsable_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cursos`
--

LOCK TABLES `cursos` WRITE;
/*!40000 ALTER TABLE `cursos` DISABLE KEYS */;
INSERT INTO `cursos` VALUES (1,'Seguridad de la información','Curso orientado a fortalecer las buenas prácticas para proteger la información interna, los accesos y los datos sensibles de la organización.','IT',2.5,10,1,'Disponible','2026-06-04 02:44:12'),(2,'Inducción corporativa ITOS','Curso inicial para conocer la compañía, sus áreas, normas generales, cultura organizacional y lineamientos internos de trabajo.','BPO',2.0,7,2,'Disponible','2026-06-04 02:44:12'),(3,'Fundamentos de nómina BPO','Curso básico sobre conceptos, procesos y validaciones relacionadas con la operación de nómina en servicios BPO.','IT',5.5,8,1,'Disponible','2026-06-04 02:44:12'),(4,'Procesos de implementación','Curso orientado a explicar las etapas principales de implementación de servicios para clientes, levantamiento de información y seguimiento operativo.','Implementacion',3.0,7,3,'Disponible','2026-06-04 02:44:12'),(5,'Comunicación e inteligencia emocional','Curso enfocado en fortalecer la comunicación asertiva, el manejo de emociones y la colaboración en equipos de trabajo.','RRHH',2.0,6,2,'Disponible','2026-06-04 02:44:12'),(6,'Diligenciamiento de Métricas Hubspot','En este curso se explica como diligenciar las mtericas del proceso diario en Hubspot','BPO',4.0,8,2,'Disponible','2026-06-05 02:04:54');
/*!40000 ALTER TABLE `cursos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evaluaciones`
--

DROP TABLE IF EXISTS `evaluaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evaluaciones` (
  `id` int NOT NULL AUTO_INCREMENT,
  `curso_id` int NOT NULL,
  `titulo` varchar(150) COLLATE utf8mb4_spanish_ci NOT NULL,
  `puntaje_minimo` tinyint unsigned DEFAULT '70',
  `max_intentos_fallidos` int NOT NULL DEFAULT '3',
  `estado` enum('Activa','Inactiva') COLLATE utf8mb4_spanish_ci DEFAULT 'Activa',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_evaluacion_curso` (`curso_id`),
  CONSTRAINT `fk_evaluacion_curso` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evaluaciones`
--

LOCK TABLES `evaluaciones` WRITE;
/*!40000 ALTER TABLE `evaluaciones` DISABLE KEYS */;
INSERT INTO `evaluaciones` VALUES (1,1,'Evaluación de seguridad de la información',70,3,'Activa','2026-06-04 02:44:12'),(2,2,'Evaluación de inducción corporativa',70,3,'Activa','2026-06-04 02:44:12'),(3,3,'Evaluación de fundamentos de nómina BPO',70,3,'Activa','2026-06-04 02:44:12'),(4,4,'Evaluación de procesos de implementación',70,3,'Activa','2026-06-04 02:44:12'),(5,5,'Evaluación de comunicación e inteligencia emocional',70,3,'Activa','2026-06-04 02:44:12'),(6,6,'Evaliacion Diligencimiento Metricas',70,3,'Activa','2026-06-05 03:02:59');
/*!40000 ALTER TABLE `evaluaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inscripciones`
--

DROP TABLE IF EXISTS `inscripciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscripciones` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `curso_id` int NOT NULL,
  `asignado_por` int DEFAULT NULL,
  `fecha_asignacion` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `estado` enum('Asignado','Cancelado') COLLATE utf8mb4_spanish_ci DEFAULT 'Asignado',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_usuario_curso` (`usuario_id`,`curso_id`),
  KEY `fk_inscripcion_curso` (`curso_id`),
  KEY `fk_inscripcion_asignado_por` (`asignado_por`),
  CONSTRAINT `fk_inscripcion_asignado_por` FOREIGN KEY (`asignado_por`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_inscripcion_curso` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_inscripcion_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscripciones`
--

LOCK TABLES `inscripciones` WRITE;
/*!40000 ALTER TABLE `inscripciones` DISABLE KEYS */;
INSERT INTO `inscripciones` VALUES (1,5,1,2,'2026-02-03 13:00:00','Asignado'),(2,6,4,3,'2026-02-05 13:00:00','Asignado'),(3,5,2,2,'2026-03-04 13:00:00','Asignado'),(4,6,5,2,'2026-03-06 13:00:00','Asignado'),(5,7,1,1,'2026-03-10 13:00:00','Asignado'),(6,4,3,2,'2026-03-12 13:00:00','Asignado'),(7,5,3,4,'2026-04-02 13:00:00','Asignado'),(8,6,2,2,'2026-04-04 13:00:00','Asignado'),(9,7,2,1,'2026-04-08 13:00:00','Asignado'),(10,4,2,2,'2026-04-10 13:00:00','Asignado'),(11,3,4,1,'2026-04-12 13:00:00','Asignado'),(12,2,5,1,'2026-04-15 13:00:00','Asignado'),(13,5,5,2,'2026-05-05 13:00:00','Asignado'),(14,6,1,1,'2026-05-07 13:00:00','Asignado'),(15,7,5,2,'2026-05-10 13:00:00','Asignado'),(16,4,1,1,'2026-05-12 13:00:00','Asignado'),(17,5,4,3,'2026-05-18 13:00:00','Asignado'),(18,6,3,4,'2026-05-20 13:00:00','Asignado'),(19,7,3,4,'2026-05-22 13:00:00','Asignado');
/*!40000 ALTER TABLE `inscripciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `materiales`
--

DROP TABLE IF EXISTS `materiales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `materiales` (
  `id` int NOT NULL AUTO_INCREMENT,
  `curso_id` int NOT NULL,
  `titulo` varchar(150) COLLATE utf8mb4_spanish_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_spanish_ci,
  `tipo` enum('PDF','VIDEO','OTRO') COLLATE utf8mb4_spanish_ci NOT NULL,
  `nombre_archivo` varchar(255) COLLATE utf8mb4_spanish_ci NOT NULL,
  `ruta_archivo` varchar(500) COLLATE utf8mb4_spanish_ci NOT NULL,
  `mime_type` varchar(100) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `tamano_bytes` bigint DEFAULT NULL,
  `subido_por` int DEFAULT NULL,
  `fecha_subida` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `estado` enum('Activo','Inactivo') COLLATE utf8mb4_spanish_ci DEFAULT 'Activo',
  PRIMARY KEY (`id`),
  KEY `fk_material_curso` (`curso_id`),
  KEY `fk_material_usuario` (`subido_por`),
  CONSTRAINT `fk_material_curso` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_material_usuario` FOREIGN KEY (`subido_por`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `materiales`
--

LOCK TABLES `materiales` WRITE;
/*!40000 ALTER TABLE `materiales` DISABLE KEYS */;
INSERT INTO `materiales` VALUES (1,1,'Material 1','Material 1','PDF','1780626871210-Act_6.pdf','/uploads/1780626871210-Act_6.pdf','application/pdf',205264,1,'2026-06-05 02:34:31','Activo'),(2,1,'Material 2','Material 2','PDF','1780626883530-Calificaciones---CARLOS-ALBERTO-BELEÃO-ROZO-_-CampusVirtual---Ibero.pdf','/uploads/1780626883530-Calificaciones---CARLOS-ALBERTO-BELEÃO-ROZO-_-CampusVirtual---Ibero.pdf','application/pdf',80799,1,'2026-06-05 02:34:43','Activo'),(3,6,'Material 1','Material 1','PDF','1780627030883-Act_6.pdf','/uploads/1780627030883-Act_6.pdf','application/pdf',205264,1,'2026-06-05 02:37:10','Activo'),(4,6,'Material 2','Material 2','PDF','1780627042158-Calificaciones---CARLOS-ALBERTO-BELEÃO-ROZO-_-CampusVirtual---Ibero.pdf','/uploads/1780627042158-Calificaciones---CARLOS-ALBERTO-BELEÃO-ROZO-_-CampusVirtual---Ibero.pdf','application/pdf',80799,1,'2026-06-05 02:37:22','Activo'),(5,6,'¿Que es el pishing?','Explicacion corta de lo que es el pishing y como evitarlo.','VIDEO','1780628169227-ð£-Â¿QuÃ©-es-el-Phishing_-en-1-Minuto.mp4','/uploads/1780628169227-ð£-Â¿QuÃ©-es-el-Phishing_-en-1-Minuto.mp4','video/mp4',7268026,1,'2026-06-05 02:56:09','Inactivo'),(6,2,'material 1','material 1','PDF','1780628496731-Actividad-6.pdf','/uploads/1780628496731-Actividad-6.pdf','application/pdf',108931,1,'2026-06-05 03:01:36','Activo');
/*!40000 ALTER TABLE `materiales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `preguntas`
--

DROP TABLE IF EXISTS `preguntas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `preguntas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `evaluacion_id` int NOT NULL,
  `texto_pregunta` text COLLATE utf8mb4_spanish_ci NOT NULL,
  `opcion_a` varchar(255) COLLATE utf8mb4_spanish_ci NOT NULL,
  `opcion_b` varchar(255) COLLATE utf8mb4_spanish_ci NOT NULL,
  `opcion_c` varchar(255) COLLATE utf8mb4_spanish_ci NOT NULL,
  `opcion_d` varchar(255) COLLATE utf8mb4_spanish_ci NOT NULL,
  `respuesta_correcta` enum('A','B','C','D') COLLATE utf8mb4_spanish_ci NOT NULL,
  `estado` enum('Activa','Inactiva') COLLATE utf8mb4_spanish_ci DEFAULT 'Activa',
  `ponderacion` decimal(5,2) DEFAULT '1.00',
  PRIMARY KEY (`id`),
  KEY `fk_pregunta_evaluacion` (`evaluacion_id`),
  CONSTRAINT `fk_pregunta_evaluacion` FOREIGN KEY (`evaluacion_id`) REFERENCES `evaluaciones` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `preguntas`
--

LOCK TABLES `preguntas` WRITE;
/*!40000 ALTER TABLE `preguntas` DISABLE KEYS */;
INSERT INTO `preguntas` VALUES (1,1,'¿Cuál es una buena práctica para proteger la información de la empresa?','Compartir contraseñas con compañeros','Usar contraseñas seguras y no compartirlas','Guardar claves en notas visibles','Usar el mismo acceso para todos','B','Activa',1.00),(2,1,'¿Qué se debe hacer ante un correo sospechoso?','Abrir todos los enlaces','Responder solicitando más información','Reportarlo o validar con el área correspondiente','Reenviarlo a todo el equipo','C','Activa',1.00),(3,1,'¿Qué tipo de información debe manejarse con mayor cuidado?','Información pública','Datos sensibles y credenciales de acceso','Noticias generales','Mensajes sin contenido laboral','B','Activa',1.00),(4,2,'¿Cuál es el propósito principal de la inducción corporativa?','Evaluar sanciones laborales','Presentar la empresa, cultura y lineamientos internos','Eliminar procesos de capacitación','Reemplazar al jefe inmediato','B','Activa',1.00),(5,2,'¿Qué debe conocer un trabajador al ingresar a la organización?','Solo el nombre de sus compañeros','Las normas, áreas y responsabilidades generales','Únicamente su salario','Solo las redes sociales de la empresa','B','Activa',1.00),(6,2,'La cultura organizacional ayuda a:','Desconectar a los equipos','Alinear comportamientos y formas de trabajo','Evitar la comunicación interna','Eliminar responsabilidades','B','Activa',1.00),(7,3,'¿Qué es una validación básica dentro de un proceso de nómina?','Revisar únicamente el nombre del archivo','Confirmar datos, novedades y cálculos antes del cierre','Eliminar soportes de pago','Omitir revisiones para ahorrar tiempo','B','Activa',1.00),(8,3,'¿Por qué es importante la trazabilidad en nómina?','Porque permite identificar cambios, responsables y soportes','Porque reemplaza todos los controles','Porque evita documentar procesos','Porque solo sirve para auditorías externas','A','Activa',1.00),(9,3,'¿Qué puede generar un error no detectado en nómina?','Mejoras automáticas','Retrasos, reprocesos o pagos incorrectos','Mayor productividad inmediata','El cierre automático del proceso','B','Activa',1.00),(10,4,'¿Cuál es una etapa habitual en un proceso de implementación?','Levantamiento de información','Eliminación de requerimientos','Cierre sin pruebas','Asignación sin responsables','A','Activa',1.00),(11,4,'¿Por qué se realizan pruebas antes de salir a producción?','Para validar funcionamiento y reducir errores','Para retrasar el proyecto sin razón','Para evitar la documentación','Para eliminar usuarios del sistema','A','Activa',1.00),(12,4,'¿Qué documento ayuda a controlar compromisos del proyecto?','Acta o registro de seguimiento','Imagen sin contexto','Mensaje informal sin fecha','Archivo vacío','A','Activa',1.00),(13,5,'¿Qué caracteriza la comunicación asertiva?','Expresar ideas con claridad y respeto','Imponer opiniones sin escuchar','Evitar toda conversación','Responder de forma agresiva','A','Activa',1.00),(14,5,'La inteligencia emocional permite:','Reconocer y gestionar emociones en el trabajo','Ignorar los conflictos','Eliminar la empatía','Evitar la colaboración','A','Activa',1.00),(15,5,'Ante un conflicto laboral, una buena práctica es:','Escuchar, comprender y buscar una solución respetuosa','Responder con enojo','Culpar sin verificar','No comunicar nada','A','Activa',1.00),(16,2,'pregunta correcta es a','1','0','0','0','A','Activa',1.00),(17,2,'pregunta correcta es b','0','1','0','0','B','Activa',1.00),(18,2,'pregunta correcta es c','0','0','1','0','C','Activa',2.00),(19,2,'pregunta correcta es d','0','0','0','1','D','Activa',1.00),(20,2,'¿cual es una partner de ITOS?','Dayforce','Ultipay','Hubspot','Sigma','A','Activa',1.00),(21,6,'¿En donde se diligencian las metricas?','Ultipay','Hubspot','Smartsheet','Figma','B','Activa',1.00),(22,6,'pregunta correcta es a','1','0','0','0','A','Activa',1.00),(23,6,'pregunta correcta es b','0','1','0','0','B','Activa',1.00),(24,6,'pregunta correcta es c','0','0','1','0','C','Activa',2.00),(25,6,'pregunta correcta es d','0','0','0','1','D','Activa',1.00),(26,1,'pregunta correcta es a','1','0','0','0','A','Activa',1.00),(27,1,'pregunta correcta es b','0','1','0','0','B','Activa',1.00),(28,1,'pregunta correcta es c','0','0','1','0','C','Activa',2.00),(29,1,'pregunta correcta es d','0','0','0','1','D','Activa',1.00);
/*!40000 ALTER TABLE `preguntas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `progreso_materiales`
--

DROP TABLE IF EXISTS `progreso_materiales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `progreso_materiales` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `curso_id` int NOT NULL,
  `material_id` int NOT NULL,
  `completado` tinyint(1) DEFAULT '0',
  `fecha_completado` datetime DEFAULT NULL,
  `fecha_creacion` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_usuario_material` (`usuario_id`,`material_id`),
  KEY `idx_progreso_usuario_curso` (`usuario_id`,`curso_id`),
  KEY `idx_progreso_material` (`material_id`),
  KEY `fk_progreso_curso` (`curso_id`),
  CONSTRAINT `fk_progreso_curso` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`),
  CONSTRAINT `fk_progreso_material` FOREIGN KEY (`material_id`) REFERENCES `materiales` (`id`),
  CONSTRAINT `fk_progreso_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `progreso_materiales`
--

LOCK TABLES `progreso_materiales` WRITE;
/*!40000 ALTER TABLE `progreso_materiales` DISABLE KEYS */;
INSERT INTO `progreso_materiales` VALUES (4,5,6,3,1,'2026-06-04 21:43:31','2026-06-05 02:43:31'),(5,5,6,4,1,'2026-06-04 21:43:32','2026-06-05 02:43:32'),(6,2,1,1,1,'2026-06-04 21:50:38','2026-06-05 02:50:38'),(7,2,1,2,1,'2026-06-04 21:50:39','2026-06-05 02:50:39'),(10,6,6,3,1,'2026-06-04 22:08:23','2026-06-05 03:08:23'),(11,6,6,4,1,'2026-06-04 22:08:24','2026-06-05 03:08:24'),(16,8,6,3,1,'2026-06-04 22:32:09','2026-06-05 03:32:09'),(17,8,6,4,1,'2026-06-04 22:32:12','2026-06-05 03:32:12'),(18,2,6,3,1,'2026-06-04 22:48:56','2026-06-05 03:48:56'),(19,2,6,4,1,'2026-06-04 22:48:56','2026-06-05 03:48:56'),(20,4,6,3,1,'2026-06-04 22:52:06','2026-06-05 03:52:06'),(21,4,6,4,1,'2026-06-04 22:52:07','2026-06-05 03:52:07'),(24,9,1,1,1,'2026-06-05 23:06:23','2026-06-06 04:06:23'),(25,9,1,2,1,'2026-06-05 23:06:24','2026-06-06 04:06:24'),(26,9,6,3,1,'2026-11-07 19:33:01','2026-11-08 00:33:01'),(27,9,6,4,1,'2026-11-07 19:33:02','2026-11-08 00:33:02'),(28,10,6,3,1,'2026-12-13 21:51:27','2026-12-14 02:51:27'),(29,10,6,4,1,'2026-12-13 22:01:32','2026-12-14 03:01:32');
/*!40000 ALTER TABLE `progreso_materiales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resultados_evaluacion`
--

DROP TABLE IF EXISTS `resultados_evaluacion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resultados_evaluacion` (
  `id` int NOT NULL AUTO_INCREMENT,
  `usuario_id` int NOT NULL,
  `evaluacion_id` int NOT NULL,
  `puntaje` decimal(5,2) NOT NULL,
  `estado` enum('Aprobado','No aprobado') COLLATE utf8mb4_spanish_ci NOT NULL,
  `intento` int DEFAULT '1',
  `ciclo_repeticion` int NOT NULL DEFAULT '1',
  `fecha_presentacion` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_resultado_usuario` (`usuario_id`),
  KEY `fk_resultado_evaluacion` (`evaluacion_id`),
  CONSTRAINT `fk_resultado_evaluacion` FOREIGN KEY (`evaluacion_id`) REFERENCES `evaluaciones` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_resultado_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resultados_evaluacion`
--

LOCK TABLES `resultados_evaluacion` WRITE;
/*!40000 ALTER TABLE `resultados_evaluacion` DISABLE KEYS */;
INSERT INTO `resultados_evaluacion` VALUES (1,5,1,90.00,'Aprobado',1,1,'2026-02-14 21:30:00'),(2,6,4,86.00,'Aprobado',1,1,'2026-02-18 20:45:00'),(3,5,2,92.00,'Aprobado',1,1,'2026-03-11 15:20:00'),(4,6,5,88.00,'Aprobado',1,1,'2026-03-14 19:10:00'),(5,7,1,84.00,'Aprobado',1,1,'2026-03-20 14:40:00'),(6,4,3,90.00,'Aprobado',1,1,'2026-03-22 22:00:00'),(7,5,3,94.00,'Aprobado',1,1,'2026-04-10 16:15:00'),(8,6,2,85.00,'Aprobado',1,1,'2026-04-12 21:25:00'),(9,7,2,91.00,'Aprobado',1,1,'2026-04-15 18:35:00'),(10,4,2,87.00,'Aprobado',1,1,'2026-04-18 13:50:00'),(11,3,4,89.00,'Aprobado',1,1,'2026-04-20 17:30:00'),(12,2,5,93.00,'Aprobado',1,1,'2026-04-23 22:45:00'),(13,5,5,88.00,'Aprobado',1,1,'2026-05-12 14:00:00'),(14,6,1,95.00,'Aprobado',1,1,'2026-05-16 20:30:00'),(15,7,5,82.00,'Aprobado',1,1,'2026-05-17 16:00:00'),(16,4,1,90.00,'Aprobado',1,1,'2026-05-23 21:15:00'),(17,7,3,55.00,'No aprobado',1,1,'2026-05-25 19:00:00'),(18,2,1,100.00,'Aprobado',1,1,'2026-06-05 02:51:06'),(19,6,6,100.00,'Aprobado',1,1,'2026-06-05 03:08:35'),(23,2,6,100.00,'Aprobado',1,1,'2026-06-05 03:49:05'),(24,4,6,100.00,'Aprobado',1,1,'2026-06-05 03:52:17'),(28,9,1,100.00,'Aprobado',1,1,'2026-06-06 04:06:39'),(29,9,6,20.00,'No aprobado',1,1,'2026-11-08 00:33:27'),(30,9,6,100.00,'Aprobado',2,1,'2026-11-08 00:34:56'),(31,10,6,100.00,'Aprobado',1,1,'2026-12-14 03:01:49');
/*!40000 ALTER TABLE `resultados_evaluacion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) COLLATE utf8mb4_spanish_ci NOT NULL,
  `correo` varchar(150) COLLATE utf8mb4_spanish_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_spanish_ci NOT NULL,
  `rol` enum('Super Admin','Admin','Supervisor','Empleado') COLLATE utf8mb4_spanish_ci NOT NULL,
  `area` enum('IT','RRHH','BPO','Billing','PEO','Implementacion') COLLATE utf8mb4_spanish_ci NOT NULL,
  `cargo` varchar(120) COLLATE utf8mb4_spanish_ci DEFAULT NULL,
  `pais` varchar(80) COLLATE utf8mb4_spanish_ci DEFAULT 'Colombia',
  `estado` enum('Activo','Inactivo') COLLATE utf8mb4_spanish_ci DEFAULT 'Activo',
  `fecha_ingreso` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Carlos Beleño','carlos.beleno@itosacademy.com','$2b$10$mvco135/uWyBvrDOUbAO6Oe2Juf7Y7jIeEQLwkU74Ig62UxLETsqi','Super Admin','IT','Administrador de plataforma','Colombia','Activo','2024-01-15','2026-06-04 02:44:12'),(2,'Laura Méndez','laura.mendez@itosacademy.com','$2b$10$mvco135/uWyBvrDOUbAO6Oe2Juf7Y7jIeEQLwkU74Ig62UxLETsqi','Admin','BPO','Coordinadora de capacitación','Colombia','Activo','2024-02-01','2026-06-04 02:44:12'),(3,'Andrés García','andres.garcia@itosacademy.com','$2b$10$mvco135/uWyBvrDOUbAO6Oe2Juf7Y7jIeEQLwkU74Ig62UxLETsqi','Supervisor','Implementacion','Supervisor de implementación','Colombia','Activo','2024-03-10','2026-06-04 02:44:12'),(4,'Sofía Ramírez','sofia.ramirez@itosacademy.com','$2b$10$mvco135/uWyBvrDOUbAO6Oe2Juf7Y7jIeEQLwkU74Ig62UxLETsqi','Empleado','BPO','Supervisora BPO','Colombia','Activo','2024-03-18','2026-06-04 02:44:12'),(5,'Juan Pérez','juan.perez@itosacademy.com','$2b$10$mvco135/uWyBvrDOUbAO6Oe2Juf7Y7jIeEQLwkU74Ig62UxLETsqi','Empleado','BPO','Analista de nómina','Colombia','Activo','2024-04-01','2026-06-04 02:44:12'),(6,'María Rodríguez','maria.rodriguez@itosacademy.com','$2b$10$mvco135/uWyBvrDOUbAO6Oe2Juf7Y7jIeEQLwkU74Ig62UxLETsqi','Empleado','Implementacion','Consultora de implementación','Colombia','Activo','2024-04-15','2026-06-04 02:44:12'),(7,'Daniel Torres','daniel.torres@itosacademy.com','$2b$10$mvco135/uWyBvrDOUbAO6Oe2Juf7Y7jIeEQLwkU74Ig62UxLETsqi','Supervisor','IT','Auxiliar de soporte','Colombia','Activo','2024-05-01','2026-06-04 02:44:12'),(8,'Julian Calderon','Julian.Calderon@itosacademy.com','$2b$10$mvco135/uWyBvrDOUbAO6Oe2Juf7Y7jIeEQLwkU74Ig62UxLETsqi','Empleado','RRHH','Auxiliar de reclutamiento','Colombia','Activo','2026-06-04','2026-06-05 01:52:52'),(9,'Daniel Valdez','Daniel.Valdez@itosacademy.com','$2b$10$mvco135/uWyBvrDOUbAO6Oe2Juf7Y7jIeEQLwkU74Ig62UxLETsqi','Empleado','BPO','Analista de nomina','Colombia','Activo','2026-06-05','2026-06-06 04:03:16'),(10,'asd','prueba@itosacademy.com','$2b$10$sf3f3iR66wtc1aBbZtNjA.m3PoHyR19XfvBNXgQ/Ea6VAD/zOjnnu','Empleado','BPO','cAM','Colombia','Activo',NULL,'2026-12-14 02:46:03');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-13 22:09:47
