-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versi server:                 8.4.3 - MySQL Community Server - GPL
-- OS Server:                    Win64
-- HeidiSQL Versi:               12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Membuang struktur basisdata untuk db_sewalapang
CREATE DATABASE IF NOT EXISTS `db_sewalapang` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_sewalapang`;

-- membuang struktur untuk table db_sewalapang.activity_log
CREATE TABLE IF NOT EXISTS `activity_log` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `log_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject_id` bigint unsigned DEFAULT NULL,
  `causer_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `causer_id` bigint unsigned DEFAULT NULL,
  `properties` json DEFAULT NULL,
  `batch_uuid` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `subject` (`subject_type`,`subject_id`),
  KEY `causer` (`causer_type`,`causer_id`),
  KEY `activity_log_log_name_index` (`log_name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.activity_log: ~5 rows (lebih kurang)
INSERT INTO `activity_log` (`id`, `log_name`, `description`, `subject_type`, `event`, `subject_id`, `causer_type`, `causer_id`, `properties`, `batch_uuid`, `created_at`, `updated_at`) VALUES
	(1, 'default', 'created', 'App\\Models\\Booking', 'created', 1, 'App\\Models\\User', 3, '{"attributes": {"status": "menunggu"}}', NULL, '2026-12-08 14:17:15', '2026-12-08 14:17:15'),
	(2, 'default', 'updated', 'App\\Models\\Booking', 'updated', 1, 'App\\Models\\User', 3, '{"old": {"status": "menunggu"}, "attributes": {"status": "dibayar"}}', NULL, '2026-12-08 14:19:51', '2026-12-08 14:19:51'),
	(3, 'default', 'created', 'App\\Models\\Booking', 'created', 2, 'App\\Models\\User', 3, '{"attributes": {"status": "menunggu"}}', NULL, '2026-12-08 14:25:51', '2026-12-08 14:25:51'),
	(4, 'default', 'updated', 'App\\Models\\Booking', 'updated', 2, 'App\\Models\\User', 3, '{"old": {"status": "menunggu"}, "attributes": {"status": "dibayar"}}', NULL, '2026-12-08 14:28:15', '2026-12-08 14:28:15'),
	(5, 'default', 'updated', 'App\\Models\\Booking', 'updated', 2, 'App\\Models\\User', 1, '{"old": {"status": "dibayar"}, "attributes": {"status": "dikonfirmasi"}}', NULL, '2026-12-08 14:32:58', '2026-12-08 14:32:58'),
	(6, 'default', 'created', 'App\\Models\\Booking', 'created', 3, 'App\\Models\\User', 3, '{"attributes": {"status": "menunggu"}}', NULL, '2026-12-08 14:57:44', '2026-12-08 14:57:44'),
	(7, 'default', 'created', 'App\\Models\\Booking', 'created', 4, 'App\\Models\\User', 3, '{"attributes": {"status": "menunggu"}}', NULL, '2026-12-08 15:05:59', '2026-12-08 15:05:59'),
	(8, 'default', 'created', 'App\\Models\\Booking', 'created', 5, 'App\\Models\\User', 3, '{"attributes": {"status": "menunggu"}}', NULL, '2026-12-08 15:07:04', '2026-12-08 15:07:04'),
	(9, 'default', 'updated', 'App\\Models\\Booking', 'updated', 4, 'App\\Models\\User', 3, '{"old": {"status": "menunggu"}, "attributes": {"status": "dibayar"}}', NULL, '2026-12-08 15:08:19', '2026-12-08 15:08:19'),
	(10, 'default', 'updated', 'App\\Models\\Booking', 'updated', 4, 'App\\Models\\User', 1, '{"old": {"status": "dibayar"}, "attributes": {"status": "dikonfirmasi"}}', NULL, '2026-12-08 15:12:41', '2026-12-08 15:12:41');

-- membuang struktur untuk table db_sewalapang.bookings
CREATE TABLE IF NOT EXISTS `bookings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `field_id` bigint unsigned NOT NULL,
  `date` date NOT NULL,
  `start_hour` tinyint unsigned NOT NULL,
  `end_hour` tinyint unsigned NOT NULL,
  `total` int unsigned NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'menunggu',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `bookings_code_unique` (`code`),
  KEY `bookings_user_id_foreign` (`user_id`),
  KEY `bookings_field_id_date_index` (`field_id`,`date`),
  CONSTRAINT `bookings_field_id_foreign` FOREIGN KEY (`field_id`) REFERENCES `fields` (`id`) ON DELETE CASCADE,
  CONSTRAINT `bookings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.bookings: ~2 rows (lebih kurang)
INSERT INTO `bookings` (`id`, `code`, `user_id`, `field_id`, `date`, `start_hour`, `end_hour`, `total`, `status`, `created_at`, `updated_at`) VALUES
	(1, 'SL-7W9MGKWD', 3, 3, '2026-12-09', 10, 12, 100000, 'dibayar', '2026-12-08 14:17:15', '2026-12-08 14:19:51'),
	(2, 'SL-JRQJKDDV', 3, 1, '2026-12-09', 10, 12, 240000, 'dikonfirmasi', '2026-12-08 14:25:51', '2026-12-08 14:32:58'),
	(3, 'SL-OQZHI1NQ', 3, 2, '2027-01-07', 10, 12, 200000, 'menunggu', '2026-12-08 14:57:44', '2026-12-08 14:57:44'),
	(4, 'SL-4OQBISMZ', 3, 2, '2026-12-09', 10, 12, 200000, 'dikonfirmasi', '2026-12-08 15:05:59', '2026-12-08 15:12:41'),
	(5, 'SL-ZXCJRCYK', 3, 2, '2026-12-09', 12, 14, 200000, 'menunggu', '2026-12-08 15:07:04', '2026-12-08 15:07:04');

-- membuang struktur untuk table db_sewalapang.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.cache: ~11 rows (lebih kurang)
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
	('sewalapang-cache-34094a6b5dd35717aaaf975e7cff01e2', 'i:1;', 1796742614),
	('sewalapang-cache-34094a6b5dd35717aaaf975e7cff01e2:timer', 'i:1796742614;', 1796742614),
	('sewalapang-cache-6554fb275bef06e0e7cd04791adfc153', 'i:2;', 1796740684),
	('sewalapang-cache-6554fb275bef06e0e7cd04791adfc153:timer', 'i:1796740684;', 1796740684),
	('sewalapang-cache-c269dcc921e1134d0eda0232f912efd6', 'i:1;', 1796742292),
	('sewalapang-cache-c269dcc921e1134d0eda0232f912efd6:timer', 'i:1796742292;', 1796742292),
	('sewalapang-cache-e7abefbdd5dd01bb30b61b5c0195a752', 'i:1;', 1796733480),
	('sewalapang-cache-e7abefbdd5dd01bb30b61b5c0195a752:timer', 'i:1796733480;', 1796733480),
	('sewalapang-cache-rafael@email.com|127.0.0.1', 'i:2;', 1796740684),
	('sewalapang-cache-rafael@email.com|127.0.0.1:timer', 'i:1796740684;', 1796740684),
	('sewalapang-cache-spatie.permission.cache', 'a:3:{s:5:"alias";a:0:{}s:11:"permissions";a:0:{}s:5:"roles";a:0:{}}', 1796825835);

-- membuang struktur untuk table db_sewalapang.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.cache_locks: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_sewalapang.facilities
CREATE TABLE IF NOT EXISTS `facilities` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `facilities_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.facilities: ~6 rows (lebih kurang)
INSERT INTO `facilities` (`id`, `name`, `created_at`, `updated_at`) VALUES
	(1, 'Parkir', '2026-12-08 11:15:23', '2026-12-08 11:15:23'),
	(2, 'Kamar Mandi', '2026-12-08 11:15:23', '2026-12-08 11:15:23'),
	(3, 'Kantin', '2026-12-08 11:15:23', '2026-12-08 11:15:23'),
	(4, 'Ruang Ganti', '2026-12-08 11:15:23', '2026-12-08 11:15:23'),
	(5, 'Wi-Fi', '2026-12-08 11:15:23', '2026-12-08 11:15:23'),
	(7, 'Mushola', '2026-12-08 15:10:27', '2026-12-08 15:10:27');

-- membuang struktur untuk table db_sewalapang.facility_field
CREATE TABLE IF NOT EXISTS `facility_field` (
  `facility_id` bigint unsigned NOT NULL,
  `field_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`facility_id`,`field_id`),
  KEY `facility_field_field_id_foreign` (`field_id`),
  CONSTRAINT `facility_field_facility_id_foreign` FOREIGN KEY (`facility_id`) REFERENCES `facilities` (`id`) ON DELETE CASCADE,
  CONSTRAINT `facility_field_field_id_foreign` FOREIGN KEY (`field_id`) REFERENCES `fields` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.facility_field: ~15 rows (lebih kurang)
INSERT INTO `facility_field` (`facility_id`, `field_id`) VALUES
	(2, 1),
	(3, 1),
	(5, 1),
	(7, 1),
	(2, 2),
	(3, 2),
	(4, 2),
	(2, 3),
	(4, 3),
	(5, 3),
	(1, 4),
	(2, 4),
	(5, 4),
	(2, 5),
	(3, 5),
	(4, 5),
	(2, 6),
	(4, 6),
	(5, 6);

-- membuang struktur untuk table db_sewalapang.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.failed_jobs: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_sewalapang.fields
CREATE TABLE IF NOT EXISTS `fields` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price_per_hour` int unsigned NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `open_hour` tinyint unsigned NOT NULL,
  `close_hour` tinyint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.fields: ~5 rows (lebih kurang)
INSERT INTO `fields` (`id`, `name`, `type`, `price_per_hour`, `description`, `open_hour`, `close_hour`, `created_at`, `updated_at`, `deleted_at`) VALUES
	(1, 'Futsal A', 'futsal', 120000, 'Lapangan futsal indoor dengan penerangan yang baik.', 8, 22, '2026-12-08 11:15:23', '2026-12-08 11:15:23', NULL),
	(2, 'Futsal B', 'futsal', 100000, 'Lapangan futsal indoor dengan penerangan yang baik.', 8, 22, '2026-12-08 11:15:23', '2026-12-08 11:15:23', NULL),
	(3, 'Badminton 1', 'badminton', 50000, 'Lapangan badminton indoor dengan penerangan yang baik.', 8, 22, '2026-12-08 11:15:23', '2026-12-08 11:15:23', NULL),
	(4, 'Badminton 2', 'badminton', 45000, 'Lapangan badminton indoor dengan penerangan yang baik.', 8, 22, '2026-12-08 11:15:23', '2026-12-08 11:15:23', NULL),
	(5, 'Futsal C', 'futsal', 12000, NULL, 8, 22, '2026-12-08 14:31:58', '2026-12-08 14:32:14', '2026-12-08 14:32:14'),
	(6, 'Futsal C', 'futsal', 20000, NULL, 8, 22, '2026-12-08 15:11:47', '2026-12-08 15:11:52', '2026-12-08 15:11:52');

-- membuang struktur untuk table db_sewalapang.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.jobs: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_sewalapang.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.job_batches: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_sewalapang.media
CREATE TABLE IF NOT EXISTS `media` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  `uuid` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `collection_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disk` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `conversions_disk` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `size` bigint unsigned NOT NULL,
  `manipulations` json NOT NULL,
  `custom_properties` json NOT NULL,
  `generated_conversions` json NOT NULL,
  `responsive_images` json NOT NULL,
  `order_column` int unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `media_uuid_unique` (`uuid`),
  KEY `media_model_type_model_id_index` (`model_type`,`model_id`),
  KEY `media_order_column_index` (`order_column`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.media: ~6 rows (lebih kurang)
INSERT INTO `media` (`id`, `model_type`, `model_id`, `uuid`, `collection_name`, `name`, `file_name`, `mime_type`, `disk`, `conversions_disk`, `size`, `manipulations`, `custom_properties`, `generated_conversions`, `responsive_images`, `order_column`, `created_at`, `updated_at`) VALUES
	(1, 'App\\Models\\Field', 3, 'cffbdaa5-cca7-4881-9b25-50a7a2917862', 'photos', '173008829622780.image_cropper_1730088080721_large', '173008829622780.image_cropper_1730088080721_large.jpg', 'image/jpeg', 'public', 'public', 1418579, '[]', '[]', '[]', '[]', 1, '2026-12-08 12:27:56', '2026-12-08 12:27:56'),
	(2, 'App\\Models\\Field', 4, '7780e0e9-e24f-44f9-823c-995f93e6ac62', 'photos', 'public-20240122041719', 'public-20240122041719.jpg', 'image/jpeg', 'public', 'public', 96999, '[]', '[]', '[]', '[]', 1, '2026-12-08 12:29:20', '2026-12-08 12:29:20'),
	(3, 'App\\Models\\Field', 1, '943b1e0a-4b73-4f85-a291-8ca3c29dfaca', 'photos', 'Screenshot 2026-12-08 203353', 'Screenshot-2026-12-08-203353.jpg', 'image/jpeg', 'public', 'public', 464175, '[]', '[]', '[]', '[]', 1, '2026-12-08 12:34:10', '2026-12-08 12:34:10'),
	(4, 'App\\Models\\Field', 2, '60201bda-41ba-4006-9b94-5cfc0d193859', 'photos', 'Screenshot 2026-12-08 203437', 'Screenshot-2026-12-08-203437.jpg', 'image/jpeg', 'public', 'public', 46351, '[]', '[]', '[]', '[]', 1, '2026-12-08 12:35:09', '2026-12-08 12:35:09'),
	(5, 'App\\Models\\Payment', 1, '77c66005-5390-4195-a7be-2cd8d3acf8b1', 'proof', 'bukti bayar', 'bukti-bayar.jpg', 'image/jpeg', 'local', 'local', 67421, '[]', '[]', '[]', '[]', 1, '2026-12-08 14:19:50', '2026-12-08 14:19:50'),
	(6, 'App\\Models\\Payment', 2, '1d348bf9-2781-4109-8555-6fc12fbcc2be', 'proof', 'bukti bayar', 'bukti-bayar.jpg', 'image/jpeg', 'local', 'local', 67421, '[]', '[]', '[]', '[]', 1, '2026-12-08 14:28:15', '2026-12-08 14:28:15'),
	(7, 'App\\Models\\Payment', 3, '4b3e130d-f1c5-4e29-a777-afb5e3e2387b', 'proof', 'bukti bayar', 'bukti-bayar.jpg', 'image/jpeg', 'local', 'local', 67421, '[]', '[]', '[]', '[]', 1, '2026-12-08 15:08:19', '2026-12-08 15:08:19');

-- membuang struktur untuk table db_sewalapang.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.migrations: ~0 rows (lebih kurang)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2026_12_08_000001_create_fields_table', 1),
	(5, '2026_12_08_000002_create_facilities_table', 1),
	(6, '2026_12_08_000003_create_facility_field_table', 1),
	(7, '2026_12_08_000004_create_bookings_table', 1),
	(8, '2026_12_08_000005_create_payments_table', 1),
	(9, '2026_12_08_111030_add_two_factor_columns_to_users_table', 1),
	(10, '2026_12_08_111031_create_passkeys_table', 1),
	(11, '2026_12_08_111037_create_permission_tables', 1),
	(12, '2026_12_08_111052_create_media_table', 1),
	(13, '2026_12_08_111057_create_activity_log_table', 1),
	(14, '2026_12_08_111058_add_event_column_to_activity_log_table', 1),
	(15, '2026_12_08_111059_add_batch_uuid_column_to_activity_log_table', 1);

-- membuang struktur untuk table db_sewalapang.model_has_permissions
CREATE TABLE IF NOT EXISTS `model_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.model_has_permissions: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_sewalapang.model_has_roles
CREATE TABLE IF NOT EXISTS `model_has_roles` (
  `role_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.model_has_roles: ~3 rows (lebih kurang)
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
	(1, 'App\\Models\\User', 1),
	(2, 'App\\Models\\User', 2),
	(2, 'App\\Models\\User', 3);

-- membuang struktur untuk table db_sewalapang.passkeys
CREATE TABLE IF NOT EXISTS `passkeys` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credential_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credential` json NOT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `passkeys_credential_id_unique` (`credential_id`),
  KEY `passkeys_user_id_index` (`user_id`),
  CONSTRAINT `passkeys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.passkeys: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_sewalapang.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.password_reset_tokens: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_sewalapang.payments
CREATE TABLE IF NOT EXISTS `payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `booking_id` bigint unsigned NOT NULL,
  `verified_by` bigint unsigned DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payments_booking_id_unique` (`booking_id`),
  KEY `payments_verified_by_foreign` (`verified_by`),
  CONSTRAINT `payments_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `payments_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.payments: ~2 rows (lebih kurang)
INSERT INTO `payments` (`id`, `booking_id`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES
	(1, 1, NULL, NULL, '2026-12-08 14:19:50', '2026-12-08 14:19:50'),
	(2, 2, 1, '2026-12-08 14:32:58', '2026-12-08 14:28:15', '2026-12-08 14:32:58'),
	(3, 4, 1, '2026-12-08 15:12:41', '2026-12-08 15:08:19', '2026-12-08 15:12:41');

-- membuang struktur untuk table db_sewalapang.permissions
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.permissions: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_sewalapang.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.roles: ~2 rows (lebih kurang)
INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
	(1, 'admin', 'web', '2026-12-08 11:15:22', '2026-12-08 11:15:22'),
	(2, 'pelanggan', 'web', '2026-12-08 11:15:22', '2026-12-08 11:15:22');

-- membuang struktur untuk table db_sewalapang.role_has_permissions
CREATE TABLE IF NOT EXISTS `role_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.role_has_permissions: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_sewalapang.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.sessions: ~3 rows (lebih kurang)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('7Ivqayo50Uyip7OFwcRrGti8KYXdXfE6kwOIgBEH', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiSGE1TmZXRE5DYUU1MkR3S0xnYUExWEJIVlU5N0NqV1RSMFlJSDVGUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiOWM1OGQzMmNmMmIwYzhhNzA1ZTAzOThmZGMyMDg5ZmQ5YmJiZmY1ZTlkM2M1M2FlZGE5MGZiYjBhZjEzOWFhNyI7fQ==', 1796742879),
	('Khna81BTwVEWmHnnA0DVJpgqVQiAUf3hGz0UblAO', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSFJPYlNNOHh0VW1LdEs4MlVPUnlXZnhHRER4a1d5NFliUE1qSTdhdCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796741922),
	('PCSyaMhJ2KCI3UeZJUwJW6EJXRiGRC43vvyI0hmb', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiYThZckJURkhmTFJDMTVLNWFPU05ocjUxT0dvd3ozeUJVRFF6Q1BSdSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZXNhbmFuLzQvYnVrdGkiO3M6NToicm91dGUiO3M6MTQ6ImJvb2tpbmdzLnByb29mIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MztzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiMDIyYTVkNDU3MTQ5MzcxMWY3ODkyYTcxZDFmYzdiOTdhMDE3MzJhOTBkZjZhOTI1ZTQ5N2Q1ODVjYTNiYjJkNCI7fQ==', 1796742515),
	('T4bZUXG4eiqJ95esiAvIr13WfdEgloGvOohoqk7n', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoid1poR1M3NWhuUmVtek83R2t0N2dwcVByOGplTWZOZHNtcTJnQTU4ZyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9wZXNhbmFuLzIvcGRmIjtzOjU6InJvdXRlIjtzOjEyOiJib29raW5ncy5wZGYiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjY0OiI5YzU4ZDMyY2YyYjBjOGE3MDVlMDM5OGZkYzIwODlmZDliYmJmZjVlOWQzYzUzYWVkYTkwZmJiMGFmMTM5YWE3Ijt9', 1796740592),
	('WW4qp7PF3pNqn2wdO0fFlmpl1rv9O4mJJtbqhCCr', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:157.0) Gecko/20100101 Firefox/157.0', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiOWhjMmh1SEpKZGxBVTROWVdmVGx1M3gyWWpSOEJuVW9IR2hCeDZvQyI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjIxOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAiO3M6NToicm91dGUiO3M6NDoiaG9tZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjM7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjQ6IjAyMmE1ZDQ1NzE0OTM3MTFmNzg5MmE3MWQxZmM3Yjk3YTAxNzMyYTkwZGY2YTkyNWU0OTdkNTg1Y2EzYmIyZDQiO30=', 1796740862);

-- membuang struktur untuk table db_sewalapang.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `two_factor_secret` text COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text COLLATE utf8mb4_unicode_ci,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_sewalapang.users: ~3 rows (lebih kurang)
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Administrator', 'admin@sewalapang.test', NULL, '$2y$12$QztMGvraQEsAcX1lCpO7HeKi1R54KRnBP/noZkeHzKdhPsZEn99s6', NULL, NULL, NULL, NULL, '2026-12-08 11:15:22', '2026-12-08 11:15:22'),
	(2, 'Pelanggan Demo', 'pelanggan@sewalapang.test', NULL, '$2y$12$LvDMEeX2EQZE8jUEfh7BOeZ66Fp9xXsgkwrCcf6cC2A6IHC1/DTDO', NULL, NULL, NULL, NULL, '2026-12-08 11:15:23', '2026-12-08 11:15:23'),
	(3, 'Rafael', 'rafael@gmail.com', NULL, '$2y$12$jtNs/FvUUZMcSgh.oVOX1.xgmVxgHTNyTefl8jYCcdCXS/mxoiJ6y', NULL, NULL, NULL, NULL, '2026-12-08 14:00:44', '2026-12-08 14:00:44');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
