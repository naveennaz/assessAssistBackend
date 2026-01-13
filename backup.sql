-- MySQL dump 10.13  Distrib 9.5.0, for macos15.4 (arm64)
--
-- Host: localhost    Database: assess_assist_db
-- ------------------------------------------------------
-- Server version	8.4.7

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
-- Table structure for table `assessment_notes`
--

DROP TABLE IF EXISTS `assessment_notes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessment_notes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `noteType` enum('observation','diagnosis','treatment','progress','general') COLLATE utf8mb4_unicode_ci DEFAULT 'general',
  `isConfidential` tinyint(1) DEFAULT '0',
  `assessmentId` int NOT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_assessment` (`assessmentId`),
  KEY `idx_note_type` (`noteType`),
  KEY `idx_created_at` (`createdAt`),
  CONSTRAINT `assessment_notes_ibfk_1` FOREIGN KEY (`assessmentId`) REFERENCES `assessments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessment_notes`
--

LOCK TABLES `assessment_notes` WRITE;
/*!40000 ALTER TABLE `assessment_notes` DISABLE KEYS */;
INSERT INTO `assessment_notes` VALUES (1,'Initial Observations','Patient appeared anxious but cooperative. Good eye contact maintained throughout session. Spoke clearly about symptoms and their impact on daily life.','observation',0,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(2,'Symptom Assessment','GAD-7 Score: 14 (Moderate anxiety)\nReports difficulty sleeping, constant worry, muscle tension\nSymptoms present for approximately 6 months','diagnosis',0,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(3,'Treatment Goals','Short-term: Reduce anxiety symptoms by 30% within 4 weeks\nLong-term: Develop sustainable coping mechanisms\nLearn to identify and challenge anxious thoughts','treatment',0,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(4,'Session 2 Progress','Patient reports practicing deep breathing exercises daily. Noticed slight improvement in sleep quality. Still experiencing worry but feeling more in control.','progress',0,2,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(5,'Homework Assignment','Assigned thought record worksheet to identify automatic negative thoughts. Practice progressive muscle relaxation twice daily.','treatment',0,2,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(6,'Behavioral Observations','Child demonstrated difficulty sitting still during assessment. Frequently interrupted. Showed impulsivity in responses. Unable to complete tasks requiring sustained attention.','observation',0,3,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(7,'Parent Interview Notes','Parents report similar behaviors at home. Struggles with homework completion. Often forgets instructions. Has trouble organizing belongings.','observation',0,3,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(8,'School Report Review','Teacher reports academic performance below potential. Disruptive in class. Difficulty following multi-step instructions. Positive peer relationships.','observation',0,3,'2025-10-29 08:33:45','2025-10-29 08:33:45');
/*!40000 ALTER TABLE `assessment_notes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assessments`
--

DROP TABLE IF EXISTS `assessments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assessments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `assessmentType` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'e.g., Initial Assessment, Follow-up, Psychological Evaluation',
  `status` enum('scheduled','in-progress','completed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'scheduled',
  `scheduledDate` datetime DEFAULT NULL,
  `completedDate` datetime DEFAULT NULL,
  `duration` int DEFAULT NULL COMMENT 'Duration in minutes',
  `chiefComplaint` text COLLATE utf8mb4_unicode_ci COMMENT 'Main reason for the assessment',
  `diagnosis` text COLLATE utf8mb4_unicode_ci,
  `treatmentPlan` text COLLATE utf8mb4_unicode_ci,
  `recommendations` text COLLATE utf8mb4_unicode_ci,
  `scores` json DEFAULT NULL COMMENT 'For storing test scores and results',
  `summary` text COLLATE utf8mb4_unicode_ci COMMENT 'Overall assessment summary',
  `psychologistId` int NOT NULL,
  `patientId` int NOT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_psychologist` (`psychologistId`),
  KEY `idx_patient` (`patientId`),
  KEY `idx_status` (`status`),
  KEY `idx_scheduled_date` (`scheduledDate`),
  KEY `idx_completed_date` (`completedDate`),
  CONSTRAINT `assessments_ibfk_1` FOREIGN KEY (`psychologistId`) REFERENCES `psychologists` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `assessments_ibfk_2` FOREIGN KEY (`patientId`) REFERENCES `patients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assessments`
--

LOCK TABLES `assessments` WRITE;
/*!40000 ALTER TABLE `assessments` DISABLE KEYS */;
INSERT INTO `assessments` VALUES (1,'Initial Psychological Evaluation','Comprehensive psychological assessment','Initial Assessment','completed','2025-10-15 10:00:00','2025-10-15 11:30:00',90,'Anxiety and stress management','Generalized Anxiety Disorder (GAD), Moderate','Cognitive Behavioral Therapy (CBT) - 12 weekly sessions\nStress management techniques\nRelaxation exercises','Continue with weekly therapy sessions\nPractice mindfulness daily\nConsider medication consultation if symptoms persist',NULL,'Patient presents with moderate anxiety symptoms affecting daily functioning. Shows good insight and motivation for treatment. Recommended CBT with possible pharmacological support.',1,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(2,'Follow-up Session','Progress review and treatment adjustment','Follow-up','completed','2025-10-22 14:00:00','2025-10-22 15:00:00',60,'Follow-up on anxiety treatment','Generalized Anxiety Disorder (GAD), Improving','Continue CBT sessions\nIncrease exposure therapy exercises','Patient showing positive response to treatment\nContinue current therapeutic approach',NULL,'Significant improvement noted. Patient reports reduced anxiety levels and better coping mechanisms.',1,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(3,'Child Behavioral Assessment','Assessment of behavioral concerns in school setting','Behavioral Evaluation','completed','2025-10-18 09:00:00','2025-10-18 11:00:00',120,'Difficulty focusing in class, hyperactive behavior','Attention-Deficit/Hyperactivity Disorder (ADHD), Combined Type','Behavioral intervention plan for school\nParent training sessions\nCoordination with school counselor','Implement structured daily routine\nRegular follow-ups every 2 weeks\nConsider medication evaluation',NULL,'Child exhibits classic ADHD symptoms. Comprehensive treatment plan developed involving parents and school.',2,4,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(4,'Cognitive Assessment','Neuropsychological evaluation for memory concerns','Neuropsychological Evaluation','in-progress','2025-10-25 11:00:00',NULL,NULL,'Memory loss and cognitive decline',NULL,NULL,NULL,NULL,NULL,3,5,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(5,'Depression Screening','Initial screening for depression symptoms','Initial Assessment','scheduled','2025-10-30 15:00:00',NULL,NULL,'Persistent sadness and loss of interest',NULL,NULL,NULL,NULL,NULL,1,3,'2025-10-29 08:33:45','2025-10-29 08:33:45');
/*!40000 ALTER TABLE `assessments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patients` (
  `id` int NOT NULL AUTO_INCREMENT,
  `firstName` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lastName` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dateOfBirth` date NOT NULL,
  `gender` enum('male','female','other','prefer-not-to-say') COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `emergencyContact` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emergencyPhone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `medicalHistory` text COLLATE utf8mb4_unicode_ci COMMENT 'Can store JSON or plain text',
  `notes` text COLLATE utf8mb4_unicode_ci COMMENT 'General notes about the patient',
  `psychologistId` int NOT NULL,
  `isActive` tinyint(1) DEFAULT '1',
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_psychologist` (`psychologistId`),
  KEY `idx_name` (`lastName`,`firstName`),
  KEY `idx_active` (`isActive`),
  CONSTRAINT `patients_ibfk_1` FOREIGN KEY (`psychologistId`) REFERENCES `psychologists` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,'John','Smith','1985-03-15','male','john.smith@email.com','+1-555-1001','100 Main St, Apt 2B, New York, NY 10002','Jane Smith (spouse)','+1-555-1002',NULL,NULL,1,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(2,'Maria','Garcia','1992-07-22','female','maria.garcia@email.com','+1-555-1003','200 Oak Ave, Los Angeles, CA 90002','Carlos Garcia (father)','+1-555-1004',NULL,NULL,2,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(3,'David','Lee','1978-11-08','male','david.lee@email.com','+1-555-1005','300 Elm Dr, Chicago, IL 60602','Susan Lee (sister)','+1-555-1006',NULL,NULL,1,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(4,'Emma','Wilson','2010-05-30','female','parent.wilson@email.com','+1-555-1007','400 Pine Rd, Los Angeles, CA 90003','Robert Wilson (father)','+1-555-1007',NULL,NULL,2,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(5,'Robert','Brown','1965-09-12','male','robert.brown@email.com','+1-555-1008','500 Maple Ln, Chicago, IL 60603','Mary Brown (wife)','+1-555-1009',NULL,NULL,3,1,'2025-10-29 08:33:45','2025-10-29 08:33:45');
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permission`
--

DROP TABLE IF EXISTS `permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `resource` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'e.g., users, assessments, patients',
  `action` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'e.g., create, read, update, delete, list, all',
  `description` text COLLATE utf8mb4_unicode_ci,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_resource_action` (`resource`,`action`),
  KEY `idx_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission`
--

LOCK TABLES `permission` WRITE;
/*!40000 ALTER TABLE `permission` DISABLE KEYS */;
INSERT INTO `permission` VALUES (59,'ALL_USERS','users','all','Full access to user management','2025-10-30 11:58:02','2025-10-30 11:58:02'),(60,'READ_USERS','users','read','Can view user information','2025-10-30 11:58:02','2025-10-30 11:58:02'),(61,'CREATE_USERS','users','create','Can create new users','2025-10-30 11:58:02','2025-10-30 11:58:02'),(62,'UPDATE_USERS','users','update','Can update user information','2025-10-30 11:58:02','2025-10-30 11:58:02'),(63,'DELETE_USERS','users','delete','Can delete users','2025-10-30 11:58:02','2025-10-30 11:58:02'),(64,'ALL_ROLES','roles','all','Full access to role management','2025-10-30 11:58:02','2025-10-30 11:58:02'),(65,'READ_ROLES','roles','read','Can view roles','2025-10-30 11:58:02','2025-10-30 11:58:02'),(66,'CREATE_ROLES','roles','create','Can create new roles','2025-10-30 11:58:02','2025-10-30 11:58:02'),(67,'UPDATE_ROLES','roles','update','Can update roles','2025-10-30 11:58:02','2025-10-30 11:58:02'),(68,'DELETE_ROLES','roles','delete','Can delete roles','2025-10-30 11:58:02','2025-10-30 11:58:02'),(69,'ALL_PERMISSIONS','permissions','all','Full access to permission management','2025-10-30 11:58:02','2025-10-30 11:58:02'),(70,'READ_PERMISSIONS','permissions','read','Can view permissions','2025-10-30 11:58:02','2025-10-30 11:58:02'),(71,'ALL_ASSESSMENTS','assessments','all','Full access to assessment management','2025-10-30 11:58:02','2025-10-30 11:58:02'),(72,'READ_ASSESSMENTS','assessments','read','Can view assessments','2025-10-30 11:58:02','2025-10-30 11:58:02'),(73,'CREATE_ASSESSMENTS','assessments','create','Can create new assessments','2025-10-30 11:58:02','2025-10-30 11:58:02'),(74,'UPDATE_ASSESSMENTS','assessments','update','Can update assessments','2025-10-30 11:58:02','2025-10-30 11:58:02'),(75,'DELETE_ASSESSMENTS','assessments','delete','Can delete assessments','2025-10-30 11:58:02','2025-10-30 11:58:02'),(76,'ALL_PATIENTS','patients','all','Full access to patient management','2025-10-30 11:58:02','2025-10-30 11:58:02'),(77,'READ_PATIENTS','patients','read','Can view patient information','2025-10-30 11:58:02','2025-10-30 11:58:02'),(78,'CREATE_PATIENTS','patients','create','Can create new patient records','2025-10-30 11:58:02','2025-10-30 11:58:02'),(79,'UPDATE_PATIENTS','patients','update','Can update patient information','2025-10-30 11:58:02','2025-10-30 11:58:02'),(80,'DELETE_PATIENTS','patients','delete','Can delete patient records','2025-10-30 11:58:02','2025-10-30 11:58:02'),(81,'ALL_QUESTIONS','questions','all','Full access to question management','2025-10-30 11:58:02','2025-10-30 11:58:02'),(82,'READ_QUESTIONS','questions','read','Can view questions','2025-10-30 11:58:02','2025-10-30 11:58:02'),(83,'CREATE_QUESTIONS','questions','create','Can create questions','2025-10-30 11:58:02','2025-10-30 11:58:02'),(84,'UPDATE_QUESTIONS','questions','update','Can update questions','2025-10-30 11:58:02','2025-10-30 11:58:02'),(85,'DELETE_QUESTIONS','questions','delete','Can delete questions','2025-10-30 11:58:02','2025-10-30 11:58:02'),(86,'ALL_RESPONSES','responses','all','Full access to response management','2025-10-30 11:58:02','2025-10-30 11:58:02'),(87,'READ_RESPONSES','responses','read','Can view responses','2025-10-30 11:58:02','2025-10-30 11:58:02'),(88,'CREATE_RESPONSES','responses','create','Can submit responses','2025-10-30 11:58:02','2025-10-30 11:58:02'),(89,'UPDATE_RESPONSES','responses','update','Can update responses','2025-10-30 11:58:02','2025-10-30 11:58:02'),(90,'DELETE_RESPONSES','responses','delete','Can delete responses','2025-10-30 11:58:02','2025-10-30 11:58:02');
/*!40000 ALTER TABLE `permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `psychologists`
--

DROP TABLE IF EXISTS `psychologists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `psychologists` (
  `id` int NOT NULL AUTO_INCREMENT,
  `firstName` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lastName` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `licenseNumber` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `specialization` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'e.g., Clinical Psychology, Child Psychology',
  `credentials` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'e.g., PhD, Licensed Clinical Psychologist',
  `clinicName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `clinicAddress` text COLLATE utf8mb4_unicode_ci,
  `isActive` tinyint(1) DEFAULT '1',
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_email` (`email`),
  KEY `idx_license` (`licenseNumber`),
  KEY `idx_active` (`isActive`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `psychologists`
--

LOCK TABLES `psychologists` WRITE;
/*!40000 ALTER TABLE `psychologists` DISABLE KEYS */;
INSERT INTO `psychologists` VALUES (1,'Dr. Sarah','Johnson','sarah.johnson@psyclinic.com','+1-555-0101','PSY-12345','Clinical Psychology','PhD, Licensed Clinical Psychologist','Mind & Wellness Clinic','123 Health St, New York, NY 10001',1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(2,'Dr. Michael','Chen','michael.chen@psyclinic.com','+1-555-0102','PSY-67890','Child Psychology','PsyD, Board Certified','Child Development Center','456 Care Ave, Los Angeles, CA 90001',1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(3,'Dr. Emily','Rodriguez','emily.rodriguez@psyclinic.com','+1-555-0103','PSY-24680','Neuropsychology','PhD, ABPP-CN','Neuroscience Institute','789 Brain Blvd, Chicago, IL 60601',1,'2025-10-29 08:33:45','2025-10-29 08:33:45');
/*!40000 ALTER TABLE `psychologists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `questions`
--

DROP TABLE IF EXISTS `questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `questions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `questionText` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `questionType` enum('multiple_choice','single_select','multi_select','descriptive','rating_scale','yes_no') COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` json DEFAULT NULL COMMENT 'Array of options for select/multiple choice questions',
  `minRating` int DEFAULT NULL COMMENT 'Minimum value for rating scale',
  `maxRating` int DEFAULT NULL COMMENT 'Maximum value for rating scale',
  `category` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Question category like Anxiety, Depression, etc',
  `orderIndex` int DEFAULT '0',
  `isRequired` tinyint(1) DEFAULT '0',
  `assessmentId` int NOT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_assessment` (`assessmentId`),
  KEY `idx_category` (`category`),
  KEY `idx_order` (`orderIndex`),
  CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`assessmentId`) REFERENCES `assessments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `questions`
--

LOCK TABLES `questions` WRITE;
/*!40000 ALTER TABLE `questions` DISABLE KEYS */;
INSERT INTO `questions` VALUES (1,'Over the last 2 weeks, how often have you felt nervous, anxious, or on edge?','single_select','[\"Not at all\", \"Several days\", \"More than half the days\", \"Nearly every day\"]',NULL,NULL,'Anxiety',1,1,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(2,'How would you rate your overall anxiety level on a scale of 1-10?','rating_scale',NULL,1,10,'Anxiety',2,1,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(3,'Which of the following symptoms have you experienced? (Select all that apply)','multi_select','[\"Racing thoughts\", \"Difficulty sleeping\", \"Rapid heartbeat\", \"Sweating\", \"Trembling\", \"Difficulty concentrating\", \"Muscle tension\", \"Restlessness\"]',NULL,NULL,'Anxiety',3,1,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(4,'Please describe any specific situations or triggers that make your anxiety worse:','descriptive',NULL,NULL,NULL,'Anxiety',4,0,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(5,'Are you currently taking any medication for anxiety or depression?','yes_no','[\"Yes\", \"No\"]',NULL,NULL,'Medical History',5,1,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(6,'How much does anxiety interfere with your daily activities?','single_select','[\"Not at all\", \"Somewhat\", \"Moderately\", \"Severely\"]',NULL,NULL,'Functional Impact',6,1,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(7,'Over the last 2 weeks, how often have you felt down, depressed, or hopeless?','single_select','[\"Not at all\", \"Several days\", \"More than half the days\", \"Nearly every day\"]',NULL,NULL,'Depression',1,1,2,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(8,'How would you rate your current mood on a scale of 1-10? (1=Very sad, 10=Very happy)','rating_scale',NULL,1,10,'Depression',2,1,2,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(9,'Have you experienced any of the following? (Select all that apply)','multi_select','[\"Loss of interest in hobbies\", \"Changes in appetite\", \"Sleep problems\", \"Fatigue or low energy\", \"Difficulty concentrating\", \"Feelings of worthlessness\", \"Moving or speaking slowly\"]',NULL,NULL,'Depression',3,1,2,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(10,'Have you had any thoughts of self-harm or suicide?','yes_no','[\"Yes\", \"No\"]',NULL,NULL,'Safety Assessment',4,1,2,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(11,'Describe any recent major life changes or stressors:','descriptive',NULL,NULL,NULL,'Psychosocial',5,0,2,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(12,'How often does the child have difficulty sustaining attention in tasks or play?','single_select','[\"Never\", \"Rarely\", \"Sometimes\", \"Often\", \"Very Often\"]',NULL,NULL,'Attention',1,1,3,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(13,'Rate the severity of hyperactivity symptoms (1=Minimal, 10=Severe):','rating_scale',NULL,1,10,'Hyperactivity',2,1,3,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(14,'Which behaviors have you observed? (Select all that apply)','multi_select','[\"Fidgets with hands or feet\", \"Difficulty remaining seated\", \"Interrupts others\", \"Difficulty waiting turn\", \"Talks excessively\", \"Loses things\", \"Easily distracted\", \"Forgetful\"]',NULL,NULL,'ADHD Symptoms',3,1,3,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(15,'Does the child have any previous diagnoses or currently taking medication?','yes_no','[\"Yes\", \"No\"]',NULL,NULL,'Medical History',4,1,3,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(16,'Describe the child\'s performance in school and social interactions:','descriptive',NULL,NULL,NULL,'Functional Assessment',5,0,3,'2025-10-29 08:33:45','2025-10-29 08:33:45');
/*!40000 ALTER TABLE `questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `responses`
--

DROP TABLE IF EXISTS `responses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `responses` (
  `id` int NOT NULL AUTO_INCREMENT,
  `textResponse` text COLLATE utf8mb4_unicode_ci COMMENT 'For descriptive answers',
  `selectedOption` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'For single select questions',
  `selectedOptions` json DEFAULT NULL COMMENT 'Array of selected options for multi-select',
  `ratingValue` int DEFAULT NULL COMMENT 'Value for rating scale questions',
  `questionId` int NOT NULL,
  `assessmentId` int NOT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_question` (`questionId`),
  KEY `idx_assessment` (`assessmentId`),
  CONSTRAINT `responses_ibfk_1` FOREIGN KEY (`questionId`) REFERENCES `questions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `responses_ibfk_2` FOREIGN KEY (`assessmentId`) REFERENCES `assessments` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responses`
--

LOCK TABLES `responses` WRITE;
/*!40000 ALTER TABLE `responses` DISABLE KEYS */;
INSERT INTO `responses` VALUES (1,NULL,'More than half the days',NULL,NULL,1,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(2,NULL,'No',NULL,NULL,5,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(3,NULL,'Moderately',NULL,NULL,6,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(4,NULL,NULL,NULL,7,2,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(5,NULL,NULL,'[\"Racing thoughts\", \"Difficulty sleeping\", \"Difficulty concentrating\", \"Muscle tension\"]',NULL,3,1,'2025-10-29 08:33:45','2025-10-29 08:33:45'),(6,'Work deadlines and presentations make me very anxious. Also feel anxious in crowded social settings like parties or large gatherings. Sometimes wake up feeling anxious without any specific trigger.',NULL,NULL,NULL,4,1,'2025-10-29 08:33:45','2025-10-29 08:33:45');
/*!40000 ALTER TABLE `responses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  KEY `idx_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'Admin','System administrator with full access to all features','2025-10-29 09:47:27','2025-10-29 09:47:27'),(2,'Psychologist','Licensed psychologist who can assess patients and manage assessments','2025-10-29 09:47:27','2025-10-29 09:47:27'),(3,'Patient','Patient who can view their own assessments and respond to questions','2025-10-29 09:47:27','2025-10-29 09:47:27'),(4,'Receptionist','Front desk staff who can schedule appointments and manage patient records','2025-10-29 09:47:27','2025-10-29 09:47:27');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rolePermission`
--

DROP TABLE IF EXISTS `rolePermission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rolePermission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `roleId` int NOT NULL,
  `permissionId` int NOT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_role_permission` (`roleId`,`permissionId`),
  KEY `idx_role` (`roleId`),
  KEY `idx_permission` (`permissionId`),
  CONSTRAINT `rolepermission_ibfk_1` FOREIGN KEY (`roleId`) REFERENCES `role` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `rolepermission_ibfk_2` FOREIGN KEY (`permissionId`) REFERENCES `permission` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=279 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rolePermission`
--

LOCK TABLES `rolePermission` WRITE;
/*!40000 ALTER TABLE `rolePermission` DISABLE KEYS */;
INSERT INTO `rolePermission` VALUES (177,1,71,'2025-10-30 11:58:02'),(178,1,73,'2025-10-30 11:58:02'),(179,1,75,'2025-10-30 11:58:02'),(180,1,72,'2025-10-30 11:58:02'),(181,1,74,'2025-10-30 11:58:02'),(182,1,76,'2025-10-30 11:58:02'),(183,1,78,'2025-10-30 11:58:02'),(184,1,80,'2025-10-30 11:58:02'),(185,1,77,'2025-10-30 11:58:02'),(186,1,79,'2025-10-30 11:58:02'),(187,1,69,'2025-10-30 11:58:02'),(188,1,70,'2025-10-30 11:58:02'),(189,1,81,'2025-10-30 11:58:02'),(190,1,83,'2025-10-30 11:58:02'),(191,1,85,'2025-10-30 11:58:02'),(192,1,82,'2025-10-30 11:58:02'),(193,1,84,'2025-10-30 11:58:02'),(194,1,86,'2025-10-30 11:58:02'),(195,1,88,'2025-10-30 11:58:02'),(196,1,90,'2025-10-30 11:58:02'),(197,1,87,'2025-10-30 11:58:02'),(198,1,89,'2025-10-30 11:58:02'),(199,1,64,'2025-10-30 11:58:02'),(200,1,66,'2025-10-30 11:58:02'),(201,1,68,'2025-10-30 11:58:02'),(202,1,65,'2025-10-30 11:58:02'),(203,1,67,'2025-10-30 11:58:02'),(204,1,59,'2025-10-30 11:58:02'),(205,1,61,'2025-10-30 11:58:02'),(206,1,63,'2025-10-30 11:58:02'),(207,1,60,'2025-10-30 11:58:02'),(208,1,62,'2025-10-30 11:58:02'),(240,2,71,'2025-10-30 11:58:02'),(241,2,73,'2025-10-30 11:58:02'),(242,2,75,'2025-10-30 11:58:02'),(243,2,72,'2025-10-30 11:58:02'),(244,2,74,'2025-10-30 11:58:02'),(245,2,76,'2025-10-30 11:58:02'),(246,2,78,'2025-10-30 11:58:02'),(247,2,80,'2025-10-30 11:58:02'),(248,2,77,'2025-10-30 11:58:02'),(249,2,79,'2025-10-30 11:58:02'),(250,2,81,'2025-10-30 11:58:02'),(251,2,83,'2025-10-30 11:58:02'),(252,2,85,'2025-10-30 11:58:02'),(253,2,82,'2025-10-30 11:58:02'),(254,2,84,'2025-10-30 11:58:02'),(255,2,86,'2025-10-30 11:58:02'),(256,2,88,'2025-10-30 11:58:02'),(257,2,90,'2025-10-30 11:58:02'),(258,2,87,'2025-10-30 11:58:02'),(259,2,89,'2025-10-30 11:58:02'),(271,3,72,'2025-10-30 11:58:02'),(272,3,88,'2025-10-30 11:58:02'),(273,3,87,'2025-10-30 11:58:02'),(274,4,73,'2025-10-30 11:58:02'),(275,4,72,'2025-10-30 11:58:02'),(276,4,78,'2025-10-30 11:58:02'),(277,4,77,'2025-10-30 11:58:02'),(278,4,79,'2025-10-30 11:58:02');
/*!40000 ALTER TABLE `rolePermission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `firstName` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `lastName` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Hashed password',
  `roleId` int NOT NULL,
  `dateOfBirth` date DEFAULT NULL,
  `gender` enum('male','female','other','prefer_not_to_say') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `licenseNumber` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `specialization` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `credentials` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `clinicName` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `clinicAddress` text COLLATE utf8mb4_unicode_ci,
  `emergencyContact` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emergencyPhone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `medicalHistory` text COLLATE utf8mb4_unicode_ci,
  `assignedPsychologistId` int DEFAULT NULL COMMENT 'For patient users',
  `isActive` tinyint(1) DEFAULT '1',
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_email` (`email`),
  KEY `idx_role` (`roleId`),
  KEY `idx_license` (`licenseNumber`),
  KEY `idx_active` (`isActive`),
  KEY `idx_assigned_psychologist` (`assignedPsychologistId`),
  CONSTRAINT `user_ibfk_1` FOREIGN KEY (`roleId`) REFERENCES `role` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `user_ibfk_2` FOREIGN KEY (`assignedPsychologistId`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Admin','User','admin@psyclinic.com','+1-555-0001','$2b$10$02/RZKyXsSAEJJHkKmH7Oe9reIZQ./jy8m2qhMjDZqEAuuMcEt2q6',1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2025-10-29 09:47:27','2025-10-30 11:31:24'),(2,'Dr. Sarah','Johnson','sarah.johnson@psyclinic.com','+1-555-0101','$2b$10$02/RZKyXsSAEJJHkKmH7Oe9reIZQ./jy8m2qhMjDZqEAuuMcEt2q6',2,NULL,NULL,NULL,'PSY-12345','Clinical Psychology','PhD, Licensed Clinical Psychologist','Mind & Wellness Clinic','123 Health St, New York, NY 10001',NULL,NULL,NULL,NULL,1,'2025-10-29 09:47:27','2025-10-30 11:31:24'),(3,'Dr. Michael','Chen','michael.chen@psyclinic.com','+1-555-0102','$2b$10$02/RZKyXsSAEJJHkKmH7Oe9reIZQ./jy8m2qhMjDZqEAuuMcEt2q6',2,NULL,NULL,NULL,'PSY-67890','Child Psychology','PsyD, Board Certified','Child Development Center','456 Care Ave, Los Angeles, CA 90001',NULL,NULL,NULL,NULL,1,'2025-10-29 09:47:27','2025-10-30 11:31:24'),(4,'Dr. Emily','Rodriguez','emily.rodriguez@psyclinic.com','+1-555-0103','$2b$10$02/RZKyXsSAEJJHkKmH7Oe9reIZQ./jy8m2qhMjDZqEAuuMcEt2q6',2,NULL,NULL,NULL,'PSY-24680','Neuropsychology','PhD, ABPP-CN','Neuroscience Institute','789 Brain Blvd, Chicago, IL 60601',NULL,NULL,NULL,NULL,1,'2025-10-29 09:47:27','2025-10-30 11:31:24'),(5,'John','Smith','john.smith@email.com','+1-555-1001','$2b$10$02/RZKyXsSAEJJHkKmH7Oe9reIZQ./jy8m2qhMjDZqEAuuMcEt2q6',3,'1985-03-15','male','100 Main St, Apt 2B, New York, NY 10002',NULL,NULL,NULL,NULL,NULL,'Jane Smith (spouse)','+1-555-1002',NULL,2,1,'2025-10-29 09:47:27','2025-10-30 11:31:24'),(6,'Maria','Garcia','maria.garcia@email.com','+1-555-1003','$2b$10$02/RZKyXsSAEJJHkKmH7Oe9reIZQ./jy8m2qhMjDZqEAuuMcEt2q6',3,'1992-07-22','female','200 Oak Ave, Los Angeles, CA 90002',NULL,NULL,NULL,NULL,NULL,'Carlos Garcia (father)','+1-555-1004',NULL,3,1,'2025-10-29 09:47:27','2025-10-30 11:31:24'),(7,'David','Lee','david.lee@email.com','+1-555-1005','$2b$10$02/RZKyXsSAEJJHkKmH7Oe9reIZQ./jy8m2qhMjDZqEAuuMcEt2q6',3,'1978-11-08','male','300 Elm Dr, Chicago, IL 60602',NULL,NULL,NULL,NULL,NULL,'Susan Lee (sister)','+1-555-1006',NULL,2,1,'2025-10-29 09:47:27','2025-10-30 11:31:24'),(8,'Emma','Wilson','emma.wilson@email.com','+1-555-1007','$2b$10$02/RZKyXsSAEJJHkKmH7Oe9reIZQ./jy8m2qhMjDZqEAuuMcEt2q6',3,'2010-05-30','female','400 Pine Rd, Los Angeles, CA 90003',NULL,NULL,NULL,NULL,NULL,'Robert Wilson (father)','+1-555-1007',NULL,3,1,'2025-10-29 09:47:27','2025-10-30 11:31:24'),(9,'Robert','Brown','robert.brown@email.com','+1-555-1008','$2b$10$02/RZKyXsSAEJJHkKmH7Oe9reIZQ./jy8m2qhMjDZqEAuuMcEt2q6',3,'1965-09-12','male','500 Maple Ln, Chicago, IL 60603',NULL,NULL,NULL,NULL,NULL,'Mary Brown (wife)','+1-555-1009',NULL,4,1,'2025-10-29 09:47:27','2025-10-30 11:31:24'),(10,'Lisa','Martinez','lisa.martinez@psyclinic.com','+1-555-0201','$2b$10$02/RZKyXsSAEJJHkKmH7Oe9reIZQ./jy8m2qhMjDZqEAuuMcEt2q6',4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'2025-10-29 09:47:27','2025-10-30 11:31:24');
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

-- Dump completed on 2026-01-13 11:18:45
