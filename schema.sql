-- JNV School Database Backup
-- Generated: 2026-02-27 13:58:23
-- Server: localhost | Database: svaobtfy_aryanschools
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS=0;

-- Table: admission_notes
DROP TABLE IF EXISTS `admission_notes`;
CREATE TABLE `admission_notes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `admission_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `note` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_admission` (`admission_id`),
  KEY `fk_admnote_user` (`user_id`),
  CONSTRAINT `fk_admnote_admission` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_admnote_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `admission_notes` (`id`,`admission_id`,`user_id`,`note`,`created_at`) VALUES
('1','4','1','Rejected','2026-02-27 00:27:39');

-- Table: admission_status_history
DROP TABLE IF EXISTS `admission_status_history`;
CREATE TABLE `admission_status_history` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `admission_id` int(10) unsigned NOT NULL,
  `old_status` varchar(30) DEFAULT NULL,
  `new_status` varchar(30) NOT NULL,
  `changed_by` int(10) unsigned DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_admission` (`admission_id`),
  KEY `fk_admhist_user` (`changed_by`),
  CONSTRAINT `fk_admhist_admission` FOREIGN KEY (`admission_id`) REFERENCES `admissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_admhist_user` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `admission_status_history` (`id`,`admission_id`,`old_status`,`new_status`,`changed_by`,`remarks`,`created_at`) VALUES
('1','4',NULL,'new',NULL,'Application submitted online','2026-02-26 20:01:59'),
('2','4','new','rejected','1','','2026-02-27 00:27:45'),
('3','3','new','interview_scheduled','1','Interview scheduled','2026-02-27 00:31:57');

-- Table: admissions
DROP TABLE IF EXISTS `admissions`;
CREATE TABLE `admissions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `application_id` varchar(20) DEFAULT NULL,
  `student_name` varchar(100) NOT NULL,
  `father_name` varchar(100) DEFAULT NULL,
  `mother_name` varchar(100) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `blood_group` varchar(5) DEFAULT NULL,
  `category` varchar(30) DEFAULT NULL,
  `aadhar_no` varchar(20) DEFAULT NULL,
  `class_applied` varchar(20) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `father_phone` varchar(20) DEFAULT NULL,
  `father_occupation` varchar(100) DEFAULT NULL,
  `mother_occupation` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `village` varchar(100) DEFAULT NULL,
  `district` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `pincode` varchar(10) DEFAULT NULL,
  `previous_school` varchar(200) DEFAULT NULL,
  `documents` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`documents`)),
  `status` enum('new','contacted','documents_verified','interview_scheduled','approved','rejected','waitlisted','converted') NOT NULL DEFAULT 'new',
  `remarks` text DEFAULT NULL,
  `interview_date` datetime DEFAULT NULL,
  `follow_up_date` date DEFAULT NULL,
  `source` varchar(30) DEFAULT 'online',
  `priority` enum('normal','high','urgent') NOT NULL DEFAULT 'normal',
  `converted_student_id` int(10) unsigned DEFAULT NULL,
  `reviewed_by` int(10) unsigned DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `application_id` (`application_id`),
  KEY `idx_status` (`status`),
  KEY `reviewed_by` (`reviewed_by`),
  KEY `idx_phone` (`phone`),
  KEY `idx_is_deleted` (`is_deleted`),
  KEY `fk_admission_deleter` (`deleted_by`),
  CONSTRAINT `fk_admission_deleter` FOREIGN KEY (`deleted_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_admission_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `admissions` (`id`,`application_id`,`student_name`,`father_name`,`mother_name`,`dob`,`gender`,`blood_group`,`category`,`aadhar_no`,`class_applied`,`phone`,`email`,`father_phone`,`father_occupation`,`mother_occupation`,`address`,`village`,`district`,`state`,`pincode`,`previous_school`,`documents`,`status`,`remarks`,`interview_date`,`follow_up_date`,`source`,`priority`,`converted_student_id`,`reviewed_by`,`reviewed_at`,`created_at`,`updated_at`,`is_deleted`,`deleted_at`,`deleted_by`) VALUES
('1','ADM-2026-00001','NAGARJUNA Y','sfdgfhgj','dfhgj','2026-02-02','male',NULL,NULL,NULL,'1','8106811171','nagarjuna1014@gmail.com',NULL,NULL,NULL,'Near Saveera Hospital',NULL,NULL,NULL,NULL,'asdfgh',NULL,'approved','',NULL,'2026-02-28','online','normal',NULL,'1','2026-02-13 14:18:25','2026-02-13 14:17:15','2026-02-27 00:29:12','0',NULL,NULL),
('2','ADM-2026-00002','sandeep G','Vijay','Lakshmi','2013-02-22','male',NULL,NULL,NULL,'8','08125252086','gsandeep9891@gmail.com',NULL,NULL,NULL,'Kovvur Nagar',NULL,NULL,NULL,NULL,'Jnm school',NULL,'','',NULL,NULL,'online','normal',NULL,NULL,NULL,'2026-02-22 22:26:55','2026-02-26 19:11:04','0',NULL,NULL),
('3','ADM-2026-00003','NAGARJUNA Y','sfdgfhgj','dfhgj','2026-02-04','male',NULL,NULL,NULL,'10','8106811171','nagarjuna1014@gmail.com',NULL,NULL,NULL,'Near Saveera Hospital',NULL,NULL,NULL,NULL,'asdfgh',NULL,'interview_scheduled','Testing','2026-03-27 01:32:00',NULL,'online','normal',NULL,'1','2026-02-27 00:31:57','2026-02-26 18:28:52','2026-02-27 00:31:57','0',NULL,NULL),
('4','ADM-2026-00004','NAGARJUNA Y','NAGARJUNA','Veni','2026-02-03','male','A+','General','123456789012','7','8106811171','nagarjuna1014@gmail.com','1234567891','Software ENG','Software','Near Saveera Hospital','Anantapur','ATP','Andhra Pradesh','510051','Previous School Name','{\"birth_certificate\":\"uploads\\/documents\\/adm_1772116319_53ef3d08.png\"}','rejected','',NULL,NULL,'online','normal',NULL,'1','2026-02-27 00:27:45','2026-02-26 20:01:59','2026-02-27 00:27:54','1','2026-02-27 00:27:54','1');

