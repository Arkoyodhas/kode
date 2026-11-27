-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 27, 2026 at 11:54 PM
-- Server version: 10.11.19-MariaDB-cll-lve-log
-- PHP Version: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sambimyi_desa`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `action` varchar(60) NOT NULL,
  `module` varchar(80) DEFAULT NULL,
  `description` varchar(500) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `module`, `description`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, NULL, 'login', 'auth', 'Login berhasil via password: arko', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 15:48:57'),
(2, 1, 'edit', 'akun', 'Update profil/password akun sendiri', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 15:49:40'),
(3, 1, 'edit', 'sistem', 'Mode maintenance DIAKTIFKAN', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 15:51:18'),
(4, 1, 'edit', 'sistem', 'Mode maintenance dimatikan', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 15:52:09'),
(5, 1, 'edit', 'pengaturan', 'Update pengaturan grup: notifikasi', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:02:57'),
(6, 1, 'wa', 'notifikasi', 'Tes koneksi Fonnte: berhasil', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:03:08'),
(7, NULL, 'login_gagal', 'auth', 'Gagal login: arko', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:52:49'),
(8, NULL, 'login', 'auth', 'Login berhasil via password: arko', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:53:02'),
(9, 1, 'edit', 'pengaturan', 'Ganti logo website', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:53:53'),
(10, 1, 'edit', 'pengaturan', 'Ganti favicon website', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:53:54'),
(11, 1, 'edit', 'pengaturan', 'Update pengaturan grup: tampilan', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:53:54'),
(12, 1, 'edit', 'sistem', 'Mode maintenance DIAKTIFKAN', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:54:13'),
(13, 1, 'edit', 'pengaturan', 'Ganti favicon website', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:57:56'),
(14, 1, 'edit', 'pengaturan', 'Update pengaturan grup: tampilan', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:57:56'),
(15, 1, 'wa', 'notifikasi', 'WA keamanan ke admin 6285701919766: terkirim', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:58:02'),
(16, 1, 'ss_notified', 'screenshot', 'Notif WA dikirim untuk IP 103.172.70.33', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:58:02'),
(17, 1, 'edit', 'pengaturan', 'Ganti og_image website', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:58:45'),
(18, 1, 'edit', 'pengaturan', 'Update pengaturan grup: umum', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 16:58:45'),
(19, 1, 'edit', 'pengaturan', 'Update pengaturan grup: umum', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:00:33'),
(20, 1, 'edit', 'pengaturan', 'Update pengaturan grup: umum', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:03:37'),
(21, 1, 'edit', 'pengaturan', 'Update pengaturan grup: umum', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:03:47'),
(22, 1, 'edit', 'sistem', 'Mode maintenance dimatikan', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:07:45'),
(23, 1, 'edit', 'pengaturan', 'Update pengaturan grup: umum', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:21:16'),
(24, 1, 'edit', 'pengaturan', 'Update pengaturan grup: umum', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:22:16'),
(25, 1, 'edit', 'pengaturan', 'Update pengaturan grup: umum', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:23:01'),
(26, 1, 'edit', 'pengaturan', 'Update pengaturan grup: umum', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:24:05'),
(27, 1, 'edit', 'pengaturan', 'Update pengaturan grup: umum', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:24:53'),
(28, 1, 'edit', 'pengaturan', 'Update pengaturan grup: umum', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:27:14'),
(29, 1, 'edit', 'pengaturan', 'Update pengaturan grup: umum', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:27:40'),
(30, 1, 'edit', 'pengaturan', 'Update pengaturan grup: sosial', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:37:08'),
(31, 1, 'edit', 'pengaturan', 'Update pengaturan grup: sosial', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:39:16'),
(32, 1, 'tambah', 'Album Galeri', 'Album Galeri #1 ditambahkan', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:41:29'),
(33, 1, 'tambah', 'Galeri', 'Galeri #1 ditambahkan', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:42:18'),
(34, 1, 'edit', 'pengaturan', 'Update pengaturan grup: fitur', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:43:47'),
(35, 1, 'edit', 'pengaturan', 'Reset cache & naikkan versi aset pengunjung', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:43:54'),
(36, 1, 'edit', 'sistem', 'Mode maintenance DIAKTIFKAN', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:48:36'),
(37, 1, 'edit', 'Kontak Darurat (Tombol Siaga)', 'Kontak Darurat (Tombol Siaga) #6 diperbarui', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:50:59'),
(38, 1, 'edit', 'sistem', 'Mode maintenance dimatikan', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 17:58:56'),
(39, 1, 'push', 'notifikasi', 'Kirim push \"Pemdes Sambi\": 0 terkirim, 0 gagal', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 18:01:02'),
(40, 1, 'push', 'notifikasi', 'Kirim push \"Pemdes Sambi\": 1 terkirim, 0 gagal', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 18:01:45'),
(41, 1, 'edit', 'sistem', 'Mode maintenance DIAKTIFKAN', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 18:16:59'),
(42, 1, 'export', 'penduduk', 'Cetak PDF 0 data penduduk', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 18:24:28'),
(43, 1, 'export', 'penduduk', 'Export 0 data penduduk (Excel)', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 18:24:33'),
(44, NULL, 'login', 'auth', 'Login berhasil via password: arko', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 18:39:22'),
(45, 1, 'tambah', 'akun', 'Tambah dataset wajah terenkripsi akun sendiri dengan 5 sampel', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 18:40:34'),
(46, 1, 'edit', 'sistem', 'Mode maintenance dimatikan', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 19:05:15'),
(47, 1, 'tambah', 'Musik Website', 'Musik Website #1 ditambahkan', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 19:08:50'),
(48, 1, 'edit', 'Musik Website', 'Musik Website #1 diperbarui', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 19:09:18'),
(49, 1, 'edit', 'Musik Website', 'Musik Website #1 diperbarui', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 19:09:29'),
(50, 1, 'edit', 'sistem', 'Mode maintenance DIAKTIFKAN', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-11-27 19:10:25'),
(51, NULL, 'login', 'auth', 'Login berhasil via password: arko', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-11-27 19:11:29'),
(52, 1, 'edit', 'akun', 'Update profil/password akun sendiri', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-11-27 19:11:47'),
(53, 1, 'edit', 'sistem', 'Mode maintenance dimatikan', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-11-27 19:16:22'),
(54, 1, 'edit', 'Musik Website', 'Musik Website #1 diperbarui', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-11-27 19:17:18'),
(55, 1, 'edit', 'sistem', 'Mode maintenance DIAKTIFKAN', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-11-27 19:18:25'),
(56, NULL, 'login', 'auth', 'Login berhasil via password: arko', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-11-27 22:40:43'),
(57, 1, 'edit', 'sistem', 'Mode maintenance dimatikan', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-11-27 22:40:49'),
(58, NULL, 'wa', 'notifikasi', 'WA chat ke admin 6285701919766: terkirim', '114.12.13.120', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.2 Safari/605.1.15', '2026-11-27 22:41:24'),
(59, 1, 'edit', 'Musik Website', 'Musik Website #1 diperbarui', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', '2026-11-27 22:47:13');

-- --------------------------------------------------------

--
-- Table structure for table `admin_face_login_attempts`
--

CREATE TABLE `admin_face_login_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `success` tinyint(1) NOT NULL DEFAULT 0,
  `similarity` decimal(6,5) DEFAULT NULL,
  `threshold` decimal(6,5) DEFAULT NULL,
  `matched_profiles` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `reason` varchar(60) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admin_face_profiles`
--

CREATE TABLE `admin_face_profiles` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `label` varchar(120) NOT NULL DEFAULT 'Dataset wajah',
  `descriptor` longtext NOT NULL,
  `sample_count` smallint(5) UNSIGNED NOT NULL DEFAULT 1,
  `threshold` decimal(4,3) NOT NULL DEFAULT 0.815,
  `model_version` varchar(80) NOT NULL DEFAULT 'human-3.3.6-faceres',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_face_profiles`
--

INSERT INTO `admin_face_profiles` (`id`, `user_id`, `label`, `descriptor`, `sample_count`, `threshold`, `model_version`, `is_active`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'Wajah utama', 'enc:sodium:v1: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', 5, 0.815, 'human-3.3.6-faceres', 1, 1, '2026-11-27 18:40:34', '2026-11-27 18:40:34');

-- --------------------------------------------------------

--
-- Table structure for table `agendas`
--

CREATE TABLE `agendas` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `event_date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `pic` varchar(150) DEFAULT NULL,
  `status` enum('akan_datang','berlangsung','selesai','dibatalkan') NOT NULL DEFAULT 'akan_datang',
  `documentation` varchar(255) DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` mediumtext DEFAULT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `is_important` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `title`, `content`, `attachment`, `is_important`, `is_active`, `start_date`, `end_date`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Website Resmi Desa Sambi Telah Diluncurkan', '<p>Pengumuman contoh. Silakan ubah atau hapus melalui menu Pengumuman di panel admin.</p>', NULL, 0, 1, '2026-11-27', NULL, 1, NULL, '2026-11-27 15:29:23', '2026-11-27 15:29:23', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `background_music`
--

CREATE TABLE `background_music` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_type` varchar(10) DEFAULT NULL,
  `file_size` int(10) UNSIGNED DEFAULT 0,
  `volume` tinyint(3) UNSIGNED NOT NULL DEFAULT 50,
  `is_active` tinyint(1) NOT NULL DEFAULT 0,
  `autoplay` tinyint(1) NOT NULL DEFAULT 0,
  `loop_music` tinyint(1) NOT NULL DEFAULT 1,
  `display_position` varchar(20) NOT NULL DEFAULT 'kanan-bawah',
  `active_pages` varchar(100) NOT NULL DEFAULT 'semua',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `background_music`
--

INSERT INTO `background_music` (`id`, `title`, `file_path`, `file_type`, `file_size`, `volume`, `is_active`, `autoplay`, `loop_music`, `display_position`, `active_pages`, `start_date`, `end_date`, `start_time`, `end_time`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'Desa', 'music/20261127-7719c39e4cb9ec10.wav', 'wav', 5657106, 2, 1, 1, 1, 'kanan-bawah', 'beranda', '2026-11-27', '2026-11-30', '19:00:00', '00:00:00', 1, 1, '2026-11-27 19:08:50', '2026-11-27 22:47:13');

-- --------------------------------------------------------

--
-- Table structure for table `bansos_programs`
--

CREATE TABLE `bansos_programs` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(150) NOT NULL COMMENT 'PKH, BPNT, BLT-DD, dll',
  `deskripsi` text DEFAULT NULL,
  `sumber_dana` varchar(100) DEFAULT NULL,
  `tahun` year(4) NOT NULL,
  `nilai_per_penerima` bigint(20) DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bansos_recipients`
--

CREATE TABLE `bansos_recipients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `program_id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(150) NOT NULL,
  `nik` varchar(16) DEFAULT NULL COMMENT 'ditampilkan ter-mask ke publik',
  `alamat` varchar(200) DEFAULT NULL,
  `rt` varchar(5) DEFAULT NULL,
  `rw` varchar(5) DEFAULT NULL,
  `keterangan` varchar(200) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blocked_ips`
--

CREATE TABLE `blocked_ips` (
  `id` int(10) UNSIGNED NOT NULL,
  `ip` varchar(45) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `budget_transparencies`
--

CREATE TABLE `budget_transparencies` (
  `id` int(10) UNSIGNED NOT NULL,
  `year` smallint(6) NOT NULL,
  `type` enum('pendapatan','belanja','pembiayaan') NOT NULL DEFAULT 'belanja',
  `category` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `budget_amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `realization_amount` decimal(16,2) DEFAULT 0.00,
  `source` varchar(80) DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chat_admin_initiations`
--

CREATE TABLE `chat_admin_initiations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `room_id` char(36) NOT NULL,
  `visitor_device_id` bigint(20) UNSIGNED NOT NULL,
  `admin_user_id` int(10) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `page_path` varchar(190) DEFAULT NULL,
  `first_message` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chat_messages`
--

CREATE TABLE `chat_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `room_id` char(36) NOT NULL,
  `sender` varchar(10) NOT NULL,
  `sender_user_id` int(10) UNSIGNED DEFAULT NULL,
  `body` text NOT NULL,
  `delivered_at` datetime DEFAULT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chat_quick_replies`
--

CREATE TABLE `chat_quick_replies` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(80) NOT NULL,
  `body` varchar(1000) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chat_quick_replies`
--

INSERT INTO `chat_quick_replies` (`id`, `title`, `body`, `is_active`, `sort_order`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'Tawarkan bantuan', 'Ada yang bisa kami bantu?', 1, 10, NULL, '2026-07-25 23:57:37', '2026-07-25 23:57:37'),
(2, 'Lengkapi data', 'Silakan lengkapi data berikut agar kami dapat membantu prosesnya.', 1, 20, NULL, '2026-07-25 23:57:37', '2026-07-25 23:57:37');

-- --------------------------------------------------------

--
-- Table structure for table `chat_rooms`
--

