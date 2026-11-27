-- =====================================================================
-- UPDATE DATABASE LENGKAP — Website Desa (dibuat 27-11-2026)
-- Aman dijalankan berulang kali: hanya MENAMBAH tabel/kolom/indeks yang belum ada.
-- Tidak menghapus atau mengubah data yang sudah ada.
-- Cara pakai: phpMyAdmin -> pilih database website -> tab Import -> pilih file ini -> Go.
-- Kompatibel MySQL 5.7+/8 dan MariaDB 10.3+.
-- Jika import berhenti di 'ADD UNIQUE INDEX' (Duplicate entry), hapus baris ganda pada tabel itu lalu import ulang.
-- =====================================================================
SET NAMES utf8mb4;
SET @OLD_FK := @@FOREIGN_KEY_CHECKS;
SET FOREIGN_KEY_CHECKS = 0;

-- ---------- 1. Tabel yang belum ada ----------
CREATE TABLE IF NOT EXISTS `activity_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `action` varchar(60) NOT NULL,
  `module` varchar(80) DEFAULT NULL,
  `description` varchar(500) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_logs_user` (`user_id`),
  KEY `idx_logs_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_face_login_attempts` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `success` tinyint(1) NOT NULL DEFAULT 0,
  `similarity` decimal(6,5) DEFAULT NULL,
  `threshold` decimal(6,5) DEFAULT NULL,
  `matched_profiles` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `reason` varchar(60) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_face_attempt_user_date` (`user_id`,`created_at`),
  KEY `idx_face_attempt_success_date` (`success`,`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `admin_face_profiles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `label` varchar(120) NOT NULL DEFAULT 'Dataset wajah',
  `descriptor` longtext NOT NULL,
  `sample_count` smallint(5) unsigned NOT NULL DEFAULT 1,
  `threshold` decimal(4,3) NOT NULL DEFAULT 0.815,
  `model_version` varchar(80) NOT NULL DEFAULT 'human-3.3.6-faceres',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_face_user_active` (`user_id`,`is_active`),
  KEY `fk_face_creator` (`created_by`),
  CONSTRAINT `fk_face_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_face_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `agendas` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `event_date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `pic` varchar(150) DEFAULT NULL,
  `status` enum('akan_datang','berlangsung','selesai','dibatalkan') NOT NULL DEFAULT 'akan_datang',
  `documentation` varchar(255) DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_agenda_date` (`event_date`),
  KEY `idx_agenda_public_date` (`deleted_at`,`event_date`),
  KEY `idx_agenda_public` (`event_date`,`status`,`deleted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `announcements` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `content` mediumtext DEFAULT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `is_important` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `updated_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_ann_active` (`is_active`,`start_date`,`end_date`),
  KEY `idx_announcement_public` (`is_active`,`deleted_at`,`start_date`,`end_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `background_music` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_type` varchar(10) DEFAULT NULL,
  `file_size` int(10) unsigned DEFAULT 0,
  `volume` tinyint(3) unsigned NOT NULL DEFAULT 50,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `autoplay` tinyint(1) NOT NULL DEFAULT 0,
  `loop_music` tinyint(1) NOT NULL DEFAULT 1,
  `display_position` varchar(20) NOT NULL DEFAULT 'kanan-bawah',
  `active_pages` varchar(100) NOT NULL DEFAULT 'semua',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `updated_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_music_active_schedule` (`is_active`,`start_date`,`end_date`),
  KEY `idx_music_public` (`is_active`,`start_date`,`end_date`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `bansos_programs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(150) NOT NULL COMMENT 'PKH, BPNT, BLT-DD, dll',
  `deskripsi` text DEFAULT NULL,
  `sumber_dana` varchar(100) DEFAULT NULL,
  `tahun` year(4) NOT NULL,
  `nilai_per_penerima` bigint(20) DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `idx_tahun` (`tahun`),
  KEY `idx_bansos_program_year` (`tahun`,`is_active`,`nama`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `bansos_recipients` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `program_id` int(10) unsigned NOT NULL,
  `nama` varchar(150) NOT NULL,
  `nik` varchar(16) DEFAULT NULL COMMENT 'ditampilkan ter-mask ke publik',
  `alamat` varchar(200) DEFAULT NULL,
  `rt` varchar(5) DEFAULT NULL,
  `rw` varchar(5) DEFAULT NULL,
  `keterangan` varchar(200) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_program` (`program_id`),
  KEY `idx_bansos_recipient_program` (`program_id`,`nama`),
  CONSTRAINT `fk_recipient_program` FOREIGN KEY (`program_id`) REFERENCES `bansos_programs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `blocked_ips` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ip` varchar(45) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_ip` (`ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `budget_transparencies` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `year` smallint(6) NOT NULL,
  `type` enum('pendapatan','belanja','pembiayaan') NOT NULL DEFAULT 'belanja',
  `category` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `budget_amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `realization_amount` decimal(16,2) DEFAULT 0.00,
  `source` varchar(80) DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_budget_year` (`year`,`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `chat_admin_initiations` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `room_id` char(36) NOT NULL,
  `visitor_device_id` bigint(20) unsigned NOT NULL,
  `admin_user_id` int(10) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `page_path` varchar(190) DEFAULT NULL,
  `first_message` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_chat_init_room` (`room_id`),
  KEY `idx_chat_init_device` (`visitor_device_id`),
  KEY `idx_chat_init_admin` (`admin_user_id`),
  KEY `idx_chat_init_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `chat_messages` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `room_id` char(36) NOT NULL,
  `sender` varchar(10) NOT NULL,
  `sender_user_id` int(10) unsigned DEFAULT NULL,
  `body` text NOT NULL,
  `delivered_at` datetime DEFAULT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_room` (`room_id`,`id`),
  KEY `idx_message_status` (`room_id`,`sender`,`read_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `chat_quick_replies` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(80) NOT NULL,
  `body` varchar(1000) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_quick_active` (`is_active`,`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `chat_rooms` (
  `id` char(36) NOT NULL,
  `visitor_name` varchar(60) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `device` varchar(20) DEFAULT NULL,
  `browser` varchar(30) DEFAULT NULL,
  `os` varchar(30) DEFAULT NULL,
  `country` varchar(80) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `visitor_device_id` bigint(20) unsigned DEFAULT NULL,
  `initiated_by_admin_id` int(10) unsigned DEFAULT NULL,
  `initiated_at` datetime DEFAULT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'open',
  `unread_admin` int(11) NOT NULL DEFAULT 0,
  `unread_user` int(11) NOT NULL DEFAULT 0,
  `typing_user` datetime DEFAULT NULL,
  `typing_admin` datetime DEFAULT NULL,
  `last_message` varchar(160) DEFAULT NULL,
  `last_message_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`),
  KEY `idx_last` (`last_message_at`),
  KEY `idx_room_device` (`visitor_device_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `complaint_responses` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `complaint_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `response` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_cr_complaint` (`complaint_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `complaints` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ticket` varchar(30) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `kontak` varchar(150) DEFAULT NULL,
  `category` varchar(80) DEFAULT NULL,
  `content` text NOT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `is_anonymous` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('diterima','diproses','selesai','ditolak') NOT NULL DEFAULT 'diterima',
  `priority` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ticket` (`ticket`),
  KEY `idx_comp_status` (`status`),
  KEY `idx_complaint_ticket_deleted` (`ticket`,`deleted_at`),
  KEY `idx_complaint_status_created` (`status`,`created_at`),
  KEY `idx_complaint_category_created` (`category`,`created_at`),
  KEY `idx_complaint_ticket` (`ticket`),
  KEY `idx_complaint_status_date` (`status`,`created_at`,`deleted_at`),
  KEY `idx_complaint_category` (`category`,`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `contact_messages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_contact_date` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `development_projects` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `year` smallint(6) NOT NULL,
  `source` varchar(80) DEFAULT NULL,
  `budget` decimal(16,2) DEFAULT 0.00,
  `realization` decimal(16,2) DEFAULT 0.00,
  `progress` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `status` varchar(30) NOT NULL DEFAULT 'perencanaan',
  `location` varchar(200) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `document` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_proj_year` (`year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `documents` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `category` varchar(80) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `file_type` varchar(10) DEFAULT NULL,
  `file_size` int(10) unsigned DEFAULT 0,
  `year` smallint(6) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `downloads` int(10) unsigned NOT NULL DEFAULT 0,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_doc_cat` (`category`,`is_public`,`is_active`),
  KEY `idx_documents_public_year` (`is_public`,`is_active`,`deleted_at`,`year`),
  KEY `idx_documents_category` (`category`,`deleted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `emergency_contacts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `category` varchar(30) NOT NULL DEFAULT 'lainnya',
  `phone` varchar(20) NOT NULL,
  `has_whatsapp` tinyint(1) NOT NULL DEFAULT 0,
  `icon` varchar(40) NOT NULL DEFAULT 'bi-telephone-fill',
  `color` varchar(7) NOT NULL DEFAULT '#DC2626',
  `sort_order` int(11) NOT NULL DEFAULT 99,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_emergency_order` (`is_active`,`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_activity_rewards` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `device_id` bigint(20) unsigned NOT NULL,
  `reward_date` date NOT NULL,
  `activity_key` varchar(40) NOT NULL,
  `source_key` varchar(190) DEFAULT NULL,
  `points` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_activity_daily` (`device_id`,`reward_date`,`activity_key`),
  KEY `idx_ent_activity_date` (`reward_date`,`activity_key`),
  KEY `idx_ent_activity_device` (`device_id`,`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_daily_bonuses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `device_id` bigint(20) unsigned NOT NULL,
  `bonus_date` date NOT NULL,
  `bonus_key` varchar(40) NOT NULL,
  `points` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_daily_bonus` (`device_id`,`bonus_date`,`bonus_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_daily_boxes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `device_id` bigint(20) unsigned NOT NULL,
  `claim_date` date NOT NULL,
  `reward_label` varchar(100) NOT NULL,
  `reward_points` int(11) NOT NULL DEFAULT 0,
  `ip_address` varchar(45) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_box_daily` (`device_id`,`claim_date`),
  KEY `idx_ent_box_date` (`claim_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_daily_games` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `device_id` bigint(20) unsigned NOT NULL,
  `play_date` date NOT NULL,
  `game_type` varchar(30) NOT NULL,
  `attempts` int(10) unsigned NOT NULL DEFAULT 0,
  `best_score` int(11) NOT NULL DEFAULT 0,
  `points_awarded` int(11) NOT NULL DEFAULT 0,
  `completed` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_daily_game` (`device_id`,`play_date`,`game_type`),
  KEY `idx_ent_daily_date` (`play_date`,`game_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_device_badges` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `device_id` bigint(20) unsigned NOT NULL,
  `badge_key` varchar(40) NOT NULL,
  `awarded_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_device_badge` (`device_id`,`badge_key`),
  KEY `idx_ent_badge_key` (`badge_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_device_ips` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `device_id` bigint(20) unsigned NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `first_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `last_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `visit_count` int(10) unsigned NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_device_ip` (`device_id`,`ip_address`),
  KEY `idx_ent_ip_address` (`ip_address`),
  KEY `idx_ent_ip_last_seen` (`last_seen_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_devices` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `token_hash` char(64) NOT NULL,
  `token_hint` char(12) NOT NULL,
  `nickname` varchar(32) DEFAULT NULL,
  `avatar_key` varchar(30) NOT NULL DEFAULT 'leaf',
  `frame_key` varchar(30) NOT NULL DEFAULT 'simple',
  `featured_badge` varchar(40) DEFAULT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `device` varchar(20) DEFAULT NULL,
  `browser` varchar(30) DEFAULT NULL,
  `os` varchar(30) DEFAULT NULL,
  `total_points` int(11) NOT NULL DEFAULT 0,
  `current_streak` int(11) NOT NULL DEFAULT 0,
  `longest_streak` int(11) NOT NULL DEFAULT 0,
  `last_visit_date` date DEFAULT NULL,
  `last_play_date` date DEFAULT NULL,
  `first_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `last_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_device_token` (`token_hash`),
  KEY `idx_ent_points` (`total_points`),
  KEY `idx_ent_last_seen` (`last_seen_at`),
  KEY `idx_ent_ip` (`ip_address`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `device_id` bigint(20) unsigned NOT NULL,
  `event_type` varchar(40) NOT NULL,
  `game_type` varchar(30) DEFAULT NULL,
  `score` int(11) NOT NULL DEFAULT 0,
  `points` int(11) NOT NULL DEFAULT 0,
  `ip_address` varchar(45) NOT NULL,
  `page_path` varchar(190) DEFAULT NULL,
  `meta_json` longtext DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ent_event_device` (`device_id`,`created_at`),
  KEY `idx_ent_event_type` (`event_type`,`game_type`,`created_at`),
  KEY `idx_ent_event_ip` (`ip_address`),
  KEY `idx_ent_event_created` (`created_at`,`event_type`,`game_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_facts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `category` varchar(60) NOT NULL,
  `content` varchar(700) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ent_fact_active` (`is_active`,`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_game_sessions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `device_id` bigint(20) unsigned NOT NULL,
  `token_hash` char(64) NOT NULL,
  `game_type` varchar(30) NOT NULL,
  `nonce_hash` char(64) NOT NULL DEFAULT '',
  `min_seconds` smallint(5) unsigned NOT NULL DEFAULT 5,
  `started_at` datetime NOT NULL DEFAULT current_timestamp(),
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `client_seconds` int(10) unsigned DEFAULT NULL,
  `client_moves` int(10) unsigned DEFAULT NULL,
  `config_value` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `created_ip` varchar(45) NOT NULL DEFAULT '',
  `ip_address` varchar(45) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_game_session_token` (`token_hash`),
  UNIQUE KEY `uq_ent_game_nonce` (`nonce_hash`),
  KEY `idx_ent_game_session_device` (`device_id`,`game_type`,`started_at`),
  KEY `idx_ent_game_session_expiry` (`expires_at`,`used_at`),
  KEY `idx_ent_game_device` (`device_id`,`game_type`,`started_at`),
  KEY `idx_ent_game_expiry` (`expires_at`,`used_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_poll_options` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `poll_id` int(10) unsigned NOT NULL,
  `label` varchar(255) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_ent_poll_option` (`poll_id`,`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_poll_votes` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `poll_id` int(10) unsigned NOT NULL,
  `option_id` int(10) unsigned NOT NULL,
  `device_id` bigint(20) unsigned NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_poll_device` (`poll_id`,`device_id`),
  KEY `idx_ent_poll_vote` (`poll_id`,`option_id`),
  KEY `idx_ent_poll_vote_device` (`device_id`,`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_polls` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `question` varchar(500) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ent_poll_active` (`is_active`,`starts_at`,`ends_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_quiz_answers` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `device_id` bigint(20) unsigned NOT NULL,
  `question_id` int(10) unsigned NOT NULL,
  `answer_option` char(1) NOT NULL,
  `is_correct` tinyint(1) NOT NULL DEFAULT 0,
  `points` int(11) NOT NULL DEFAULT 0,
  `answer_date` date NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_quiz_daily` (`device_id`,`answer_date`),
  KEY `idx_ent_quiz_question` (`question_id`),
  KEY `idx_ent_quiz_date` (`answer_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_quiz_assignments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `device_id` bigint(20) unsigned NOT NULL,
  `assignment_date` date NOT NULL,
  `question_id` int(10) unsigned NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_quiz_assignment` (`device_id`,`assignment_date`),
  KEY `idx_ent_quiz_assignment_question` (`question_id`),
  KEY `idx_ent_quiz_assignment_date` (`assignment_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_quiz_questions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `question` varchar(500) NOT NULL,
  `option_a` varchar(255) NOT NULL,
  `option_b` varchar(255) NOT NULL,
  `option_c` varchar(255) NOT NULL,
  `option_d` varchar(255) NOT NULL,
  `correct_option` char(1) NOT NULL,
  `explanation` varchar(500) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `source` varchar(20) NOT NULL DEFAULT 'manual',
  `ai_batch_date` date DEFAULT NULL,
  `category` varchar(60) DEFAULT NULL,
  `difficulty` varchar(20) DEFAULT NULL,
  `question_hash` char(64) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ent_quiz_active` (`is_active`,`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_story_progress` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `device_id` bigint(20) unsigned NOT NULL,
  `story_key` varchar(40) NOT NULL,
  `node_key` varchar(40) NOT NULL,
  `path_json` longtext DEFAULT NULL,
  `completed` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_story_device` (`device_id`,`story_key`),
  KEY `idx_ent_story_updated` (`updated_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `entertainment_wheel_spins` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `device_id` bigint(20) unsigned NOT NULL,
  `spin_date` date NOT NULL,
  `prize_label` varchar(80) NOT NULL,
  `prize_points` int(11) NOT NULL DEFAULT 0,
  `ip_address` varchar(45) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ent_wheel_daily` (`device_id`,`spin_date`),
  KEY `idx_ent_wheel_date` (`spin_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `event_effect_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `event_effect_id` int(10) unsigned NOT NULL,
  `action` varchar(40) NOT NULL,
  `user_id` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_eel_event` (`event_effect_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `event_effect_schedules` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `event_effect_id` int(10) unsigned NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `start_time` time NOT NULL DEFAULT '00:00:00',
  `end_time` time NOT NULL DEFAULT '23:59:59',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ees_event` (`event_effect_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `event_effects` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `event_name` varchar(150) NOT NULL,
  `event_type` varchar(40) NOT NULL DEFAULT 'custom',
  `effect_type` varchar(30) NOT NULL DEFAULT 'confetti',
  `message` varchar(255) DEFAULT NULL,
  `banner_text` varchar(255) DEFAULT NULL,
  `color_scheme` varchar(200) DEFAULT '#e63946,#ffffff',
  `theme_color` varchar(10) DEFAULT NULL,
  `intensity` varchar(15) NOT NULL DEFAULT 'sedang',
  `duration` int(11) NOT NULL DEFAULT 12,
  `frequency` int(11) NOT NULL DEFAULT 0,
  `active_pages` varchar(100) NOT NULL DEFAULT 'semua',
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `start_time` time NOT NULL DEFAULT '00:00:00',
  `end_time` time NOT NULL DEFAULT '23:59:59',
  `closable_by_user` tinyint(1) NOT NULL DEFAULT 1,
  `show_once_per_visit` tinyint(1) NOT NULL DEFAULT 0,
  `priority` int(11) NOT NULL DEFAULT 1,
  `music_id` int(10) unsigned DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `updated_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_event_active` (`is_active`,`start_date`,`end_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `families` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `no_kk` char(16) NOT NULL,
  `kepala_keluarga` varchar(150) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `dusun_id` int(10) unsigned DEFAULT NULL,
  `rw_id` int(10) unsigned DEFAULT NULL,
  `rt_id` int(10) unsigned DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'aktif',
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_families_kk` (`no_kk`),
  KEY `idx_fam_wilayah` (`dusun_id`,`rw_id`,`rt_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `family_members` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `family_id` int(10) unsigned NOT NULL,
  `resident_id` int(10) unsigned NOT NULL,
  `hubungan` varchar(40) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_family_members_resident` (`resident_id`),
  KEY `idx_fm_family` (`family_id`),
  KEY `idx_fm_resident` (`resident_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `faqs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `question` varchar(255) NOT NULL,
  `answer` text NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 99,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_faqs_order` (`is_active`,`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `feedback_questions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `label` varchar(255) NOT NULL,
  `type` enum('rating','choice','text','textarea') NOT NULL DEFAULT 'rating',
  `options` text DEFAULT NULL COMMENT 'JSON array untuk type=choice',
  `required` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `feedback_responses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `respondent_name` varchar(120) DEFAULT NULL,
  `answers` longtext NOT NULL COMMENT 'JSON {question_id: answer}',
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_created` (`created_at`),
  KEY `idx_feedback_date` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `galleries` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `album_id` int(10) unsigned DEFAULT NULL,
  `type` enum('foto','video') NOT NULL DEFAULT 'foto',
  `title` varchar(200) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `youtube_url` varchar(255) DEFAULT NULL,
  `category` varchar(80) DEFAULT NULL,
  `year` smallint(6) DEFAULT NULL,
  `protected` tinyint(1) NOT NULL DEFAULT 0,
  `watermark` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  `is_banner` tinyint(1) NOT NULL DEFAULT 0,
  `banner_title` varchar(150) DEFAULT NULL,
  `banner_desc` varchar(400) DEFAULT NULL,
  `banner_order` int(11) NOT NULL DEFAULT 99,
  PRIMARY KEY (`id`),
  KEY `idx_gal_album` (`album_id`,`is_active`),
  KEY `idx_gallery_public` (`is_active`,`deleted_at`,`album_id`,`year`),
  KEY `idx_gallery_category` (`category`,`deleted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `gallery_albums` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `slug` varchar(170) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(80) DEFAULT NULL,
  `year` smallint(6) DEFAULT NULL,
  `cover` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_album_public` (`is_active`,`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `idm_data` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tahun` year(4) NOT NULL,
  `iks` decimal(5,4) NOT NULL DEFAULT 0.0000 COMMENT 'Indeks Ketahanan Sosial 0-1',
  `ike` decimal(5,4) NOT NULL DEFAULT 0.0000 COMMENT 'Indeks Ketahanan Ekonomi 0-1',
  `ikl` decimal(5,4) NOT NULL DEFAULT 0.0000 COMMENT 'Indeks Ketahanan Lingkungan 0-1',
  `idm` decimal(5,4) GENERATED ALWAYS AS ((`iks` + `ike` + `ikl`) / 3) VIRTUAL,
  `catatan` text DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_tahun` (`tahun`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `import_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `filename` varchar(255) DEFAULT NULL,
  `total_rows` int(11) NOT NULL DEFAULT 0,
  `valid_rows` int(11) NOT NULL DEFAULT 0,
  `invalid_rows` int(11) NOT NULL DEFAULT 0,
  `mode` varchar(20) DEFAULT 'skip',
  `note` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `instagram_posts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `news_id` int(10) unsigned DEFAULT NULL,
  `media_type` varchar(10) NOT NULL DEFAULT 'IMAGE',
  `media_path` varchar(255) DEFAULT NULL,
  `caption` text DEFAULT NULL,
  `container_id` varchar(40) DEFAULT NULL,
  `media_id` varchar(40) DEFAULT NULL,
  `permalink` varchar(255) DEFAULT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'pending',
  `error` varchar(500) DEFAULT NULL,
  `source` varchar(10) NOT NULL DEFAULT 'manual',
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ig_news` (`news_id`),
  KEY `idx_ig_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `ip_locations` (
  `ip` varchar(45) NOT NULL,
  `country` varchar(80) DEFAULT NULL,
  `country_code` char(2) DEFAULT NULL,
  `region_name` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `isp` varchar(190) DEFAULT NULL,
  `lat` decimal(10,6) DEFAULT NULL,
  `lon` decimal(10,6) DEFAULT NULL,
  `status` varchar(10) NOT NULL DEFAULT 'success',
  `looked_up_at` datetime NOT NULL,
  PRIMARY KEY (`ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `media_files` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `filename` varchar(255) NOT NULL,
  `path` varchar(255) NOT NULL,
  `type` varchar(30) DEFAULT NULL,
  `size` int(10) unsigned DEFAULT 0,
  `uploaded_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `menus` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` int(10) unsigned DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `url` varchar(255) NOT NULL DEFAULT '#',
  `icon` varchar(60) DEFAULT NULL,
  `target` varchar(10) NOT NULL DEFAULT '_self',
  `location` varchar(20) NOT NULL DEFAULT 'main',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_menus_loc` (`location`,`is_active`,`sort_order`),
  KEY `idx_menu_render` (`location`,`is_active`,`parent_id`,`sort_order`),
  KEY `idx_menu_location_active` (`location`,`is_active`,`sort_order`,`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `news` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `category_id` int(10) unsigned DEFAULT NULL,
  `excerpt` varchar(500) DEFAULT NULL,
  `content` mediumtext DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `meta_title` varchar(200) DEFAULT NULL,
  `meta_description` varchar(300) DEFAULT NULL,
  `status` enum('draft','published','scheduled') NOT NULL DEFAULT 'draft',
  `published_at` datetime DEFAULT NULL,
  `views` int(10) unsigned NOT NULL DEFAULT 0,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `allow_comments` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) unsigned DEFAULT NULL,
  `updated_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_news_status` (`status`,`published_at`),
  KEY `idx_news_cat` (`category_id`),
  KEY `idx_news_views` (`views`),
  KEY `idx_news_public` (`status`,`deleted_at`,`published_at`),
  KEY `idx_news_category_public` (`category_id`,`status`,`deleted_at`,`published_at`),
  KEY `idx_news_title` (`title`),
  KEY `idx_news_title_search` (`title`(120))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `news_categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `news_comments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `news_id` int(10) unsigned NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `content` text NOT NULL,
  `is_approved` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_comments_news` (`news_id`,`is_approved`),
  KEY `idx_news_comment_public` (`news_id`,`is_approved`,`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `news_tag_relations` (
  `news_id` int(10) unsigned NOT NULL,
  `tag_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`news_id`,`tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `news_tags` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(80) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `pages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `slug` varchar(200) NOT NULL,
  `content` mediumtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `meta_title` varchar(200) DEFAULT NULL,
  `meta_description` varchar(300) DEFAULT NULL,
  `template` varchar(30) NOT NULL DEFAULT 'default',
  `sort_order` int(11) NOT NULL DEFAULT 99,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `permissions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `push_notifications` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(150) NOT NULL,
  `body` varchar(300) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `sent_count` int(11) NOT NULL DEFAULT 0,
  `fail_count` int(11) NOT NULL DEFAULT 0,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `push_subscriptions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `endpoint_hash` char(64) NOT NULL,
  `endpoint` text NOT NULL,
  `p256dh` varchar(255) DEFAULT NULL,
  `auth` varchar(100) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_endpoint` (`endpoint_hash`),
  KEY `idx_push_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `regions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `type` enum('dusun','rw','rt') NOT NULL,
  `name` varchar(100) NOT NULL,
  `parent_id` int(10) unsigned DEFAULT NULL,
  `kepala` varchar(150) DEFAULT NULL,
  `latitude` varchar(30) DEFAULT NULL,
  `longitude` varchar(30) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_regions_type` (`type`),
  KEY `idx_regions_parent` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `request_rate_limits` (
  `bucket_key` char(64) NOT NULL,
  `endpoint` varchar(100) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `window_start` datetime NOT NULL,
  `hits` int(10) unsigned NOT NULL DEFAULT 0,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`bucket_key`),
  KEY `idx_rate_updated` (`updated_at`),
  KEY `idx_rate_endpoint_ip` (`endpoint`,`ip_address`,`window_start`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `residents` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nik` char(16) NOT NULL,
  `no_kk` char(16) DEFAULT NULL,
  `nama` varchar(150) NOT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL DEFAULT 'L',
  `agama` varchar(30) DEFAULT NULL,
  `pendidikan` varchar(60) DEFAULT NULL,
  `pekerjaan` varchar(100) DEFAULT NULL,
  `status_perkawinan` varchar(30) DEFAULT NULL,
  `hubungan_keluarga` varchar(40) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `dusun_id` int(10) unsigned DEFAULT NULL,
  `rw_id` int(10) unsigned DEFAULT NULL,
  `rt_id` int(10) unsigned DEFAULT NULL,
  `status_penduduk` enum('hidup','meninggal','pindah','tidak_aktif') NOT NULL DEFAULT 'hidup',
  `no_hp` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `updated_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_residents_nik` (`nik`),
  KEY `idx_res_nama` (`nama`),
  KEY `idx_res_kk` (`no_kk`),
  KEY `idx_res_wilayah` (`dusun_id`,`rw_id`,`rt_id`),
  KEY `idx_res_deleted` (`deleted_at`),
  KEY `idx_res_jk` (`jenis_kelamin`),
  KEY `idx_res_status` (`status_penduduk`),
  KEY `idx_resident_public_status` (`status_penduduk`,`deleted_at`),
  KEY `idx_resident_area` (`dusun_id`,`rw_id`,`rt_id`,`status_penduduk`,`deleted_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `role_permissions` (
  `role_id` int(10) unsigned NOT NULL,
  `permission_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`permission_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `roles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `screenshot_attempts` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(45) NOT NULL,
  `path` varchar(255) DEFAULT NULL,
  `method` varchar(30) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `device` varchar(20) DEFAULT NULL,
  `browser` varchar(30) DEFAULT NULL,
  `os` varchar(30) DEFAULT NULL,
  `country` varchar(80) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ip` (`ip_address`),
  KEY `idx_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `screenshot_chat_targets` (
  `attempt_id` bigint(20) unsigned NOT NULL,
  `session_key` char(64) NOT NULL,
  `visitor_token` char(64) DEFAULT NULL,
  `ip_address` varchar(45) NOT NULL,
  `room_id` char(36) DEFAULT NULL,
  `invite_pending` tinyint(1) NOT NULL DEFAULT 0,
  `claimed_at` datetime DEFAULT NULL,
  `last_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`attempt_id`),
  KEY `idx_ss_chat_session` (`session_key`,`invite_pending`),
  KEY `idx_ss_chat_token` (`visitor_token`,`invite_pending`),
  KEY `idx_ss_chat_ip` (`ip_address`),
  KEY `idx_ss_chat_room` (`room_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `sdgs_scores` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `goal_number` tinyint(3) unsigned NOT NULL,
  `title` varchar(150) NOT NULL,
  `color` varchar(10) NOT NULL DEFAULT '#12649e',
  `icon` varchar(60) DEFAULT 'bi-globe-asia-australia',
  `score` decimal(5,2) NOT NULL DEFAULT 0.00,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `security_rate_limits` (
  `bucket_hash` char(64) NOT NULL,
  `hit_count` int(10) unsigned NOT NULL DEFAULT 0,
  `reset_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`bucket_hash`),
  KEY `idx_security_rate_reset` (`reset_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `service_requests` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `ticket` varchar(30) NOT NULL,
  `service_id` int(10) unsigned NOT NULL,
  `nik` char(16) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `keperluan` text DEFAULT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `status` enum('baru','diproses','selesai','ditolak') NOT NULL DEFAULT 'baru',
  `admin_note` text DEFAULT NULL,
  `letter_number` varchar(80) DEFAULT NULL,
  `processed_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  `delivery_mode` varchar(10) DEFAULT NULL,
  `letter_file` varchar(255) DEFAULT NULL,
  `letter_mime` varchar(40) DEFAULT NULL,
  `letter_token_hash` char(64) DEFAULT NULL,
  `letter_expires_at` datetime DEFAULT NULL,
  `letter_downloads` int(11) NOT NULL DEFAULT 0,
  `letter_sent_at` datetime DEFAULT NULL,
  `verify_code` varchar(24) DEFAULT NULL,
  `tte_signed` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ticket` (`ticket`),
  KEY `idx_sr_status` (`status`),
  KEY `idx_sr_service` (`service_id`),
  KEY `idx_service_ticket_deleted` (`ticket`,`deleted_at`),
  KEY `idx_service_status_created` (`status`,`created_at`),
  KEY `idx_service_service_created` (`service_id`,`created_at`),
  KEY `idx_service_nik` (`nik`),
  KEY `idx_service_ticket` (`ticket`),
  KEY `idx_service_status_date` (`status`,`created_at`,`deleted_at`),
  KEY `idx_letter_token` (`letter_token_hash`),
  KEY `idx_verify_code` (`verify_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `service_requirements` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `service_id` int(10) unsigned NOT NULL,
  `requirement` varchar(255) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_sreq_service` (`service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `services` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `flow` text DEFAULT NULL,
  `duration` varchar(80) DEFAULT NULL,
  `fee` varchar(80) DEFAULT NULL,
  `template` mediumtext DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_services_public` (`is_active`,`deleted_at`,`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `site_settings` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `sotk_items` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(150) NOT NULL,
  `jabatan` varchar(150) NOT NULL,
  `parent_id` int(10) unsigned DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `level` tinyint(3) unsigned NOT NULL DEFAULT 3,
  `sort_order` int(11) NOT NULL DEFAULT 99,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `stunting_data` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `nama_inisial` varchar(20) NOT NULL COMMENT 'inisial saja, mis: A.R.',
  `tanggal_lahir` date NOT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `rt` varchar(5) DEFAULT NULL,
  `rw` varchar(5) DEFAULT NULL,
  `tinggi_cm` decimal(5,2) DEFAULT 0.00,
  `berat_kg` decimal(5,2) DEFAULT 0.00,
  `status` enum('normal','pendek','sangat_pendek','beresiko') NOT NULL DEFAULT 'normal',
  `tindakan` varchar(255) DEFAULT NULL,
  `tanggal_pemeriksaan` date NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_status` (`status`),
  KEY `idx_rt_rw` (`rt`,`rw`),
  KEY `idx_periksa` (`tanggal_pemeriksaan`),
  KEY `idx_stunting_date_area` (`tanggal_pemeriksaan`,`rw`,`rt`),
  KEY `idx_stunting_status_date` (`status`,`tanggal_pemeriksaan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `umkm_products` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `owner` varchar(150) DEFAULT NULL,
  `category` varchar(80) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` varchar(80) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `whatsapp` varchar(20) DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `maps_url` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_umkm_public_category` (`is_active`,`deleted_at`,`category`,`id`),
  KEY `idx_umkm_public` (`is_active`,`deleted_at`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_permissions` (
  `user_id` int(10) unsigned NOT NULL,
  `permission_id` int(10) unsigned NOT NULL,
  `effect` enum('allow','deny') NOT NULL DEFAULT 'allow',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`user_id`,`permission_id`),
  KEY `idx_user_permissions_permission` (`permission_id`),
  KEY `idx_user_permissions_effect` (`effect`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `user_roles` (
  `user_id` int(10) unsigned NOT NULL,
  `role_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `username` varchar(60) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role_id` int(10) unsigned NOT NULL DEFAULT 8,
  `phone` varchar(30) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `must_change_password` tinyint(1) NOT NULL DEFAULT 0,
  `remember_token` varchar(255) DEFAULT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_expires` datetime DEFAULT NULL,
  `failed_attempts` int(11) NOT NULL DEFAULT 0,
  `locked_until` datetime DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_users_role` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `village_officials` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(150) NOT NULL,
  `jabatan` varchar(120) NOT NULL,
  `kategori` varchar(30) NOT NULL DEFAULT 'pemerintah',
  `foto` varchar(255) DEFAULT NULL,
  `pendidikan` varchar(80) DEFAULT NULL,
  `masa_jabatan` varchar(60) DEFAULT NULL,
  `kontak` varchar(60) DEFAULT NULL,
  `tugas` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 99,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `show_on_home` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_off_cat` (`kategori`,`is_active`,`sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `village_potentials` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `category` varchar(30) NOT NULL DEFAULT 'lainnya',
  `description` mediumtext DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_potential_public_category` (`is_active`,`deleted_at`,`category`,`id`),
  KEY `idx_potential_public` (`is_active`,`deleted_at`,`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `village_profiles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `section_key` varchar(60) NOT NULL,
  `title` varchar(200) NOT NULL,
  `content` mediumtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `updated_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `section_key` (`section_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `visit_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `path` varchar(190) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `referer` varchar(255) DEFAULT NULL,
  `device` varchar(20) DEFAULT NULL,
  `browser` varchar(30) DEFAULT NULL,
  `os` varchar(30) DEFAULT NULL,
  `language` varchar(12) DEFAULT NULL,
  `is_unique` tinyint(1) NOT NULL DEFAULT 0,
  `country` varchar(80) DEFAULT NULL,
  `region_name` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `visited_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_visited` (`visited_at`),
  KEY `idx_path` (`path`),
  KEY `idx_ip` (`ip_address`),
  KEY `idx_visit_date_path` (`visited_at`,`path`),
  KEY `idx_visit_unique_date` (`is_unique`,`visited_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `visitor_devices` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `token_hash` char(64) NOT NULL,
  `token_hint` char(12) NOT NULL,
  `session_key` char(64) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `device` varchar(20) DEFAULT NULL,
  `browser` varchar(30) DEFAULT NULL,
  `os` varchar(30) DEFAULT NULL,
  `current_path` varchar(190) DEFAULT NULL,
  `current_title` varchar(190) DEFAULT NULL,
  `room_id` char(36) DEFAULT NULL,
  `pending_invite` tinyint(1) NOT NULL DEFAULT 0,
  `first_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `last_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_visitor_device_token` (`token_hash`),
  KEY `idx_visitor_device_online` (`last_seen_at`),
  KEY `idx_visitor_device_room` (`room_id`),
  KEY `idx_visitor_device_ip` (`ip_address`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------- 2. Kolom & indeks yang belum ada ----------
SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'activity_logs' AND COLUMN_NAME = 'user_id');
SET @s := IF(@x = 0, 'ALTER TABLE `activity_logs` ADD COLUMN `user_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'activity_logs' AND COLUMN_NAME = 'action');
SET @s := IF(@x = 0, 'ALTER TABLE `activity_logs` ADD COLUMN `action` varchar(60) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'activity_logs' AND COLUMN_NAME = 'module');
SET @s := IF(@x = 0, 'ALTER TABLE `activity_logs` ADD COLUMN `module` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'activity_logs' AND COLUMN_NAME = 'description');
SET @s := IF(@x = 0, 'ALTER TABLE `activity_logs` ADD COLUMN `description` varchar(500) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'activity_logs' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `activity_logs` ADD COLUMN `ip_address` varchar(45) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'activity_logs' AND COLUMN_NAME = 'user_agent');
SET @s := IF(@x = 0, 'ALTER TABLE `activity_logs` ADD COLUMN `user_agent` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'activity_logs' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `activity_logs` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'activity_logs' AND INDEX_NAME = 'idx_logs_user');
SET @s := IF(@x = 0, 'ALTER TABLE `activity_logs` ADD INDEX `idx_logs_user` (`user_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'activity_logs' AND INDEX_NAME = 'idx_logs_created');
SET @s := IF(@x = 0, 'ALTER TABLE `activity_logs` ADD INDEX `idx_logs_created` (`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_login_attempts' AND COLUMN_NAME = 'user_id');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_login_attempts` ADD COLUMN `user_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_login_attempts' AND COLUMN_NAME = 'success');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_login_attempts` ADD COLUMN `success` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_login_attempts' AND COLUMN_NAME = 'similarity');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_login_attempts` ADD COLUMN `similarity` decimal(6,5) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_login_attempts' AND COLUMN_NAME = 'threshold');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_login_attempts` ADD COLUMN `threshold` decimal(6,5) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_login_attempts' AND COLUMN_NAME = 'matched_profiles');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_login_attempts` ADD COLUMN `matched_profiles` tinyint(3) unsigned NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_login_attempts' AND COLUMN_NAME = 'reason');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_login_attempts` ADD COLUMN `reason` varchar(60) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_login_attempts' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_login_attempts` ADD COLUMN `ip_address` varchar(45) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_login_attempts' AND COLUMN_NAME = 'user_agent');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_login_attempts` ADD COLUMN `user_agent` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_login_attempts' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_login_attempts` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_login_attempts' AND INDEX_NAME = 'idx_face_attempt_user_date');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_login_attempts` ADD INDEX `idx_face_attempt_user_date` (`user_id`,`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_login_attempts' AND INDEX_NAME = 'idx_face_attempt_success_date');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_login_attempts` ADD INDEX `idx_face_attempt_success_date` (`success`,`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_profiles' AND COLUMN_NAME = 'user_id');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_profiles` ADD COLUMN `user_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_profiles' AND COLUMN_NAME = 'label');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_profiles` ADD COLUMN `label` varchar(120) NOT NULL DEFAULT ''Dataset wajah''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_profiles' AND COLUMN_NAME = 'descriptor');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_profiles` ADD COLUMN `descriptor` longtext NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_profiles' AND COLUMN_NAME = 'sample_count');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_profiles` ADD COLUMN `sample_count` smallint(5) unsigned NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_profiles' AND COLUMN_NAME = 'threshold');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_profiles` ADD COLUMN `threshold` decimal(4,3) NOT NULL DEFAULT 0.815', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_profiles' AND COLUMN_NAME = 'model_version');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_profiles` ADD COLUMN `model_version` varchar(80) NOT NULL DEFAULT ''human-3.3.6-faceres''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_profiles' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_profiles` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_profiles' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_profiles` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_profiles' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_profiles` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_profiles' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_profiles` ADD COLUMN `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_profiles' AND INDEX_NAME = 'idx_face_user_active');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_profiles` ADD INDEX `idx_face_user_active` (`user_id`,`is_active`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'admin_face_profiles' AND INDEX_NAME = 'fk_face_creator');
SET @s := IF(@x = 0, 'ALTER TABLE `admin_face_profiles` ADD INDEX `fk_face_creator` (`created_by`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `title` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'description');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `description` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'event_date');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `event_date` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'start_time');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `start_time` time DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'end_time');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `end_time` time DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'location');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `location` varchar(200) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'pic');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `pic` varchar(150) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'status');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `status` enum(''akan_datang'',''berlangsung'',''selesai'',''dibatalkan'') NOT NULL DEFAULT ''akan_datang''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'documentation');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `documentation` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND INDEX_NAME = 'idx_agenda_date');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD INDEX `idx_agenda_date` (`event_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND INDEX_NAME = 'idx_agenda_public_date');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD INDEX `idx_agenda_public_date` (`deleted_at`,`event_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'agendas' AND INDEX_NAME = 'idx_agenda_public');
SET @s := IF(@x = 0, 'ALTER TABLE `agendas` ADD INDEX `idx_agenda_public` (`event_date`,`status`,`deleted_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD COLUMN `title` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'content');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD COLUMN `content` mediumtext DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'attachment');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD COLUMN `attachment` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'is_important');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD COLUMN `is_important` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'start_date');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD COLUMN `start_date` date DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'end_date');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD COLUMN `end_date` date DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'updated_by');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD COLUMN `updated_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND INDEX_NAME = 'idx_ann_active');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD INDEX `idx_ann_active` (`is_active`,`start_date`,`end_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'announcements' AND INDEX_NAME = 'idx_announcement_public');
SET @s := IF(@x = 0, 'ALTER TABLE `announcements` ADD INDEX `idx_announcement_public` (`is_active`,`deleted_at`,`start_date`,`end_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `title` varchar(200) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'file_path');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `file_path` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'file_type');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `file_type` varchar(10) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'file_size');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `file_size` int(10) unsigned DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'volume');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `volume` tinyint(3) unsigned NOT NULL DEFAULT 50', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'autoplay');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `autoplay` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'loop_music');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `loop_music` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'display_position');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `display_position` varchar(20) NOT NULL DEFAULT ''kanan-bawah''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'active_pages');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `active_pages` varchar(100) NOT NULL DEFAULT ''semua''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'start_date');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `start_date` date DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'end_date');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `end_date` date DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'start_time');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `start_time` time DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'end_time');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `end_time` time DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'updated_by');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `updated_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND INDEX_NAME = 'idx_music_active_schedule');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD INDEX `idx_music_active_schedule` (`is_active`,`start_date`,`end_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'background_music' AND INDEX_NAME = 'idx_music_public');
SET @s := IF(@x = 0, 'ALTER TABLE `background_music` ADD INDEX `idx_music_public` (`is_active`,`start_date`,`end_date`,`id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_programs' AND COLUMN_NAME = 'nama');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_programs` ADD COLUMN `nama` varchar(150) NOT NULL COMMENT ''PKH, BPNT, BLT-DD, dll''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_programs' AND COLUMN_NAME = 'deskripsi');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_programs` ADD COLUMN `deskripsi` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_programs' AND COLUMN_NAME = 'sumber_dana');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_programs` ADD COLUMN `sumber_dana` varchar(100) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_programs' AND COLUMN_NAME = 'tahun');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_programs` ADD COLUMN `tahun` year(4) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_programs' AND COLUMN_NAME = 'nilai_per_penerima');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_programs` ADD COLUMN `nilai_per_penerima` bigint(20) DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_programs' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_programs` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_programs' AND INDEX_NAME = 'idx_tahun');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_programs` ADD INDEX `idx_tahun` (`tahun`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_programs' AND INDEX_NAME = 'idx_bansos_program_year');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_programs` ADD INDEX `idx_bansos_program_year` (`tahun`,`is_active`,`nama`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_recipients' AND COLUMN_NAME = 'program_id');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_recipients` ADD COLUMN `program_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_recipients' AND COLUMN_NAME = 'nama');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_recipients` ADD COLUMN `nama` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_recipients' AND COLUMN_NAME = 'nik');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_recipients` ADD COLUMN `nik` varchar(16) DEFAULT NULL COMMENT ''ditampilkan ter-mask ke publik''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_recipients' AND COLUMN_NAME = 'alamat');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_recipients` ADD COLUMN `alamat` varchar(200) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_recipients' AND COLUMN_NAME = 'rt');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_recipients` ADD COLUMN `rt` varchar(5) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_recipients' AND COLUMN_NAME = 'rw');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_recipients` ADD COLUMN `rw` varchar(5) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_recipients' AND COLUMN_NAME = 'keterangan');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_recipients` ADD COLUMN `keterangan` varchar(200) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_recipients' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_recipients` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_recipients' AND INDEX_NAME = 'idx_program');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_recipients` ADD INDEX `idx_program` (`program_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bansos_recipients' AND INDEX_NAME = 'idx_bansos_recipient_program');
SET @s := IF(@x = 0, 'ALTER TABLE `bansos_recipients` ADD INDEX `idx_bansos_recipient_program` (`program_id`,`nama`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'blocked_ips' AND COLUMN_NAME = 'ip');
SET @s := IF(@x = 0, 'ALTER TABLE `blocked_ips` ADD COLUMN `ip` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'blocked_ips' AND COLUMN_NAME = 'reason');
SET @s := IF(@x = 0, 'ALTER TABLE `blocked_ips` ADD COLUMN `reason` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'blocked_ips' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `blocked_ips` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'blocked_ips' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `blocked_ips` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'blocked_ips' AND INDEX_NAME = 'uniq_ip');
SET @s := IF(@x = 0, 'ALTER TABLE `blocked_ips` ADD UNIQUE INDEX `uniq_ip` (`ip`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budget_transparencies' AND COLUMN_NAME = 'year');
SET @s := IF(@x = 0, 'ALTER TABLE `budget_transparencies` ADD COLUMN `year` smallint(6) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budget_transparencies' AND COLUMN_NAME = 'type');
SET @s := IF(@x = 0, 'ALTER TABLE `budget_transparencies` ADD COLUMN `type` enum(''pendapatan'',''belanja'',''pembiayaan'') NOT NULL DEFAULT ''belanja''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budget_transparencies' AND COLUMN_NAME = 'category');
SET @s := IF(@x = 0, 'ALTER TABLE `budget_transparencies` ADD COLUMN `category` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budget_transparencies' AND COLUMN_NAME = 'description');
SET @s := IF(@x = 0, 'ALTER TABLE `budget_transparencies` ADD COLUMN `description` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budget_transparencies' AND COLUMN_NAME = 'budget_amount');
SET @s := IF(@x = 0, 'ALTER TABLE `budget_transparencies` ADD COLUMN `budget_amount` decimal(16,2) NOT NULL DEFAULT 0.00', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budget_transparencies' AND COLUMN_NAME = 'realization_amount');
SET @s := IF(@x = 0, 'ALTER TABLE `budget_transparencies` ADD COLUMN `realization_amount` decimal(16,2) DEFAULT 0.00', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budget_transparencies' AND COLUMN_NAME = 'source');
SET @s := IF(@x = 0, 'ALTER TABLE `budget_transparencies` ADD COLUMN `source` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budget_transparencies' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `budget_transparencies` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budget_transparencies' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `budget_transparencies` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budget_transparencies' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `budget_transparencies` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budget_transparencies' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `budget_transparencies` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'budget_transparencies' AND INDEX_NAME = 'idx_budget_year');
SET @s := IF(@x = 0, 'ALTER TABLE `budget_transparencies` ADD INDEX `idx_budget_year` (`year`,`type`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_admin_initiations' AND COLUMN_NAME = 'room_id');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_admin_initiations` ADD COLUMN `room_id` char(36) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_admin_initiations' AND COLUMN_NAME = 'visitor_device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_admin_initiations` ADD COLUMN `visitor_device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_admin_initiations' AND COLUMN_NAME = 'admin_user_id');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_admin_initiations` ADD COLUMN `admin_user_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_admin_initiations' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_admin_initiations` ADD COLUMN `ip_address` varchar(45) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_admin_initiations' AND COLUMN_NAME = 'page_path');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_admin_initiations` ADD COLUMN `page_path` varchar(190) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_admin_initiations' AND COLUMN_NAME = 'first_message');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_admin_initiations` ADD COLUMN `first_message` varchar(500) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_admin_initiations' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_admin_initiations` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_admin_initiations' AND INDEX_NAME = 'idx_chat_init_room');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_admin_initiations` ADD INDEX `idx_chat_init_room` (`room_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_admin_initiations' AND INDEX_NAME = 'idx_chat_init_device');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_admin_initiations` ADD INDEX `idx_chat_init_device` (`visitor_device_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_admin_initiations' AND INDEX_NAME = 'idx_chat_init_admin');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_admin_initiations` ADD INDEX `idx_chat_init_admin` (`admin_user_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_admin_initiations' AND INDEX_NAME = 'idx_chat_init_created');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_admin_initiations` ADD INDEX `idx_chat_init_created` (`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_messages' AND COLUMN_NAME = 'room_id');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_messages` ADD COLUMN `room_id` char(36) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_messages' AND COLUMN_NAME = 'sender');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_messages` ADD COLUMN `sender` varchar(10) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_messages' AND COLUMN_NAME = 'sender_user_id');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_messages` ADD COLUMN `sender_user_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_messages' AND COLUMN_NAME = 'body');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_messages` ADD COLUMN `body` text NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_messages' AND COLUMN_NAME = 'delivered_at');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_messages` ADD COLUMN `delivered_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_messages' AND COLUMN_NAME = 'read_at');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_messages` ADD COLUMN `read_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_messages' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_messages` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_messages' AND INDEX_NAME = 'idx_room');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_messages` ADD INDEX `idx_room` (`room_id`,`id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_messages' AND INDEX_NAME = 'idx_message_status');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_messages` ADD INDEX `idx_message_status` (`room_id`,`sender`,`read_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_quick_replies' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_quick_replies` ADD COLUMN `title` varchar(80) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_quick_replies' AND COLUMN_NAME = 'body');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_quick_replies` ADD COLUMN `body` varchar(1000) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_quick_replies' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_quick_replies` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_quick_replies' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_quick_replies` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_quick_replies' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_quick_replies` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_quick_replies' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_quick_replies` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_quick_replies' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_quick_replies` ADD COLUMN `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_quick_replies' AND INDEX_NAME = 'idx_quick_active');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_quick_replies` ADD INDEX `idx_quick_active` (`is_active`,`sort_order`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'id');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `id` char(36) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'visitor_name');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `visitor_name` varchar(60) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `ip_address` varchar(45) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'user_agent');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `user_agent` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'device');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `device` varchar(20) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'browser');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `browser` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'os');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `os` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'country');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `country` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'city');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `city` varchar(100) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'visitor_device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `visitor_device_id` bigint(20) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'initiated_by_admin_id');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `initiated_by_admin_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'initiated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `initiated_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'status');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `status` varchar(12) NOT NULL DEFAULT ''open''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'unread_admin');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `unread_admin` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'unread_user');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `unread_user` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'typing_user');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `typing_user` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'typing_admin');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `typing_admin` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'last_message');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `last_message` varchar(160) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'last_message_at');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `last_message_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND INDEX_NAME = 'idx_status');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD INDEX `idx_status` (`status`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND INDEX_NAME = 'idx_last');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD INDEX `idx_last` (`last_message_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'chat_rooms' AND INDEX_NAME = 'idx_room_device');
SET @s := IF(@x = 0, 'ALTER TABLE `chat_rooms` ADD INDEX `idx_room_device` (`visitor_device_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaint_responses' AND COLUMN_NAME = 'complaint_id');
SET @s := IF(@x = 0, 'ALTER TABLE `complaint_responses` ADD COLUMN `complaint_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaint_responses' AND COLUMN_NAME = 'user_id');
SET @s := IF(@x = 0, 'ALTER TABLE `complaint_responses` ADD COLUMN `user_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaint_responses' AND COLUMN_NAME = 'response');
SET @s := IF(@x = 0, 'ALTER TABLE `complaint_responses` ADD COLUMN `response` text NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaint_responses' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `complaint_responses` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaint_responses' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `complaint_responses` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaint_responses' AND INDEX_NAME = 'idx_cr_complaint');
SET @s := IF(@x = 0, 'ALTER TABLE `complaint_responses` ADD INDEX `idx_cr_complaint` (`complaint_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND COLUMN_NAME = 'ticket');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD COLUMN `ticket` varchar(30) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND COLUMN_NAME = 'nama');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD COLUMN `nama` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND COLUMN_NAME = 'kontak');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD COLUMN `kontak` varchar(150) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND COLUMN_NAME = 'category');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD COLUMN `category` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND COLUMN_NAME = 'content');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD COLUMN `content` text NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND COLUMN_NAME = 'attachment');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD COLUMN `attachment` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND COLUMN_NAME = 'is_anonymous');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD COLUMN `is_anonymous` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND COLUMN_NAME = 'status');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD COLUMN `status` enum(''diterima'',''diproses'',''selesai'',''ditolak'') NOT NULL DEFAULT ''diterima''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND COLUMN_NAME = 'priority');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD COLUMN `priority` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND INDEX_NAME = 'ticket');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD UNIQUE INDEX `ticket` (`ticket`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND INDEX_NAME = 'idx_comp_status');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD INDEX `idx_comp_status` (`status`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND INDEX_NAME = 'idx_complaint_ticket_deleted');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD INDEX `idx_complaint_ticket_deleted` (`ticket`,`deleted_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND INDEX_NAME = 'idx_complaint_status_created');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD INDEX `idx_complaint_status_created` (`status`,`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND INDEX_NAME = 'idx_complaint_category_created');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD INDEX `idx_complaint_category_created` (`category`,`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND INDEX_NAME = 'idx_complaint_ticket');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD INDEX `idx_complaint_ticket` (`ticket`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND INDEX_NAME = 'idx_complaint_status_date');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD INDEX `idx_complaint_status_date` (`status`,`created_at`,`deleted_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'complaints' AND INDEX_NAME = 'idx_complaint_category');
SET @s := IF(@x = 0, 'ALTER TABLE `complaints` ADD INDEX `idx_complaint_category` (`category`,`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'contact_messages' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `contact_messages` ADD COLUMN `name` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'contact_messages' AND COLUMN_NAME = 'email');
SET @s := IF(@x = 0, 'ALTER TABLE `contact_messages` ADD COLUMN `email` varchar(150) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'contact_messages' AND COLUMN_NAME = 'phone');
SET @s := IF(@x = 0, 'ALTER TABLE `contact_messages` ADD COLUMN `phone` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'contact_messages' AND COLUMN_NAME = 'subject');
SET @s := IF(@x = 0, 'ALTER TABLE `contact_messages` ADD COLUMN `subject` varchar(200) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'contact_messages' AND COLUMN_NAME = 'message');
SET @s := IF(@x = 0, 'ALTER TABLE `contact_messages` ADD COLUMN `message` text NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'contact_messages' AND COLUMN_NAME = 'is_read');
SET @s := IF(@x = 0, 'ALTER TABLE `contact_messages` ADD COLUMN `is_read` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'contact_messages' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `contact_messages` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'contact_messages' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `contact_messages` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'contact_messages' AND INDEX_NAME = 'idx_contact_date');
SET @s := IF(@x = 0, 'ALTER TABLE `contact_messages` ADD INDEX `idx_contact_date` (`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `name` varchar(200) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'description');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `description` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'year');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `year` smallint(6) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'source');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `source` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'budget');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `budget` decimal(16,2) DEFAULT 0.00', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'realization');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `realization` decimal(16,2) DEFAULT 0.00', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'progress');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `progress` tinyint(3) unsigned NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'status');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `status` varchar(30) NOT NULL DEFAULT ''perencanaan''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'location');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `location` varchar(200) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'photo');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `photo` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'document');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `document` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'start_date');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `start_date` date DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'end_date');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `end_date` date DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'development_projects' AND INDEX_NAME = 'idx_proj_year');
SET @s := IF(@x = 0, 'ALTER TABLE `development_projects` ADD INDEX `idx_proj_year` (`year`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `title` varchar(200) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'category');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `category` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'file_path');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `file_path` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'file_type');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `file_type` varchar(10) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'file_size');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `file_size` int(10) unsigned DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'year');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `year` smallint(6) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'description');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `description` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'is_public');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `is_public` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'downloads');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `downloads` int(10) unsigned NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND INDEX_NAME = 'idx_doc_cat');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD INDEX `idx_doc_cat` (`category`,`is_public`,`is_active`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND INDEX_NAME = 'idx_documents_public_year');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD INDEX `idx_documents_public_year` (`is_public`,`is_active`,`deleted_at`,`year`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'documents' AND INDEX_NAME = 'idx_documents_category');
SET @s := IF(@x = 0, 'ALTER TABLE `documents` ADD INDEX `idx_documents_category` (`category`,`deleted_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'emergency_contacts' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `emergency_contacts` ADD COLUMN `name` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'emergency_contacts' AND COLUMN_NAME = 'category');
SET @s := IF(@x = 0, 'ALTER TABLE `emergency_contacts` ADD COLUMN `category` varchar(30) NOT NULL DEFAULT ''lainnya''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'emergency_contacts' AND COLUMN_NAME = 'phone');
SET @s := IF(@x = 0, 'ALTER TABLE `emergency_contacts` ADD COLUMN `phone` varchar(20) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'emergency_contacts' AND COLUMN_NAME = 'has_whatsapp');
SET @s := IF(@x = 0, 'ALTER TABLE `emergency_contacts` ADD COLUMN `has_whatsapp` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'emergency_contacts' AND COLUMN_NAME = 'icon');
SET @s := IF(@x = 0, 'ALTER TABLE `emergency_contacts` ADD COLUMN `icon` varchar(40) NOT NULL DEFAULT ''bi-telephone-fill''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'emergency_contacts' AND COLUMN_NAME = 'color');
SET @s := IF(@x = 0, 'ALTER TABLE `emergency_contacts` ADD COLUMN `color` varchar(7) NOT NULL DEFAULT ''#DC2626''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'emergency_contacts' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `emergency_contacts` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 99', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'emergency_contacts' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `emergency_contacts` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'emergency_contacts' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `emergency_contacts` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'emergency_contacts' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `emergency_contacts` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'emergency_contacts' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `emergency_contacts` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'emergency_contacts' AND INDEX_NAME = 'idx_emergency_order');
SET @s := IF(@x = 0, 'ALTER TABLE `emergency_contacts` ADD INDEX `idx_emergency_order` (`is_active`,`sort_order`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_activity_rewards' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_activity_rewards` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_activity_rewards' AND COLUMN_NAME = 'reward_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_activity_rewards` ADD COLUMN `reward_date` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_activity_rewards' AND COLUMN_NAME = 'activity_key');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_activity_rewards` ADD COLUMN `activity_key` varchar(40) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_activity_rewards' AND COLUMN_NAME = 'source_key');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_activity_rewards` ADD COLUMN `source_key` varchar(190) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_activity_rewards' AND COLUMN_NAME = 'points');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_activity_rewards` ADD COLUMN `points` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_activity_rewards' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_activity_rewards` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_activity_rewards' AND INDEX_NAME = 'uq_ent_activity_daily');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_activity_rewards` ADD UNIQUE INDEX `uq_ent_activity_daily` (`device_id`,`reward_date`,`activity_key`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_activity_rewards' AND INDEX_NAME = 'idx_ent_activity_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_activity_rewards` ADD INDEX `idx_ent_activity_date` (`reward_date`,`activity_key`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_activity_rewards' AND INDEX_NAME = 'idx_ent_activity_device');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_activity_rewards` ADD INDEX `idx_ent_activity_device` (`device_id`,`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_bonuses' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_bonuses` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_bonuses' AND COLUMN_NAME = 'bonus_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_bonuses` ADD COLUMN `bonus_date` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_bonuses' AND COLUMN_NAME = 'bonus_key');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_bonuses` ADD COLUMN `bonus_key` varchar(40) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_bonuses' AND COLUMN_NAME = 'points');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_bonuses` ADD COLUMN `points` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_bonuses' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_bonuses` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_bonuses' AND INDEX_NAME = 'uq_ent_daily_bonus');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_bonuses` ADD UNIQUE INDEX `uq_ent_daily_bonus` (`device_id`,`bonus_date`,`bonus_key`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_boxes' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_boxes` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_boxes' AND COLUMN_NAME = 'claim_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_boxes` ADD COLUMN `claim_date` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_boxes' AND COLUMN_NAME = 'reward_label');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_boxes` ADD COLUMN `reward_label` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_boxes' AND COLUMN_NAME = 'reward_points');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_boxes` ADD COLUMN `reward_points` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_boxes' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_boxes` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_boxes' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_boxes` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_boxes' AND INDEX_NAME = 'uq_ent_box_daily');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_boxes` ADD UNIQUE INDEX `uq_ent_box_daily` (`device_id`,`claim_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_boxes' AND INDEX_NAME = 'idx_ent_box_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_boxes` ADD INDEX `idx_ent_box_date` (`claim_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_games' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_games` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_games' AND COLUMN_NAME = 'play_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_games` ADD COLUMN `play_date` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_games' AND COLUMN_NAME = 'game_type');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_games` ADD COLUMN `game_type` varchar(30) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_games' AND COLUMN_NAME = 'attempts');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_games` ADD COLUMN `attempts` int(10) unsigned NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_games' AND COLUMN_NAME = 'best_score');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_games` ADD COLUMN `best_score` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_games' AND COLUMN_NAME = 'points_awarded');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_games` ADD COLUMN `points_awarded` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_games' AND COLUMN_NAME = 'completed');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_games` ADD COLUMN `completed` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_games' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_games` ADD COLUMN `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_games' AND INDEX_NAME = 'uq_ent_daily_game');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_games` ADD UNIQUE INDEX `uq_ent_daily_game` (`device_id`,`play_date`,`game_type`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_daily_games' AND INDEX_NAME = 'idx_ent_daily_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_daily_games` ADD INDEX `idx_ent_daily_date` (`play_date`,`game_type`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_badges' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_badges` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_badges' AND COLUMN_NAME = 'badge_key');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_badges` ADD COLUMN `badge_key` varchar(40) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_badges' AND COLUMN_NAME = 'awarded_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_badges` ADD COLUMN `awarded_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_badges' AND INDEX_NAME = 'uq_ent_device_badge');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_badges` ADD UNIQUE INDEX `uq_ent_device_badge` (`device_id`,`badge_key`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_badges' AND INDEX_NAME = 'idx_ent_badge_key');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_badges` ADD INDEX `idx_ent_badge_key` (`badge_key`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_ips' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_ips` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_ips' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_ips` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_ips' AND COLUMN_NAME = 'first_seen_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_ips` ADD COLUMN `first_seen_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_ips' AND COLUMN_NAME = 'last_seen_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_ips` ADD COLUMN `last_seen_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_ips' AND COLUMN_NAME = 'visit_count');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_ips` ADD COLUMN `visit_count` int(10) unsigned NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_ips' AND INDEX_NAME = 'uq_ent_device_ip');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_ips` ADD UNIQUE INDEX `uq_ent_device_ip` (`device_id`,`ip_address`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_ips' AND INDEX_NAME = 'idx_ent_ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_ips` ADD INDEX `idx_ent_ip_address` (`ip_address`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_device_ips' AND INDEX_NAME = 'idx_ent_ip_last_seen');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_device_ips` ADD INDEX `idx_ent_ip_last_seen` (`last_seen_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'token_hash');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `token_hash` char(64) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'token_hint');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `token_hint` char(12) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'nickname');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `nickname` varchar(32) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'avatar_key');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `avatar_key` varchar(30) NOT NULL DEFAULT ''leaf''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'frame_key');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `frame_key` varchar(30) NOT NULL DEFAULT ''simple''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'featured_badge');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `featured_badge` varchar(40) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'user_agent');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `user_agent` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'device');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `device` varchar(20) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'browser');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `browser` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'os');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `os` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'total_points');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `total_points` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'current_streak');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `current_streak` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'longest_streak');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `longest_streak` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'last_visit_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `last_visit_date` date DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'last_play_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `last_play_date` date DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'first_seen_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `first_seen_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'last_seen_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `last_seen_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD COLUMN `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND INDEX_NAME = 'uq_ent_device_token');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD UNIQUE INDEX `uq_ent_device_token` (`token_hash`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND INDEX_NAME = 'idx_ent_points');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD INDEX `idx_ent_points` (`total_points`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND INDEX_NAME = 'idx_ent_last_seen');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD INDEX `idx_ent_last_seen` (`last_seen_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_devices' AND INDEX_NAME = 'idx_ent_ip');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_devices` ADD INDEX `idx_ent_ip` (`ip_address`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND COLUMN_NAME = 'event_type');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD COLUMN `event_type` varchar(40) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND COLUMN_NAME = 'game_type');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD COLUMN `game_type` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND COLUMN_NAME = 'score');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD COLUMN `score` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND COLUMN_NAME = 'points');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD COLUMN `points` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND COLUMN_NAME = 'page_path');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD COLUMN `page_path` varchar(190) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND COLUMN_NAME = 'meta_json');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD COLUMN `meta_json` longtext DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND INDEX_NAME = 'idx_ent_event_device');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD INDEX `idx_ent_event_device` (`device_id`,`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND INDEX_NAME = 'idx_ent_event_type');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD INDEX `idx_ent_event_type` (`event_type`,`game_type`,`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND INDEX_NAME = 'idx_ent_event_ip');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD INDEX `idx_ent_event_ip` (`ip_address`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_events' AND INDEX_NAME = 'idx_ent_event_created');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_events` ADD INDEX `idx_ent_event_created` (`created_at`,`event_type`,`game_type`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_facts' AND COLUMN_NAME = 'category');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_facts` ADD COLUMN `category` varchar(60) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_facts' AND COLUMN_NAME = 'content');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_facts` ADD COLUMN `content` varchar(700) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_facts' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_facts` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_facts' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_facts` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_facts' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_facts` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_facts' AND INDEX_NAME = 'idx_ent_fact_active');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_facts` ADD INDEX `idx_ent_fact_active` (`is_active`,`sort_order`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'token_hash');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `token_hash` char(64) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'game_type');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `game_type` varchar(30) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'nonce_hash');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `nonce_hash` char(64) NOT NULL DEFAULT ''''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'min_seconds');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `min_seconds` smallint(5) unsigned NOT NULL DEFAULT 5', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'started_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `started_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'expires_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `expires_at` datetime NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'used_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `used_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'client_seconds');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `client_seconds` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'client_moves');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `client_moves` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'config_value');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `config_value` tinyint(3) unsigned NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'created_ip');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `created_ip` varchar(45) NOT NULL DEFAULT ''''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND INDEX_NAME = 'uq_ent_game_session_token');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD UNIQUE INDEX `uq_ent_game_session_token` (`token_hash`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND INDEX_NAME = 'uq_ent_game_nonce');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD UNIQUE INDEX `uq_ent_game_nonce` (`nonce_hash`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND INDEX_NAME = 'idx_ent_game_session_device');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD INDEX `idx_ent_game_session_device` (`device_id`,`game_type`,`started_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND INDEX_NAME = 'idx_ent_game_session_expiry');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD INDEX `idx_ent_game_session_expiry` (`expires_at`,`used_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND INDEX_NAME = 'idx_ent_game_device');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD INDEX `idx_ent_game_device` (`device_id`,`game_type`,`started_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_game_sessions' AND INDEX_NAME = 'idx_ent_game_expiry');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_game_sessions` ADD INDEX `idx_ent_game_expiry` (`expires_at`,`used_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_poll_options' AND COLUMN_NAME = 'poll_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_poll_options` ADD COLUMN `poll_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_poll_options' AND COLUMN_NAME = 'label');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_poll_options` ADD COLUMN `label` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_poll_options' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_poll_options` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_poll_options' AND INDEX_NAME = 'idx_ent_poll_option');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_poll_options` ADD INDEX `idx_ent_poll_option` (`poll_id`,`sort_order`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_poll_votes' AND COLUMN_NAME = 'poll_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_poll_votes` ADD COLUMN `poll_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_poll_votes' AND COLUMN_NAME = 'option_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_poll_votes` ADD COLUMN `option_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_poll_votes' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_poll_votes` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_poll_votes' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_poll_votes` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_poll_votes' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_poll_votes` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_poll_votes' AND INDEX_NAME = 'uq_ent_poll_device');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_poll_votes` ADD UNIQUE INDEX `uq_ent_poll_device` (`poll_id`,`device_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_poll_votes' AND INDEX_NAME = 'idx_ent_poll_vote');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_poll_votes` ADD INDEX `idx_ent_poll_vote` (`poll_id`,`option_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_poll_votes' AND INDEX_NAME = 'idx_ent_poll_vote_device');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_poll_votes` ADD INDEX `idx_ent_poll_vote_device` (`device_id`,`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_polls' AND COLUMN_NAME = 'question');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_polls` ADD COLUMN `question` varchar(500) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_polls' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_polls` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_polls' AND COLUMN_NAME = 'starts_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_polls` ADD COLUMN `starts_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_polls' AND COLUMN_NAME = 'ends_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_polls` ADD COLUMN `ends_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_polls' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_polls` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_polls' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_polls` ADD COLUMN `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_polls' AND INDEX_NAME = 'idx_ent_poll_active');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_polls` ADD INDEX `idx_ent_poll_active` (`is_active`,`starts_at`,`ends_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_answers' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_answers` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_answers' AND COLUMN_NAME = 'question_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_answers` ADD COLUMN `question_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_answers' AND COLUMN_NAME = 'answer_option');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_answers` ADD COLUMN `answer_option` char(1) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_answers' AND COLUMN_NAME = 'is_correct');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_answers` ADD COLUMN `is_correct` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_answers' AND COLUMN_NAME = 'points');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_answers` ADD COLUMN `points` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_answers' AND COLUMN_NAME = 'answer_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_answers` ADD COLUMN `answer_date` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_answers' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_answers` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_answers' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_answers` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_answers' AND INDEX_NAME = 'uq_ent_quiz_daily');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_answers` ADD UNIQUE INDEX `uq_ent_quiz_daily` (`device_id`,`answer_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_answers' AND INDEX_NAME = 'idx_ent_quiz_question');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_answers` ADD INDEX `idx_ent_quiz_question` (`question_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_answers' AND INDEX_NAME = 'idx_ent_quiz_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_answers` ADD INDEX `idx_ent_quiz_date` (`answer_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_assignments' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_assignments` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_assignments' AND COLUMN_NAME = 'assignment_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_assignments` ADD COLUMN `assignment_date` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_assignments' AND COLUMN_NAME = 'question_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_assignments` ADD COLUMN `question_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_assignments' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_assignments` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_assignments' AND INDEX_NAME = 'uq_ent_quiz_assignment');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_assignments` ADD UNIQUE INDEX `uq_ent_quiz_assignment` (`device_id`,`assignment_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_assignments' AND INDEX_NAME = 'idx_ent_quiz_assignment_question');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_assignments` ADD INDEX `idx_ent_quiz_assignment_question` (`question_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_assignments' AND INDEX_NAME = 'idx_ent_quiz_assignment_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_assignments` ADD INDEX `idx_ent_quiz_assignment_date` (`assignment_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'question');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `question` varchar(500) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'option_a');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `option_a` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'option_b');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `option_b` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'option_c');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `option_c` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'option_d');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `option_d` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'correct_option');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `correct_option` char(1) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'explanation');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `explanation` varchar(500) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'source');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `source` varchar(20) NOT NULL DEFAULT ''manual''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'ai_batch_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `ai_batch_date` date DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'category');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `category` varchar(60) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'difficulty');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `difficulty` varchar(20) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'question_hash');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `question_hash` char(64) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD COLUMN `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_quiz_questions' AND INDEX_NAME = 'idx_ent_quiz_active');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_quiz_questions` ADD INDEX `idx_ent_quiz_active` (`is_active`,`sort_order`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_story_progress' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_story_progress` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_story_progress' AND COLUMN_NAME = 'story_key');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_story_progress` ADD COLUMN `story_key` varchar(40) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_story_progress' AND COLUMN_NAME = 'node_key');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_story_progress` ADD COLUMN `node_key` varchar(40) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_story_progress' AND COLUMN_NAME = 'path_json');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_story_progress` ADD COLUMN `path_json` longtext DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_story_progress' AND COLUMN_NAME = 'completed');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_story_progress` ADD COLUMN `completed` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_story_progress' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_story_progress` ADD COLUMN `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_story_progress' AND INDEX_NAME = 'uq_ent_story_device');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_story_progress` ADD UNIQUE INDEX `uq_ent_story_device` (`device_id`,`story_key`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_story_progress' AND INDEX_NAME = 'idx_ent_story_updated');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_story_progress` ADD INDEX `idx_ent_story_updated` (`updated_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_wheel_spins' AND COLUMN_NAME = 'device_id');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_wheel_spins` ADD COLUMN `device_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_wheel_spins' AND COLUMN_NAME = 'spin_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_wheel_spins` ADD COLUMN `spin_date` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_wheel_spins' AND COLUMN_NAME = 'prize_label');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_wheel_spins` ADD COLUMN `prize_label` varchar(80) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_wheel_spins' AND COLUMN_NAME = 'prize_points');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_wheel_spins` ADD COLUMN `prize_points` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_wheel_spins' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_wheel_spins` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_wheel_spins' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_wheel_spins` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_wheel_spins' AND INDEX_NAME = 'uq_ent_wheel_daily');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_wheel_spins` ADD UNIQUE INDEX `uq_ent_wheel_daily` (`device_id`,`spin_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'entertainment_wheel_spins' AND INDEX_NAME = 'idx_ent_wheel_date');
SET @s := IF(@x = 0, 'ALTER TABLE `entertainment_wheel_spins` ADD INDEX `idx_ent_wheel_date` (`spin_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_logs' AND COLUMN_NAME = 'event_effect_id');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_logs` ADD COLUMN `event_effect_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_logs' AND COLUMN_NAME = 'action');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_logs` ADD COLUMN `action` varchar(40) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_logs' AND COLUMN_NAME = 'user_id');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_logs` ADD COLUMN `user_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_logs' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_logs` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_logs' AND INDEX_NAME = 'idx_eel_event');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_logs` ADD INDEX `idx_eel_event` (`event_effect_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_schedules' AND COLUMN_NAME = 'event_effect_id');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_schedules` ADD COLUMN `event_effect_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_schedules' AND COLUMN_NAME = 'start_date');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_schedules` ADD COLUMN `start_date` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_schedules' AND COLUMN_NAME = 'end_date');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_schedules` ADD COLUMN `end_date` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_schedules' AND COLUMN_NAME = 'start_time');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_schedules` ADD COLUMN `start_time` time NOT NULL DEFAULT ''00:00:00''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_schedules' AND COLUMN_NAME = 'end_time');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_schedules` ADD COLUMN `end_time` time NOT NULL DEFAULT ''23:59:59''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_schedules' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_schedules` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_schedules' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_schedules` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effect_schedules' AND INDEX_NAME = 'idx_ees_event');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effect_schedules` ADD INDEX `idx_ees_event` (`event_effect_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'event_name');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `event_name` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'event_type');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `event_type` varchar(40) NOT NULL DEFAULT ''custom''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'effect_type');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `effect_type` varchar(30) NOT NULL DEFAULT ''confetti''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'message');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `message` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'banner_text');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `banner_text` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'color_scheme');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `color_scheme` varchar(200) DEFAULT ''#e63946,#ffffff''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'theme_color');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `theme_color` varchar(10) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'intensity');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `intensity` varchar(15) NOT NULL DEFAULT ''sedang''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'duration');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `duration` int(11) NOT NULL DEFAULT 12', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'frequency');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `frequency` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'active_pages');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `active_pages` varchar(100) NOT NULL DEFAULT ''semua''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'start_date');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `start_date` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'end_date');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `end_date` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'start_time');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `start_time` time NOT NULL DEFAULT ''00:00:00''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'end_time');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `end_time` time NOT NULL DEFAULT ''23:59:59''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'closable_by_user');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `closable_by_user` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'show_once_per_visit');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `show_once_per_visit` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'priority');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `priority` int(11) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'music_id');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `music_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'updated_by');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `updated_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'event_effects' AND INDEX_NAME = 'idx_event_active');
SET @s := IF(@x = 0, 'ALTER TABLE `event_effects` ADD INDEX `idx_event_active` (`is_active`,`start_date`,`end_date`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND COLUMN_NAME = 'no_kk');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD COLUMN `no_kk` char(16) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND COLUMN_NAME = 'kepala_keluarga');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD COLUMN `kepala_keluarga` varchar(150) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND COLUMN_NAME = 'alamat');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD COLUMN `alamat` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND COLUMN_NAME = 'dusun_id');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD COLUMN `dusun_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND COLUMN_NAME = 'rw_id');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD COLUMN `rw_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND COLUMN_NAME = 'rt_id');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD COLUMN `rt_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND COLUMN_NAME = 'status');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD COLUMN `status` varchar(30) NOT NULL DEFAULT ''aktif''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND INDEX_NAME = 'uq_families_kk');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD UNIQUE INDEX `uq_families_kk` (`no_kk`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'families' AND INDEX_NAME = 'idx_fam_wilayah');
SET @s := IF(@x = 0, 'ALTER TABLE `families` ADD INDEX `idx_fam_wilayah` (`dusun_id`,`rw_id`,`rt_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'family_members' AND COLUMN_NAME = 'family_id');
SET @s := IF(@x = 0, 'ALTER TABLE `family_members` ADD COLUMN `family_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'family_members' AND COLUMN_NAME = 'resident_id');
SET @s := IF(@x = 0, 'ALTER TABLE `family_members` ADD COLUMN `resident_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'family_members' AND COLUMN_NAME = 'hubungan');
SET @s := IF(@x = 0, 'ALTER TABLE `family_members` ADD COLUMN `hubungan` varchar(40) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'family_members' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `family_members` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'family_members' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `family_members` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'family_members' AND INDEX_NAME = 'uq_family_members_resident');
SET @s := IF(@x = 0, 'ALTER TABLE `family_members` ADD UNIQUE INDEX `uq_family_members_resident` (`resident_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'family_members' AND INDEX_NAME = 'idx_fm_family');
SET @s := IF(@x = 0, 'ALTER TABLE `family_members` ADD INDEX `idx_fm_family` (`family_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'family_members' AND INDEX_NAME = 'idx_fm_resident');
SET @s := IF(@x = 0, 'ALTER TABLE `family_members` ADD INDEX `idx_fm_resident` (`resident_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'faqs' AND COLUMN_NAME = 'question');
SET @s := IF(@x = 0, 'ALTER TABLE `faqs` ADD COLUMN `question` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'faqs' AND COLUMN_NAME = 'answer');
SET @s := IF(@x = 0, 'ALTER TABLE `faqs` ADD COLUMN `answer` text NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'faqs' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `faqs` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 99', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'faqs' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `faqs` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'faqs' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `faqs` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'faqs' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `faqs` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'faqs' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `faqs` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'faqs' AND INDEX_NAME = 'idx_faqs_order');
SET @s := IF(@x = 0, 'ALTER TABLE `faqs` ADD INDEX `idx_faqs_order` (`is_active`,`sort_order`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_questions' AND COLUMN_NAME = 'label');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_questions` ADD COLUMN `label` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_questions' AND COLUMN_NAME = 'type');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_questions` ADD COLUMN `type` enum(''rating'',''choice'',''text'',''textarea'') NOT NULL DEFAULT ''rating''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_questions' AND COLUMN_NAME = 'options');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_questions` ADD COLUMN `options` text DEFAULT NULL COMMENT ''JSON array untuk type=choice''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_questions' AND COLUMN_NAME = 'required');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_questions` ADD COLUMN `required` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_questions' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_questions` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_questions' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_questions` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_responses' AND COLUMN_NAME = 'respondent_name');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_responses` ADD COLUMN `respondent_name` varchar(120) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_responses' AND COLUMN_NAME = 'answers');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_responses` ADD COLUMN `answers` longtext NOT NULL COMMENT ''JSON {question_id: answer}''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_responses' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_responses` ADD COLUMN `ip_address` varchar(45) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_responses' AND COLUMN_NAME = 'user_agent');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_responses` ADD COLUMN `user_agent` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_responses' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_responses` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_responses' AND INDEX_NAME = 'idx_created');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_responses` ADD INDEX `idx_created` (`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'feedback_responses' AND INDEX_NAME = 'idx_feedback_date');
SET @s := IF(@x = 0, 'ALTER TABLE `feedback_responses` ADD INDEX `idx_feedback_date` (`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'album_id');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `album_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'type');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `type` enum(''foto'',''video'') NOT NULL DEFAULT ''foto''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `title` varchar(200) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'file_path');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `file_path` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'youtube_url');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `youtube_url` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'category');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `category` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'year');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `year` smallint(6) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'protected');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `protected` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'watermark');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `watermark` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'is_banner');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `is_banner` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'banner_title');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `banner_title` varchar(150) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'banner_desc');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `banner_desc` varchar(400) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND COLUMN_NAME = 'banner_order');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD COLUMN `banner_order` int(11) NOT NULL DEFAULT 99', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND INDEX_NAME = 'idx_gal_album');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD INDEX `idx_gal_album` (`album_id`,`is_active`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND INDEX_NAME = 'idx_gallery_public');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD INDEX `idx_gallery_public` (`is_active`,`deleted_at`,`album_id`,`year`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'galleries' AND INDEX_NAME = 'idx_gallery_category');
SET @s := IF(@x = 0, 'ALTER TABLE `galleries` ADD INDEX `idx_gallery_category` (`category`,`deleted_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'gallery_albums' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `gallery_albums` ADD COLUMN `name` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'gallery_albums' AND COLUMN_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `gallery_albums` ADD COLUMN `slug` varchar(170) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'gallery_albums' AND COLUMN_NAME = 'description');
SET @s := IF(@x = 0, 'ALTER TABLE `gallery_albums` ADD COLUMN `description` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'gallery_albums' AND COLUMN_NAME = 'category');
SET @s := IF(@x = 0, 'ALTER TABLE `gallery_albums` ADD COLUMN `category` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'gallery_albums' AND COLUMN_NAME = 'year');
SET @s := IF(@x = 0, 'ALTER TABLE `gallery_albums` ADD COLUMN `year` smallint(6) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'gallery_albums' AND COLUMN_NAME = 'cover');
SET @s := IF(@x = 0, 'ALTER TABLE `gallery_albums` ADD COLUMN `cover` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'gallery_albums' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `gallery_albums` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'gallery_albums' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `gallery_albums` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'gallery_albums' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `gallery_albums` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'gallery_albums' AND INDEX_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `gallery_albums` ADD UNIQUE INDEX `slug` (`slug`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'gallery_albums' AND INDEX_NAME = 'idx_album_public');
SET @s := IF(@x = 0, 'ALTER TABLE `gallery_albums` ADD INDEX `idx_album_public` (`is_active`,`slug`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'idm_data' AND COLUMN_NAME = 'tahun');
SET @s := IF(@x = 0, 'ALTER TABLE `idm_data` ADD COLUMN `tahun` year(4) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'idm_data' AND COLUMN_NAME = 'iks');
SET @s := IF(@x = 0, 'ALTER TABLE `idm_data` ADD COLUMN `iks` decimal(5,4) NOT NULL DEFAULT 0.0000 COMMENT ''Indeks Ketahanan Sosial 0-1''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'idm_data' AND COLUMN_NAME = 'ike');
SET @s := IF(@x = 0, 'ALTER TABLE `idm_data` ADD COLUMN `ike` decimal(5,4) NOT NULL DEFAULT 0.0000 COMMENT ''Indeks Ketahanan Ekonomi 0-1''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'idm_data' AND COLUMN_NAME = 'ikl');
SET @s := IF(@x = 0, 'ALTER TABLE `idm_data` ADD COLUMN `ikl` decimal(5,4) NOT NULL DEFAULT 0.0000 COMMENT ''Indeks Ketahanan Lingkungan 0-1''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'idm_data' AND COLUMN_NAME = 'idm');
SET @s := IF(@x = 0, 'ALTER TABLE `idm_data` ADD COLUMN `idm` decimal(5,4) GENERATED ALWAYS AS ((`iks` + `ike` + `ikl`) / 3) VIRTUAL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'idm_data' AND COLUMN_NAME = 'catatan');
SET @s := IF(@x = 0, 'ALTER TABLE `idm_data` ADD COLUMN `catatan` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'idm_data' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `idm_data` ADD COLUMN `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'idm_data' AND INDEX_NAME = 'uk_tahun');
SET @s := IF(@x = 0, 'ALTER TABLE `idm_data` ADD UNIQUE INDEX `uk_tahun` (`tahun`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'import_logs' AND COLUMN_NAME = 'user_id');
SET @s := IF(@x = 0, 'ALTER TABLE `import_logs` ADD COLUMN `user_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'import_logs' AND COLUMN_NAME = 'filename');
SET @s := IF(@x = 0, 'ALTER TABLE `import_logs` ADD COLUMN `filename` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'import_logs' AND COLUMN_NAME = 'total_rows');
SET @s := IF(@x = 0, 'ALTER TABLE `import_logs` ADD COLUMN `total_rows` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'import_logs' AND COLUMN_NAME = 'valid_rows');
SET @s := IF(@x = 0, 'ALTER TABLE `import_logs` ADD COLUMN `valid_rows` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'import_logs' AND COLUMN_NAME = 'invalid_rows');
SET @s := IF(@x = 0, 'ALTER TABLE `import_logs` ADD COLUMN `invalid_rows` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'import_logs' AND COLUMN_NAME = 'mode');
SET @s := IF(@x = 0, 'ALTER TABLE `import_logs` ADD COLUMN `mode` varchar(20) DEFAULT ''skip''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'import_logs' AND COLUMN_NAME = 'note');
SET @s := IF(@x = 0, 'ALTER TABLE `import_logs` ADD COLUMN `note` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'import_logs' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `import_logs` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'news_id');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `news_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'media_type');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `media_type` varchar(10) NOT NULL DEFAULT ''IMAGE''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'media_path');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `media_path` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'caption');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `caption` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'container_id');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `container_id` varchar(40) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'media_id');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `media_id` varchar(40) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'permalink');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `permalink` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'status');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `status` varchar(12) NOT NULL DEFAULT ''pending''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'error');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `error` varchar(500) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'source');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `source` varchar(10) NOT NULL DEFAULT ''manual''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND INDEX_NAME = 'idx_ig_news');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD INDEX `idx_ig_news` (`news_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'instagram_posts' AND INDEX_NAME = 'idx_ig_status');
SET @s := IF(@x = 0, 'ALTER TABLE `instagram_posts` ADD INDEX `idx_ig_status` (`status`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'ip_locations' AND COLUMN_NAME = 'ip');
SET @s := IF(@x = 0, 'ALTER TABLE `ip_locations` ADD COLUMN `ip` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'ip_locations' AND COLUMN_NAME = 'country');
SET @s := IF(@x = 0, 'ALTER TABLE `ip_locations` ADD COLUMN `country` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'ip_locations' AND COLUMN_NAME = 'country_code');
SET @s := IF(@x = 0, 'ALTER TABLE `ip_locations` ADD COLUMN `country_code` char(2) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'ip_locations' AND COLUMN_NAME = 'region_name');
SET @s := IF(@x = 0, 'ALTER TABLE `ip_locations` ADD COLUMN `region_name` varchar(100) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'ip_locations' AND COLUMN_NAME = 'city');
SET @s := IF(@x = 0, 'ALTER TABLE `ip_locations` ADD COLUMN `city` varchar(100) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'ip_locations' AND COLUMN_NAME = 'isp');
SET @s := IF(@x = 0, 'ALTER TABLE `ip_locations` ADD COLUMN `isp` varchar(190) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'ip_locations' AND COLUMN_NAME = 'lat');
SET @s := IF(@x = 0, 'ALTER TABLE `ip_locations` ADD COLUMN `lat` decimal(10,6) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'ip_locations' AND COLUMN_NAME = 'lon');
SET @s := IF(@x = 0, 'ALTER TABLE `ip_locations` ADD COLUMN `lon` decimal(10,6) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'ip_locations' AND COLUMN_NAME = 'status');
SET @s := IF(@x = 0, 'ALTER TABLE `ip_locations` ADD COLUMN `status` varchar(10) NOT NULL DEFAULT ''success''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'ip_locations' AND COLUMN_NAME = 'looked_up_at');
SET @s := IF(@x = 0, 'ALTER TABLE `ip_locations` ADD COLUMN `looked_up_at` datetime NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'media_files' AND COLUMN_NAME = 'filename');
SET @s := IF(@x = 0, 'ALTER TABLE `media_files` ADD COLUMN `filename` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'media_files' AND COLUMN_NAME = 'path');
SET @s := IF(@x = 0, 'ALTER TABLE `media_files` ADD COLUMN `path` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'media_files' AND COLUMN_NAME = 'type');
SET @s := IF(@x = 0, 'ALTER TABLE `media_files` ADD COLUMN `type` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'media_files' AND COLUMN_NAME = 'size');
SET @s := IF(@x = 0, 'ALTER TABLE `media_files` ADD COLUMN `size` int(10) unsigned DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'media_files' AND COLUMN_NAME = 'uploaded_by');
SET @s := IF(@x = 0, 'ALTER TABLE `media_files` ADD COLUMN `uploaded_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'media_files' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `media_files` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND COLUMN_NAME = 'parent_id');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD COLUMN `parent_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD COLUMN `title` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND COLUMN_NAME = 'url');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD COLUMN `url` varchar(255) NOT NULL DEFAULT ''#''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND COLUMN_NAME = 'icon');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD COLUMN `icon` varchar(60) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND COLUMN_NAME = 'target');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD COLUMN `target` varchar(10) NOT NULL DEFAULT ''_self''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND COLUMN_NAME = 'location');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD COLUMN `location` varchar(20) NOT NULL DEFAULT ''main''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND INDEX_NAME = 'idx_menus_loc');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD INDEX `idx_menus_loc` (`location`,`is_active`,`sort_order`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND INDEX_NAME = 'idx_menu_render');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD INDEX `idx_menu_render` (`location`,`is_active`,`parent_id`,`sort_order`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'menus' AND INDEX_NAME = 'idx_menu_location_active');
SET @s := IF(@x = 0, 'ALTER TABLE `menus` ADD INDEX `idx_menu_location_active` (`location`,`is_active`,`sort_order`,`parent_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `title` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `slug` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'category_id');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `category_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'excerpt');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `excerpt` varchar(500) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'content');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `content` mediumtext DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'thumbnail');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `thumbnail` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'meta_title');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `meta_title` varchar(200) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'meta_description');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `meta_description` varchar(300) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'status');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `status` enum(''draft'',''published'',''scheduled'') NOT NULL DEFAULT ''draft''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'published_at');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `published_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'views');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `views` int(10) unsigned NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'is_featured');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `is_featured` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'allow_comments');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `allow_comments` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'updated_by');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `updated_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND INDEX_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD UNIQUE INDEX `slug` (`slug`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND INDEX_NAME = 'idx_news_status');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD INDEX `idx_news_status` (`status`,`published_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND INDEX_NAME = 'idx_news_cat');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD INDEX `idx_news_cat` (`category_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND INDEX_NAME = 'idx_news_views');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD INDEX `idx_news_views` (`views`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND INDEX_NAME = 'idx_news_public');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD INDEX `idx_news_public` (`status`,`deleted_at`,`published_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND INDEX_NAME = 'idx_news_category_public');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD INDEX `idx_news_category_public` (`category_id`,`status`,`deleted_at`,`published_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND INDEX_NAME = 'idx_news_title');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD INDEX `idx_news_title` (`title`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news' AND INDEX_NAME = 'idx_news_title_search');
SET @s := IF(@x = 0, 'ALTER TABLE `news` ADD INDEX `idx_news_title_search` (`title`(120))', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_categories' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `news_categories` ADD COLUMN `name` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_categories' AND COLUMN_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `news_categories` ADD COLUMN `slug` varchar(120) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_categories' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `news_categories` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_categories' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `news_categories` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_categories' AND INDEX_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `news_categories` ADD UNIQUE INDEX `slug` (`slug`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_comments' AND COLUMN_NAME = 'news_id');
SET @s := IF(@x = 0, 'ALTER TABLE `news_comments` ADD COLUMN `news_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_comments' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `news_comments` ADD COLUMN `name` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_comments' AND COLUMN_NAME = 'email');
SET @s := IF(@x = 0, 'ALTER TABLE `news_comments` ADD COLUMN `email` varchar(150) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_comments' AND COLUMN_NAME = 'content');
SET @s := IF(@x = 0, 'ALTER TABLE `news_comments` ADD COLUMN `content` text NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_comments' AND COLUMN_NAME = 'is_approved');
SET @s := IF(@x = 0, 'ALTER TABLE `news_comments` ADD COLUMN `is_approved` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_comments' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `news_comments` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_comments' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `news_comments` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_comments' AND INDEX_NAME = 'idx_comments_news');
SET @s := IF(@x = 0, 'ALTER TABLE `news_comments` ADD INDEX `idx_comments_news` (`news_id`,`is_approved`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_comments' AND INDEX_NAME = 'idx_news_comment_public');
SET @s := IF(@x = 0, 'ALTER TABLE `news_comments` ADD INDEX `idx_news_comment_public` (`news_id`,`is_approved`,`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_tag_relations' AND COLUMN_NAME = 'news_id');
SET @s := IF(@x = 0, 'ALTER TABLE `news_tag_relations` ADD COLUMN `news_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_tag_relations' AND COLUMN_NAME = 'tag_id');
SET @s := IF(@x = 0, 'ALTER TABLE `news_tag_relations` ADD COLUMN `tag_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_tags' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `news_tags` ADD COLUMN `name` varchar(80) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_tags' AND COLUMN_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `news_tags` ADD COLUMN `slug` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_tags' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `news_tags` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_tags' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `news_tags` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'news_tags' AND INDEX_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `news_tags` ADD UNIQUE INDEX `slug` (`slug`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `title` varchar(200) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `slug` varchar(200) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'content');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `content` mediumtext DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'image');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `image` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'attachment');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `attachment` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'meta_title');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `meta_title` varchar(200) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'meta_description');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `meta_description` varchar(300) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'template');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `template` varchar(30) NOT NULL DEFAULT ''default''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 99', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pages' AND INDEX_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `pages` ADD UNIQUE INDEX `slug` (`slug`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'permissions' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `permissions` ADD COLUMN `name` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'permissions' AND COLUMN_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `permissions` ADD COLUMN `slug` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'permissions' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `permissions` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'permissions' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `permissions` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'permissions' AND INDEX_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `permissions` ADD UNIQUE INDEX `slug` (`slug`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_notifications' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `push_notifications` ADD COLUMN `title` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_notifications' AND COLUMN_NAME = 'body');
SET @s := IF(@x = 0, 'ALTER TABLE `push_notifications` ADD COLUMN `body` varchar(300) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_notifications' AND COLUMN_NAME = 'url');
SET @s := IF(@x = 0, 'ALTER TABLE `push_notifications` ADD COLUMN `url` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_notifications' AND COLUMN_NAME = 'sent_count');
SET @s := IF(@x = 0, 'ALTER TABLE `push_notifications` ADD COLUMN `sent_count` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_notifications' AND COLUMN_NAME = 'fail_count');
SET @s := IF(@x = 0, 'ALTER TABLE `push_notifications` ADD COLUMN `fail_count` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_notifications' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `push_notifications` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_notifications' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `push_notifications` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_subscriptions' AND COLUMN_NAME = 'endpoint_hash');
SET @s := IF(@x = 0, 'ALTER TABLE `push_subscriptions` ADD COLUMN `endpoint_hash` char(64) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_subscriptions' AND COLUMN_NAME = 'endpoint');
SET @s := IF(@x = 0, 'ALTER TABLE `push_subscriptions` ADD COLUMN `endpoint` text NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_subscriptions' AND COLUMN_NAME = 'p256dh');
SET @s := IF(@x = 0, 'ALTER TABLE `push_subscriptions` ADD COLUMN `p256dh` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_subscriptions' AND COLUMN_NAME = 'auth');
SET @s := IF(@x = 0, 'ALTER TABLE `push_subscriptions` ADD COLUMN `auth` varchar(100) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_subscriptions' AND COLUMN_NAME = 'user_agent');
SET @s := IF(@x = 0, 'ALTER TABLE `push_subscriptions` ADD COLUMN `user_agent` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_subscriptions' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `push_subscriptions` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_subscriptions' AND INDEX_NAME = 'uq_endpoint');
SET @s := IF(@x = 0, 'ALTER TABLE `push_subscriptions` ADD UNIQUE INDEX `uq_endpoint` (`endpoint_hash`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'push_subscriptions' AND INDEX_NAME = 'idx_push_created');
SET @s := IF(@x = 0, 'ALTER TABLE `push_subscriptions` ADD INDEX `idx_push_created` (`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'regions' AND COLUMN_NAME = 'type');
SET @s := IF(@x = 0, 'ALTER TABLE `regions` ADD COLUMN `type` enum(''dusun'',''rw'',''rt'') NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'regions' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `regions` ADD COLUMN `name` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'regions' AND COLUMN_NAME = 'parent_id');
SET @s := IF(@x = 0, 'ALTER TABLE `regions` ADD COLUMN `parent_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'regions' AND COLUMN_NAME = 'kepala');
SET @s := IF(@x = 0, 'ALTER TABLE `regions` ADD COLUMN `kepala` varchar(150) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'regions' AND COLUMN_NAME = 'latitude');
SET @s := IF(@x = 0, 'ALTER TABLE `regions` ADD COLUMN `latitude` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'regions' AND COLUMN_NAME = 'longitude');
SET @s := IF(@x = 0, 'ALTER TABLE `regions` ADD COLUMN `longitude` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'regions' AND COLUMN_NAME = 'keterangan');
SET @s := IF(@x = 0, 'ALTER TABLE `regions` ADD COLUMN `keterangan` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'regions' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `regions` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'regions' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `regions` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'regions' AND INDEX_NAME = 'idx_regions_type');
SET @s := IF(@x = 0, 'ALTER TABLE `regions` ADD INDEX `idx_regions_type` (`type`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'regions' AND INDEX_NAME = 'idx_regions_parent');
SET @s := IF(@x = 0, 'ALTER TABLE `regions` ADD INDEX `idx_regions_parent` (`parent_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'request_rate_limits' AND COLUMN_NAME = 'bucket_key');
SET @s := IF(@x = 0, 'ALTER TABLE `request_rate_limits` ADD COLUMN `bucket_key` char(64) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'request_rate_limits' AND COLUMN_NAME = 'endpoint');
SET @s := IF(@x = 0, 'ALTER TABLE `request_rate_limits` ADD COLUMN `endpoint` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'request_rate_limits' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `request_rate_limits` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'request_rate_limits' AND COLUMN_NAME = 'window_start');
SET @s := IF(@x = 0, 'ALTER TABLE `request_rate_limits` ADD COLUMN `window_start` datetime NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'request_rate_limits' AND COLUMN_NAME = 'hits');
SET @s := IF(@x = 0, 'ALTER TABLE `request_rate_limits` ADD COLUMN `hits` int(10) unsigned NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'request_rate_limits' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `request_rate_limits` ADD COLUMN `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'request_rate_limits' AND INDEX_NAME = 'idx_rate_updated');
SET @s := IF(@x = 0, 'ALTER TABLE `request_rate_limits` ADD INDEX `idx_rate_updated` (`updated_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'request_rate_limits' AND INDEX_NAME = 'idx_rate_endpoint_ip');
SET @s := IF(@x = 0, 'ALTER TABLE `request_rate_limits` ADD INDEX `idx_rate_endpoint_ip` (`endpoint`,`ip_address`,`window_start`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'nik');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `nik` char(16) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'no_kk');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `no_kk` char(16) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'nama');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `nama` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'tempat_lahir');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `tempat_lahir` varchar(100) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'tanggal_lahir');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `tanggal_lahir` date DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'jenis_kelamin');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `jenis_kelamin` enum(''L'',''P'') NOT NULL DEFAULT ''L''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'agama');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `agama` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'pendidikan');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `pendidikan` varchar(60) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'pekerjaan');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `pekerjaan` varchar(100) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'status_perkawinan');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `status_perkawinan` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'hubungan_keluarga');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `hubungan_keluarga` varchar(40) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'alamat');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `alamat` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'dusun_id');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `dusun_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'rw_id');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `rw_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'rt_id');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `rt_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'status_penduduk');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `status_penduduk` enum(''hidup'',''meninggal'',''pindah'',''tidak_aktif'') NOT NULL DEFAULT ''hidup''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'no_hp');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `no_hp` varchar(20) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'email');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `email` varchar(150) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'keterangan');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `keterangan` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'updated_by');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `updated_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND INDEX_NAME = 'uq_residents_nik');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD UNIQUE INDEX `uq_residents_nik` (`nik`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND INDEX_NAME = 'idx_res_nama');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD INDEX `idx_res_nama` (`nama`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND INDEX_NAME = 'idx_res_kk');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD INDEX `idx_res_kk` (`no_kk`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND INDEX_NAME = 'idx_res_wilayah');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD INDEX `idx_res_wilayah` (`dusun_id`,`rw_id`,`rt_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND INDEX_NAME = 'idx_res_deleted');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD INDEX `idx_res_deleted` (`deleted_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND INDEX_NAME = 'idx_res_jk');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD INDEX `idx_res_jk` (`jenis_kelamin`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND INDEX_NAME = 'idx_res_status');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD INDEX `idx_res_status` (`status_penduduk`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND INDEX_NAME = 'idx_resident_public_status');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD INDEX `idx_resident_public_status` (`status_penduduk`,`deleted_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'residents' AND INDEX_NAME = 'idx_resident_area');
SET @s := IF(@x = 0, 'ALTER TABLE `residents` ADD INDEX `idx_resident_area` (`dusun_id`,`rw_id`,`rt_id`,`status_penduduk`,`deleted_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'role_permissions' AND COLUMN_NAME = 'role_id');
SET @s := IF(@x = 0, 'ALTER TABLE `role_permissions` ADD COLUMN `role_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'role_permissions' AND COLUMN_NAME = 'permission_id');
SET @s := IF(@x = 0, 'ALTER TABLE `role_permissions` ADD COLUMN `permission_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'roles' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `roles` ADD COLUMN `name` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'roles' AND COLUMN_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `roles` ADD COLUMN `slug` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'roles' AND COLUMN_NAME = 'description');
SET @s := IF(@x = 0, 'ALTER TABLE `roles` ADD COLUMN `description` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'roles' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `roles` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'roles' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `roles` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'roles' AND INDEX_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `roles` ADD UNIQUE INDEX `slug` (`slug`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_attempts' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_attempts` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_attempts' AND COLUMN_NAME = 'path');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_attempts` ADD COLUMN `path` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_attempts' AND COLUMN_NAME = 'method');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_attempts` ADD COLUMN `method` varchar(30) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_attempts' AND COLUMN_NAME = 'user_agent');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_attempts` ADD COLUMN `user_agent` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_attempts' AND COLUMN_NAME = 'device');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_attempts` ADD COLUMN `device` varchar(20) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_attempts' AND COLUMN_NAME = 'browser');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_attempts` ADD COLUMN `browser` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_attempts' AND COLUMN_NAME = 'os');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_attempts` ADD COLUMN `os` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_attempts' AND COLUMN_NAME = 'country');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_attempts` ADD COLUMN `country` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_attempts' AND COLUMN_NAME = 'city');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_attempts` ADD COLUMN `city` varchar(100) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_attempts' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_attempts` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_attempts' AND INDEX_NAME = 'idx_ip');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_attempts` ADD INDEX `idx_ip` (`ip_address`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_attempts' AND INDEX_NAME = 'idx_created');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_attempts` ADD INDEX `idx_created` (`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND COLUMN_NAME = 'attempt_id');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD COLUMN `attempt_id` bigint(20) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND COLUMN_NAME = 'session_key');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD COLUMN `session_key` char(64) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND COLUMN_NAME = 'visitor_token');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD COLUMN `visitor_token` char(64) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND COLUMN_NAME = 'room_id');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD COLUMN `room_id` char(36) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND COLUMN_NAME = 'invite_pending');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD COLUMN `invite_pending` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND COLUMN_NAME = 'claimed_at');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD COLUMN `claimed_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND COLUMN_NAME = 'last_seen_at');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD COLUMN `last_seen_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD COLUMN `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND INDEX_NAME = 'idx_ss_chat_session');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD INDEX `idx_ss_chat_session` (`session_key`,`invite_pending`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND INDEX_NAME = 'idx_ss_chat_token');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD INDEX `idx_ss_chat_token` (`visitor_token`,`invite_pending`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND INDEX_NAME = 'idx_ss_chat_ip');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD INDEX `idx_ss_chat_ip` (`ip_address`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'screenshot_chat_targets' AND INDEX_NAME = 'idx_ss_chat_room');
SET @s := IF(@x = 0, 'ALTER TABLE `screenshot_chat_targets` ADD INDEX `idx_ss_chat_room` (`room_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sdgs_scores' AND COLUMN_NAME = 'goal_number');
SET @s := IF(@x = 0, 'ALTER TABLE `sdgs_scores` ADD COLUMN `goal_number` tinyint(3) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sdgs_scores' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `sdgs_scores` ADD COLUMN `title` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sdgs_scores' AND COLUMN_NAME = 'color');
SET @s := IF(@x = 0, 'ALTER TABLE `sdgs_scores` ADD COLUMN `color` varchar(10) NOT NULL DEFAULT ''#12649e''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sdgs_scores' AND COLUMN_NAME = 'icon');
SET @s := IF(@x = 0, 'ALTER TABLE `sdgs_scores` ADD COLUMN `icon` varchar(60) DEFAULT ''bi-globe-asia-australia''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sdgs_scores' AND COLUMN_NAME = 'score');
SET @s := IF(@x = 0, 'ALTER TABLE `sdgs_scores` ADD COLUMN `score` decimal(5,2) NOT NULL DEFAULT 0.00', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sdgs_scores' AND COLUMN_NAME = 'description');
SET @s := IF(@x = 0, 'ALTER TABLE `sdgs_scores` ADD COLUMN `description` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sdgs_scores' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `sdgs_scores` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sdgs_scores' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `sdgs_scores` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sdgs_scores' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `sdgs_scores` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sdgs_scores' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `sdgs_scores` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'security_rate_limits' AND COLUMN_NAME = 'bucket_hash');
SET @s := IF(@x = 0, 'ALTER TABLE `security_rate_limits` ADD COLUMN `bucket_hash` char(64) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'security_rate_limits' AND COLUMN_NAME = 'hit_count');
SET @s := IF(@x = 0, 'ALTER TABLE `security_rate_limits` ADD COLUMN `hit_count` int(10) unsigned NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'security_rate_limits' AND COLUMN_NAME = 'reset_at');
SET @s := IF(@x = 0, 'ALTER TABLE `security_rate_limits` ADD COLUMN `reset_at` datetime NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'security_rate_limits' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `security_rate_limits` ADD COLUMN `updated_at` datetime NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'security_rate_limits' AND INDEX_NAME = 'idx_security_rate_reset');
SET @s := IF(@x = 0, 'ALTER TABLE `security_rate_limits` ADD INDEX `idx_security_rate_reset` (`reset_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'ticket');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `ticket` varchar(30) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'service_id');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `service_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'nik');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `nik` char(16) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'nama');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `nama` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'no_hp');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `no_hp` varchar(20) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'alamat');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `alamat` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'keperluan');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `keperluan` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'attachment');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `attachment` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'status');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `status` enum(''baru'',''diproses'',''selesai'',''ditolak'') NOT NULL DEFAULT ''baru''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'admin_note');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `admin_note` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'letter_number');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `letter_number` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'processed_by');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `processed_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'delivery_mode');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `delivery_mode` varchar(10) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'letter_file');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `letter_file` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'letter_mime');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `letter_mime` varchar(40) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'letter_token_hash');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `letter_token_hash` char(64) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'letter_expires_at');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `letter_expires_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'letter_downloads');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `letter_downloads` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'letter_sent_at');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `letter_sent_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'verify_code');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `verify_code` varchar(24) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND COLUMN_NAME = 'tte_signed');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD COLUMN `tte_signed` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND INDEX_NAME = 'ticket');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD UNIQUE INDEX `ticket` (`ticket`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND INDEX_NAME = 'idx_sr_status');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD INDEX `idx_sr_status` (`status`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND INDEX_NAME = 'idx_sr_service');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD INDEX `idx_sr_service` (`service_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND INDEX_NAME = 'idx_service_ticket_deleted');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD INDEX `idx_service_ticket_deleted` (`ticket`,`deleted_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND INDEX_NAME = 'idx_service_status_created');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD INDEX `idx_service_status_created` (`status`,`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND INDEX_NAME = 'idx_service_service_created');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD INDEX `idx_service_service_created` (`service_id`,`created_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND INDEX_NAME = 'idx_service_nik');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD INDEX `idx_service_nik` (`nik`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND INDEX_NAME = 'idx_service_ticket');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD INDEX `idx_service_ticket` (`ticket`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND INDEX_NAME = 'idx_service_status_date');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD INDEX `idx_service_status_date` (`status`,`created_at`,`deleted_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND INDEX_NAME = 'idx_letter_token');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD INDEX `idx_letter_token` (`letter_token_hash`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests' AND INDEX_NAME = 'idx_verify_code');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requests` ADD INDEX `idx_verify_code` (`verify_code`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requirements' AND COLUMN_NAME = 'service_id');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requirements` ADD COLUMN `service_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requirements' AND COLUMN_NAME = 'requirement');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requirements` ADD COLUMN `requirement` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requirements' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requirements` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requirements' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requirements` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requirements' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requirements` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requirements' AND INDEX_NAME = 'idx_sreq_service');
SET @s := IF(@x = 0, 'ALTER TABLE `service_requirements` ADD INDEX `idx_sreq_service` (`service_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `name` varchar(200) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `slug` varchar(220) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'description');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `description` mediumtext DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'requirements');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `requirements` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'flow');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `flow` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'duration');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `duration` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'fee');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `fee` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'template');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `template` mediumtext DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND INDEX_NAME = 'slug');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD UNIQUE INDEX `slug` (`slug`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'services' AND INDEX_NAME = 'idx_services_public');
SET @s := IF(@x = 0, 'ALTER TABLE `services` ADD INDEX `idx_services_public` (`is_active`,`deleted_at`,`name`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'site_settings' AND COLUMN_NAME = 'setting_key');
SET @s := IF(@x = 0, 'ALTER TABLE `site_settings` ADD COLUMN `setting_key` varchar(100) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'site_settings' AND COLUMN_NAME = 'setting_value');
SET @s := IF(@x = 0, 'ALTER TABLE `site_settings` ADD COLUMN `setting_value` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'site_settings' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `site_settings` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'site_settings' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `site_settings` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'site_settings' AND INDEX_NAME = 'setting_key');
SET @s := IF(@x = 0, 'ALTER TABLE `site_settings` ADD UNIQUE INDEX `setting_key` (`setting_key`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sotk_items' AND COLUMN_NAME = 'nama');
SET @s := IF(@x = 0, 'ALTER TABLE `sotk_items` ADD COLUMN `nama` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sotk_items' AND COLUMN_NAME = 'jabatan');
SET @s := IF(@x = 0, 'ALTER TABLE `sotk_items` ADD COLUMN `jabatan` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sotk_items' AND COLUMN_NAME = 'parent_id');
SET @s := IF(@x = 0, 'ALTER TABLE `sotk_items` ADD COLUMN `parent_id` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sotk_items' AND COLUMN_NAME = 'foto');
SET @s := IF(@x = 0, 'ALTER TABLE `sotk_items` ADD COLUMN `foto` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sotk_items' AND COLUMN_NAME = 'level');
SET @s := IF(@x = 0, 'ALTER TABLE `sotk_items` ADD COLUMN `level` tinyint(3) unsigned NOT NULL DEFAULT 3', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sotk_items' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `sotk_items` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 99', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sotk_items' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `sotk_items` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sotk_items' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `sotk_items` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sotk_items' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `sotk_items` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'sotk_items' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `sotk_items` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND COLUMN_NAME = 'nama_inisial');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD COLUMN `nama_inisial` varchar(20) NOT NULL COMMENT ''inisial saja, mis: A.R.''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND COLUMN_NAME = 'tanggal_lahir');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD COLUMN `tanggal_lahir` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND COLUMN_NAME = 'jenis_kelamin');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD COLUMN `jenis_kelamin` enum(''L'',''P'') NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND COLUMN_NAME = 'rt');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD COLUMN `rt` varchar(5) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND COLUMN_NAME = 'rw');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD COLUMN `rw` varchar(5) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND COLUMN_NAME = 'tinggi_cm');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD COLUMN `tinggi_cm` decimal(5,2) DEFAULT 0.00', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND COLUMN_NAME = 'berat_kg');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD COLUMN `berat_kg` decimal(5,2) DEFAULT 0.00', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND COLUMN_NAME = 'status');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD COLUMN `status` enum(''normal'',''pendek'',''sangat_pendek'',''beresiko'') NOT NULL DEFAULT ''normal''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND COLUMN_NAME = 'tindakan');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD COLUMN `tindakan` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND COLUMN_NAME = 'tanggal_pemeriksaan');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD COLUMN `tanggal_pemeriksaan` date NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND INDEX_NAME = 'idx_status');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD INDEX `idx_status` (`status`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND INDEX_NAME = 'idx_rt_rw');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD INDEX `idx_rt_rw` (`rt`,`rw`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND INDEX_NAME = 'idx_periksa');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD INDEX `idx_periksa` (`tanggal_pemeriksaan`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND INDEX_NAME = 'idx_stunting_date_area');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD INDEX `idx_stunting_date_area` (`tanggal_pemeriksaan`,`rw`,`rt`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'stunting_data' AND INDEX_NAME = 'idx_stunting_status_date');
SET @s := IF(@x = 0, 'ALTER TABLE `stunting_data` ADD INDEX `idx_stunting_status_date` (`status`,`tanggal_pemeriksaan`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `name` varchar(200) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'owner');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `owner` varchar(150) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'category');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `category` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'description');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `description` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'price');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `price` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'photo');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `photo` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'whatsapp');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `whatsapp` varchar(20) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'location');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `location` varchar(200) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'maps_url');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `maps_url` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND INDEX_NAME = 'idx_umkm_public_category');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD INDEX `idx_umkm_public_category` (`is_active`,`deleted_at`,`category`,`id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'umkm_products' AND INDEX_NAME = 'idx_umkm_public');
SET @s := IF(@x = 0, 'ALTER TABLE `umkm_products` ADD INDEX `idx_umkm_public` (`is_active`,`deleted_at`,`id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user_permissions' AND COLUMN_NAME = 'user_id');
SET @s := IF(@x = 0, 'ALTER TABLE `user_permissions` ADD COLUMN `user_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user_permissions' AND COLUMN_NAME = 'permission_id');
SET @s := IF(@x = 0, 'ALTER TABLE `user_permissions` ADD COLUMN `permission_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user_permissions' AND COLUMN_NAME = 'effect');
SET @s := IF(@x = 0, 'ALTER TABLE `user_permissions` ADD COLUMN `effect` enum(''allow'',''deny'') NOT NULL DEFAULT ''allow''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user_permissions' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `user_permissions` ADD COLUMN `created_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user_permissions' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `user_permissions` ADD COLUMN `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user_permissions' AND INDEX_NAME = 'idx_user_permissions_permission');
SET @s := IF(@x = 0, 'ALTER TABLE `user_permissions` ADD INDEX `idx_user_permissions_permission` (`permission_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user_permissions' AND INDEX_NAME = 'idx_user_permissions_effect');
SET @s := IF(@x = 0, 'ALTER TABLE `user_permissions` ADD INDEX `idx_user_permissions_effect` (`effect`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user_roles' AND COLUMN_NAME = 'user_id');
SET @s := IF(@x = 0, 'ALTER TABLE `user_roles` ADD COLUMN `user_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user_roles' AND COLUMN_NAME = 'role_id');
SET @s := IF(@x = 0, 'ALTER TABLE `user_roles` ADD COLUMN `role_id` int(10) unsigned NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'name');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `name` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'username');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `username` varchar(60) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'email');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `email` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'password');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `password` varchar(255) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'role_id');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `role_id` int(10) unsigned NOT NULL DEFAULT 8', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'phone');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `phone` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'photo');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `photo` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'must_change_password');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `must_change_password` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'remember_token');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `remember_token` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'reset_token');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `reset_token` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'reset_expires');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `reset_expires` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'failed_attempts');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `failed_attempts` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'locked_until');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `locked_until` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'last_login_at');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `last_login_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND INDEX_NAME = 'username');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD UNIQUE INDEX `username` (`username`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND INDEX_NAME = 'email');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD UNIQUE INDEX `email` (`email`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' AND INDEX_NAME = 'idx_users_role');
SET @s := IF(@x = 0, 'ALTER TABLE `users` ADD INDEX `idx_users_role` (`role_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'nama');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `nama` varchar(150) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'jabatan');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `jabatan` varchar(120) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'kategori');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `kategori` varchar(30) NOT NULL DEFAULT ''pemerintah''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'foto');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `foto` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'pendidikan');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `pendidikan` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'masa_jabatan');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `masa_jabatan` varchar(60) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'kontak');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `kontak` varchar(60) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'tugas');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `tugas` text DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 99', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'show_on_home');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `show_on_home` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_officials' AND INDEX_NAME = 'idx_off_cat');
SET @s := IF(@x = 0, 'ALTER TABLE `village_officials` ADD INDEX `idx_off_cat` (`kategori`,`is_active`,`sort_order`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_potentials' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `village_potentials` ADD COLUMN `title` varchar(200) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_potentials' AND COLUMN_NAME = 'category');
SET @s := IF(@x = 0, 'ALTER TABLE `village_potentials` ADD COLUMN `category` varchar(30) NOT NULL DEFAULT ''lainnya''', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_potentials' AND COLUMN_NAME = 'description');
SET @s := IF(@x = 0, 'ALTER TABLE `village_potentials` ADD COLUMN `description` mediumtext DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_potentials' AND COLUMN_NAME = 'photo');
SET @s := IF(@x = 0, 'ALTER TABLE `village_potentials` ADD COLUMN `photo` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_potentials' AND COLUMN_NAME = 'is_active');
SET @s := IF(@x = 0, 'ALTER TABLE `village_potentials` ADD COLUMN `is_active` tinyint(1) NOT NULL DEFAULT 1', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_potentials' AND COLUMN_NAME = 'created_by');
SET @s := IF(@x = 0, 'ALTER TABLE `village_potentials` ADD COLUMN `created_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_potentials' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `village_potentials` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_potentials' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `village_potentials` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_potentials' AND COLUMN_NAME = 'deleted_at');
SET @s := IF(@x = 0, 'ALTER TABLE `village_potentials` ADD COLUMN `deleted_at` datetime DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_potentials' AND INDEX_NAME = 'idx_potential_public_category');
SET @s := IF(@x = 0, 'ALTER TABLE `village_potentials` ADD INDEX `idx_potential_public_category` (`is_active`,`deleted_at`,`category`,`id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_potentials' AND INDEX_NAME = 'idx_potential_public');
SET @s := IF(@x = 0, 'ALTER TABLE `village_potentials` ADD INDEX `idx_potential_public` (`is_active`,`deleted_at`,`id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_profiles' AND COLUMN_NAME = 'section_key');
SET @s := IF(@x = 0, 'ALTER TABLE `village_profiles` ADD COLUMN `section_key` varchar(60) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_profiles' AND COLUMN_NAME = 'title');
SET @s := IF(@x = 0, 'ALTER TABLE `village_profiles` ADD COLUMN `title` varchar(200) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_profiles' AND COLUMN_NAME = 'content');
SET @s := IF(@x = 0, 'ALTER TABLE `village_profiles` ADD COLUMN `content` mediumtext DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_profiles' AND COLUMN_NAME = 'image');
SET @s := IF(@x = 0, 'ALTER TABLE `village_profiles` ADD COLUMN `image` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_profiles' AND COLUMN_NAME = 'sort_order');
SET @s := IF(@x = 0, 'ALTER TABLE `village_profiles` ADD COLUMN `sort_order` int(11) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_profiles' AND COLUMN_NAME = 'updated_by');
SET @s := IF(@x = 0, 'ALTER TABLE `village_profiles` ADD COLUMN `updated_by` int(10) unsigned DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_profiles' AND COLUMN_NAME = 'created_at');
SET @s := IF(@x = 0, 'ALTER TABLE `village_profiles` ADD COLUMN `created_at` datetime DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_profiles' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `village_profiles` ADD COLUMN `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'village_profiles' AND INDEX_NAME = 'section_key');
SET @s := IF(@x = 0, 'ALTER TABLE `village_profiles` ADD UNIQUE INDEX `section_key` (`section_key`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'path');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `path` varchar(190) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'user_agent');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `user_agent` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'referer');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `referer` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'device');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `device` varchar(20) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'browser');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `browser` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'os');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `os` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'language');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `language` varchar(12) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'is_unique');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `is_unique` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'country');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `country` varchar(80) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'region_name');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `region_name` varchar(100) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'city');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `city` varchar(100) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND COLUMN_NAME = 'visited_at');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD COLUMN `visited_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND INDEX_NAME = 'idx_visited');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD INDEX `idx_visited` (`visited_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND INDEX_NAME = 'idx_path');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD INDEX `idx_path` (`path`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND INDEX_NAME = 'idx_ip');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD INDEX `idx_ip` (`ip_address`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND INDEX_NAME = 'idx_visit_date_path');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD INDEX `idx_visit_date_path` (`visited_at`,`path`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visit_logs' AND INDEX_NAME = 'idx_visit_unique_date');
SET @s := IF(@x = 0, 'ALTER TABLE `visit_logs` ADD INDEX `idx_visit_unique_date` (`is_unique`,`visited_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'token_hash');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `token_hash` char(64) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'token_hint');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `token_hint` char(12) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'session_key');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `session_key` char(64) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'ip_address');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `ip_address` varchar(45) NOT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'user_agent');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `user_agent` varchar(255) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'device');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `device` varchar(20) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'browser');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `browser` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'os');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `os` varchar(30) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'current_path');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `current_path` varchar(190) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'current_title');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `current_title` varchar(190) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'room_id');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `room_id` char(36) DEFAULT NULL', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'pending_invite');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `pending_invite` tinyint(1) NOT NULL DEFAULT 0', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'first_seen_at');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `first_seen_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'last_seen_at');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `last_seen_at` datetime NOT NULL DEFAULT current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND COLUMN_NAME = 'updated_at');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD COLUMN `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND INDEX_NAME = 'uq_visitor_device_token');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD UNIQUE INDEX `uq_visitor_device_token` (`token_hash`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND INDEX_NAME = 'idx_visitor_device_online');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD INDEX `idx_visitor_device_online` (`last_seen_at`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND INDEX_NAME = 'idx_visitor_device_room');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD INDEX `idx_visitor_device_room` (`room_id`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @x := (SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'visitor_devices' AND INDEX_NAME = 'idx_visitor_device_ip');
SET @s := IF(@x = 0, 'ALTER TABLE `visitor_devices` ADD INDEX `idx_visitor_device_ip` (`ip_address`)', 'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- ---------- 3. Pengaturan baru (Instagram & Cap TTE) ----------
INSERT INTO `site_settings` (`setting_key`, `setting_value`) SELECT 'ig_access_token', '' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `site_settings` WHERE `setting_key` = 'ig_access_token');
INSERT INTO `site_settings` (`setting_key`, `setting_value`) SELECT 'ig_user_id', '' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `site_settings` WHERE `setting_key` = 'ig_user_id');
INSERT INTO `site_settings` (`setting_key`, `setting_value`) SELECT 'ig_autopost', '0' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `site_settings` WHERE `setting_key` = 'ig_autopost');
INSERT INTO `site_settings` (`setting_key`, `setting_value`) SELECT 'ig_caption_template', '' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `site_settings` WHERE `setting_key` = 'ig_caption_template');
INSERT INTO `site_settings` (`setting_key`, `setting_value`) SELECT 'tte_signer_name', '' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `site_settings` WHERE `setting_key` = 'tte_signer_name');
INSERT INTO `site_settings` (`setting_key`, `setting_value`) SELECT 'tte_signer_title', '' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `site_settings` WHERE `setting_key` = 'tte_signer_title');
INSERT INTO `site_settings` (`setting_key`, `setting_value`) SELECT 'tte_stamp_image', '' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `site_settings` WHERE `setting_key` = 'tte_stamp_image');

SET FOREIGN_KEY_CHECKS = @OLD_FK;
-- Selesai.