-- Table: application_notes
DROP TABLE IF EXISTS `application_notes`;
CREATE TABLE `application_notes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `application_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `note` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_app` (`application_id`),
  KEY `fk_an_user` (`user_id`),
  CONSTRAINT `fk_an_app` FOREIGN KEY (`application_id`) REFERENCES `teacher_applications` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_an_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: application_status_history
DROP TABLE IF EXISTS `application_status_history`;
CREATE TABLE `application_status_history` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `application_id` int(10) unsigned NOT NULL,
  `old_status` varchar(30) DEFAULT NULL,
  `new_status` varchar(30) NOT NULL,
  `changed_by` int(10) unsigned DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_app` (`application_id`),
  KEY `fk_ash_user` (`changed_by`),
  CONSTRAINT `fk_ash_app` FOREIGN KEY (`application_id`) REFERENCES `teacher_applications` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ash_user` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `application_status_history` (`id`,`application_id`,`old_status`,`new_status`,`changed_by`,`remarks`,`created_at`) VALUES
('1','1','new','interview_scheduled','1','Interview scheduled','2026-02-27 03:34:41');

-- Table: attendance
DROP TABLE IF EXISTS `attendance`;
CREATE TABLE `attendance` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` int(10) unsigned NOT NULL,
  `class` varchar(20) NOT NULL,
  `date` date NOT NULL,
  `status` enum('present','absent','late','excused') NOT NULL DEFAULT 'present',
  `remarks` varchar(255) DEFAULT NULL,
  `marked_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_attendance` (`student_id`,`date`),
  KEY `idx_class_date` (`class`,`date`),
  KEY `marked_by` (`marked_by`),
  CONSTRAINT `fk_attendance_marker` FOREIGN KEY (`marked_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_attendance_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Table: audit_logs
DROP TABLE IF EXISTS `audit_logs`;
CREATE TABLE `audit_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(50) DEFAULT NULL,
  `entity_id` int(10) unsigned DEFAULT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `idx_action` (`action`),
  KEY `idx_created` (`created_at`),
  CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=331 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `audit_logs` (`id`,`user_id`,`action`,`entity_type`,`entity_id`,`details`,`ip_address`,`created_at`) VALUES
('278','1','clear_audit_logs','system',NULL,NULL,'106.215.175.44','2026-02-27 11:44:06'),
('279','1','backup_full','system',NULL,'Full backup (DB + all files) downloaded','106.215.175.44','2026-02-27 11:44:12'),
('280','1','backup_full','system',NULL,'Full backup (DB + all files) downloaded','106.215.175.44','2026-02-27 11:44:22'),
('281','1','login','user','1',NULL,'106.215.175.44','2026-02-27 12:07:01'),
('282','1','update_settings','settings',NULL,NULL,'106.215.175.44','2026-02-27 12:07:25'),
('283','1','update_teacher','teacher','6',NULL,'106.215.175.44','2026-02-27 12:10:48'),
('284','1','recruitment_toggled','settings','0','Recruitment disabled','106.215.175.44','2026-02-27 12:11:34'),
('285','1','edit_user','user','6',NULL,'106.215.175.44','2026-02-27 12:13:04'),
('286','1','logout','user','1',NULL,'106.215.175.44','2026-02-27 12:19:18'),
('287','1','login','user','1',NULL,'106.215.175.44','2026-02-27 12:19:31'),
('288','5','login','user','5',NULL,'157.50.113.180','2026-02-27 12:36:51'),
('289','1','delete_user','user','4',NULL,'106.215.175.44','2026-02-27 12:47:25'),
('290','1','core_team_add','core_team','4','Added: M. Nagaraju','106.215.175.44','2026-02-27 13:01:18'),
('291','1','update_settings','settings',NULL,NULL,'106.215.175.44','2026-02-27 13:01:49'),
('292','1','update_settings','settings',NULL,NULL,'106.215.175.44','2026-02-27 13:02:42'),
('293','1','update_settings','settings',NULL,NULL,'106.215.175.44','2026-02-27 13:19:41'),
('294','1','update_settings','settings',NULL,NULL,'106.215.175.44','2026-02-27 13:27:47'),
('295','1','update_settings','settings',NULL,NULL,'106.215.175.44','2026-02-27 13:28:08'),
('296','1','nav_item_updated','nav_menu_items','3',NULL,'106.215.175.44','2026-02-27 13:31:26'),
('297','1','nav_item_updated','nav_menu_items','5',NULL,'106.215.175.44','2026-02-27 13:31:45'),
('298','1','nav_item_updated','nav_menu_items','6',NULL,'106.215.175.44','2026-02-27 13:31:52'),
('299','1','nav_item_updated','nav_menu_items','7',NULL,'106.215.175.44','2026-02-27 13:32:00'),
('300','1','nav_item_updated','nav_menu_items','8',NULL,'106.215.175.44','2026-02-27 13:32:08'),
('301','1','nav_item_updated','nav_menu_items','10',NULL,'106.215.175.44','2026-02-27 13:32:19'),
('302','1','nav_item_updated','nav_menu_items','6',NULL,'106.215.175.44','2026-02-27 13:32:35'),
('303','1','nav_item_updated','nav_menu_items','10',NULL,'106.215.175.44','2026-02-27 13:33:42'),
('304','1','cert_delete','certificates','1','Soft deleted','106.215.175.44','2026-02-27 13:38:01'),
('305','1','cert_delete','certificates','2','Soft deleted','106.215.175.44','2026-02-27 13:38:04'),
('306','1','cert_delete','certificates','3','Soft deleted','106.215.175.44','2026-02-27 13:38:07'),
('307','1','enquiry_delete','enquiry','1',NULL,'106.215.175.44','2026-02-27 13:39:12'),
('308','1','enquiry_delete','enquiry','2',NULL,'106.215.175.44','2026-02-27 13:39:16'),
('309','1','enquiry_delete','enquiry','4',NULL,'106.215.175.44','2026-02-27 13:39:21'),
('310','1','enquiry_delete','enquiry','5',NULL,'106.215.175.44','2026-02-27 13:39:32'),
('311','1','enquiry_delete','enquiry','6',NULL,'106.215.175.44','2026-02-27 13:39:52'),
('312','1','admin_delete_upload','gallery_item','3','Deleted own upload','106.215.175.44','2026-02-27 13:44:36'),
('313','1','delete_slider','home_slider','6',NULL,'106.215.175.44','2026-02-27 13:46:42'),
('314','1','update_settings','settings',NULL,NULL,'106.215.175.44','2026-02-27 13:47:36'),
('315','1','update_settings','settings',NULL,NULL,'106.215.175.44','2026-02-27 13:49:37'),
('316',NULL,'logout','user',NULL,NULL,'106.215.175.44','2026-02-27 13:54:36'),
('317','1','update_settings','settings',NULL,NULL,'106.215.175.44','2026-02-27 14:07:14'),
('318','1','update_settings','settings',NULL,NULL,'106.215.175.44','2026-02-27 14:23:55'),
('319','1','login','user','1',NULL,'106.221.189.200','2026-02-27 16:42:20'),
('320',NULL,'logout','user',NULL,NULL,'106.221.189.200','2026-02-27 17:11:26'),
('321','1','login','user','1',NULL,'106.221.189.200','2026-02-27 17:13:57'),
('322','1','update_settings','settings',NULL,NULL,'106.221.189.200','2026-02-27 17:19:45'),
('323','1','update_teacher','teacher','6',NULL,'106.221.189.200','2026-02-27 17:26:44'),
('324','1','update_settings','settings',NULL,NULL,'106.221.189.200','2026-02-27 17:26:59'),
('325','1','recruitment_toggled','settings','0','Recruitment enabled','106.221.189.200','2026-02-27 17:40:17'),
('326','1','job_opening_deleted','job_openings','2',NULL,'106.221.189.200','2026-02-27 17:40:57'),
('327','1','footer_update','footer',NULL,'Updated footer content','106.221.189.200','2026-02-27 17:42:48'),
('328','1','update_sms_config','settings',NULL,NULL,'106.221.189.200','2026-02-27 18:05:31'),
('329','1','backup_full','system',NULL,'Full backup (DB + all files) downloaded','106.221.189.200','2026-02-27 18:06:29'),
('330','1','login','user','1',NULL,'106.221.188.74','2026-02-27 19:28:02');

-- Table: certificates
DROP TABLE IF EXISTS `certificates`;
CREATE TABLE `certificates` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(100) NOT NULL DEFAULT 'recognition',
  `year` smallint(6) DEFAULT NULL,
  `file_path` varchar(255) NOT NULL,
  `thumb_path` varchar(255) DEFAULT NULL,
  `file_type` enum('image','pdf') NOT NULL DEFAULT 'image',
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `allow_download` tinyint(1) NOT NULL DEFAULT 1,
  `display_order` int(11) NOT NULL DEFAULT 0,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` datetime DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_active` (`is_active`),
  KEY `idx_featured` (`is_featured`),
  KEY `idx_category` (`category`),
  KEY `idx_order` (`display_order`),
  KEY `idx_deleted` (`is_deleted`),
  KEY `fk_cert_creator` (`created_by`),
  CONSTRAINT `fk_cert_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `certificates` (`id`,`title`,`description`,`category`,`year`,`file_path`,`thumb_path`,`file_type`,`is_featured`,`is_active`,`allow_download`,`display_order`,`is_deleted`,`deleted_at`,`created_by`,`created_at`,`updated_at`) VALUES
('1','TEST Certificate','TEST Certificate','govt_approval','2026','uploads/certificates/cert_1771651167_17d07c0a.webp','uploads/certificates/thumbs/thumb_cert_1771651167_17d07c0a.webp','image','1','1','0','1','1','2026-02-27 13:38:01','1','2026-02-21 10:49:27','2026-02-27 13:38:01'),
('2','TEST Certificate','The frontend is there in the code — it just needs to be uploaded to your cPanel server since PHP pages don\'t render in Lovable\'s preview.','board_affiliation','2022','uploads/certificates/cert_1771651553_fe644ea0.webp','uploads/certificates/thumbs/thumb_cert_1771651553_fe644ea0.webp','image','1','1','0','2','1','2026-02-27 13:38:04','1','2026-02-21 10:55:54','2026-02-27 13:38:04'),
('3','TEST Certificate','Added a custom email input field to the Test Email section — if left empty it defaults to your admin email. Upload the updated settings.php to your server.','recognition','2026','uploads/certificates/cert_1771651595_12e28a0e.webp','','image','1','1','0','3','1','2026-02-27 13:38:07','1','2026-02-21 10:56:35','2026-02-27 13:38:07');

-- Table: class_seat_capacity
DROP TABLE IF EXISTS `class_seat_capacity`;
CREATE TABLE `class_seat_capacity` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `class` varchar(20) NOT NULL,
  `section` varchar(10) DEFAULT 'A',
  `total_seats` int(11) NOT NULL DEFAULT 40,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `academic_year` varchar(20) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_class_section_year` (`class`,`section`,`academic_year`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `class_seat_capacity` (`id`,`class`,`section`,`total_seats`,`is_active`,`academic_year`,`created_at`,`updated_at`) VALUES
('1','1','A','40','1','2026-2027','2026-02-26 19:46:46','2026-02-26 19:46:46'),
('2','2','A','40','1','2026-2027','2026-02-26 19:46:46','2026-02-26 19:46:46'),
('3','3','A','40','1','2026-2027','2026-02-26 19:46:46','2026-02-26 19:46:46'),
('4','4','A','40','1','2026-2027','2026-02-26 19:46:46','2026-02-26 19:46:46'),
('5','5','A','40','1','2026-2027','2026-02-26 19:46:46','2026-02-26 19:46:46'),
('6','6','A','40','1','2026-2027','2026-02-26 19:46:46','2026-02-26 19:46:53'),
('7','7','A','40','1','2026-2027','2026-02-26 19:46:46','2026-02-26 19:46:46'),
('8','8','A','40','1','2026-2027','2026-02-26 19:46:46','2026-02-26 19:46:46'),
('9','9','A','40','1','2026-2027','2026-02-26 19:46:46','2026-02-26 19:46:46'),
('10','10','A','40','1','2026-2027','2026-02-26 19:46:46','2026-02-26 19:46:46'),
('11','11','A','40','0','2026-2027','2026-02-26 19:46:46','2026-02-27 00:28:25'),
('12','12','A','40','0','2026-2027','2026-02-26 19:46:46','2026-02-26 19:46:56');

-- Table: core_team
DROP TABLE IF EXISTS `core_team`;
CREATE TABLE `core_team` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `designation` varchar(100) DEFAULT NULL,
  `qualification` varchar(255) DEFAULT NULL,
  `subject` varchar(100) DEFAULT NULL,
  `experience_years` int(11) DEFAULT 0,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `photo` varchar(500) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `display_order` int(11) DEFAULT 0,
  `is_visible` tinyint(1) DEFAULT 1,
  `is_featured` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_display_order` (`display_order`),
  KEY `idx_visible` (`is_visible`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `core_team` (`id`,`name`,`designation`,`qualification`,`subject`,`experience_years`,`email`,`phone`,`photo`,`bio`,`display_order`,`is_visible`,`is_featured`,`created_at`) VALUES
('2','G. Sandeep','Director','M.Sc, B.Ed','','10','director@aryanschools.edu.in','12345678','/uploads/photos/core_1771782308_7160.webp','Bi Info','2','1','1','2026-02-22 23:15:08'),
('3','M. Lahari','Principal','M.Sc, B.Ed','','10','principal@aryanschools.edu.in','12345678','/uploads/photos/core_1771782348_5317.webp','Bio Info','3','1','1','2026-02-22 23:15:48'),
('4','M. Nagaraju','Correspondent','','','11','correspondent@aryanschools.edu.in','','/uploads/photos/core_1772177478_9969.webp','','1','1','0','2026-02-27 13:01:18');

-- Table: enquiries
DROP TABLE IF EXISTS `enquiries`;
CREATE TABLE `enquiries` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` enum('new','contacted','closed') NOT NULL DEFAULT 'new',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`),
  KEY `idx_created` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `enquiries` (`id`,`name`,`phone`,`email`,`message`,`status`,`created_at`) VALUES
('7','Y NAGARJUNA','8106811171','nagarjuna1014@gmail.com','Test','new','2026-02-27 13:38:52'),
('8','Hi','1234567890','nagarjuna1014@gmail.com','Testing','new','2026-02-27 18:39:13');

-- Table: events
DROP TABLE IF EXISTS `events`;
CREATE TABLE `events` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `type` enum('sports','cultural','exam','holiday','activity','academic','meeting','other') NOT NULL DEFAULT 'activity',
  `status` enum('active','draft','cancelled','completed') NOT NULL DEFAULT 'active',
  `poster` varchar(255) DEFAULT NULL,
  `views` int(10) unsigned NOT NULL DEFAULT 0,
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_date` (`start_date`),
  KEY `created_by` (`created_by`),
  KEY `idx_status` (`status`),
  KEY `idx_featured` (`is_featured`),
  CONSTRAINT `fk_event_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `events` (`id`,`title`,`description`,`start_date`,`end_date`,`start_time`,`end_time`,`location`,`type`,`status`,`poster`,`views`,`is_public`,`is_featured`,`created_by`,`created_at`,`updated_at`) VALUES
('1','No Website? No Problem.','No Website? No Problem.\r\nBuild a Credible Brand With Business Email','2026-02-22','2026-02-24',NULL,NULL,'Ananthapur','sports','completed',NULL,'0','1','0','1','2026-02-22 19:07:17','2026-02-23 06:37:35'),
('2','Add New Event - TEST','Use Draft to save without publishing\r\nFeatured events appear prominently on the public page\r\nPast active events auto-mark as Completed\r\nUpload a poster image for visual appeal\r\nSet end date for multi-day events','2026-02-22','2026-02-24',NULL,NULL,'Ananthapur','cultural','completed','uploads/events/event_1771768875_df09fc46.png','7','1','1','1','2026-02-22 19:31:16','2026-02-23 06:37:35');

-- Table: exam_results
DROP TABLE IF EXISTS `exam_results`;
CREATE TABLE `exam_results` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` int(10) unsigned NOT NULL,
  `exam_name` varchar(100) NOT NULL,
  `subject` varchar(100) NOT NULL,
  `class` varchar(20) NOT NULL,
  `max_marks` int(11) NOT NULL DEFAULT 100,
  `obtained_marks` int(11) NOT NULL DEFAULT 0,
  `grade` varchar(5) DEFAULT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `entered_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_result` (`student_id`,`exam_name`,`subject`),
  KEY `idx_exam_class` (`exam_name`,`class`),
  KEY `entered_by` (`entered_by`),
  CONSTRAINT `fk_result_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_result_teacher` FOREIGN KEY (`entered_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Table: feature_cards
DROP TABLE IF EXISTS `feature_cards`;
CREATE TABLE `feature_cards` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `slug` varchar(50) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(500) DEFAULT NULL,
  `icon_class` varchar(100) NOT NULL DEFAULT 'bi-star',
  `accent_color` varchar(20) NOT NULL DEFAULT 'auto',
  `btn_text` varchar(50) NOT NULL DEFAULT 'Learn More',
  `btn_link` varchar(255) NOT NULL DEFAULT '#',
  `badge_text` varchar(50) DEFAULT NULL,
  `badge_color` varchar(20) DEFAULT '#ef4444',
  `is_visible` tinyint(1) NOT NULL DEFAULT 1,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `show_stats` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `click_count` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_sort` (`sort_order`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `feature_cards` (`id`,`slug`,`title`,`description`,`icon_class`,`accent_color`,`btn_text`,`btn_link`,`badge_text`,`badge_color`,`is_visible`,`is_featured`,`show_stats`,`sort_order`,`click_count`,`created_at`,`updated_at`) VALUES
('1','admissions','Admissions','Apply online for admission to JNV School.','bi-mortarboard-fill','#3b82f6','Apply Now','/public/admission-form.php','Open','#22c55e','1','1','1','1','2','2026-02-21 16:50:07','2026-02-21 20:17:35'),
('2','notifications','Notifications','Stay updated with latest announcements.','bi-bell-fill','#f59e0b','View All','/public/notifications.php',NULL,'#ef4444','1','0','1','2','3','2026-02-21 16:50:07','2026-02-25 12:46:03'),
('3','gallery','Gallery','Explore photos & videos from school life.','bi-images','#10b981','Browse','/public/gallery.php',NULL,'#8b5cf6','1','0','1','3','1','2026-02-21 16:50:07','2026-02-21 17:54:47'),
('4','events','Events','Check upcoming school events & dates.','bi-calendar-event-fill','#ef4444','View Events','/public/events.php',NULL,'#3b82f6','1','0','1','4','2','2026-02-21 16:50:07','2026-02-22 19:07:44');

-- Table: fee_components
DROP TABLE IF EXISTS `fee_components`;
CREATE TABLE `fee_components` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `fee_structure_id` int(10) unsigned NOT NULL,
  `component_name` varchar(100) NOT NULL,
  `amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `frequency` enum('one-time','monthly','quarterly','yearly') NOT NULL DEFAULT 'yearly',
  `is_optional` tinyint(1) NOT NULL DEFAULT 0,
  `display_order` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `fee_structure_id` (`fee_structure_id`),
  CONSTRAINT `fk_comp_structure` FOREIGN KEY (`fee_structure_id`) REFERENCES `fee_structures` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `fee_components` (`id`,`fee_structure_id`,`component_name`,`amount`,`frequency`,`is_optional`,`display_order`) VALUES
('2','2','Admission Fee','4000.00','one-time','0','0'),
('3','2','Tuition Fee','30000.00','yearly','0','1'),
('4','1','Admission Fee','100.00','one-time','0','0'),
('5','3','Admission Fee','4000.00','one-time','0','0'),
('6','3','Tuition Fee','30000.00','yearly','0','1'),
('7','4','Admission Fee','4000.00','one-time','0','0'),
('8','4','Tuition Fee','29000.00','yearly','0','1');

-- Table: fee_structures
DROP TABLE IF EXISTS `fee_structures`;
CREATE TABLE `fee_structures` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `class` varchar(20) NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `is_visible` tinyint(1) NOT NULL DEFAULT 1,
  `notes` text DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_class_year` (`class`,`academic_year`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `fk_fee_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `fee_structures` (`id`,`class`,`academic_year`,`is_visible`,`notes`,`created_by`,`created_at`,`updated_at`) VALUES
('1','LKG','2025-2026','0','','1','2026-02-21 19:51:50','2026-02-27 10:21:53'),
('2','LKG','2026-2027','1','','1','2026-02-27 10:20:17','2026-02-27 10:20:17'),
('3','UKG','2026-2027','1','','1','2026-02-27 10:22:34','2026-02-27 10:22:34'),
('4','Class 1','2026-2027','1','','1','2026-02-27 10:23:23','2026-02-27 10:23:23');

-- Table: gallery_albums
DROP TABLE IF EXISTS `gallery_albums`;
CREATE TABLE `gallery_albums` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int(10) unsigned NOT NULL,
  `title` varchar(200) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `cover_image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `year` varchar(10) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_category` (`category_id`),
  CONSTRAINT `fk_album_category` FOREIGN KEY (`category_id`) REFERENCES `gallery_categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Table: gallery_categories
DROP TABLE IF EXISTS `gallery_categories`;
CREATE TABLE `gallery_categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `cover_image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_sort` (`sort_order`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `gallery_categories` (`id`,`name`,`slug`,`cover_image`,`description`,`sort_order`,`status`,`created_at`) VALUES
('1','Academic','academic',NULL,NULL,'1','active','2026-02-12 18:35:50'),
('2','Cultural','cultural',NULL,NULL,'2','active','2026-02-12 18:35:50'),
('3','Sports','sports',NULL,NULL,'3','active','2026-02-12 18:35:50'),
('4','Events','events',NULL,NULL,'4','active','2026-02-12 18:35:50'),
('5','Infrastructure','infrastructure',NULL,NULL,'5','active','2026-02-12 18:35:50'),
('6','Students','students',NULL,NULL,'6','active','2026-02-12 18:35:50'),
('7','Teachers','teachers',NULL,NULL,'7','active','2026-02-12 18:35:50'),
('8','Campus Life','campus-life',NULL,NULL,'8','active','2026-02-12 18:35:50');

-- Table: gallery_items
DROP TABLE IF EXISTS `gallery_items`;
CREATE TABLE `gallery_items` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `caption` varchar(500) DEFAULT NULL,
  `position` int(11) NOT NULL DEFAULT 0,
  `category` varchar(50) DEFAULT 'General',
  `album_id` int(10) unsigned DEFAULT NULL,
  `event_name` varchar(200) DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `tags` varchar(500) DEFAULT NULL,
  `visibility` enum('public','private') NOT NULL DEFAULT 'public',
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `file_path` varchar(255) NOT NULL,
  `file_type` enum('image','video') NOT NULL DEFAULT 'image',
  `original_size` int(10) unsigned DEFAULT NULL,
  `compressed_size` int(10) unsigned DEFAULT NULL,
  `batch_id` varchar(32) DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `uploaded_by` int(10) unsigned DEFAULT NULL,
  `approved_by` int(10) unsigned DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`),
  KEY `idx_batch` (`batch_id`),
  KEY `uploaded_by` (`uploaded_by`),
  KEY `idx_album` (`album_id`),
  CONSTRAINT `fk_gallery_uploader` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_item_album` FOREIGN KEY (`album_id`) REFERENCES `gallery_albums` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `gallery_items` (`id`,`title`,`description`,`caption`,`position`,`category`,`album_id`,`event_name`,`event_date`,`tags`,`visibility`,`is_featured`,`file_path`,`file_type`,`original_size`,`compressed_size`,`batch_id`,`status`,`uploaded_by`,`approved_by`,`approved_at`,`created_at`) VALUES
('2','Upload Gallery (1)','',NULL,'0','academic',NULL,'TEST Gallery',NULL,'TEST','public','0','uploads/gallery/gallery_1770903956_dc0e252b.webp','image','1762088','176516','06fd993bbc85c015895a2618b737ea62','approved','1','1','2026-02-12 19:15:57','2026-02-12 19:15:57'),
('4','Upload Gallery (3)','',NULL,'0','academic',NULL,'TEST Gallery',NULL,'TEST','public','0','uploads/gallery/gallery_1770903957_0ccc2df9.webp','image','136617','23318','06fd993bbc85c015895a2618b737ea62','approved','1','1','2026-02-12 19:15:57','2026-02-12 19:15:57'),
('5','Test Gallery','TEST Gallery',NULL,'0','academic',NULL,'TEST Gallery','2026-02-19','TEST Gallery','public','1','uploads/gallery/gallery_1771676980_680a5706.webp','image','278448','39804',NULL,'approved',NULL,'4','2026-02-21 17:59:40','2026-02-21 17:59:40');

-- Table: home_slider
DROP TABLE IF EXISTS `home_slider`;
CREATE TABLE `home_slider` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) DEFAULT NULL,
  `subtitle` text DEFAULT NULL,
  `image_path` varchar(255) NOT NULL,
  `link_url` varchar(255) DEFAULT NULL,
  `badge_text` varchar(50) DEFAULT NULL,
  `cta_text` varchar(50) DEFAULT NULL,
  `animation_type` varchar(20) NOT NULL DEFAULT 'fade',
  `overlay_style` varchar(20) NOT NULL DEFAULT 'gradient-dark',
  `text_position` varchar(10) NOT NULL DEFAULT 'left',
  `overlay_opacity` int(11) NOT NULL DEFAULT 70,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `home_slider` (`id`,`title`,`subtitle`,`image_path`,`link_url`,`badge_text`,`cta_text`,`animation_type`,`overlay_style`,`text_position`,`overlay_opacity`,`sort_order`,`is_active`,`created_at`) VALUES
('1','Welcome to Jawahar Navodaya Vidyalaya','Nurturing young minds with quality education, discipline, and values since establishment.','uploads/slider/slider_1771676596_b4163daf.webp',NULL,'Welcome','Learn More','fade','gradient-dark','left','70','1','1','2026-02-11 22:27:16'),
('2','Academic Excellence','Our students consistently achieve outstanding results in board examinations and competitive tests.','uploads/slider/slider_1771676497_b7002abc.png',NULL,'Academics','View Results','fade','gradient-dark','center','65','2','1','2026-02-11 22:27:16'),
('3','State-of-the-Art Campus','Modern classrooms, science labs, computer labs, library, sports grounds, and hostel facilities.','uploads/slider/slide3.jpg',NULL,'Campus','Take a Tour','zoom','gradient-dark','left','70','3','0','2026-02-11 22:27:16'),
('4','Sports & Co-Curricular Activities','Developing well-rounded individuals through athletics, cultural events, and extracurricular programs.','uploads/slider/slide4.jpg',NULL,'Activities','Explore','kenburns','solid-dark','right','60','4','1','2026-02-11 22:27:16'),
('5','Admissions Open 2025-26','Apply now for the upcoming academic session. Limited seats available for Classes VI to XII.','uploads/slider/slide5.jpg',NULL,'Admissions','Apply Now','fade','gradient-primary','center','75','5','1','2026-02-11 22:27:16');

-- Table: job_openings
DROP TABLE IF EXISTS `job_openings`;
CREATE TABLE `job_openings` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `department` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `employment_type` enum('full-time','part-time','contract') NOT NULL DEFAULT 'full-time',
  `location` varchar(150) DEFAULT NULL,
  `salary_range` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_active` (`is_active`),
  KEY `fk_job_creator` (`created_by`),
  CONSTRAINT `fk_job_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Table: leadership_profiles
DROP TABLE IF EXISTS `leadership_profiles`;
CREATE TABLE `leadership_profiles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `designation` varchar(100) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `display_order` int(11) NOT NULL DEFAULT 0,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_display_order` (`display_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Table: nav_menu_items
DROP TABLE IF EXISTS `nav_menu_items`;
CREATE TABLE `nav_menu_items` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `label` varchar(100) NOT NULL,
  `url` varchar(255) NOT NULL,
  `icon` varchar(50) DEFAULT NULL,
  `link_type` enum('internal','external') NOT NULL DEFAULT 'internal',
  `is_visible` tinyint(1) NOT NULL DEFAULT 1,
  `is_cta` tinyint(1) NOT NULL DEFAULT 0,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `parent_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `nav_menu_items` (`id`,`label`,`url`,`icon`,`link_type`,`is_visible`,`is_cta`,`sort_order`,`created_at`,`updated_at`,`parent_id`) VALUES
('1','Home','/','bi-house-fill','internal','1','0','1','2026-02-21 20:07:36','2026-02-21 20:07:36',NULL),
('2','About Us','/public/about.php','bi-info-circle','internal','1','0','2','2026-02-21 20:07:36','2026-02-21 20:07:36',NULL),
('3','Our Teachers','/public/teachers.php','bi-person-badge','internal','1','0','3','2026-02-21 20:07:36','2026-02-27 13:31:26','2'),
('4','Notifications','/public/notifications.php','bi-bell','internal','1','0','4','2026-02-21 20:07:36','2026-02-21 20:07:36',NULL),
('5','Gallery','/public/gallery.php','bi-images','internal','1','0','5','2026-02-21 20:07:36','2026-02-27 13:31:45','2'),
('6','Events','/public/events.php','bi-calendar-event','internal','1','0','6','2026-02-21 20:07:36','2026-02-27 13:32:35',NULL),
('7','Fee Structure','/public/fee-structure.php','bi-cash-stack','internal','1','0','7','2026-02-21 20:07:36','2026-02-27 13:32:00','2'),
('8','Certificates','/public/certificates.php','bi-award','internal','1','0','8','2026-02-21 20:07:36','2026-02-27 13:32:08','2'),
('9','Apply Now','/public/admission-form.php','bi-pencil-square','internal','1','1','9','2026-02-21 20:07:36','2026-02-21 20:07:36',NULL),
('10','Join Us','/join-us.php','bi-briefcase-fill','internal','1','0','7','2026-02-27 03:05:05','2026-02-27 13:33:42',NULL);

-- Table: notification_attachments
DROP TABLE IF EXISTS `notification_attachments`;
CREATE TABLE `notification_attachments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `notification_id` int(10) unsigned NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `file_size` int(10) unsigned DEFAULT 0,
  `uploaded_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `notification_id` (`notification_id`),
  KEY `uploaded_by` (`uploaded_by`),
  CONSTRAINT `notification_attachments_ibfk_1` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`id`) ON DELETE CASCADE,
  CONSTRAINT `notification_attachments_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Table: notification_reads
DROP TABLE IF EXISTS `notification_reads`;
CREATE TABLE `notification_reads` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `notification_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `read_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_read` (`notification_id`,`user_id`),
  KEY `fk_nread_user` (`user_id`),
  CONSTRAINT `fk_nread_notif` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_nread_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `notification_reads` (`id`,`notification_id`,`user_id`,`read_at`) VALUES
('1','2','1','2026-02-14 08:02:53'),
('2','1','1','2026-02-14 08:03:00');

-- Table: notification_versions
DROP TABLE IF EXISTS `notification_versions`;
CREATE TABLE `notification_versions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `notification_id` int(10) unsigned NOT NULL,
  `title` varchar(200) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL,
  `priority` varchar(20) DEFAULT NULL,
  `target_audience` varchar(20) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `tags` varchar(500) DEFAULT NULL,
  `changed_by` int(10) unsigned DEFAULT NULL,
  `changed_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `notification_id` (`notification_id`),
  KEY `changed_by` (`changed_by`),
  CONSTRAINT `notification_versions_ibfk_1` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`id`) ON DELETE CASCADE,
  CONSTRAINT `notification_versions_ibfk_2` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `notification_versions` (`id`,`notification_id`,`title`,`content`,`type`,`priority`,`target_audience`,`category`,`tags`,`changed_by`,`changed_at`) VALUES
('1','4','Holiday','HOLIDAY','holiday','normal','all','holiday','SUNDAY','1','2026-02-21 14:06:28');

-- Table: notifications
DROP TABLE IF EXISTS `notifications`;
CREATE TABLE `notifications` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `type` enum('general','academic','exam','holiday','event','urgent') NOT NULL DEFAULT 'general',
  `priority` enum('normal','important','urgent') NOT NULL DEFAULT 'normal',
  `category` varchar(50) DEFAULT 'general',
  `tags` varchar(500) DEFAULT NULL,
  `target_audience` enum('all','students','teachers','parents','class','section') NOT NULL DEFAULT 'all',
  `target_class` varchar(20) DEFAULT NULL,
  `target_section` varchar(10) DEFAULT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `is_public` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('draft','pending','approved','published','expired','rejected') DEFAULT 'pending',
  `posted_by` int(10) unsigned DEFAULT NULL,
  `approved_by` int(10) unsigned DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `reject_reason` text DEFAULT NULL,
  `schedule_at` datetime DEFAULT NULL,
  `expires_at` date DEFAULT NULL,
  `is_pinned` tinyint(1) NOT NULL DEFAULT 0,
  `show_popup` tinyint(1) NOT NULL DEFAULT 0,
  `show_banner` tinyint(1) NOT NULL DEFAULT 0,
  `show_marquee` tinyint(1) NOT NULL DEFAULT 0,
  `show_dashboard` tinyint(1) NOT NULL DEFAULT 0,
  `view_count` int(10) unsigned NOT NULL DEFAULT 0,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`),
  KEY `posted_by` (`posted_by`),
  KEY `approved_by` (`approved_by`),
  CONSTRAINT `fk_notif_approver` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_notif_poster` FOREIGN KEY (`posted_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `notifications` (`id`,`title`,`content`,`type`,`priority`,`category`,`tags`,`target_audience`,`target_class`,`target_section`,`attachment`,`is_public`,`status`,`posted_by`,`approved_by`,`approved_at`,`reject_reason`,`schedule_at`,`expires_at`,`is_pinned`,`show_popup`,`show_banner`,`show_marquee`,`show_dashboard`,`view_count`,`is_deleted`,`deleted_at`,`deleted_by`,`created_at`,`updated_at`) VALUES
('1','TEST NOTIFICATION','All micro-animations are now in place — KPI cards get a scale+lift+shimmer hover with staggered entrance, table rows slide with a brand-colored left accent, buttons have lift+ripple effects, and quick action buttons get enhanced hover shadows. Upload to your server and test in both themes!','exam','important','general',NULL,'all','','',NULL,'1','expired','1','1','2026-02-13 13:29:13',NULL,'2026-02-13 13:29:00','2026-02-24','0','1','0','0','1','0','0',NULL,NULL,'2026-02-13 13:29:13','2026-02-25 15:01:37'),
('2','TEST Notification','schema.sql — Added notification_versions + notification_attachments tables, category/tags columns, expanded status enum (draft/pending/approved/published/expired/rejected)\r\nadmin/ajax/notification-actions.php — New AJAX endpoint for version history, restore, attachments CRUD, and engagement analytics\r\nadmin/notifications.php — Complete rewrite with: advanced filter bar, 8 status tabs, floating bulk toolbar, right-side preview drawer (Student/Teacher views), version history modal, engagement analytics modal, WhatsApp sharing, column visibility toggle, saved filter views, PDF export via jsPDF, categories & tags, multi-attachment support, draft/publish workflow\r\nteacher/post-notification.php — Updated with draft support, categories, tags, multi-attachment upload','exam','important','academic','TEST Notification','all','','',NULL,'1','expired','1','1','2026-02-13 15:21:53',NULL,'2026-02-13 15:21:00','2026-02-25','0','1','1','1','1','0','0',NULL,NULL,'2026-02-13 15:21:53','2026-02-26 20:18:39'),
('3','TEST','TEST','general','normal','general','TEST','all','','',NULL,'1','approved','1','1','2026-02-16 11:07:26',NULL,'2026-02-12 11:07:00','2026-03-12','0','1','1','1','1','0','0',NULL,NULL,'2026-02-16 11:07:26','2026-02-16 11:07:26'),
('4','Holiday','HOLIDAY','holiday','normal','holiday','SUNDAY','all','','',NULL,'1','expired','1','1','2026-02-21 14:05:05',NULL,'2026-02-22 14:04:00','2026-02-22','0','1','1','1','1','0','0',NULL,NULL,'2026-02-21 14:05:05','2026-02-25 15:01:37'),
('5','HOLIDAY NOTIFICATION 22/FEB/2026','HOLIDAY NOTIFICATION 22/FEB/2026\r\n\r\n\r\nTest information','general','important','general','HOLIDAY','students','','',NULL,'1','expired','1','1','2026-02-21 14:43:18',NULL,'2026-02-21 14:42:00','2026-02-23','0','1','1','1','1','0','0',NULL,NULL,'2026-02-21 14:43:18','2026-02-25 15:01:37');

-- Table: popup_ads
DROP TABLE IF EXISTS `popup_ads`;
CREATE TABLE `popup_ads` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `image_path` varchar(255) DEFAULT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `redirect_url` varchar(500) DEFAULT NULL,
  `button_text` varchar(100) DEFAULT NULL,
  `show_on_home` tinyint(1) NOT NULL DEFAULT 1,
  `show_once_per_day` tinyint(1) NOT NULL DEFAULT 1,
  `disable_on_mobile` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `popup_ads` (`id`,`image_path`,`is_enabled`,`start_date`,`end_date`,`redirect_url`,`button_text`,`show_on_home`,`show_once_per_day`,`disable_on_mobile`,`created_at`,`updated_at`) VALUES
('1','uploads/ads/popup_1771773271_77cf0910.png','1','2026-02-22','2026-03-14','https://jnvschool.awayindia.com/public/admission-form.php','Apply Now','1','0','0','2026-02-22 20:33:20','2026-02-22 20:44:31');

-- Table: popup_analytics
DROP TABLE IF EXISTS `popup_analytics`;
CREATE TABLE `popup_analytics` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `popup_id` int(10) unsigned NOT NULL,
  `view_date` date NOT NULL,
  `views_count` int(10) unsigned NOT NULL DEFAULT 0,
  `clicks_count` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_popup_date` (`popup_id`,`view_date`),
  CONSTRAINT `fk_analytics_popup` FOREIGN KEY (`popup_id`) REFERENCES `popup_ads` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=187 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `popup_analytics` (`id`,`popup_id`,`view_date`,`views_count`,`clicks_count`,`created_at`) VALUES
('1','1','2026-02-22','35','1','2026-02-22 20:44:46'),
('37','1','2026-02-23','1','0','2026-02-23 06:34:04'),
('38','1','2026-02-24','1','0','2026-02-24 16:44:09'),
('39','1','2026-02-25','26','2','2026-02-25 09:32:56'),
('67','1','2026-02-26','60','1','2026-02-26 07:06:54'),
('128','1','2026-02-27','57','2','2026-02-27 07:56:24');

-- Table: settings
DROP TABLE IF EXISTS `settings`;
CREATE TABLE `settings` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=InnoDB AUTO_INCREMENT=679 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `settings` (`id`,`setting_key`,`setting_value`,`updated_at`) VALUES
('1','school_name','Aryan English Medium School','2026-02-13 12:31:01'),
('2','school_short_name','Aryan','2026-02-13 12:31:03'),
('3','school_tagline','Better Education for a Better World','2026-02-13 12:31:05'),
('4','school_email','contact@aryanschools.edu.in','2026-02-13 12:31:05'),
('5','school_phone','+91-9951528113','2026-02-16 10:38:40'),
('6','school_address','Anantapuramu, Andhra Pradesh, India','2026-02-13 12:31:09'),
('7','school_logo','school_logo.png','2026-02-11 22:30:07'),
('8','primary_color','#4f46e5','2026-02-16 10:35:29'),
('9','secondary_color','#3b82f6','2026-02-11 22:27:16'),
('10','academic_year','2026-2027','2026-02-16 10:38:40'),
('11','admission_open','1','2026-02-27 03:23:06'),
('12','facebook_url','','2026-02-11 22:27:16'),
('13','twitter_url','','2026-02-11 22:27:16'),
('14','instagram_url','','2026-02-11 22:27:16'),
('15','youtube_url','','2026-02-11 22:27:16'),
('16','popup_ad_image','popup_ad.png','2026-02-15 14:18:55'),
('17','popup_ad_active','1','2026-02-15 14:18:55'),
('18','social_facebook','','2026-02-11 22:27:16'),
('19','social_twitter','','2026-02-11 22:27:16'),
('20','social_instagram','','2026-02-11 22:27:16'),
('21','social_youtube','','2026-02-11 22:27:16'),
('22','social_linkedin','','2026-02-11 22:27:16'),
('23','about_history','Join with Aryan English Medium School\r\n\"Welcome to Aryan English Medium School. Best English Medium School in Anantapur where every student\'s journey begins with a promise – a promise of discovery, growth, and excellence.\r\n\r\nWe invite you to embark on an educational adventure where passion meets purpose, and together, we shape futures filled with knowledge, compassion, and endless possibilities.\r\n\r\nStep into a community that fosters a love for learning and a commitment to success. Welcome to a place where education is not just a destination; it\'s a lifelong journey.\"','2026-02-27 07:58:55'),
('24','about_vision','\"We are Aryan English Medium School – a dedicated community of educators, mentors, and learners. With a shared vision of excellence, we believe in fostering an environment that values curiosity, embraces diversity, and shapes the future leaders of tomorrow.\"','2026-02-27 07:58:55'),
('25','about_mission','\"In the pursuit of academic brilliance and holistic development, we take pride by providing a transformative learning experience that goes beyond textbooks, fostering critical thinking, creativity, and the skills necessary to thrive in a dynamic world.\"','2026-02-27 07:58:55'),
('26','whatsapp_api_number','+91-9951528113','2026-02-27 18:05:31'),
('27','sms_gateway_key','','2026-02-11 22:27:16'),
('28','school_favicon','favicon.png','2026-02-13 12:02:44'),
('29','core_value_1_title','Excellence','2026-02-11 22:27:16'),
('30','core_value_1_desc','We strive for the highest standards in academics, character, and personal growth.','2026-02-11 22:27:16'),
('31','core_value_2_title','Integrity','2026-02-11 22:27:16'),
('32','core_value_2_desc','We foster honesty, transparency, and ethical behavior in all our actions.','2026-02-11 22:27:16'),
('33','core_value_3_title','Innovation','2026-02-11 22:27:16'),
('34','core_value_3_desc','We embrace creativity and modern teaching methods to inspire learning.','2026-02-11 22:27:16'),
('35','core_value_4_title','Community','2026-02-11 22:27:16'),
('36','core_value_4_desc','We build a supportive, inclusive environment where everyone belongs.','2026-02-11 22:27:16'),
('37','home_marquee_text','','2026-02-11 22:27:16'),
('38','home_hero_show','1','2026-02-11 22:27:16'),
('39','home_stats_show','0','2026-02-13 20:52:12'),
('40','home_stats_students_label','Students','2026-02-11 22:27:16'),
('41','home_stats_teachers_label','Teachers','2026-02-11 22:27:16'),
('42','home_stats_classes_label','Classes','2026-02-11 22:27:16'),
('43','home_stats_classes_value','12','2026-02-11 22:27:16'),
('44','home_stats_dedication_label','Dedication','2026-02-11 22:27:16'),
('45','home_stats_dedication_value','100%','2026-02-11 22:27:16'),
('46','home_quicklinks_show','1','2026-02-11 22:27:16'),
('47','home_cta_admissions_title','Admissions','2026-02-11 22:27:16'),
('48','home_cta_admissions_desc','Apply online for admission to JNV School.','2026-02-11 22:27:16'),
('49','home_cta_notifications_title','Notifications','2026-02-11 22:27:16'),
('50','home_cta_notifications_desc','Stay updated with latest announcements.','2026-02-11 22:27:16'),
('51','home_cta_gallery_title','Gallery','2026-02-11 22:27:16'),
('52','home_cta_gallery_desc','Explore photos & videos from school life.','2026-02-11 22:27:16'),
('53','home_cta_events_title','Events','2026-02-11 22:27:16'),
('54','home_cta_events_desc','Check upcoming school events & dates.','2026-02-11 22:27:16'),
('55','home_core_team_show','1','2026-02-11 22:27:16'),
('56','home_core_team_title','Our Core Team','2026-02-11 22:27:16'),
('57','home_core_team_subtitle','Meet the dedicated leaders guiding our school\'s vision and mission.','2026-02-11 22:27:16'),
('58','home_contact_show','1','2026-02-22 22:01:51'),
('59','home_footer_cta_show','1','2026-02-11 22:27:16'),
('60','home_footer_cta_title','','2026-02-11 22:27:16'),
('61','home_footer_cta_desc','','2026-02-11 22:27:16'),
('62','home_footer_cta_btn_text','Get In Touch','2026-02-11 22:27:16'),
('63','about_hero_title','Learn with Passion to Live with Purpose','2026-02-27 07:57:11'),
('64','about_hero_subtitle','\"At Aryan English Medium School, we foster a culture where learning with passion becomes the cornerstone of shaping purposeful lives. Empowering young minds to discover their potential, we believe education goes beyond the classroom, igniting a lifelong journey of purpose and impact.\"','2026-02-11 22:53:26'),
('65','about_hero_badge','About Our School','2026-02-11 22:27:16'),
('66','about_history_show','1','2026-02-11 22:27:16'),
('67','about_vision_mission_show','1','2026-02-11 22:27:16'),
('68','about_core_values_show','1','2026-02-11 22:27:16'),
('69','about_quote_show','1','2026-02-11 22:27:16'),
('70','about_footer_cta_show','1','2026-02-11 22:27:16'),
('71','teachers_hero_title','Our Teachers','2026-02-11 22:27:16'),
('72','teachers_hero_subtitle','Meet our dedicated team of qualified educators who inspire, guide, and shape the future of every student.','2026-02-11 22:27:16'),
('73','teachers_hero_badge','Our Educators','2026-02-11 22:27:16'),
('74','teachers_core_team_show','1','2026-02-11 22:27:16'),
('75','teachers_grid_title','Meet Our Faculty','2026-02-11 22:27:16'),
('76','teachers_grid_subtitle','Hover on a card to learn more about each teacher','2026-02-11 22:27:16'),
('77','teachers_all_show','1','2026-02-11 22:27:16'),
('78','teachers_footer_cta_show','1','2026-02-11 22:27:16'),
('79','gallery_hero_title','Photo Gallery','2026-02-11 22:27:16'),
('80','gallery_hero_subtitle','','2026-02-11 22:27:16'),
('81','gallery_hero_icon','bi-images','2026-02-11 22:27:16'),
('82','gallery_footer_cta_show','1','2026-02-11 22:27:16'),
('83','events_hero_title','Events','2026-02-11 22:27:16'),
('84','events_hero_subtitle','','2026-02-11 22:27:16'),
('85','events_hero_icon','bi-calendar-event-fill','2026-02-11 22:27:16'),
('86','events_footer_cta_show','1','2026-02-11 22:27:16'),
('87','notifications_hero_title','Notifications','2026-02-11 22:27:16'),
('88','notifications_hero_subtitle','','2026-02-11 22:27:16'),
('89','notifications_hero_icon','bi-bell-fill','2026-02-11 22:27:16'),
('90','notifications_footer_cta_show','1','2026-02-11 22:27:16'),
('91','admission_hero_title','Apply for Admission','2026-02-11 22:27:16'),
('92','admission_hero_subtitle','','2026-02-11 22:27:16'),
('93','admission_hero_icon','bi-file-earmark-plus-fill','2026-02-11 22:27:16'),
('94','admission_footer_cta_show','1','2026-02-27 03:21:36'),
('95','global_navbar_show_top_bar','1','2026-02-21 18:13:48'),
('96','global_navbar_show_login','1','2026-02-11 22:27:16'),
('97','global_navbar_show_notif_bell','1','2026-02-11 22:27:16'),
('98','global_footer_cta_title','','2026-02-11 22:27:16'),
('99','global_footer_cta_desc','','2026-02-11 22:27:16'),
('100','global_footer_cta_btn_text','Get In Touch','2026-02-11 22:27:16');
INSERT INTO `settings` (`id`,`setting_key`,`setting_value`,`updated_at`) VALUES
('101','footer_description','A professional and modern school with years of experience in nurturing children with senior teachers and a clean environment.','2026-02-11 22:27:16'),
('102','footer_quick_links','[{\"label\":\"About Us\",\"url\":\"\\/public\\/about.php\"},{\"label\":\"Our Teachers\",\"url\":\"\\/public\\/teachers.php\"},{\"label\":\"Admissions\",\"url\":\"\\/public\\/admission-form.php\"},{\"label\":\"Gallery\",\"url\":\"\\/public\\/gallery.php\"},{\"label\":\"Events\",\"url\":\"\\/public\\/events.php\"},{\"label\":\"Admin Login\",\"url\":\"\\/login.php\"}]','2026-02-11 22:29:51'),
('103','footer_programs','[{\"label\":\"Pre-Primary (LKG & UKG)\"},{\"label\":\"Primary School (1-5)\"},{\"label\":\"Upper Primary (6-8)\"},{\"label\":\"Co-Curricular Activities\"},{\"label\":\"Sports Programs\"}]','2026-02-11 22:27:16'),
('104','footer_contact_address','Anantapuramu, Andhra Pradesh, India','2026-02-11 22:29:51'),
('105','footer_contact_phone','+91 9063806806','2026-02-27 17:42:48'),
('106','footer_contact_email','contact@aryanschools.edu.in','2026-02-11 22:29:51'),
('107','footer_contact_hours','Mon - Sat: 8:00 AM - 5:00 PM','2026-02-11 22:27:16'),
('108','footer_social_facebook','https://www.facebook.com/','2026-02-11 22:29:51'),
('109','footer_social_twitter','https://x.com/','2026-02-11 22:29:51'),
('110','footer_social_instagram','https://www.instagram.com/','2026-02-11 22:29:51'),
('111','footer_social_youtube','https://www.youtube.com/','2026-02-11 22:29:51'),
('112','footer_social_linkedin','','2026-02-11 22:27:16'),
('136','about_leadership_show','1','2026-02-12 11:23:58'),
('137','about_leadership_title','Meet Our Leadership','2026-02-12 11:23:58'),
('138','about_leadership_subtitle','With dedication and passion, our team creates an environment where every student thrives.','2026-02-12 11:23:58'),
('139','gallery_layout_style','premium','2026-02-12 18:35:50'),
('140','gallery_bg_style','dark','2026-02-12 18:35:50'),
('141','gallery_particles_show','1','2026-02-12 18:35:50'),
('160','logo_updated_at','1772169098','2026-02-27 10:41:38'),
('162','favicon_updated_at','1772169105','2026-02-27 10:41:45'),
('189','smtp_host','mail.jnvweb.in','2026-02-26 15:40:01'),
('190','smtp_port','465','2026-02-13 20:40:29'),
('191','smtp_user','admin@jschool.jnvweb.in','2026-02-26 15:30:53'),
('192','smtp_pass','sa1T4HXr@7602626264','2026-02-26 15:28:18'),
('193','smtp_from_name','JNV School','2026-02-13 20:40:29'),
('194','smtp_encryption','ssl','2026-02-13 20:40:29'),
('241','home_certificates_show','1','2026-02-21 10:37:31'),
('242','home_certificates_max','6','2026-02-21 10:37:31'),
('243','certificates_page_enabled','1','2026-02-21 10:37:31'),
('260','brand_primary','#47477b','2026-02-27 17:28:46'),
('261','brand_secondary','#202060','2026-02-27 10:36:45'),
('262','brand_accent','#200040','2026-02-27 10:36:45'),
('263','brand_colors_auto','0','2026-02-27 17:28:46'),
('316','maintenance_mode','0','2026-02-27 17:26:59'),
('327','feature_admissions','1','2026-02-22 11:57:24'),
('328','feature_gallery','1','2026-02-22 11:57:24'),
('329','feature_events','1','2026-02-22 11:57:24'),
('330','feature_slider','1','2026-02-22 11:57:24'),
('331','feature_notifications','1','2026-02-22 11:57:24'),
('332','feature_reports','1','2026-02-22 11:57:24'),
('333','feature_audit_logs','0','2026-02-22 11:57:24'),
('334','school_map_enabled','1','2026-02-22 21:03:35'),
('335','school_map_embed_url','https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3859.957725395399!2d77.59933397510729!3d14.658340585834946!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3bb14bb1832d7bcd%3A0x1f8ef6ac88e1a1b1!2sAryan%20English%20Medium%20School!5e0!3m2!1sen!2sin!4v1771774295963!5m2!1sen!2sin','2026-02-22 21:03:35'),
('336','school_latitude','','2026-02-22 21:03:35'),
('337','school_longitude','','2026-02-22 21:03:35'),
('338','school_landmark','','2026-02-22 21:03:35'),
('434','whatsapp_admission_template','Hello {name}, this is regarding your admission application ({app_id}) for Class {class}. Please contact us for further details.','2026-02-26 23:29:40'),
('435','recruitment_enabled','1','2026-02-27 17:40:17'),
('436','whatsapp_recruitment_template','Hello {name}, this is regarding your application ({app_id}) for the position of {position}. We will review your application and get back to you shortly.','2026-02-27 01:51:57'),
('437','email_recruitment_template','<div style=\"font-family:Inter,sans-serif;max-width:600px;margin:0 auto;padding:2rem;\"><h2>Application Received</h2><p>Dear {name},</p><p>Thank you for applying for the position of <strong>{position}</strong>. Your application ID is <strong>{app_id}</strong>.</p><p>We will review your application and contact you shortly.</p><hr><p style=\"color:#64748b;font-size:0.8rem;\">{school_name}</p></div>','2026-02-27 01:51:57'),
('537','admin_logo','/uploads/branding/admin_logo_1772171665.png','2026-02-27 11:24:25'),
('538','admin_logo_updated_at','1772171665','2026-02-27 11:24:25');

-- Table: site_quotes
DROP TABLE IF EXISTS `site_quotes`;
CREATE TABLE `site_quotes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `quote_text` text NOT NULL,
  `author_name` varchar(200) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `updated_by` int(10) unsigned DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_quote_user` (`updated_by`),
  CONSTRAINT `fk_quote_user` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `site_quotes` (`id`,`quote_text`,`author_name`,`is_active`,`updated_by`,`updated_at`,`created_at`) VALUES
('1','Education is the most powerful weapon which you can use to change the world...','Nelson Mandela','1','1','2026-02-27 07:57:11','2026-02-11 22:27:16');

-- Table: students
DROP TABLE IF EXISTS `students`;
CREATE TABLE `students` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `admission_no` varchar(30) NOT NULL,
  `name` varchar(100) NOT NULL,
  `father_name` varchar(100) DEFAULT NULL,
  `mother_name` varchar(100) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `class` varchar(20) DEFAULT NULL,
  `section` varchar(10) DEFAULT NULL,
  `roll_no` int(11) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `blood_group` varchar(5) DEFAULT NULL,
  `category` varchar(30) DEFAULT NULL,
  `aadhar_no` varchar(20) DEFAULT NULL,
  `status` enum('active','inactive','alumni','tc_issued') NOT NULL DEFAULT 'active',
  `admission_date` date DEFAULT NULL,
  `leaving_date` date DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `admission_no` (`admission_no`),
  KEY `idx_class` (`class`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Table: teacher_applications
DROP TABLE IF EXISTS `teacher_applications`;
CREATE TABLE `teacher_applications` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `application_id` varchar(20) NOT NULL,
  `job_opening_id` int(10) unsigned DEFAULT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) NOT NULL,
  `dob` date DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `qualification` varchar(200) DEFAULT NULL,
  `experience_years` int(10) unsigned DEFAULT 0,
  `current_school` varchar(200) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `resume_path` varchar(500) DEFAULT NULL,
  `cover_letter` text DEFAULT NULL,
  `status` enum('new','reviewed','shortlisted','interview_scheduled','approved','rejected') NOT NULL DEFAULT 'new',
  `interview_date` datetime DEFAULT NULL,
  `interview_notes` text DEFAULT NULL,
  `admin_notes` text DEFAULT NULL,
  `reviewed_by` int(10) unsigned DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT 0,
  `deleted_at` datetime DEFAULT NULL,
  `deleted_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_application_id` (`application_id`),
  KEY `idx_status` (`status`),
  KEY `idx_deleted` (`is_deleted`),
  KEY `idx_job` (`job_opening_id`),
  KEY `fk_app_reviewer` (`reviewed_by`),
  KEY `fk_app_deleter` (`deleted_by`),
  CONSTRAINT `fk_app_deleter` FOREIGN KEY (`deleted_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_app_job` FOREIGN KEY (`job_opening_id`) REFERENCES `job_openings` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_app_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `teacher_applications` (`id`,`application_id`,`job_opening_id`,`full_name`,`email`,`phone`,`dob`,`gender`,`qualification`,`experience_years`,`current_school`,`address`,`resume_path`,`cover_letter`,`status`,`interview_date`,`interview_notes`,`admin_notes`,`reviewed_by`,`reviewed_at`,`is_deleted`,`deleted_at`,`deleted_by`,`created_at`,`updated_at`) VALUES
('1','APP-2026-00001',NULL,'Y NAGARJUNA','nagarjuna1014@gmail.com','8106811171','2026-02-18','male','Btech','5','Abababa','Nuvvuvunda high digbndhnam','uploads/resumes/resume_1772143400_77898dea.pdf','Tesy','interview_scheduled','2026-03-05 18:35:00',NULL,NULL,'1','2026-02-27 03:34:41','0',NULL,NULL,'2026-02-27 03:33:20','2026-02-27 03:34:41'),
('2','APP-2026-00002',NULL,'Tesy','nagarjuna1014@gmail.com','918106811171','2026-02-09','male','Hhh','5','Gvvv','Hhbb',NULL,'Test','new',NULL,NULL,NULL,NULL,NULL,'0',NULL,NULL,'2026-02-27 03:40:55',NULL),
('3','APP-2026-00003',NULL,'Hnhn','nagarjuna1014@gmail.com','+917602626264','2026-02-08','male','','0','','',NULL,'','new',NULL,NULL,NULL,NULL,NULL,'0',NULL,NULL,'2026-02-27 03:41:41',NULL);

-- Table: teachers
DROP TABLE IF EXISTS `teachers`;
CREATE TABLE `teachers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `employee_id` varchar(30) NOT NULL,
  `name` varchar(100) NOT NULL,
  `designation` varchar(100) DEFAULT 'Teacher',
  `email` varchar(191) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `subject` varchar(100) DEFAULT NULL,
  `qualification` varchar(100) DEFAULT NULL,
  `experience_years` int(11) DEFAULT 0,
  `dob` date DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `address` text DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `status` enum('active','inactive','resigned','retired') NOT NULL DEFAULT 'active',
  `is_core_team` tinyint(1) NOT NULL DEFAULT 0,
  `bio` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `display_order` int(11) NOT NULL DEFAULT 0,
  `is_visible` tinyint(1) NOT NULL DEFAULT 1,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `employee_id` (`employee_id`),
  KEY `user_id` (`user_id`),
  KEY `idx_status` (`status`),
  KEY `idx_display_order` (`display_order`),
  CONSTRAINT `fk_teacher_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `teachers` (`id`,`user_id`,`employee_id`,`name`,`designation`,`email`,`phone`,`subject`,`qualification`,`experience_years`,`dob`,`gender`,`address`,`photo`,`joining_date`,`status`,`is_core_team`,`bio`,`created_at`,`updated_at`,`display_order`,`is_visible`,`is_featured`) VALUES
('1',NULL,'TCH202602117119','TEST','Teacher','','','TEST','BTech','0',NULL,NULL,'','/uploads/photos/teacher_1770830322_e9c2f64d.png',NULL,'inactive','0','Our experienced faculty members bring passion and expertise to create an engaging learning experience for every student.','2026-02-11 22:48:42','2026-02-22 23:06:24','1','1','1'),
('2',NULL,'PRIN20260211247','M. Lahari','Principal','principal@aryanschools.edu.in','','','M.Sc, B.Ed','0',NULL,'','','/uploads/photos/teacher_1770830409_1137036e.webp',NULL,'inactive','1','\"Welcome to Aryan English Medium School. Our dedicated educators strive to inspire a love for learning, creativity, and character development in every student. Together, we build a brighter future of your child.\"','2026-02-11 22:50:09','2026-02-22 23:33:23','0','1','0'),
('3',NULL,'AEMS001','M. Nagaraju','Correspondent','correspondent@aryanschools.edu.in','12345678','TEST','BTech','10',NULL,'male','','teacher_1771781208_5816.webp',NULL,'inactive','1','Show Core Team Section','2026-02-22 22:35:12','2026-02-22 23:33:41','2','1','1'),
('4',NULL,'AEMS002','TEST TEACHER','Teacher','mail@aryanschools.edu.in','12345678','','BTech','4',NULL,'male','','teacher_1771781371_2164.webp',NULL,'inactive','1','','2026-02-22 22:59:15','2026-02-22 23:33:31','0','1','0'),
('6',NULL,'AEMS005','NAGARJUNA','Teacher','','','','','0',NULL,'','12-307,Adarsh Nagar Colony','/uploads/photos/teacher_1771783504_9406.png',NULL,'active','0','','2026-02-22 23:35:04','2026-02-27 17:26:44','1','0','0'),
('8',NULL,'PRIN20260225821','NAME','Principal',NULL,NULL,NULL,'M.Sc, B.Ed','0',NULL,NULL,NULL,'/uploads/photos/teacher_1772031570_bf708294.webp',NULL,'active','1','\"At Aryan English Medium School, we foster a culture where learning with passion becomes the cornerstone of shaping purposeful lives. Empowering young minds to discover their potential, we believe education goes beyond the classroom, igniting a lifelong journey of purpose and impact.\"','2026-02-25 20:29:30','2026-02-25 20:29:30','0','1','0');

-- Table: users
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('super_admin','admin','teacher','office') NOT NULL DEFAULT 'teacher',
  `phone` varchar(20) DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `reset_token` varchar(64) DEFAULT NULL,
  `reset_expires` datetime DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `users` (`id`,`name`,`email`,`password`,`role`,`phone`,`avatar`,`is_active`,`reset_token`,`reset_expires`,`last_login`,`created_at`,`updated_at`) VALUES
('1','Super Admin','admin@jnvweb.in','$2y$10$muVBipep.vPeVq4hE07tTecNEyFU4WBMVeUJQp33q38oHa65fSdH6','super_admin',NULL,NULL,'1',NULL,NULL,'2026-02-27 19:28:02','2026-02-11 22:27:16','2026-02-27 19:28:02'),
('2','Teacher','teacher@school.com','$2y$10$8c8OLTz1I9vTDzTjZARxT.EPX2JaKuI6UoX9yr.ITJ6suBHgMCtRu','teacher',NULL,NULL,'1',NULL,NULL,'2026-02-13 21:46:12','2026-02-12 17:36:02','2026-02-13 21:46:12'),
('5','Admin','admin@aryanschools.edu.in','$2y$10$wmz/s8QFSaei8bsTq7oceu8QpQqKFU.280njM/1v4y8oenUaDdb1O','admin',NULL,NULL,'1',NULL,NULL,'2026-02-27 12:36:51','2026-02-22 11:55:33','2026-02-27 12:36:51'),
('6','G. Sandeep','director@aryanschools.edu.in','$2y$10$cF7SvtIW6dMT0T9ejain6u8ky9bckeCdXjxhik3lv966q..wMIJVC','admin',NULL,NULL,'1',NULL,NULL,NULL,'2026-02-22 22:59:15','2026-02-27 12:13:04');

SET FOREIGN_KEY_CHECKS=1;