CREATE TABLE `chat_rooms` (
  `id` char(36) NOT NULL,
  `visitor_name` varchar(60) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `device` varchar(20) DEFAULT NULL,
  `browser` varchar(30) DEFAULT NULL,
  `os` varchar(30) DEFAULT NULL,
  `country` varchar(80) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `visitor_device_id` bigint(20) UNSIGNED DEFAULT NULL,
  `initiated_by_admin_id` int(10) UNSIGNED DEFAULT NULL,
  `initiated_at` datetime DEFAULT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'open',
  `unread_admin` int(11) NOT NULL DEFAULT 0,
  `unread_user` int(11) NOT NULL DEFAULT 0,
  `typing_user` datetime DEFAULT NULL,
  `typing_admin` datetime DEFAULT NULL,
  `last_message` varchar(160) DEFAULT NULL,
  `last_message_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `complaints`
--

CREATE TABLE `complaints` (
  `id` int(10) UNSIGNED NOT NULL,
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
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `complaint_responses`
--

CREATE TABLE `complaint_responses` (
  `id` int(10) UNSIGNED NOT NULL,
  `complaint_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `response` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `development_projects`
--

CREATE TABLE `development_projects` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `year` smallint(6) NOT NULL,
  `source` varchar(80) DEFAULT NULL,
  `budget` decimal(16,2) DEFAULT 0.00,
  `realization` decimal(16,2) DEFAULT 0.00,
  `progress` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(30) NOT NULL DEFAULT 'perencanaan',
  `location` varchar(200) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `document` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `category` varchar(80) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `file_type` varchar(10) DEFAULT NULL,
  `file_size` int(10) UNSIGNED DEFAULT 0,
  `year` smallint(6) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `downloads` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emergency_contacts`
--

CREATE TABLE `emergency_contacts` (
  `id` int(10) UNSIGNED NOT NULL,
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
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `emergency_contacts`
--

INSERT INTO `emergency_contacts` (`id`, `name`, `category`, `phone`, `has_whatsapp`, `icon`, `color`, `sort_order`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Panggilan Darurat 112', 'darurat', '112', 0, 'bi-telephone-fill', '#DC2626', 1, 1, '2026-11-27 15:48:35', '2026-11-27 15:48:35', NULL),
(2, 'Ambulans / Gawat Darurat', 'ambulans', '119', 0, 'bi-heart-pulse-fill', '#E11D48', 2, 1, '2026-11-27 15:48:35', '2026-11-27 15:48:35', NULL),
(3, 'Polisi', 'polisi', '110', 0, 'bi-shield-fill-check', '#1D4ED8', 3, 1, '2026-11-27 15:48:35', '2026-11-27 15:48:35', NULL),
(4, 'Pemadam Kebakaran', 'damkar', '113', 0, 'bi-fire', '#EA580C', 4, 1, '2026-11-27 15:48:35', '2026-11-27 15:48:35', NULL),
(5, 'Basarnas (SAR)', 'bpbd', '115', 0, 'bi-life-preserver', '#0891B2', 5, 1, '2026-11-27 15:48:35', '2026-11-27 15:48:35', NULL),
(6, 'Mobil Siaga Desa', 'mobil_siaga', '081216234851', 1, 'bi-truck-front-fill', '#00b589', 6, 1, '2026-11-27 15:48:35', '2026-11-27 17:50:59', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_activity_rewards`
--

CREATE TABLE `entertainment_activity_rewards` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `reward_date` date NOT NULL,
  `activity_key` varchar(40) NOT NULL,
  `source_key` varchar(190) DEFAULT NULL,
  `points` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_daily_bonuses`
--

CREATE TABLE `entertainment_daily_bonuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `bonus_date` date NOT NULL,
  `bonus_key` varchar(40) NOT NULL,
  `points` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_daily_boxes`
--

CREATE TABLE `entertainment_daily_boxes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `claim_date` date NOT NULL,
  `reward_label` varchar(100) NOT NULL,
  `reward_points` int(11) NOT NULL DEFAULT 0,
  `ip_address` varchar(45) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_daily_games`
--

CREATE TABLE `entertainment_daily_games` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `play_date` date NOT NULL,
  `game_type` varchar(30) NOT NULL,
  `attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `best_score` int(11) NOT NULL DEFAULT 0,
  `points_awarded` int(11) NOT NULL DEFAULT 0,
  `completed` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_devices`
--

CREATE TABLE `entertainment_devices` (
  `id` bigint(20) UNSIGNED NOT NULL,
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
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_device_badges`
--

CREATE TABLE `entertainment_device_badges` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `badge_key` varchar(40) NOT NULL,
  `awarded_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_device_ips`
--

CREATE TABLE `entertainment_device_ips` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `first_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `last_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `visit_count` int(10) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_events`
--

CREATE TABLE `entertainment_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `event_type` varchar(40) NOT NULL,
  `game_type` varchar(30) DEFAULT NULL,
  `score` int(11) NOT NULL DEFAULT 0,
  `points` int(11) NOT NULL DEFAULT 0,
  `ip_address` varchar(45) NOT NULL,
  `page_path` varchar(190) DEFAULT NULL,
  `meta_json` longtext DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_facts`
--

CREATE TABLE `entertainment_facts` (
  `id` int(10) UNSIGNED NOT NULL,
  `category` varchar(60) NOT NULL,
  `content` varchar(700) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `entertainment_facts`
--

INSERT INTO `entertainment_facts` (`id`, `category`, `content`, `is_active`, `sort_order`, `created_at`) VALUES
(1, 'Kesehatan', 'Minum air secara teratur membantu tubuh menjaga suhu, konsentrasi, dan fungsi organ.', 1, 10, '2026-11-27 17:04:40'),
(2, 'Keamanan Digital', 'Gunakan kata sandi yang berbeda untuk setiap akun dan aktifkan verifikasi dua langkah bila tersedia.', 1, 20, '2026-11-27 17:04:40'),
(3, 'Teknologi', 'QR Code dapat menyimpan teks, tautan, kontak, atau informasi verifikasi dalam pola dua dimensi.', 1, 30, '2026-11-27 17:04:40'),
(4, 'Lingkungan', 'Memisahkan sampah organik dan anorganik membuat proses pengolahan dan daur ulang lebih efektif.', 1, 40, '2026-11-27 17:04:40'),
(5, 'Pengetahuan', 'Lebah berkomunikasi tentang arah sumber makanan melalui gerakan yang dikenal sebagai tarian waggle.', 1, 50, '2026-11-27 17:04:40'),
(6, 'Kesehatan', 'Berjalan kaki ringan secara rutin dapat membantu menjaga kebugaran jantung dan kualitas tidur.', 1, 60, '2026-11-27 17:04:40'),
(7, 'Keamanan Digital', 'Jangan pernah membagikan kode OTP, PIN, atau kata sandi kepada siapa pun.', 1, 70, '2026-11-27 17:04:40'),
(8, 'Budaya', 'Gotong royong merupakan nilai sosial yang menekankan kerja bersama untuk kepentingan bersama.', 1, 80, '2026-11-27 17:04:40'),
(9, 'Teknologi', 'Cache browser membantu halaman yang pernah dikunjungi dimuat lebih cepat.', 1, 90, '2026-11-27 17:04:40'),
(10, 'Lingkungan', 'Menanam tanaman lokal dapat membantu menyediakan habitat bagi serangga penyerbuk.', 1, 100, '2026-11-27 17:04:40'),
(11, 'Pengetahuan', 'Satu hari di Bumi berlangsung sekitar 23 jam 56 menit bila dihitung terhadap bintang-bintang.', 1, 110, '2026-11-27 17:04:40'),
(12, 'Kesehatan', 'Istirahat singkat setelah menatap layar dapat membantu mengurangi ketegangan mata.', 1, 120, '2026-11-27 17:04:40');

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_game_sessions`
--

CREATE TABLE `entertainment_game_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `token_hash` char(64) NOT NULL,
  `game_type` varchar(30) NOT NULL,
  `nonce_hash` char(64) NOT NULL DEFAULT '',
  `min_seconds` smallint(5) UNSIGNED NOT NULL DEFAULT 5,
  `started_at` datetime NOT NULL DEFAULT current_timestamp(),
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `client_seconds` int(10) UNSIGNED DEFAULT NULL,
  `client_moves` int(10) UNSIGNED DEFAULT NULL,
  `config_value` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `created_ip` varchar(45) NOT NULL DEFAULT '',
  `ip_address` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_polls`
--

CREATE TABLE `entertainment_polls` (
  `id` int(10) UNSIGNED NOT NULL,
  `question` varchar(500) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `entertainment_polls`
--

INSERT INTO `entertainment_polls` (`id`, `question`, `is_active`, `starts_at`, `ends_at`, `created_at`, `updated_at`) VALUES
(1, 'Konten apa yang paling ingin Anda lihat lebih sering di website?', 1, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40');

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_poll_options`
--

CREATE TABLE `entertainment_poll_options` (
  `id` int(10) UNSIGNED NOT NULL,
  `poll_id` int(10) UNSIGNED NOT NULL,
  `label` varchar(255) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `entertainment_poll_options`
--

INSERT INTO `entertainment_poll_options` (`id`, `poll_id`, `label`, `sort_order`) VALUES
(1, 1, 'Informasi layanan', 10),
(2, 1, 'Berita dan kegiatan', 20),
(3, 1, 'Tips bermanfaat', 30),
(4, 1, 'Konten hiburan', 40);

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_poll_votes`
--

CREATE TABLE `entertainment_poll_votes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `poll_id` int(10) UNSIGNED NOT NULL,
  `option_id` int(10) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_quiz_answers`
--

CREATE TABLE `entertainment_quiz_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `question_id` int(10) UNSIGNED NOT NULL,
  `answer_option` char(1) NOT NULL,
  `is_correct` tinyint(1) NOT NULL DEFAULT 0,
  `points` int(11) NOT NULL DEFAULT 0,
  `answer_date` date NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_quiz_assignments`
--

CREATE TABLE `entertainment_quiz_assignments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `assignment_date` date NOT NULL,
  `question_id` int(10) UNSIGNED NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_quiz_questions`
--

CREATE TABLE `entertainment_quiz_questions` (
  `id` int(10) UNSIGNED NOT NULL,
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
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `entertainment_quiz_questions`
--

INSERT INTO `entertainment_quiz_questions` (`id`, `question`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_option`, `explanation`, `is_active`, `sort_order`, `source`, `ai_batch_date`, `category`, `difficulty`, `question_hash`, `created_at`, `updated_at`) VALUES
(1, 'Bhinneka Tunggal Ika memiliki arti…', 'Berbeda-beda tetapi tetap satu', 'Bersatu kita teguh', 'Maju bersama bangsa', 'Gotong royong selamanya', 'A', 'Semboyan Bhinneka Tunggal Ika berarti berbeda-beda tetapi tetap satu.', 1, 10, 'manual', NULL, NULL, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40'),
(2, 'Planet terbesar dalam tata surya adalah…', 'Bumi', 'Mars', 'Jupiter', 'Saturnus', 'C', 'Jupiter merupakan planet terbesar dalam tata surya.', 1, 20, 'manual', NULL, NULL, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40'),
(3, 'Air membeku pada suhu berapa derajat Celsius?', '0°C', '10°C', '32°C', '100°C', 'A', 'Pada tekanan normal, air membeku pada 0°C.', 1, 30, 'manual', NULL, NULL, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40'),
(4, 'Hewan yang mengalami metamorfosis sempurna adalah…', 'Ayam', 'Kupu-kupu', 'Kucing', 'Ikan', 'B', 'Kupu-kupu melalui tahap telur, larva, pupa, dan dewasa.', 1, 40, 'manual', NULL, NULL, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40'),
(5, 'Pulau terluas di Indonesia adalah…', 'Jawa', 'Bali', 'Madura', 'Kalimantan', 'D', 'Bagian Indonesia di Pulau Kalimantan merupakan wilayah pulau terluas di Indonesia.', 1, 50, 'manual', NULL, NULL, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40'),
(6, 'Perangkat untuk mengukur suhu disebut…', 'Barometer', 'Termometer', 'Higrometer', 'Speedometer', 'B', 'Termometer digunakan untuk mengukur suhu.', 1, 60, 'manual', NULL, NULL, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40'),
(7, 'Sumber energi utama bagi bumi adalah…', 'Bulan', 'Angin', 'Matahari', 'Air', 'C', 'Sebagian besar energi di bumi berasal dari Matahari.', 1, 70, 'manual', NULL, NULL, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40'),
(8, 'Lawan kata “optimis” adalah…', 'Pesimis', 'Aktif', 'Kreatif', 'Objektif', 'A', 'Optimis berlawanan makna dengan pesimis.', 1, 80, 'manual', NULL, NULL, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40'),
(9, 'Hasil dari 12 × 8 adalah…', '84', '88', '92', '96', 'D', '12 dikalikan 8 sama dengan 96.', 1, 90, 'manual', NULL, NULL, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40'),
(10, 'Organ tubuh yang memompa darah adalah…', 'Paru-paru', 'Ginjal', 'Jantung', 'Hati', 'C', 'Jantung memompa darah ke seluruh tubuh.', 1, 100, 'manual', NULL, NULL, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40'),
(11, 'Bahasa pemrograman yang berjalan langsung di browser adalah…', 'JavaScript', 'SQL', 'PHP', 'C', 'A', 'JavaScript merupakan bahasa utama yang dijalankan langsung oleh browser.', 1, 110, 'manual', NULL, NULL, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40'),
(12, 'Satu jam terdiri dari berapa menit?', '30', '45', '60', '90', 'C', 'Satu jam terdiri dari 60 menit.', 1, 120, 'manual', NULL, NULL, NULL, NULL, '2026-11-27 17:04:40', '2026-11-27 17:04:40');

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_story_progress`
--

CREATE TABLE `entertainment_story_progress` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `story_key` varchar(40) NOT NULL,
  `node_key` varchar(40) NOT NULL,
  `path_json` longtext DEFAULT NULL,
  `completed` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `entertainment_wheel_spins`
--

CREATE TABLE `entertainment_wheel_spins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `spin_date` date NOT NULL,
  `prize_label` varchar(80) NOT NULL,
  `prize_points` int(11) NOT NULL DEFAULT 0,
  `ip_address` varchar(45) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_effects`
--

CREATE TABLE `event_effects` (
  `id` int(10) UNSIGNED NOT NULL,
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
  `music_id` int(10) UNSIGNED DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_effects`
--

INSERT INTO `event_effects` (`id`, `event_name`, `event_type`, `effect_type`, `message`, `banner_text`, `color_scheme`, `theme_color`, `intensity`, `duration`, `frequency`, `active_pages`, `is_active`, `start_date`, `end_date`, `start_time`, `end_time`, `closable_by_user`, `show_once_per_visit`, `priority`, `music_id`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'HUT Republik Indonesia', 'hut-ri', 'confetti', 'Dirgahayu Republik Indonesia! Merdeka!', '🇮🇩 Dirgahayu Republik Indonesia - Merdeka!', '#e63946,#ffffff', '#b02a37', 'ramai', 15, 0, 'semua', 1, '2026-08-17', '2026-08-17', '00:00:00', '23:59:59', 1, 0, 1, 1, NULL, 1, '2026-07-08 22:07:33', '2026-07-09 02:40:31', NULL),
(2, 'Hari Pahlawan', 'hari-pahlawan', 'sparkle', 'Selamat Hari Pahlawan. Jasa para pahlawan selalu di hati kita.', 'Peringatan Hari Pahlawan 10 November', '#e63946,#ffffff', '#8b1e28', 'sedang', 12, 0, 'beranda', 1, '2026-11-10', '2026-11-10', '07:00:00', '23:59:00', 1, 1, 2, NULL, NULL, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(3, 'Tahun Baru', 'tahun-baru', 'fireworks', 'Selamat Tahun Baru! Semoga desa kita semakin maju.', '🎆 Selamat Tahun Baru dari Pemerintah Desa', '#ffd166,#ef476f,#06d6a0,#118ab2', NULL, 'ramai', 20, 5, 'semua', 1, '2026-12-31', '2027-01-01', '20:00:00', '01:00:00', 1, 0, 3, NULL, NULL, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(5, 'Selamat Datang Di Website Resmi Desa Sambi', 'custom', 'confetti', 'Rilis Website Resmi Desa Sambi V2 🎉', 'Website Resmi Desa Sambi', '#3d9bff,#ffffff', '#2d90fb', 'ramai', 5, 0, 'semua', 0, '2026-07-09', '2030-07-09', '00:00:00', '23:59:00', 0, 1, 1, 1, 1, 1, '2026-07-09 03:24:23', '2026-07-21 02:59:01', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `event_effect_logs`
--

CREATE TABLE `event_effect_logs` (
  `id` int(10) UNSIGNED NOT NULL,
  `event_effect_id` int(10) UNSIGNED NOT NULL,
  `action` varchar(40) NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `event_effect_schedules`
--

CREATE TABLE `event_effect_schedules` (
  `id` int(10) UNSIGNED NOT NULL,
  `event_effect_id` int(10) UNSIGNED NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `start_time` time NOT NULL DEFAULT '00:00:00',
  `end_time` time NOT NULL DEFAULT '23:59:59',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `families`
--

CREATE TABLE `families` (
  `id` int(10) UNSIGNED NOT NULL,
  `no_kk` char(16) NOT NULL,
  `kepala_keluarga` varchar(150) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `dusun_id` int(10) UNSIGNED DEFAULT NULL,
  `rw_id` int(10) UNSIGNED DEFAULT NULL,
  `rt_id` int(10) UNSIGNED DEFAULT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'aktif',
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `family_members`
--

CREATE TABLE `family_members` (
  `id` int(10) UNSIGNED NOT NULL,
  `family_id` int(10) UNSIGNED NOT NULL,
  `resident_id` int(10) UNSIGNED NOT NULL,
  `hubungan` varchar(40) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` int(10) UNSIGNED NOT NULL,
  `question` varchar(255) NOT NULL,
  `answer` text NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 99,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `question`, `answer`, `sort_order`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Bagaimana cara mengajukan surat secara online?', 'Buka menu Layanan, pilih jenis surat yang dibutuhkan, isi formulir beserta data pendukung, lalu kirim. Anda akan menerima nomor tiket untuk memantau status pengajuan.', 1, 1, '2026-11-27 15:43:59', '2026-11-27 15:43:59', NULL),
(2, 'Berapa lama surat selesai diproses?', 'Sebagian besar surat selesai dalam 1 hari kerja setelah data dinyatakan lengkap. Surat tertentu seperti keterangan ahli waris dapat memerlukan waktu lebih lama.', 2, 1, '2026-11-27 15:43:59', '2026-11-27 15:43:59', NULL),
(3, 'Apakah pengurusan surat dikenakan biaya?', 'Tidak. Seluruh layanan administrasi surat di Kantor Desa tidak dipungut biaya (gratis).', 3, 1, '2026-11-27 15:43:59', '2026-11-27 15:43:59', NULL),
(4, 'Bagaimana cara mengecek status pengajuan surat?', 'Buka halaman Cek Status Layanan, lalu masukkan nomor tiket yang Anda terima saat mengirim pengajuan.', 4, 1, '2026-11-27 15:43:59', '2026-11-27 15:43:59', NULL),
(5, 'Bagaimana cara menyampaikan pengaduan atau aspirasi?', 'Gunakan menu Pengaduan untuk mengirim aduan beserta foto pendukung. Pengaduan dapat dilacak dengan nomor tiket dan akan ditindaklanjuti oleh perangkat desa.', 5, 1, '2026-11-27 15:43:59', '2026-11-27 15:43:59', NULL),
(6, 'Kapan jam pelayanan Kantor Desa?', 'Pelayanan tatap muka dibuka pada hari kerja, Senin sampai Jumat. Jadwal lengkap tercantum di bagian kontak pada bawah halaman.', 6, 1, '2026-11-27 15:43:59', '2026-11-27 15:43:59', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `feedback_questions`
--

CREATE TABLE `feedback_questions` (
  `id` int(10) UNSIGNED NOT NULL,
  `label` varchar(255) NOT NULL,
  `type` enum('rating','choice','text','textarea') NOT NULL DEFAULT 'rating',
  `options` text DEFAULT NULL COMMENT 'JSON array untuk type=choice',
  `required` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `feedback_questions`
--

INSERT INTO `feedback_questions` (`id`, `label`, `type`, `options`, `required`, `sort_order`, `is_active`) VALUES
(2, 'Seberapa membantu Website Desa untuk mendapatkan informasi?', 'rating', NULL, 0, 3, 0),
(3, 'Saran atau masukan untuk kami', 'textarea', NULL, 0, 5, 0),
(4, 'Bagaimana pengalaman Anda mengunjungi website desa kami?', 'rating', NULL, 0, 2, 0),
(5, 'Informasi apa yang paling Anda cari?', 'choice', '[\"Berita\",\"Agenda\",\"Layanan\",\"Dana Desa\",\"IDM\",\"Bansos\",\"Stunting\",\"Lainnya\"]', 0, 4, 0),
(6, 'Saran atau masukan untuk kami', 'textarea', NULL, 0, 6, 0),
(7, 'Apakah Anda menemukan info yang anda mau cari?', 'choice', '[\"Ya, seluruhnya\",\"Sebagian saja\",\"Tidak\"]', 1, 7, 1),
(8, 'Informasi apa yang tidak ditemukan?', 'text', NULL, 0, 8, 1),
(9, 'Berapa lama sampai menemukan info yang anda mau cari?', 'choice', '[\"<1 menit\",\"1–3 menit\",\">3 menit\",\"Tidak ketemu\"]', 0, 9, 0);

-- --------------------------------------------------------

--
-- Table structure for table `feedback_responses`
--

CREATE TABLE `feedback_responses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `respondent_name` varchar(120) DEFAULT NULL,
  `answers` longtext NOT NULL COMMENT 'JSON {question_id: answer}',
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `galleries`
--

CREATE TABLE `galleries` (
  `id` int(10) UNSIGNED NOT NULL,
  `album_id` int(10) UNSIGNED DEFAULT NULL,
  `type` enum('foto','video') NOT NULL DEFAULT 'foto',
  `title` varchar(200) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `youtube_url` varchar(255) DEFAULT NULL,
  `category` varchar(80) DEFAULT NULL,
  `year` smallint(6) DEFAULT NULL,
  `protected` tinyint(1) NOT NULL DEFAULT 0,
  `watermark` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  `is_banner` tinyint(1) NOT NULL DEFAULT 0,
  `banner_title` varchar(150) DEFAULT NULL,
  `banner_desc` varchar(400) DEFAULT NULL,
  `banner_order` int(11) NOT NULL DEFAULT 99
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `galleries`
--

INSERT INTO `galleries` (`id`, `album_id`, `type`, `title`, `file_path`, `youtube_url`, `category`, `year`, `protected`, `watermark`, `is_active`, `created_by`, `created_at`, `updated_at`, `deleted_at`, `is_banner`, `banner_title`, `banner_desc`, `banner_order`) VALUES
(1, 1, 'foto', 'APBDes 2025', 'gallery/20261127-4d7a50e3fe0c40ac.jpg', NULL, NULL, 2025, 1, 0, 1, NULL, '2026-11-27 17:42:18', '2026-11-27 17:42:18', NULL, 1, NULL, NULL, 99);

-- --------------------------------------------------------

--
-- Table structure for table `gallery_albums`
--

CREATE TABLE `gallery_albums` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(170) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(80) DEFAULT NULL,
  `year` smallint(6) DEFAULT NULL,
  `cover` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gallery_albums`
--

INSERT INTO `gallery_albums` (`id`, `name`, `slug`, `description`, `category`, `year`, `cover`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'APBDes', 'apbdes', 'APBDes', 'APBDES', 2025, 'gallery/20261127-1204e4dd24212d3d.jpg', 1, '2026-11-27 17:41:29', '2026-11-27 17:41:29');

-- --------------------------------------------------------

--
-- Table structure for table `idm_data`
--

CREATE TABLE `idm_data` (
  `id` int(10) UNSIGNED NOT NULL,
  `tahun` year(4) NOT NULL,
  `iks` decimal(5,4) NOT NULL DEFAULT 0.0000 COMMENT 'Indeks Ketahanan Sosial 0-1',
  `ike` decimal(5,4) NOT NULL DEFAULT 0.0000 COMMENT 'Indeks Ketahanan Ekonomi 0-1',
  `ikl` decimal(5,4) NOT NULL DEFAULT 0.0000 COMMENT 'Indeks Ketahanan Lingkungan 0-1',
  `idm` decimal(5,4) GENERATED ALWAYS AS ((`iks` + `ike` + `ikl`) / 3) VIRTUAL,
  `catatan` text DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `import_logs`
--

CREATE TABLE `import_logs` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `filename` varchar(255) DEFAULT NULL,
  `total_rows` int(11) NOT NULL DEFAULT 0,
  `valid_rows` int(11) NOT NULL DEFAULT 0,
  `invalid_rows` int(11) NOT NULL DEFAULT 0,
  `mode` varchar(20) DEFAULT 'skip',
  `note` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ip_locations`
--

CREATE TABLE `ip_locations` (
  `ip` varchar(45) NOT NULL,
  `country` varchar(80) DEFAULT NULL,
  `country_code` char(2) DEFAULT NULL,
  `region_name` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `isp` varchar(190) DEFAULT NULL,
  `lat` decimal(10,6) DEFAULT NULL,
  `lon` decimal(10,6) DEFAULT NULL,
  `status` varchar(10) NOT NULL DEFAULT 'success',
  `looked_up_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ip_locations`
--

INSERT INTO `ip_locations` (`ip`, `country`, `country_code`, `region_name`, `city`, `isp`, `lat`, `lon`, `status`, `looked_up_at`) VALUES
('103.172.70.33', 'Indonesia', 'ID', 'Central Java', 'Surakarta', 'AZNET', -7.556110, 110.832000, 'success', '2026-11-27 18:15:02'),
('142.147.225.102', 'United States', 'US', 'Texas', 'Dallas', 'Web2Objects LLC', 32.779700, -96.802200, 'success', '2026-11-27 18:15:04'),
('188.241.80.100', 'China', 'CN', 'Guangdong', 'Shenzhen', 'M247 Europe SRL', 22.533600, 113.926000, 'success', '2026-11-27 18:15:02'),
('32.198.46.206', 'United States', 'US', 'Virginia', 'Ashburn', 'Amazon.com, Inc.', 39.043720, -77.487490, 'success', '2026-11-27 18:15:03'),
('34.96.41.191', 'Belgium', 'BE', 'Brussels Capital', 'Brussels', 'Google LLC', 50.900900, 4.485500, 'success', '2026-11-27 18:15:02'),
('34.96.52.13', 'United States', 'US', 'Oregon', 'The Dalles', 'Google LLC', 45.594500, -121.178600, 'success', '2026-11-27 18:15:03'),
('5.104.80.118', 'Japan', 'JP', 'Tokyo', 'Chiyoda City', 'Contabo Asia Private Limited', 35.694000, 139.754000, 'success', '2026-11-27 18:15:05'),
('5.104.81.235', 'Japan', 'JP', 'Tokyo', 'Chiyoda City', 'Contabo Asia Private Limited', 35.694000, 139.754000, 'success', '2026-11-27 18:15:05'),
('95.164.232.98', 'United States', 'US', 'New York', 'New York', 'My Tec Sa', 40.750300, -74.001400, 'success', '2026-11-27 18:15:04'),
('98.80.98.139', 'United States', 'US', 'Virginia', 'Ashburn', 'Amazon.com, Inc.', 39.043720, -77.487490, 'success', '2026-11-27 18:15:03');

-- --------------------------------------------------------

--
-- Table structure for table `media_files`
--

CREATE TABLE `media_files` (
  `id` int(10) UNSIGNED NOT NULL,
  `filename` varchar(255) NOT NULL,
  `path` varchar(255) NOT NULL,
  `type` varchar(30) DEFAULT NULL,
  `size` int(10) UNSIGNED DEFAULT 0,
  `uploaded_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` int(10) UNSIGNED NOT NULL,
  `parent_id` int(10) UNSIGNED DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `url` varchar(255) NOT NULL DEFAULT '#',
  `icon` varchar(60) DEFAULT NULL,
  `target` varchar(10) NOT NULL DEFAULT '_self',
  `location` varchar(20) NOT NULL DEFAULT 'main',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `parent_id`, `title`, `url`, `icon`, `target`, `location`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Beranda', '/', 'bi-house', '_self', 'main', 1, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(2, NULL, 'Profil', '/profil', 'bi-info-circle', '_self', 'main', 2, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(3, NULL, 'Pemerintahan', '/pemerintahan', 'bi-people', '_self', 'main', 3, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(4, NULL, 'Berita', '/berita', 'bi-newspaper', '_self', 'main', 4, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(5, NULL, 'Layanan', '/layanan', 'bi-file-earmark-text', '_self', 'main', 5, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(6, NULL, 'Informasi', '#', 'bi-grid', '_self', 'main', 6, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(7, 6, 'Transparansi', '/transparansi', 'bi-cash-stack', '_self', 'main', 10, 1, '2026-07-08 22:07:33', '2026-07-26 01:10:33'),
(8, NULL, 'Pengaduan', '/pengaduan', 'bi-chat-square-text', '_self', 'main', 8, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(9, NULL, 'Kontak', '/kontak', 'bi-envelope', '_self', 'main', 9, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(10, 6, 'Pengumuman', '/pengumuman', 'bi-megaphone', '_self', 'main', 1, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(11, 6, 'Agenda', '/agenda', 'bi-calendar-event', '_self', 'main', 2, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(12, 6, 'Galeri', '/galeri', 'bi-images', '_self', 'main', 3, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(13, 6, 'Statistik', '/statistik', 'bi-bar-chart', '_self', 'main', 4, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(14, 6, 'Dokumen Publik', '/dokumen', 'bi-folder2-open', '_self', 'main', 5, 1, '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(15, 6, 'UMKM & Potensi', '/umkm', 'bi-shop', '_self', 'main', 6, 1, '2026-07-08 22:07:33', '2026-07-23 17:32:27'),
(16, NULL, 'Profil Desa', '/profil', 'bi-info-circle', '_self', 'footer', 1, 1, '2026-07-08 22:07:33', '2026-07-23 18:18:23'),
(17, NULL, 'Berita', '/berita', 'bi-newspaper', '_self', 'footer', 2, 1, '2026-07-08 22:07:33', '2026-07-23 18:18:53'),
(18, NULL, 'Layanan', '/layanan', 'bi-file-earmark-text', '_self', 'footer', 3, 1, '2026-07-08 22:07:33', '2026-07-23 18:19:19'),
(19, NULL, 'Transparansi', '/transparansi', 'bi-cash-stack', '_self', 'footer', 4, 1, '2026-07-08 22:07:33', '2026-07-23 18:19:37'),
(20, NULL, 'Pengaduan', '/pengaduan', 'bi-chat-square-text', '_self', 'footer', 5, 1, '2026-07-08 22:07:33', '2026-07-23 18:19:57'),
(21, NULL, 'Dokumen', '/dokumen', 'bi-folder2-open', '_self', 'footer', 6, 1, '2026-07-08 22:07:33', '2026-07-23 18:20:48'),
(25, 3, 'Pemerintahan Desa', '/pemerintahan', 'bi-people', '_self', 'main', 1, 1, '2026-07-09 16:29:38', '2026-07-09 16:29:38'),
(26, 3, 'Struktur Organisasi (SOTK)', '/sotk', 'bi-diagram-3', '_self', 'main', 2, 1, '2026-07-09 16:29:38', '2026-07-09 16:29:38'),
(27, 6, 'SDGs Desa', '/sdgs', 'bi-globe-asia-australia', '_self', 'main', 7, 1, '2026-07-09 16:29:38', '2026-07-09 16:29:38'),
(28, 6, 'IDM', '/idm', 'bi-house', '_self', 'main', 8, 1, '2026-07-23 17:31:11', '2026-07-23 17:32:15'),
(29, 6, 'Data Bansos', '/bansos', 'bi-gift', '_self', 'main', 9, 1, '2026-07-23 17:36:08', '2026-07-23 17:37:44'),
(30, 6, 'Stunting', '/stunting', 'bi-hospital', '_self', 'main', 10, 1, '2026-07-23 17:39:43', '2026-07-23 17:39:43');

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `category_id` int(10) UNSIGNED DEFAULT NULL,
  `excerpt` varchar(500) DEFAULT NULL,
  `content` mediumtext DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `meta_title` varchar(200) DEFAULT NULL,
  `meta_description` varchar(300) DEFAULT NULL,
  `status` enum('draft','published','scheduled') NOT NULL DEFAULT 'draft',
  `published_at` datetime DEFAULT NULL,
  `views` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `allow_comments` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `title`, `slug`, `category_id`, `excerpt`, `content`, `thumbnail`, `meta_title`, `meta_description`, `status`, `published_at`, `views`, `is_featured`, `allow_comments`, `created_by`, `updated_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Selamat Datang di Website Resmi Desa Sambi', 'selamat-datang-di-website-resmi-desa-sambi', 1, 'Website resmi Desa Sambi kini hadir sebagai pusat informasi dan layanan desa.', '<p>Selamat datang di website resmi Desa Sambi. Melalui website ini masyarakat dapat memperoleh informasi kegiatan desa, mengajukan layanan surat secara online, serta menyampaikan aspirasi dan pengaduan.</p><p><em>Ini adalah berita contoh. Silakan ubah atau hapus melalui menu Berita di panel admin.</em></p>', NULL, NULL, NULL, 'published', '2026-11-27 15:29:23', 2, 1, 1, 1, NULL, '2026-11-27 15:29:23', '2026-11-27 17:56:14', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `news_categories`
--

CREATE TABLE `news_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `news_categories`
--

INSERT INTO `news_categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Pemerintahan', 'pemerintahan', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(2, 'Pembangunan', 'pembangunan', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(3, 'Kegiatan Warga', 'kegiatan-warga', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(4, 'Kesehatan', 'kesehatan', '2026-07-08 22:07:33', '2026-07-08 22:07:33');

-- --------------------------------------------------------

--
-- Table structure for table `news_comments`
--

CREATE TABLE `news_comments` (
  `id` int(10) UNSIGNED NOT NULL,
  `news_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `content` text NOT NULL,
  `is_approved` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `news_tags`
--

CREATE TABLE `news_tags` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(80) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `news_tag_relations`
--

CREATE TABLE `news_tag_relations` (
  `news_id` int(10) UNSIGNED NOT NULL,
  `tag_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` int(10) UNSIGNED NOT NULL,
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
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Kelola Profil Desa', 'kelola_profil', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(2, 'Kelola Penduduk', 'kelola_penduduk', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(3, 'Import Penduduk', 'import_penduduk', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(4, 'Export Penduduk', 'export_penduduk', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(5, 'Kelola Berita', 'kelola_berita', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(6, 'Kelola Layanan', 'kelola_layanan', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(7, 'Kelola Pengaduan', 'kelola_pengaduan', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(8, 'Kelola Transparansi', 'kelola_transparansi', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(9, 'Kelola Dokumen', 'kelola_dokumen', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(10, 'Kelola Galeri', 'kelola_galeri', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(11, 'Kelola Tampilan Website', 'kelola_tampilan', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(12, 'Kelola Musik', 'kelola_musik', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(13, 'Kelola Event Effect', 'kelola_event', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(14, 'Kelola User Admin', 'kelola_user', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(15, 'Lihat Audit & Monitoring', 'lihat_audit', '2026-07-08 22:07:33', '2026-07-26 15:34:34'),
(16, 'Kelola Data Publik', 'kelola_konten', '2026-07-26 15:34:34', '2026-07-26 15:34:34'),
(721, 'Balas Live Chat', 'balas_chat', '2026-11-24 00:15:51', '2026-11-24 00:15:51'),
(722, 'Lihat Feedback / Survei', 'lihat_feedback', '2026-11-24 00:15:51', '2026-11-24 00:15:51'),
(723, 'Lihat Statistik Kunjungan', 'lihat_kunjungan', '2026-11-24 00:15:51', '2026-11-24 00:15:51'),
(724, 'Kelola Zona Hiburan', 'kelola_hiburan', '2026-11-24 00:15:51', '2026-11-24 00:15:51'),
(845, 'Kelola Kontak Darurat', 'kelola_kontak_darurat', '2026-11-24 02:01:01', '2026-11-24 02:01:01');

-- --------------------------------------------------------

--
-- Table structure for table `push_notifications`
--

CREATE TABLE `push_notifications` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `body` varchar(300) NOT NULL,
  `url` varchar(255) DEFAULT NULL,
  `sent_count` int(11) NOT NULL DEFAULT 0,
  `fail_count` int(11) NOT NULL DEFAULT 0,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `push_notifications`
--

INSERT INTO `push_notifications` (`id`, `title`, `body`, `url`, `sent_count`, `fail_count`, `created_by`, `created_at`) VALUES
(1, 'Pemdes Sambi', 'tes', NULL, 0, 0, 1, '2026-11-27 18:01:02'),
(2, 'Pemdes Sambi', 'Test', NULL, 1, 0, 1, '2026-11-27 18:01:43');

-- --------------------------------------------------------

--
-- Table structure for table `push_subscriptions`
--

CREATE TABLE `push_subscriptions` (
  `id` int(10) UNSIGNED NOT NULL,
  `endpoint_hash` char(64) NOT NULL,
  `endpoint` text NOT NULL,
  `p256dh` varchar(255) DEFAULT NULL,
  `auth` varchar(100) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `push_subscriptions`
--

INSERT INTO `push_subscriptions` (`id`, `endpoint_hash`, `endpoint`, `p256dh`, `auth`, `user_agent`, `created_at`) VALUES
(1, '7d49fc96515ebc651927b4efbde467029b5398cbd347d686e81543f01a7fe8f3', 'https://web.push.apple.com/QFq5GtsWYiWPn6-f2905228x0NMtMZ1nSXxWYB86v_xoNxIfKrk9ODZJOTSUDXaueGszdj7YXUrQY_gNLi6VddCQ7-ArbPFPH8vVLgUMoXyIyV2v8Dh4yDDMbdkV9pi99Rmssjah2GQBihN_tDjCcLdbfd93K22C-vAInf--GLo', 'BKVBMo-b1iYXqVhQM3qNLUZtF6eqaEVS2RkNuiTCOsHT0tGAqQOhF6CC5laGM1P70vK9KzlGZWNjjpyla2LmWJM', '6NFS8ZR2361SHwxNHuaQQQ', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', '2026-11-27 18:01:24');

-- --------------------------------------------------------

--
-- Table structure for table `regions`
--

CREATE TABLE `regions` (
  `id` int(10) UNSIGNED NOT NULL,
  `type` enum('dusun','rw','rt') NOT NULL,
  `name` varchar(100) NOT NULL,
  `parent_id` int(10) UNSIGNED DEFAULT NULL,
  `kepala` varchar(150) DEFAULT NULL,
  `latitude` varchar(30) DEFAULT NULL,
  `longitude` varchar(30) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `request_rate_limits`
--

CREATE TABLE `request_rate_limits` (
  `bucket_key` char(64) NOT NULL,
  `endpoint` varchar(100) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `window_start` datetime NOT NULL,
  `hits` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `request_rate_limits`
--

INSERT INTO `request_rate_limits` (`bucket_key`, `endpoint`, `ip_address`, `window_start`, `hits`, `updated_at`) VALUES
('0e2d1f4c9033531287ccbe5781a9c4ccbb31f189034a954fe98ae10db6608d1a', 'api:device_heartbeat', '103.172.70.33', '2026-11-27 23:54:00', 1, '2026-11-27 23:54:26'),
('1c286b4291d0abfba46f6e2d199443e50331edf757ce31efe90aad219c98c97a', 'api:screenshot_attempt', '103.172.70.33', '2026-11-27 17:27:00', 2, '2026-11-27 17:27:31'),
('3fdd1dcb1596f6f2dfe758d3810882ed35840c20c5702f8f5e0e3babfa8ef2fb', 'api:chat_invite', '46.250.254.92', '2026-11-27 17:33:00', 3, '2026-11-27 17:33:24'),
('75c6e23fad0c76bcb45ff23cdfd54f57576afe1d091c0303b33493b4ebfb6890', 'api:chat_send', '114.12.13.120', '2026-11-27 22:41:00', 1, '2026-11-27 22:41:24'),
('7a81d26433150976798e72cc67d4e8e28d31019398d93f0a57d2934c9907959d', 'api:push_subscribe', '103.172.70.33', '2026-11-27 22:45:00', 1, '2026-11-27 22:47:41'),
('a4fbb3ac885b7f6b50ab735b7eff00ab7e3016a43dd3201d052158580c984c5a', 'api:chat_read', '114.12.13.120', '2026-11-27 22:43:00', 3, '2026-11-27 22:43:48'),
('b41131ed57057d00962a766cecea76a1457f0efbafb3ce679be991c1e2c1df1a', 'api:chat_resume', '114.12.13.120', '2026-11-27 22:41:00', 1, '2026-11-27 22:41:32'),
('b89da2504e4d1ebe98a508e4dd4a9b6320bb6cb7add56bd6d0fe488d523da228', 'api:device_heartbeat', '114.12.13.120', '2026-11-27 22:44:00', 1, '2026-11-27 22:44:12'),
('cc5b621eb5436721d78eeb6988e540dc8ab658eb49a5b0c566a52278c0cd8bc3', 'api:device_heartbeat', '46.250.254.92', '2026-11-27 17:33:00', 1, '2026-11-27 17:33:12'),
('d186ad1fb22082cd42896c5542d206de85d9ce08ac65d3003dff4186f6f5dce1', 'api:chat_poll', '114.12.13.120', '2026-11-27 22:44:00', 1, '2026-11-27 22:44:12'),
('d42172712cbdafb6cb2bb7b155906f888e76f5f40c003bb543322525c982f513', 'api:chat_start', '114.12.13.120', '2026-11-27 22:40:00', 1, '2026-11-27 22:41:12'),
('d87cd8ddfea5c5dfd920c4aed97bb07906cf282e039779b8311cf8f21a87131b', 'api:chat_typing', '114.12.13.120', '2026-11-27 22:41:00', 3, '2026-11-27 22:41:22'),
('e9de8e4e43ad8aeb1c50c5d0cad170bb68b94a59f911f2287e88a7af330ddc37', 'api:chat_invite', '103.172.70.33', '2026-11-27 23:54:00', 1, '2026-11-27 23:54:26'),
('ecdbcaa648256096b6a525a0d60a4327c76d8cba603d880c541c2273da097445', 'api:chat_invite', '17.166.235.134', '2026-11-27 23:13:00', 1, '2026-11-27 23:13:56'),
('f56620d549a8291710a36158d08f653de8bec8c291d1ffccd60082d9b36b04fd', 'api:chat_invite', '114.12.13.120', '2026-11-27 22:44:00', 1, '2026-11-27 22:44:12');

-- --------------------------------------------------------

--
-- Table structure for table `residents`
--

CREATE TABLE `residents` (
  `id` int(10) UNSIGNED NOT NULL,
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
  `dusun_id` int(10) UNSIGNED DEFAULT NULL,
  `rw_id` int(10) UNSIGNED DEFAULT NULL,
  `rt_id` int(10) UNSIGNED DEFAULT NULL,
  `status_penduduk` enum('hidup','meninggal','pindah','tidak_aktif') NOT NULL DEFAULT 'hidup',
  `no_hp` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'super-admin', 'Akses penuh seluruh sistem', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(2, 'Admin Desa', 'admin-desa', 'Mengelola hampir seluruh konten desa', '2026-07-08 22:07:33', '2026-07-26 17:56:42'),
(3, 'Pemdes', 'operator-penduduk', 'Mengelola data penduduk, keluarga, wilayah', '2026-07-08 22:07:33', '2026-07-26 17:54:37'),
(4, 'Operator Berita', 'operator-berita', 'Mengelola berita, pengumuman, agenda', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(5, 'Operator Layanan', 'operator-layanan', 'Mengelola layanan & pengaduan', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(6, 'Operator Keuangan', 'operator-keuangan', 'Mengelola transparansi & dokumen', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(7, 'Operator Galeri', 'operator-galeri', 'Mengelola galeri & album', '2026-07-08 22:07:33', '2026-07-08 22:07:33'),
(8, 'Viewer', 'viewer', 'Hanya melihat dashboard', '2026-07-08 22:07:33', '2026-07-08 22:07:33');

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `role_id` int(10) UNSIGNED NOT NULL,
  `permission_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`role_id`, `permission_id`) VALUES
(2, 1),
(2, 2),
(2, 3),
(2, 4),
(2, 5),
(2, 6),
(2, 7),
(2, 8),
(2, 9),
(2, 10),
(2, 11),
(2, 12),
(2, 13),
(2, 15),
(2, 16),
(2, 721),
(2, 722),
(2, 723),
(2, 724),
(2, 845);

-- --------------------------------------------------------

--
-- Table structure for table `screenshot_attempts`
--

CREATE TABLE `screenshot_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `path` varchar(255) DEFAULT NULL,
  `method` varchar(30) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `device` varchar(20) DEFAULT NULL,
  `browser` varchar(30) DEFAULT NULL,
  `os` varchar(30) DEFAULT NULL,
  `country` varchar(80) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `screenshot_attempts`
--

INSERT INTO `screenshot_attempts` (`id`, `ip_address`, `path`, `method`, `user_agent`, `device`, `browser`, `os`, `country`, `city`, `created_at`) VALUES
(1, '103.172.70.33', '/profil', 'Quick-visibility (760ms)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'desktop', 'Chrome', 'Windows', NULL, NULL, '2026-11-27 16:58:02'),
(2, '103.172.70.33', '/profil', 'Quick-blur (1333ms)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'desktop', 'Chrome', 'Windows', NULL, NULL, '2026-11-27 16:58:05'),
(3, '103.172.70.33', '/profil', 'Quick-visibility (1136ms)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'desktop', 'Chrome', 'Windows', NULL, NULL, '2026-11-27 16:58:07'),
(4, '103.172.70.33', '/', 'Quick-visibility (1244ms)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'desktop', 'Chrome', 'Windows', NULL, NULL, '2026-11-27 17:01:13'),
(5, '103.172.70.33', '/', 'Quick-visibility (1160ms)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'desktop', 'Chrome', 'Windows', NULL, NULL, '2026-11-27 17:03:59'),
(6, '103.172.70.33', '/', 'Quick-visibility (1250ms)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'desktop', 'Chrome', 'Windows', NULL, NULL, '2026-11-27 17:15:20'),
(7, '103.172.70.33', '/', 'Quick-blur (117ms)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'desktop', 'Chrome', 'Windows', NULL, NULL, '2026-11-27 17:24:15'),
(8, '103.172.70.33', '/', 'Quick-blur (910ms)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'desktop', 'Chrome', 'Windows', NULL, NULL, '2026-11-27 17:24:42'),
(9, '103.172.70.33', '/', 'Quick-blur (127ms)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'desktop', 'Chrome', 'Windows', NULL, NULL, '2026-11-27 17:26:16'),
(10, '103.172.70.33', '/', 'Quick-blur (87ms)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'desktop', 'Chrome', 'Windows', NULL, NULL, '2026-11-27 17:27:21'),
(11, '103.172.70.33', '/', 'Quick-visibility (832ms)', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'desktop', 'Chrome', 'Windows', NULL, NULL, '2026-11-27 17:27:31');

-- --------------------------------------------------------

--
-- Table structure for table `screenshot_chat_targets`
--

CREATE TABLE `screenshot_chat_targets` (
  `attempt_id` bigint(20) UNSIGNED NOT NULL,
  `session_key` char(64) NOT NULL,
  `visitor_token` char(64) DEFAULT NULL,
  `ip_address` varchar(45) NOT NULL,
  `room_id` char(36) DEFAULT NULL,
  `invite_pending` tinyint(1) NOT NULL DEFAULT 0,
  `claimed_at` datetime DEFAULT NULL,
  `last_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `screenshot_chat_targets`
--

INSERT INTO `screenshot_chat_targets` (`attempt_id`, `session_key`, `visitor_token`, `ip_address`, `room_id`, `invite_pending`, `claimed_at`, `last_seen_at`, `created_at`, `updated_at`) VALUES
(1, '8e0b6f1f897f182b7f08cccf5b9f5ddb35c962976a7d0bf2cea9e2b00a4781db', '4f4a5d026493080901d70655bddc06d11448c5d765f5317fbf5a98658f4917be', '103.172.70.33', NULL, 0, NULL, '2026-11-27 16:58:02', '2026-11-27 16:58:02', '2026-11-27 16:58:02'),
(2, '8e0b6f1f897f182b7f08cccf5b9f5ddb35c962976a7d0bf2cea9e2b00a4781db', '4f4a5d026493080901d70655bddc06d11448c5d765f5317fbf5a98658f4917be', '103.172.70.33', NULL, 0, NULL, '2026-11-27 16:58:05', '2026-11-27 16:58:05', '2026-11-27 16:58:05'),
(3, '8e0b6f1f897f182b7f08cccf5b9f5ddb35c962976a7d0bf2cea9e2b00a4781db', '4f4a5d026493080901d70655bddc06d11448c5d765f5317fbf5a98658f4917be', '103.172.70.33', NULL, 0, NULL, '2026-11-27 16:58:07', '2026-11-27 16:58:07', '2026-11-27 16:58:07'),
(4, '8e0b6f1f897f182b7f08cccf5b9f5ddb35c962976a7d0bf2cea9e2b00a4781db', '4f4a5d026493080901d70655bddc06d11448c5d765f5317fbf5a98658f4917be', '103.172.70.33', NULL, 0, NULL, '2026-11-27 17:01:13', '2026-11-27 17:01:13', '2026-11-27 17:01:13'),
(5, '8e0b6f1f897f182b7f08cccf5b9f5ddb35c962976a7d0bf2cea9e2b00a4781db', '4f4a5d026493080901d70655bddc06d11448c5d765f5317fbf5a98658f4917be', '103.172.70.33', NULL, 0, NULL, '2026-11-27 17:03:59', '2026-11-27 17:03:59', '2026-11-27 17:03:59'),
(6, '8e0b6f1f897f182b7f08cccf5b9f5ddb35c962976a7d0bf2cea9e2b00a4781db', '4f4a5d026493080901d70655bddc06d11448c5d765f5317fbf5a98658f4917be', '103.172.70.33', NULL, 0, NULL, '2026-11-27 17:15:20', '2026-11-27 17:15:20', '2026-11-27 17:15:20'),
(7, '8e0b6f1f897f182b7f08cccf5b9f5ddb35c962976a7d0bf2cea9e2b00a4781db', '4f4a5d026493080901d70655bddc06d11448c5d765f5317fbf5a98658f4917be', '103.172.70.33', NULL, 0, NULL, '2026-11-27 17:24:15', '2026-11-27 17:24:15', '2026-11-27 17:24:15'),
(8, '8e0b6f1f897f182b7f08cccf5b9f5ddb35c962976a7d0bf2cea9e2b00a4781db', '4f4a5d026493080901d70655bddc06d11448c5d765f5317fbf5a98658f4917be', '103.172.70.33', NULL, 0, NULL, '2026-11-27 17:24:42', '2026-11-27 17:24:42', '2026-11-27 17:24:42'),
(9, '8e0b6f1f897f182b7f08cccf5b9f5ddb35c962976a7d0bf2cea9e2b00a4781db', '4f4a5d026493080901d70655bddc06d11448c5d765f5317fbf5a98658f4917be', '103.172.70.33', NULL, 0, NULL, '2026-11-27 17:26:16', '2026-11-27 17:26:16', '2026-11-27 17:26:16'),
(10, '8e0b6f1f897f182b7f08cccf5b9f5ddb35c962976a7d0bf2cea9e2b00a4781db', '4f4a5d026493080901d70655bddc06d11448c5d765f5317fbf5a98658f4917be', '103.172.70.33', NULL, 0, NULL, '2026-11-27 17:27:21', '2026-11-27 17:27:21', '2026-11-27 17:27:21'),
(11, '8e0b6f1f897f182b7f08cccf5b9f5ddb35c962976a7d0bf2cea9e2b00a4781db', '4f4a5d026493080901d70655bddc06d11448c5d765f5317fbf5a98658f4917be', '103.172.70.33', NULL, 0, NULL, '2026-11-27 17:27:31', '2026-11-27 17:27:31', '2026-11-27 17:27:31');

-- --------------------------------------------------------

--
-- Table structure for table `sdgs_scores`
--

CREATE TABLE `sdgs_scores` (
  `id` int(10) UNSIGNED NOT NULL,
  `goal_number` tinyint(3) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `color` varchar(10) NOT NULL DEFAULT '#12649e',
  `icon` varchar(60) DEFAULT 'bi-globe-asia-australia',
  `score` decimal(5,2) NOT NULL DEFAULT 0.00,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `security_rate_limits`
--

CREATE TABLE `security_rate_limits` (
  `bucket_hash` char(64) NOT NULL,
  `hit_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `reset_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `description` mediumtext DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `flow` text DEFAULT NULL,
  `duration` varchar(80) DEFAULT NULL,
  `fee` varchar(80) DEFAULT NULL,
  `template` mediumtext DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `name`, `slug`, `description`, `requirements`, `flow`, `duration`, `fee`, `template`, `is_active`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Surat Keterangan Domisili', 'surat-keterangan-domisili', '<p>Surat keterangan yang menyatakan bahwa seseorang benar berdomisili di wilayah desa.</p>', 'Fotokopi KTP\nFotokopi KK\nSurat pengantar RT/RW', 'Ajukan permohonan online atau datang ke kantor desa\nVerifikasi berkas oleh petugas\nPenandatanganan oleh kepala desa\nSurat selesai dan dapat diambil', '1 hari kerja', 'Gratis', 'SURAT KETERANGAN DOMISILI\n\nYang bertanda tangan di bawah ini Kepala Desa, menerangkan bahwa:\n\nNama : {nama}\nNIK : {nik}\nAlamat : {alamat}\n\nAdalah benar warga yang berdomisili di wilayah kami. Surat ini dibuat untuk keperluan: {keperluan}.\n\nNomor Surat: {nomor_surat}\nTanggal: {tanggal}', 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(2, 'Surat Keterangan Usaha', 'surat-keterangan-usaha', '<p>Surat keterangan bagi warga yang memiliki usaha untuk keperluan permodalan atau perizinan.</p>', 'Fotokopi KTP\nFotokopi KK\nSurat pengantar RT/RW\nFoto tempat usaha', 'Ajukan permohonan\nVerifikasi dan survei singkat\nPenandatanganan\nSurat selesai', '1-2 hari kerja', 'Gratis', 'SURAT KETERANGAN USAHA\n\nYang bertanda tangan di bawah ini Kepala Desa, menerangkan bahwa:\n\nNama : {nama}\nNIK : {nik}\nAlamat : {alamat}\n\nAdalah benar memiliki usaha sebagaimana keperluan: {keperluan}.\n\nNomor Surat: {nomor_surat}\nTanggal: {tanggal}', 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(3, 'Surat Pengantar KTP', 'surat-pengantar-ktp', '<p>Surat pengantar untuk pembuatan atau perpanjangan KTP elektronik.</p>', 'Fotokopi KK\nSurat pengantar RT/RW', 'Ajukan permohonan\nVerifikasi data kependudukan\nSurat selesai', '1 hari kerja', 'Gratis', NULL, 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(4, 'Surat Pengantar KK', 'surat-pengantar-kk', '<p>Surat pengantar pembuatan atau perubahan Kartu Keluarga.</p>', 'Fotokopi KTP\nKK lama (jika perubahan)\nSurat pengantar RT/RW\nBuku nikah (jika KK baru)', 'Ajukan permohonan\nVerifikasi data\nSurat selesai', '1 hari kerja', 'Gratis', NULL, 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(5, 'Surat Keterangan Tidak Mampu', 'surat-keterangan-tidak-mampu', '<p>Surat keterangan untuk keperluan beasiswa, keringanan biaya kesehatan, dan bantuan sosial.</p>', 'Fotokopi KTP\nFotokopi KK\nSurat pengantar RT/RW', 'Ajukan permohonan\nVerifikasi kondisi oleh petugas\nPenandatanganan\nSurat selesai', '1-2 hari kerja', 'Gratis', 'SURAT KETERANGAN TIDAK MAMPU\n\nYang bertanda tangan di bawah ini Kepala Desa, menerangkan bahwa:\n\nNama : {nama}\nNIK : {nik}\nAlamat : {alamat}\n\nAdalah benar warga kami yang tergolong keluarga kurang mampu. Surat dibuat untuk keperluan: {keperluan}.\n\nNomor Surat: {nomor_surat}\nTanggal: {tanggal}', 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(6, 'Surat Keterangan Kelahiran', 'surat-keterangan-kelahiran', '<p>Surat keterangan kelahiran sebagai dasar pengurusan akta kelahiran.</p>', 'Surat keterangan lahir dari bidan/RS\nFotokopi KTP orang tua\nFotokopi KK\nFotokopi buku nikah', 'Ajukan permohonan\nVerifikasi berkas\nSurat selesai', '1 hari kerja', 'Gratis', NULL, 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(7, 'Surat Keterangan Kematian', 'surat-keterangan-kematian', '<p>Surat keterangan kematian untuk pengurusan akta kematian dan administrasi lainnya.</p>', 'Surat keterangan dari RS/pernyataan keluarga\nFotokopi KTP almarhum\nFotokopi KK', 'Ajukan permohonan\nVerifikasi\nSurat selesai', '1 hari kerja', 'Gratis', NULL, 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(8, 'Surat Keterangan Pindah', 'surat-keterangan-pindah', '<p>Surat pengantar pindah domisili keluar wilayah desa.</p>', 'Fotokopi KTP\nFotokopi KK\nSurat pengantar RT/RW', 'Ajukan permohonan\nVerifikasi\nSurat selesai', '1 hari kerja', 'Gratis', NULL, 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(9, 'Surat Keterangan Belum Menikah', 'surat-keterangan-belum-menikah', '<p>Surat keterangan status belum menikah untuk berbagai keperluan.</p>', 'Fotokopi KTP\nFotokopi KK\nSurat pengantar RT/RW\nMaterai', 'Ajukan permohonan\nVerifikasi\nSurat selesai', '1 hari kerja', 'Gratis', NULL, 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(10, 'Surat Pengantar Nikah', 'surat-pengantar-nikah', '<p>Surat pengantar nikah (N1-N4) untuk pendaftaran ke KUA.</p>', 'Fotokopi KTP calon pengantin\nFotokopi KK\nSurat pengantar RT/RW\nPas foto', 'Ajukan permohonan\nVerifikasi data\nSurat selesai', '1 hari kerja', 'Gratis', NULL, 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(11, 'Surat Keterangan Ahli Waris', 'surat-keterangan-ahli-waris', '<p>Surat keterangan ahli waris untuk pengurusan harta peninggalan.</p>', 'Fotokopi KTP seluruh ahli waris\nFotokopi KK\nSurat kematian\nSaksi 2 orang', 'Ajukan permohonan\nVerifikasi dan musyawarah keluarga\nPenandatanganan saksi & kepala desa\nSurat selesai', '2-3 hari kerja', 'Gratis', NULL, 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(12, 'Surat Keterangan Kehilangan', 'surat-keterangan-kehilangan', '<p>Surat keterangan kehilangan dokumen atau barang.</p>', 'Fotokopi KTP\nKronologi kehilangan', 'Ajukan permohonan\nVerifikasi\nSurat selesai', '1 hari kerja', 'Gratis', NULL, 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL),
(13, 'Surat Pengantar Lainnya', 'surat-pengantar-lainnya', '<p>Surat pengantar untuk keperluan lain yang membutuhkan pengantar desa.</p>', 'Fotokopi KTP\nFotokopi KK\nSurat pengantar RT/RW', 'Ajukan permohonan\nVerifikasi\nSurat selesai', '1 hari kerja', 'Gratis', NULL, 1, NULL, '2026-07-08 22:07:33', '2026-07-08 22:07:33', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `service_requests`
--

CREATE TABLE `service_requests` (
  `id` int(10) UNSIGNED NOT NULL,
  `ticket` varchar(30) NOT NULL,
  `service_id` int(10) UNSIGNED NOT NULL,
  `nik` char(16) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `keperluan` text DEFAULT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `status` enum('baru','diproses','selesai','ditolak') NOT NULL DEFAULT 'baru',
  `admin_note` text DEFAULT NULL,
  `letter_number` varchar(80) DEFAULT NULL,
  `processed_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `service_requirements`
--

CREATE TABLE `service_requirements` (
  `id` int(10) UNSIGNED NOT NULL,
  `service_id` int(10) UNSIGNED NOT NULL,
  `requirement` varchar(255) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`id`, `setting_key`, `setting_value`, `created_at`, `updated_at`) VALUES
(1, 'village_name', 'Desa Sambi', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(2, 'village_tagline', 'Pusat Informasi & Pelayanan Digital Desa🏡.', '2026-11-27 15:43:59', '2026-11-27 17:27:40'),
(3, 'village_description', 'Website resmi Pemerintah Desa Sambi. Portal informasi, layanan administrasi, transparansi anggaran, dan aspirasi masyarakat desa.', '2026-11-27 15:43:59', '2026-11-27 17:23:01'),
(4, 'address', 'Bulu, Desa Sambi, Kec. Sambirejo, Kabupaten Sragen, Jawa Tengah 57293', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(5, 'kecamatan', 'Sambirejo', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(6, 'kabupaten', 'Sragen', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(7, 'provinsi', 'Jawa Tengah', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(8, 'kode_pos', '57293', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(9, 'phone', '082112578358', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(10, 'whatsapp', '082112578258', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(11, 'email', 'desasambi123@gmail.com', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(12, 'jam_pelayanan', 'Senin - Jumat: 08.00 - 15.00 WIB', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(13, 'logo', 'branding/20261127-cea3611216a03a04.png', '2026-11-27 15:43:59', '2026-11-27 16:53:53'),
(14, 'favicon', 'branding/20261127-b902d9f572d16e2e.png', '2026-11-27 15:43:59', '2026-11-27 16:57:56'),
(15, 'hero_image', 'branding/20260708-911778bce64acb13.jpg', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(16, 'map_lat', '-7.489915026598839', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(17, 'map_lng', '111.11921988867786', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(18, 'map_zoom', '14', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(19, 'facebook', 'https://www.facebook.com/pemdes.sambi', '2026-11-27 15:43:59', '2026-11-27 17:37:08'),
(20, 'instagram', 'https://www.instagram.com/pemdes_sambi', '2026-11-27 15:43:59', '2026-11-27 17:37:08'),
(21, 'youtube', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(22, 'twitter', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(23, 'tiktok', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(24, 'kepala_desa_nama', 'Kresna', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(25, 'kepala_desa_foto', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(26, 'sambutan', 'Assalamualaikum warahmatullahi wabarakatuh. Selamat datang di website resmi Desa Sambi. Website ini kami hadirkan sebagai wujud keterbukaan informasi publik serta untuk mempermudah pelayanan administrasi bagi seluruh warga masyarakat Desa Sambi. Mari bersama membangun desa yang maju, transparan, dan sejahtera.', '2026-11-27 15:43:59', '2026-11-27 17:00:33'),
(27, 'luas_wilayah', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(28, 'primary_color', '#3d9bff', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(29, 'secondary_color', '#1486ff', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(30, 'accent_color', '#e8b44c', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(31, 'font_heading', 'Nunito', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(32, 'font_body', 'Nunito', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(33, 'layout_style', '3d-premium', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(34, 'card_radius', '18', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(35, 'button_style', 'pill', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(36, 'navbar_style', 'glass', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(37, 'footer_style', 'light', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(38, 'default_theme', 'light', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(39, 'photo_protection', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(40, 'photo_watermark', '0', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(41, 'watermark_text', 'Desa Sambi', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(42, 'home_sections', 'stats,sambutan,perangkat,pengumuman,agenda,layanan,banner,galeri,umkm,potensi,transparansi,berita,social,peta', '2026-11-27 15:43:59', '2026-11-27 17:37:08'),
(43, 'comments_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(44, 'comment_moderation', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(45, 'music_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(46, 'meta_title', 'Desa Sambi - Website Resmi Pemerintah Desa', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(47, 'meta_description', 'Website resmi Desa Sambi, Kabupaten Sragen. Informasi, layanan administrasi, dan transparansi desa.', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(48, 'og_image', 'branding/20261127-cd5cfe451a97ad04.webp', '2026-11-27 15:43:59', '2026-11-27 16:58:45'),
(49, 'bgfx_enabled', '0', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(50, 'bgfx_density', 'rendah', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(51, 'screenshot_protection', '0', '2026-11-27 15:43:59', '2026-11-27 17:43:47'),
(52, 'hero_video_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(53, 'hero_video', 'video/20261122-5abc62e7bb525b56.mp4', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(54, 'livechat_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(55, 'livechat_wa_notify', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(56, 'screenshot_mode', 'normal', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(57, 'webnotif_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(58, 'webnotif_berita', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(59, 'webnotif_pengumuman', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(60, 'webnotif_agenda', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(61, 'webnotif_limit', '3', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(62, 'webnotif_popup', '0', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(63, 'webnotif_popup_important', '0', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(64, 'asset_version', '1795776234', '2026-11-27 15:43:59', '2026-11-27 17:43:54'),
(65, 'vapid_public', 'BPgpnEA4Wc20JKlpf1LjuzCSkKy06ATjS7vKGxZs8Gs4OjYxGgheSbDd657q4XfD_elQWiJm9NvrkLm6nn9jEDg', '2026-11-27 15:43:59', '2026-11-27 15:48:35'),
(66, 'vapid_private', '-----BEGIN PRIVATE KEY-----\nMIGHAgEAMBMGByqGSM49AgEGCCqGSM49AwEHBG0wawIBAQQg9Ldw94+Y1k3kflSw\nN58JI4j9RwoGEolg7ATE3dZ9UnuhRANCAAT4KZxAOFnNtCSpaX9S47swkpCstOgE\n40u7yhsWbPBrODo2MRoIXkmw3eue6uF3w/3pUFoiZvTb65C5up5/YxA4\n-----END PRIVATE KEY-----\n', '2026-11-27 15:43:59', '2026-11-27 15:48:35'),
(67, 'fonnte_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 16:02:57'),
(68, 'fonnte_token', 'y6uvFhe2X9c6NjkGMqPk', '2026-11-27 15:43:59', '2026-11-27 16:02:57'),
(69, 'wa_admin_number', '085701919766', '2026-11-27 15:43:59', '2026-11-27 16:02:57'),
(70, 'wa_notify_applicant', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(71, 'wa_notify_admin', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(72, 'feedback_enabled', '0', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(73, 'feedback_delay_seconds', '120', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(74, 'feedback_intro', 'Bantu kami memperbaiki layanan desa dengan mengisi survei singkat berikut. Terima kasih!', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(75, 'music_url', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(76, 'music_button_visible', '0', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(77, 'music_autoplay', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(78, 'screenshot_wa_notify', '0', '2026-11-27 15:43:59', '2026-11-27 17:43:47'),
(79, 'screenshot_wa_threshold', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(80, 'hero_style', 'classic', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(81, 'hero_elements', 'stars,clouds,birds,hills,fireflies,badge,tagline,buttons', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(82, 'hero_buttons', 'profil,layanan,berita,pengaduan,statistik,galeri,idm,transparansi,galeri', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(83, 'pwa_name', 'Desa Sambi', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(84, 'pwa_short_name', 'Desa Sambi', '2026-11-27 15:43:59', '2026-11-27 17:59:49'),
(85, 'pwa_description', 'Pusat Informasi & Pelayanan Digital Desa🏡.', '2026-11-27 15:43:59', '2026-11-27 17:58:22'),
(86, 'pwa_theme_color', '#3d9bff', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(87, 'pwa_bg_color', '#ffffff', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(88, 'pwa_icon_192', 'pwa/20261127-0b3d64632b11affc.png', '2026-11-27 15:43:59', '2026-11-27 17:58:23'),
(89, 'pwa_icon_512', 'pwa/20261127-96bdaa0eb9f737c5.png', '2026-11-27 15:43:59', '2026-11-27 17:58:23'),
(90, 'button_color', '#64748b', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(91, 'verify_color', '#00d688', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(92, 'face_login_enabled', '0', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(93, 'home_social_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(94, 'home_social_title', 'Media Sosial Desa', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(95, 'home_social_items', 'https://www.instagram.com/p/DGM1DslyOq0/?utm_source=ig_web_copy_link&gwpx=MzRlODBiNWFlZA==&avpt=MzRlODBiNWFlZA==', '2026-11-27 15:43:59', '2026-11-27 17:39:16'),
(96, 'verify_icon', 'bi-shield-check', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(97, 'verify_logo', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(98, 'button_floating_color', '#64748b', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(99, 'btn_hero_primary_color', '#e8b44c', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(100, 'btn_section_cta_color', '#0284c7', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(101, 'btn_livechat_color', '#0f766e', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(102, 'btn_feedback_color', '#7c3aed', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(103, 'btn_backtotop_color', '#e8b44c', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(104, 'btn_bell_color', '#ea580c', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(105, 'btn_notif_toast_color', '#0284c7', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(106, 'btn_install_color', '#16a34a', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(107, 'livechat_message_limit', '15', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(108, 'livechat_rate_minutes', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(109, 'entertainment_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(110, 'entertainment_quiz_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(111, 'entertainment_memory_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(112, 'entertainment_puzzle_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(113, 'entertainment_wheel_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(114, 'entertainment_leaderboard_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(115, 'entertainment_retention', 'permanent', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(116, 'entertainment_activity_points_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(117, 'entertainment_poll_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(118, 'entertainment_story_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(119, 'entertainment_facts_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(120, 'entertainment_profile_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(121, 'entertainment_daily_box_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(122, 'population_sync_version', '20260726_population_crud_v1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(123, 'performance_schema_version', '2026.07.27-2', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(124, 'face_descriptor_encryption_version', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(125, 'maintenance_mode', '0', '2026-11-27 15:43:59', '2026-11-27 22:40:49'),
(126, 'maintenance_message', 'Halaman ini sedang dalam pengembangan sistem. Terima kasih atas kesabaran dan dukungan Anda untuk kemajuan digitalisasi Desa Sambi.', '2026-11-27 15:43:59', '2026-11-27 17:48:36'),
(127, 'maintenance_until', 'Dalam proses penyelesaian', '2026-11-27 15:43:59', '2026-11-27 17:48:36'),
(128, 'wa_route_chat', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(129, 'wa_route_surat', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(130, 'wa_route_aduan', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(131, 'wa_route_kontak', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(132, 'wa_route_feedback', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(133, 'wa_route_keamanan', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(134, 'hero_layer_sky', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(135, 'hero_layer_hills', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(136, 'hero_layer_village', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(137, 'hero_diorama_image', '', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(138, 'siaga_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(139, 'siaga_label', 'Kontak Darurat', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(140, 'btn_siaga_color', '#dc2626', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(141, 'home_banner_enabled', '1', '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(146, 'livechat_schema_version', '2', '2026-11-27 15:48:39', '2026-11-27 15:48:39'),
(324, 'entertainment_schema_version', '6', '2026-11-27 17:04:40', '2026-11-27 17:04:40');

-- --------------------------------------------------------

--
-- Table structure for table `sotk_items`
--

CREATE TABLE `sotk_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(150) NOT NULL,
  `jabatan` varchar(150) NOT NULL,
  `parent_id` int(10) UNSIGNED DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `level` tinyint(3) UNSIGNED NOT NULL DEFAULT 3,
  `sort_order` int(11) NOT NULL DEFAULT 99,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `deleted_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `stunting_data`
--

CREATE TABLE `stunting_data` (
  `id` bigint(20) UNSIGNED NOT NULL,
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
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `umkm_products`
--

CREATE TABLE `umkm_products` (
  `id` int(10) UNSIGNED NOT NULL,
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
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `username` varchar(60) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role_id` int(10) UNSIGNED NOT NULL DEFAULT 8,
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
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `email`, `password`, `role_id`, `phone`, `photo`, `is_active`, `must_change_password`, `remember_token`, `reset_token`, `reset_expires`, `failed_attempts`, `locked_until`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 'Arko Yodha', 'arko', 'cloczkingsz@gmail.com', '$2y$10$V7vY.cEVrobPnyESfAqASu/Q0MkbDGzZZ0G88vn1hGuu61wXPwz/m', 1, '6282112578358', NULL, 1, 0, '74a785a2f0d168ec7c7ed67b1d54265ee64060149bcd46b61d42202f3946b58e', NULL, NULL, 0, NULL, '2026-11-27 22:40:43', '2026-11-27 15:29:23', '2026-11-27 22:40:43');

-- --------------------------------------------------------

--
-- Table structure for table `user_permissions`
--

CREATE TABLE `user_permissions` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `permission_id` int(10) UNSIGNED NOT NULL,
  `effect` enum('allow','deny') NOT NULL DEFAULT 'allow',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_roles`
--

CREATE TABLE `user_roles` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `role_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_roles`
--

INSERT INTO `user_roles` (`user_id`, `role_id`) VALUES
(1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `village_officials`
--

CREATE TABLE `village_officials` (
  `id` int(10) UNSIGNED NOT NULL,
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
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `village_officials`
--

INSERT INTO `village_officials` (`id`, `nama`, `jabatan`, `kategori`, `foto`, `pendidikan`, `masa_jabatan`, `kontak`, `tugas`, `sort_order`, `is_active`, `show_on_home`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Kresna', 'Kepala Desa', 'pemerintah', NULL, NULL, NULL, NULL, NULL, 1, 1, 1, '2026-11-27 15:29:23', '2026-11-27 15:29:23', NULL),
(2, 'Nama Sekretaris Desa', 'Sekretaris Desa', 'pemerintah', NULL, NULL, NULL, NULL, NULL, 2, 1, 1, '2026-11-27 15:29:23', '2026-11-27 15:29:23', NULL),
(3, 'Nama Kaur Keuangan', 'Kaur Keuangan', 'pemerintah', NULL, NULL, NULL, NULL, NULL, 3, 1, 1, '2026-11-27 15:29:23', '2026-11-27 15:29:23', NULL),
(4, 'Nama Kasi Pemerintahan', 'Kasi Pemerintahan', 'pemerintah', NULL, NULL, NULL, NULL, NULL, 4, 1, 0, '2026-11-27 15:29:23', '2026-11-27 15:29:23', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `village_potentials`
--

CREATE TABLE `village_potentials` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `category` varchar(30) NOT NULL DEFAULT 'lainnya',
  `description` mediumtext DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `village_profiles`
--

CREATE TABLE `village_profiles` (
  `id` int(10) UNSIGNED NOT NULL,
  `section_key` varchar(60) NOT NULL,
  `title` varchar(200) NOT NULL,
  `content` mediumtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `updated_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `village_profiles`
--

INSERT INTO `village_profiles` (`id`, `section_key`, `title`, `content`, `image`, `sort_order`, `updated_by`, `created_at`, `updated_at`) VALUES
(1, 'sejarah', 'Sejarah Desa', '<p>Tuliskan informasi sejarah desa Desa Sambi di sini. (Teks contoh — ubah melalui menu Profil Desa.)</p>', NULL, 1, NULL, '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(2, 'visi', 'Visi', '<p>Tuliskan informasi visi Desa Sambi di sini. (Teks contoh — ubah melalui menu Profil Desa.)</p>', NULL, 2, NULL, '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(3, 'misi', 'Misi', '<p>Tuliskan informasi misi Desa Sambi di sini. (Teks contoh — ubah melalui menu Profil Desa.)</p>', NULL, 3, NULL, '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(4, 'wilayah_administratif', 'Wilayah Administratif', '<p>Tuliskan informasi wilayah administratif Desa Sambi di sini. (Teks contoh — ubah melalui menu Profil Desa.)</p>', NULL, 4, NULL, '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(5, 'batas_wilayah', 'Batas Wilayah', '<p>Tuliskan informasi batas wilayah Desa Sambi di sini. (Teks contoh — ubah melalui menu Profil Desa.)</p>', NULL, 5, NULL, '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(6, 'demografi', 'Demografi Umum', '<p>Tuliskan informasi demografi umum Desa Sambi di sini. (Teks contoh — ubah melalui menu Profil Desa.)</p>', NULL, 6, NULL, '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(7, 'sarana_prasarana', 'Sarana dan Prasarana', '<p>Tuliskan informasi sarana dan prasarana Desa Sambi di sini. (Teks contoh — ubah melalui menu Profil Desa.)</p>', NULL, 7, NULL, '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(8, 'lembaga_desa', 'Lembaga Desa', '<p>Tuliskan informasi lembaga desa Desa Sambi di sini. (Teks contoh — ubah melalui menu Profil Desa.)</p>', NULL, 8, NULL, '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(9, 'geografis', 'Kondisi Geografis', '<p>Tuliskan informasi kondisi geografis Desa Sambi di sini. (Teks contoh — ubah melalui menu Profil Desa.)</p>', NULL, 9, NULL, '2026-11-27 15:43:59', '2026-11-27 15:43:59'),
(10, 'sosial_ekonomi', 'Kondisi Sosial Ekonomi', '<p>Tuliskan informasi kondisi sosial ekonomi Desa Sambi di sini. (Teks contoh — ubah melalui menu Profil Desa.)</p>', NULL, 10, NULL, '2026-11-27 15:43:59', '2026-11-27 15:43:59');

-- --------------------------------------------------------

--
-- Table structure for table `visitor_devices`
--

CREATE TABLE `visitor_devices` (
  `id` bigint(20) UNSIGNED NOT NULL,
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
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `visitor_devices`
--

INSERT INTO `visitor_devices` (`id`, `token_hash`, `token_hint`, `session_key`, `ip_address`, `user_agent`, `device`, `browser`, `os`, `current_path`, `current_title`, `room_id`, `pending_invite`, `first_seen_at`, `last_seen_at`, `updated_at`) VALUES
(1, '354a2c5750c915f530c5f7c3d0ad0cf85e85186b94b4cc9d2dc954f8e3dd757f', '354a2c5750c9', '31d5db04fcde089c2337dc05caba380b089cd7dc4a934cc7e3066a26ad6cdd49', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'desktop', 'Chrome', 'Windows', '/', 'Desa Sambi - Website Resmi Pemerintah Desa', NULL, 0, '2026-11-27 15:48:39', '2026-11-27 19:10:41', '2026-11-27 19:10:41'),
(3, 'a1cde3b672b8427c5f4e67b5875575fb60eea95ca4c21957fc88252bc1fc71bb', 'a1cde3b672b8', '945eb710ed56e4843be5d1dd19d2f48470482c0f74bfbdec2f5edc67d6acab0c', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', 'hp', 'Safari', 'iOS', '/', 'Desa Sambi - Website Resmi Pemerintah Desa', NULL, 0, '2026-11-27 15:55:50', '2026-11-27 15:57:20', '2026-11-27 15:57:20'),
(8, '166244c561952e11619498cb4b5c825fa162bfb2ac0f449a2499026033ee730b', '166244c56195', 'a4f83dd674166ff199baeeb7ca79b62e1bca526990f57620dde6220eb99a3527', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', 'hp', 'Safari', 'iOS', '/', 'Desa Sambi - Website Resmi Pemerintah Desa', NULL, 0, '2026-11-27 16:00:49', '2026-11-27 16:02:58', '2026-11-27 16:02:58'),
(42, 'a8932b158795b69475ec1abaa05edcd6ea851ba06d97017d0f900bf3b4d456d1', 'a8932b158795', 'b8656ae3061d893ea7d3f09055b982bb0f6c57b4f52da77ed91538a8545de19f', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'desktop', 'Edge', 'Windows', '/', 'Desa Sambi - Website Resmi Pemerintah Desa', NULL, 0, '2026-11-27 17:07:50', '2026-11-27 17:15:24', '2026-11-27 17:15:24'),
(61, 'c60269ef3219f3e5d3ba8408bc8641a374502b62c9a2a02c19c7e05d5a39165d', 'c60269ef3219', '89512609e67fa3a48eaaeb793699ea4c368ba3623a60c9113291c45c9e1d77e4', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'desktop', 'Edge', 'Windows', '/', 'Desa Sambi - Website Resmi Pemerintah Desa', NULL, 0, '2026-11-27 17:16:17', '2026-11-27 17:16:17', '2026-11-27 17:16:17'),
(97, 'b838338db330a058fbdeba7a4f6b2cec4e21cf0d1d4a6b24961d54158bf71fea', 'b838338db330', '6078205253bf36376050a409cc9b14da40e5871d9548acf673d6471e0955036a', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', 'hp', 'Safari', 'iOS', '/', 'Desa Sambi - Website Resmi Pemerintah Desa', NULL, 0, '2026-11-27 17:28:59', '2026-11-27 17:29:59', '2026-11-27 17:29:59'),
(102, 'c4b402f22f94618cafed342f4af0b6d88e787397af58384c82be72867e4a3a82', 'c4b402f22f94', 'fea11708b8bb43aff9fc03eaa89c3db5781862ad2c4ea604bcb5a616cf868bb1', '46.250.254.92', 'Mozilla/5.0 (Linux; Android 7.0; Moto G (4)) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/94.0.4590.2 Mobile Safari/537.36 Chrome-Lighthouse', 'hp', 'Chrome', 'Android', '/', 'Desa Sambi - Website Resmi Pemerintah Desa', NULL, 0, '2026-11-27 17:33:12', '2026-11-27 17:33:12', '2026-11-27 17:33:12'),
(139, '26cf21025ecb223351325a466d7104b4b6b4df497e6a5e88e9af31ee8ae9516d', '26cf21025ecb', '9050070c43a59c229b6ca4161719d075dd11bb4c9535377f80de3325863c0d43', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', 'hp', 'Safari', 'iOS', '/', 'Desa Sambi - Website Resmi Pemerintah Desa', NULL, 0, '2026-11-27 17:59:02', '2026-11-27 22:49:41', '2026-11-27 22:49:41'),
(211, '6458da73739bc24aaaba08a83ab978c81391a77cfc4fcbca7712138fb7cc4001', '6458da73739b', 'a9a0125a8f9eefcaaef5a3ddbfbb091e197b80ef8b55cadb19700ff1e49c8b16', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'desktop', 'Edge', 'Windows', '/', 'Desa Sambi - Website Resmi Pemerintah Desa', NULL, 0, '2026-11-27 19:16:35', '2026-11-27 23:54:26', '2026-11-27 23:54:26'),
(217, '5d4b5b7e3dfe32f4d8dc8e9326366b9892c266e9f5ca2f6003741b5acef0697d', '5d4b5b7e3dfe', '1c6abcfbb32ecdb45e47d11e1a8a3b28425b937386a47fd261c75bdc713cd876', '114.12.13.120', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.2 Safari/605.1.15', 'desktop', 'Safari', 'macOS', '/', 'Desa Sambi - Website Resmi Pemerintah Desa', 'cbe4b573-5b8a-b53d10d8c965', 0, '2026-11-27 22:41:02', '2026-11-27 22:44:12', '2026-11-27 22:44:12');

-- --------------------------------------------------------

--
-- Table structure for table `visit_logs`
--

CREATE TABLE `visit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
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
  `visited_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `visit_logs`
--

INSERT INTO `visit_logs` (`id`, `path`, `ip_address`, `user_agent`, `referer`, `device`, `browser`, `os`, `language`, `is_unique`, `country`, `region_name`, `city`, `visited_at`) VALUES
(1, '/', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'Windows', 'id-ID', 1, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 15:48:35'),
(2, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'id-ID', 1, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 15:53:17'),
(3, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'id-ID', 0, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 15:55:49'),
(4, '/', '188.241.80.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/84.0.4147.89 Safari/537.36', NULL, 'desktop', 'Chrome', 'Windows', NULL, 1, 'China', 'Guangdong', 'Shenzhen', '2026-11-27 15:56:00'),
(5, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'id-ID', 1, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 16:00:14'),
(6, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'id-ID', 0, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 16:00:35'),
(7, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'id-ID', 0, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 16:00:56'),
(8, '/', '34.96.41.191', 'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0 Mobile Safari/537.36', NULL, 'hp', 'Chrome', 'Android', NULL, 1, 'Belgium', 'Brussels Capital', 'Brussels', '2026-11-27 16:06:00'),
(9, '/', '32.198.46.206', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.3 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'en-US', 1, 'United States', 'Virginia', 'Ashburn', '2026-11-27 16:12:01'),
(10, '/', '32.198.46.206', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7_8 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.0 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', NULL, 1, 'United States', 'Virginia', 'Ashburn', '2026-11-27 16:12:26'),
(11, '/', '34.96.52.13', 'Mozilla/5.0 (iPhone; CPU iPhone OS 17_2 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/120.0.6099.119 Version/17.2 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', NULL, 1, 'United States', 'Oregon', 'The Dalles', '2026-11-27 16:12:26'),
(12, '/', '98.80.98.139', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.2 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'en-US', 1, 'United States', 'Virginia', 'Ashburn', '2026-11-27 16:12:45'),
(13, '/', '98.80.98.139', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.2 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'en-US', 1, 'United States', 'Virginia', 'Ashburn', '2026-11-27 16:12:47'),
(14, '/', '95.164.232.98', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.2 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'en-US', 1, 'United States', 'New York', 'New York', '2026-11-27 16:12:48'),
(15, '/', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', NULL, 'desktop', 'Edge', 'Windows', 'en-US', 1, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 16:36:15'),
(16, '/', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', NULL, 'desktop', 'Edge', 'Windows', 'en-US', 0, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 16:49:05'),
(17, '/', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'Windows', 'id-ID', 1, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 16:52:09'),
(18, '/', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', NULL, 'desktop', 'Edge', 'Windows', 'en-US', 0, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 17:07:46'),
(19, '/', '103.172.70.33', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', NULL, 'desktop', 'Edge', 'Windows', 'en-US', 1, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 17:16:14'),
(20, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'id-ID', 1, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 17:28:42'),
(21, '/', '142.147.225.102', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', 'en-US', 1, 'United States', 'Texas', 'Dallas', '2026-11-27 17:31:36'),
(22, '/', '5.104.81.235', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', 'en-US', 1, 'Japan', 'Tokyo', 'Chiyoda City', '2026-11-27 17:31:38'),
(23, '/', '5.104.80.118', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, 'Japan', 'Tokyo', 'Chiyoda City', '2026-11-27 17:31:38'),
(24, '/', '5.104.80.101', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:31:40'),
(25, '/', '5.104.85.5', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', 'en-US', 1, NULL, NULL, NULL, '2026-11-27 17:31:40'),
(26, '/', '5.104.80.196', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:31:40'),
(27, '/', '5.104.80.196', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:31:41'),
(28, '/', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:31:48'),
(29, '/', '5.104.81.237', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:31:50'),
(30, '/', '5.104.81.237', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:32:20'),
(31, '/', '46.250.254.92', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/91.0.4469.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'Linux', 'en-US', 1, NULL, NULL, NULL, '2026-11-27 17:33:25'),
(32, '/layanan/cek', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:41'),
(33, '/berita/selamat-datang-di-website-resmi-desa-sambi', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:42'),
(34, '/layanan/surat-keterangan-pindah', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:42'),
(35, '/layanan/surat-keterangan-kematian', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:42'),
(36, '/layanan/surat-pengantar-kk', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:42'),
(37, '/layanan/surat-keterangan-tidak-mampu', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:42'),
(38, '/layanan/surat-keterangan-kelahiran', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:42'),
(39, '/layanan/surat-keterangan-domisili', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:43'),
(40, '/layanan/surat-pengantar-ktp', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:43'),
(41, '/layanan/surat-keterangan-usaha', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:43'),
(42, '/pengumuman/1', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:43'),
(43, '/hiburan', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:43'),
(44, '/kontak', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:44'),
(45, '/pengaduan', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:44'),
(46, '/stunting', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:44'),
(47, '/idm', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:44'),
(48, '/transparansi', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:44'),
(49, '/bansos', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:44'),
(50, '/sdgs', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:45'),
(51, '/umkm', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:45'),
(52, '/dokumen', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:45'),
(53, '/agenda', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:45'),
(54, '/galeri', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:45'),
(55, '/statistik', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:45'),
(56, '/sotk', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:46'),
(57, '/pengumuman', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:46'),
(58, '/berita', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:46'),
(59, '/layanan', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:46'),
(60, '/profil', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:46'),
(61, '/pemerintahan', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:46'),
(62, '/', '46.250.254.92', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', NULL, 1, NULL, NULL, NULL, '2026-11-27 17:33:46'),
(63, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'id-ID', 1, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 17:58:58'),
(64, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'id-ID', 0, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 17:59:52'),
(65, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'id-ID', 0, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 18:01:19'),
(66, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko)', 'https://sambi.my.id/sw.js?v=1795776234', 'hp', 'Lainnya', 'iOS', 'id-ID', 0, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 18:01:52'),
(67, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko)', 'https://sambi.my.id/sw.js?v=1795776234', 'hp', 'Lainnya', 'iOS', 'id-ID', 0, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 18:01:57'),
(68, '/', '5.104.85.5', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', 'en-US', 1, NULL, NULL, NULL, '2026-11-27 18:12:24'),
(69, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'id-ID', 1, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 18:16:30'),
(70, '/', '114.12.13.120', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.2 Safari/605.1.15', NULL, 'desktop', 'Safari', 'macOS', 'id-ID', 1, NULL, NULL, NULL, '2026-11-27 22:40:58'),
(71, '/', '114.12.13.120', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.2 Safari/605.1.15', 'https://sambi.my.id/sw.js?v=1795776234', 'desktop', 'Safari', 'macOS', 'id-ID', 0, NULL, NULL, NULL, '2026-11-27 22:41:27'),
(72, '/', '114.12.13.120', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/27.2 Safari/605.1.15', NULL, 'desktop', 'Safari', 'macOS', 'id-ID', 1, NULL, NULL, NULL, '2026-11-27 22:46:03'),
(73, '/', '103.172.70.33', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.3 Mobile/15E148 Safari/604.1', NULL, 'hp', 'Safari', 'iOS', 'id-ID', 1, 'Indonesia', 'Central Java', 'Surakarta', '2026-11-27 22:47:36'),
(74, '/', '5.104.85.13', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/93.0.4577.0 Safari/537.36', NULL, 'desktop', 'Chrome', 'macOS', 'en-US', 1, NULL, NULL, NULL, '2026-11-27 23:12:29');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_logs_user` (`user_id`),
  ADD KEY `idx_logs_created` (`created_at`);

--
-- Indexes for table `admin_face_login_attempts`
--
ALTER TABLE `admin_face_login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_face_attempt_user_date` (`user_id`,`created_at`),
  ADD KEY `idx_face_attempt_success_date` (`success`,`created_at`);

--
-- Indexes for table `admin_face_profiles`
--
ALTER TABLE `admin_face_profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_face_user_active` (`user_id`,`is_active`),
  ADD KEY `fk_face_creator` (`created_by`);

--
-- Indexes for table `agendas`
--
ALTER TABLE `agendas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_agenda_date` (`event_date`),
  ADD KEY `idx_agenda_public_date` (`deleted_at`,`event_date`),
  ADD KEY `idx_agenda_public` (`event_date`,`status`,`deleted_at`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ann_active` (`is_active`,`start_date`,`end_date`),
  ADD KEY `idx_announcement_public` (`is_active`,`deleted_at`,`start_date`,`end_date`);

--
-- Indexes for table `background_music`
--
ALTER TABLE `background_music`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_music_active_schedule` (`is_active`,`start_date`,`end_date`),
  ADD KEY `idx_music_public` (`is_active`,`start_date`,`end_date`,`id`);

--
-- Indexes for table `bansos_programs`
--
ALTER TABLE `bansos_programs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_tahun` (`tahun`),
  ADD KEY `idx_bansos_program_year` (`tahun`,`is_active`,`nama`);

--
-- Indexes for table `bansos_recipients`
--
ALTER TABLE `bansos_recipients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_program` (`program_id`),
  ADD KEY `idx_bansos_recipient_program` (`program_id`,`nama`);

--
-- Indexes for table `blocked_ips`
--
ALTER TABLE `blocked_ips`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_ip` (`ip`);

--
-- Indexes for table `budget_transparencies`
--
ALTER TABLE `budget_transparencies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_budget_year` (`year`,`type`);

--
-- Indexes for table `chat_admin_initiations`
--
ALTER TABLE `chat_admin_initiations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_chat_init_room` (`room_id`),
  ADD KEY `idx_chat_init_device` (`visitor_device_id`),
  ADD KEY `idx_chat_init_admin` (`admin_user_id`),
  ADD KEY `idx_chat_init_created` (`created_at`);

--
-- Indexes for table `chat_messages`
--
ALTER TABLE `chat_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_room` (`room_id`,`id`),
  ADD KEY `idx_message_status` (`room_id`,`sender`,`read_at`);

--
-- Indexes for table `chat_quick_replies`
--
ALTER TABLE `chat_quick_replies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_quick_active` (`is_active`,`sort_order`);

--
-- Indexes for table `chat_rooms`
--
ALTER TABLE `chat_rooms`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_last` (`last_message_at`),
  ADD KEY `idx_room_device` (`visitor_device_id`);

--
-- Indexes for table `complaints`
--
ALTER TABLE `complaints`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ticket` (`ticket`),
  ADD KEY `idx_comp_status` (`status`),
  ADD KEY `idx_complaint_ticket_deleted` (`ticket`,`deleted_at`),
  ADD KEY `idx_complaint_status_created` (`status`,`created_at`),
  ADD KEY `idx_complaint_category_created` (`category`,`created_at`),
  ADD KEY `idx_complaint_ticket` (`ticket`),
  ADD KEY `idx_complaint_status_date` (`status`,`created_at`,`deleted_at`),
  ADD KEY `idx_complaint_category` (`category`,`created_at`);

--
-- Indexes for table `complaint_responses`
--
ALTER TABLE `complaint_responses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_cr_complaint` (`complaint_id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_contact_date` (`created_at`);

--
-- Indexes for table `development_projects`
--
ALTER TABLE `development_projects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_proj_year` (`year`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_doc_cat` (`category`,`is_public`,`is_active`),
  ADD KEY `idx_documents_public_year` (`is_public`,`is_active`,`deleted_at`,`year`),
  ADD KEY `idx_documents_category` (`category`,`deleted_at`);

--
-- Indexes for table `emergency_contacts`
--
ALTER TABLE `emergency_contacts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_emergency_order` (`is_active`,`sort_order`);

--
-- Indexes for table `entertainment_activity_rewards`
--
ALTER TABLE `entertainment_activity_rewards`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_activity_daily` (`device_id`,`reward_date`,`activity_key`),
  ADD KEY `idx_ent_activity_date` (`reward_date`,`activity_key`),
  ADD KEY `idx_ent_activity_device` (`device_id`,`created_at`);

--
-- Indexes for table `entertainment_daily_bonuses`
--
ALTER TABLE `entertainment_daily_bonuses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_daily_bonus` (`device_id`,`bonus_date`,`bonus_key`);

--
-- Indexes for table `entertainment_daily_boxes`
--
ALTER TABLE `entertainment_daily_boxes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_box_daily` (`device_id`,`claim_date`),
  ADD KEY `idx_ent_box_date` (`claim_date`);

--
-- Indexes for table `entertainment_daily_games`
--
ALTER TABLE `entertainment_daily_games`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_daily_game` (`device_id`,`play_date`,`game_type`),
  ADD KEY `idx_ent_daily_date` (`play_date`,`game_type`);

--
-- Indexes for table `entertainment_devices`
--
ALTER TABLE `entertainment_devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_device_token` (`token_hash`),
  ADD KEY `idx_ent_points` (`total_points`),
  ADD KEY `idx_ent_last_seen` (`last_seen_at`),
  ADD KEY `idx_ent_ip` (`ip_address`);

--
-- Indexes for table `entertainment_device_badges`
--
ALTER TABLE `entertainment_device_badges`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_device_badge` (`device_id`,`badge_key`),
  ADD KEY `idx_ent_badge_key` (`badge_key`);

--
-- Indexes for table `entertainment_device_ips`
--
ALTER TABLE `entertainment_device_ips`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_device_ip` (`device_id`,`ip_address`),
  ADD KEY `idx_ent_ip_address` (`ip_address`),
  ADD KEY `idx_ent_ip_last_seen` (`last_seen_at`);

--
-- Indexes for table `entertainment_events`
--
ALTER TABLE `entertainment_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ent_event_device` (`device_id`,`created_at`),
  ADD KEY `idx_ent_event_type` (`event_type`,`game_type`,`created_at`),
  ADD KEY `idx_ent_event_ip` (`ip_address`),
  ADD KEY `idx_ent_event_created` (`created_at`,`event_type`,`game_type`);

--
-- Indexes for table `entertainment_facts`
--
ALTER TABLE `entertainment_facts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ent_fact_active` (`is_active`,`sort_order`);

--
-- Indexes for table `entertainment_game_sessions`
--
ALTER TABLE `entertainment_game_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_game_session_token` (`token_hash`),
  ADD UNIQUE KEY `uq_ent_game_nonce` (`nonce_hash`),
  ADD KEY `idx_ent_game_session_device` (`device_id`,`game_type`,`started_at`),
  ADD KEY `idx_ent_game_session_expiry` (`expires_at`,`used_at`),
  ADD KEY `idx_ent_game_device` (`device_id`,`game_type`,`started_at`),
  ADD KEY `idx_ent_game_expiry` (`expires_at`,`used_at`);

--
-- Indexes for table `entertainment_polls`
--
ALTER TABLE `entertainment_polls`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ent_poll_active` (`is_active`,`starts_at`,`ends_at`);

--
-- Indexes for table `entertainment_poll_options`
--
ALTER TABLE `entertainment_poll_options`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ent_poll_option` (`poll_id`,`sort_order`);

--
-- Indexes for table `entertainment_poll_votes`
--
ALTER TABLE `entertainment_poll_votes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_poll_device` (`poll_id`,`device_id`),
  ADD KEY `idx_ent_poll_vote` (`poll_id`,`option_id`),
  ADD KEY `idx_ent_poll_vote_device` (`device_id`,`created_at`);

--
-- Indexes for table `entertainment_quiz_answers`
--
ALTER TABLE `entertainment_quiz_answers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_quiz_daily` (`device_id`,`answer_date`),
  ADD KEY `idx_ent_quiz_question` (`question_id`),
  ADD KEY `idx_ent_quiz_date` (`answer_date`);

--
-- Indexes for table `entertainment_quiz_assignments`
--
ALTER TABLE `entertainment_quiz_assignments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_quiz_assignment` (`device_id`,`assignment_date`),
  ADD KEY `idx_ent_quiz_assignment_question` (`question_id`),
  ADD KEY `idx_ent_quiz_assignment_date` (`assignment_date`);

--
-- Indexes for table `entertainment_quiz_questions`
--
ALTER TABLE `entertainment_quiz_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ent_quiz_active` (`is_active`,`sort_order`);

--
-- Indexes for table `entertainment_story_progress`
--
ALTER TABLE `entertainment_story_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_story_device` (`device_id`,`story_key`),
  ADD KEY `idx_ent_story_updated` (`updated_at`);

--
-- Indexes for table `entertainment_wheel_spins`
--
ALTER TABLE `entertainment_wheel_spins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_ent_wheel_daily` (`device_id`,`spin_date`),
  ADD KEY `idx_ent_wheel_date` (`spin_date`);

--
-- Indexes for table `event_effects`
--
ALTER TABLE `event_effects`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_event_active` (`is_active`,`start_date`,`end_date`);

--
-- Indexes for table `event_effect_logs`
--
ALTER TABLE `event_effect_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_eel_event` (`event_effect_id`);

--
-- Indexes for table `event_effect_schedules`
--
ALTER TABLE `event_effect_schedules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ees_event` (`event_effect_id`);

--
-- Indexes for table `families`
--
ALTER TABLE `families`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_families_kk` (`no_kk`),
  ADD KEY `idx_fam_wilayah` (`dusun_id`,`rw_id`,`rt_id`);

--
-- Indexes for table `family_members`
--
ALTER TABLE `family_members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_family_members_resident` (`resident_id`),
  ADD KEY `idx_fm_family` (`family_id`),
  ADD KEY `idx_fm_resident` (`resident_id`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_faqs_order` (`is_active`,`sort_order`);

--
-- Indexes for table `feedback_questions`
--
ALTER TABLE `feedback_questions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback_responses`
--
ALTER TABLE `feedback_responses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_created` (`created_at`),
  ADD KEY `idx_feedback_date` (`created_at`);

--
-- Indexes for table `galleries`
--
ALTER TABLE `galleries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_gal_album` (`album_id`,`is_active`),
  ADD KEY `idx_gallery_public` (`is_active`,`deleted_at`,`album_id`,`year`),
  ADD KEY `idx_gallery_category` (`category`,`deleted_at`);

--
-- Indexes for table `gallery_albums`
--
ALTER TABLE `gallery_albums`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_album_public` (`is_active`,`slug`);

--
-- Indexes for table `idm_data`
--
ALTER TABLE `idm_data`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uk_tahun` (`tahun`);

--
-- Indexes for table `import_logs`
--
ALTER TABLE `import_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `ip_locations`
--
ALTER TABLE `ip_locations`
  ADD PRIMARY KEY (`ip`);

--
-- Indexes for table `media_files`
--
ALTER TABLE `media_files`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_menus_loc` (`location`,`is_active`,`sort_order`),
  ADD KEY `idx_menu_render` (`location`,`is_active`,`parent_id`,`sort_order`),
  ADD KEY `idx_menu_location_active` (`location`,`is_active`,`sort_order`,`parent_id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_news_status` (`status`,`published_at`),
  ADD KEY `idx_news_cat` (`category_id`),
  ADD KEY `idx_news_views` (`views`),
  ADD KEY `idx_news_public` (`status`,`deleted_at`,`published_at`),
  ADD KEY `idx_news_category_public` (`category_id`,`status`,`deleted_at`,`published_at`),
  ADD KEY `idx_news_title` (`title`),
  ADD KEY `idx_news_title_search` (`title`(120));

--
-- Indexes for table `news_categories`
--
ALTER TABLE `news_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `news_comments`
--
ALTER TABLE `news_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_comments_news` (`news_id`,`is_approved`),
  ADD KEY `idx_news_comment_public` (`news_id`,`is_approved`,`created_at`);

--
-- Indexes for table `news_tags`
--
ALTER TABLE `news_tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `news_tag_relations`
--
ALTER TABLE `news_tag_relations`
  ADD PRIMARY KEY (`news_id`,`tag_id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `push_notifications`
--
ALTER TABLE `push_notifications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `push_subscriptions`
--
ALTER TABLE `push_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_endpoint` (`endpoint_hash`),
  ADD KEY `idx_push_created` (`created_at`);

--
-- Indexes for table `regions`
--
ALTER TABLE `regions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_regions_type` (`type`),
  ADD KEY `idx_regions_parent` (`parent_id`);

--
-- Indexes for table `request_rate_limits`
--
ALTER TABLE `request_rate_limits`
  ADD PRIMARY KEY (`bucket_key`),
  ADD KEY `idx_rate_updated` (`updated_at`),
  ADD KEY `idx_rate_endpoint_ip` (`endpoint`,`ip_address`,`window_start`);

--
-- Indexes for table `residents`
--
ALTER TABLE `residents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_residents_nik` (`nik`),
  ADD KEY `idx_res_nama` (`nama`),
  ADD KEY `idx_res_kk` (`no_kk`),
  ADD KEY `idx_res_wilayah` (`dusun_id`,`rw_id`,`rt_id`),
  ADD KEY `idx_res_deleted` (`deleted_at`),
  ADD KEY `idx_res_jk` (`jenis_kelamin`),
  ADD KEY `idx_res_status` (`status_penduduk`),
  ADD KEY `idx_resident_public_status` (`status_penduduk`,`deleted_at`),
  ADD KEY `idx_resident_area` (`dusun_id`,`rw_id`,`rt_id`,`status_penduduk`,`deleted_at`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`role_id`,`permission_id`);

--
-- Indexes for table `screenshot_attempts`
--
ALTER TABLE `screenshot_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ip` (`ip_address`),
  ADD KEY `idx_created` (`created_at`);

--
-- Indexes for table `screenshot_chat_targets`
--
ALTER TABLE `screenshot_chat_targets`
  ADD PRIMARY KEY (`attempt_id`),
  ADD KEY `idx_ss_chat_session` (`session_key`,`invite_pending`),
  ADD KEY `idx_ss_chat_token` (`visitor_token`,`invite_pending`),
  ADD KEY `idx_ss_chat_ip` (`ip_address`),
  ADD KEY `idx_ss_chat_room` (`room_id`);

--
-- Indexes for table `sdgs_scores`
--
ALTER TABLE `sdgs_scores`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `security_rate_limits`
--
ALTER TABLE `security_rate_limits`
  ADD PRIMARY KEY (`bucket_hash`),
  ADD KEY `idx_security_rate_reset` (`reset_at`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_services_public` (`is_active`,`deleted_at`,`name`);

--
-- Indexes for table `service_requests`
--
ALTER TABLE `service_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ticket` (`ticket`),
  ADD KEY `idx_sr_status` (`status`),
  ADD KEY `idx_sr_service` (`service_id`),
  ADD KEY `idx_service_ticket_deleted` (`ticket`,`deleted_at`),
  ADD KEY `idx_service_status_created` (`status`,`created_at`),
  ADD KEY `idx_service_service_created` (`service_id`,`created_at`),
  ADD KEY `idx_service_nik` (`nik`),
  ADD KEY `idx_service_ticket` (`ticket`),
  ADD KEY `idx_service_status_date` (`status`,`created_at`,`deleted_at`);

--
-- Indexes for table `service_requirements`
--
ALTER TABLE `service_requirements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_sreq_service` (`service_id`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `sotk_items`
--
ALTER TABLE `sotk_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stunting_data`
--
ALTER TABLE `stunting_data`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_rt_rw` (`rt`,`rw`),
  ADD KEY `idx_periksa` (`tanggal_pemeriksaan`),
  ADD KEY `idx_stunting_date_area` (`tanggal_pemeriksaan`,`rw`,`rt`),
  ADD KEY `idx_stunting_status_date` (`status`,`tanggal_pemeriksaan`);

--
-- Indexes for table `umkm_products`
--
ALTER TABLE `umkm_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_umkm_public_category` (`is_active`,`deleted_at`,`category`,`id`),
  ADD KEY `idx_umkm_public` (`is_active`,`deleted_at`,`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_users_role` (`role_id`);

--
-- Indexes for table `user_permissions`
--
ALTER TABLE `user_permissions`
  ADD PRIMARY KEY (`user_id`,`permission_id`),
  ADD KEY `idx_user_permissions_permission` (`permission_id`),
  ADD KEY `idx_user_permissions_effect` (`effect`);

--
-- Indexes for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`user_id`,`role_id`);

--
-- Indexes for table `village_officials`
--
ALTER TABLE `village_officials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_off_cat` (`kategori`,`is_active`,`sort_order`);

--
-- Indexes for table `village_potentials`
--
ALTER TABLE `village_potentials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_potential_public_category` (`is_active`,`deleted_at`,`category`,`id`),
  ADD KEY `idx_potential_public` (`is_active`,`deleted_at`,`id`);

--
-- Indexes for table `village_profiles`
--
ALTER TABLE `village_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `section_key` (`section_key`);

--
-- Indexes for table `visitor_devices`
--
ALTER TABLE `visitor_devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_visitor_device_token` (`token_hash`),
  ADD KEY `idx_visitor_device_online` (`last_seen_at`),
  ADD KEY `idx_visitor_device_room` (`room_id`),
  ADD KEY `idx_visitor_device_ip` (`ip_address`);

--
-- Indexes for table `visit_logs`
--
ALTER TABLE `visit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_visited` (`visited_at`),
  ADD KEY `idx_path` (`path`),
  ADD KEY `idx_ip` (`ip_address`),
  ADD KEY `idx_visit_date_path` (`visited_at`,`path`),
  ADD KEY `idx_visit_unique_date` (`is_unique`,`visited_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `admin_face_login_attempts`
--
ALTER TABLE `admin_face_login_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `admin_face_profiles`
--
ALTER TABLE `admin_face_profiles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `agendas`
--
ALTER TABLE `agendas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `background_music`
--
ALTER TABLE `background_music`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bansos_programs`
--
ALTER TABLE `bansos_programs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bansos_recipients`
--
ALTER TABLE `bansos_recipients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blocked_ips`
--
ALTER TABLE `blocked_ips`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `budget_transparencies`
--
ALTER TABLE `budget_transparencies`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chat_admin_initiations`
--
ALTER TABLE `chat_admin_initiations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `chat_messages`
--
ALTER TABLE `chat_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `chat_quick_replies`
--
ALTER TABLE `chat_quick_replies`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `complaints`
--
ALTER TABLE `complaints`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `complaint_responses`
--
ALTER TABLE `complaint_responses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `development_projects`
--
ALTER TABLE `development_projects`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `emergency_contacts`
--
ALTER TABLE `emergency_contacts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `entertainment_activity_rewards`
--
ALTER TABLE `entertainment_activity_rewards`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_daily_bonuses`
--
ALTER TABLE `entertainment_daily_bonuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_daily_boxes`
--
ALTER TABLE `entertainment_daily_boxes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_daily_games`
--
ALTER TABLE `entertainment_daily_games`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_devices`
--
ALTER TABLE `entertainment_devices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_device_badges`
--
ALTER TABLE `entertainment_device_badges`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_device_ips`
--
ALTER TABLE `entertainment_device_ips`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_events`
--
ALTER TABLE `entertainment_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_facts`
--
ALTER TABLE `entertainment_facts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `entertainment_game_sessions`
--
ALTER TABLE `entertainment_game_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_polls`
--
ALTER TABLE `entertainment_polls`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `entertainment_poll_options`
--
ALTER TABLE `entertainment_poll_options`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `entertainment_poll_votes`
--
ALTER TABLE `entertainment_poll_votes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_quiz_answers`
--
ALTER TABLE `entertainment_quiz_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_quiz_assignments`
--
ALTER TABLE `entertainment_quiz_assignments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_quiz_questions`
--
ALTER TABLE `entertainment_quiz_questions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `entertainment_story_progress`
--
ALTER TABLE `entertainment_story_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `entertainment_wheel_spins`
--
ALTER TABLE `entertainment_wheel_spins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `event_effects`
--
ALTER TABLE `event_effects`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `event_effect_logs`
--
ALTER TABLE `event_effect_logs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `event_effect_schedules`
--
ALTER TABLE `event_effect_schedules`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `families`
--
ALTER TABLE `families`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `family_members`
--
ALTER TABLE `family_members`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `feedback_questions`
--
ALTER TABLE `feedback_questions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `feedback_responses`
--
ALTER TABLE `feedback_responses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `galleries`
--
ALTER TABLE `galleries`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `gallery_albums`
--
ALTER TABLE `gallery_albums`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `idm_data`
--
ALTER TABLE `idm_data`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `import_logs`
--
ALTER TABLE `import_logs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media_files`
--
ALTER TABLE `media_files`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `news_categories`
--
ALTER TABLE `news_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `news_comments`
--
ALTER TABLE `news_comments`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `news_tags`
--
ALTER TABLE `news_tags`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=888;

--
-- AUTO_INCREMENT for table `push_notifications`
--
ALTER TABLE `push_notifications`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `push_subscriptions`
--
ALTER TABLE `push_subscriptions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `regions`
--
ALTER TABLE `regions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `residents`
--
ALTER TABLE `residents`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `screenshot_attempts`
--
ALTER TABLE `screenshot_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `sdgs_scores`
--
ALTER TABLE `sdgs_scores`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `service_requests`
--
ALTER TABLE `service_requests`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `service_requirements`
--
ALTER TABLE `service_requirements`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `site_settings`
--
ALTER TABLE `site_settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=540;

--
-- AUTO_INCREMENT for table `sotk_items`
--
ALTER TABLE `sotk_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `stunting_data`
--
ALTER TABLE `stunting_data`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `umkm_products`
--
ALTER TABLE `umkm_products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `village_officials`
--
ALTER TABLE `village_officials`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `village_potentials`
--
ALTER TABLE `village_potentials`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `village_profiles`
--
ALTER TABLE `village_profiles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `visitor_devices`
--
ALTER TABLE `visitor_devices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=263;

--
-- AUTO_INCREMENT for table `visit_logs`
--
ALTER TABLE `visit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=75;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin_face_profiles`
--
ALTER TABLE `admin_face_profiles`
  ADD CONSTRAINT `fk_face_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_face_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bansos_recipients`
--
ALTER TABLE `bansos_recipients`
  ADD CONSTRAINT `fk_recipient_program` FOREIGN KEY (`program_id`) REFERENCES `bansos_programs` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
