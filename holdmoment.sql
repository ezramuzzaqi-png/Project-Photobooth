-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 12:26 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `holdmoment`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_09_15_000001_create_templates_table', 1),
(5, '2026_09_15_000002_create_photos_table', 1),
(6, '2026_09_15_000003_add_background_image_to_templates', 1),
(7, '2026_09_15_000004_make_frame_image_nullable', 1),
(8, '2026_09_30_000001_add_slots_to_templates_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `photos`
--

CREATE TABLE `photos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `visitor_name` varchar(255) NOT NULL,
  `visitor_social` varchar(255) NOT NULL,
  `template_id` bigint(20) UNSIGNED DEFAULT NULL,
  `result_image_path` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `photos`
--

INSERT INTO `photos` (`id`, `user_id`, `visitor_name`, `visitor_social`, `template_id`, `result_image_path`, `created_at`, `updated_at`) VALUES
(2, 1, 'Romo', 'mmuzzsq', 15, 'strips/20261008_131417_6ac734b9504d9.jpg', '2026-10-08 06:14:17', '2026-10-08 06:14:17'),
(3, NULL, 'Romo', 'mmuzzsq', 10, 'strips/20261010_193918_6aca31f675810.jpg', '2026-10-10 12:39:20', '2026-10-10 12:39:20');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('D5Hur0hruZKiBDQvKJ7nJgxvcCmgd6eNlAz8PNnG', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiYWJXVktjT2NwZmszMU5qV0RReU5OeEFieGVZMFpDbjhETWNLNjhSRSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE7fQ==', 1791426439),
('o0824ey6OpgisxoaAabEgGNV4BAQGj5ESJpNYS1X', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0VlS3dwbTI2N3UwMG5WZ0Z6d2ZEZm15VEJ2UDdXd3R5dkFFblpZYSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jYW1lcmEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1791632588),
('T1KHPCZAMGDKDCCV80hs1fDIUtEmLSUQDXXrZE7r', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/154.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoickxjY095MVoxcFVvcmNEQW5FdmhPYXFpUVNZRU9wRE51ZHJNSmJNeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9jYW1lcmEiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1791442780),
('wV7RXJPAhPkBxhSeYyXnormcgVJsSHmGyAEaULJQ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid2VTdEtndkJMZXZzWlI1SG5RVVZGUG5zS1I5Q1lGR2xWUXNWRVF4RCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1793204564);

-- --------------------------------------------------------

--
-- Table structure for table `templates`
--

CREATE TABLE `templates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `layout_type` varchar(255) NOT NULL,
  `frame_image` varchar(255) DEFAULT NULL,
  `background_image` varchar(255) DEFAULT NULL,
  `slots` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`slots`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `templates`
--

INSERT INTO `templates` (`id`, `name`, `layout_type`, `frame_image`, `background_image`, `slots`, `created_at`, `updated_at`) VALUES
(4, 'Receipt', 'receipt', NULL, NULL, NULL, '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(5, 'Dream Bigger 2 x 2', '2x2', NULL, 'backgrounds/dream-bigger-2x2.jpg', '{\"fw\":239,\"fh\":589,\"radius\":10,\"holes\":[[22,119,94,110],[124,119,96,110],[22,236,94,109],[124,236,96,109]]}', '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(6, 'Good Moments 2 x 2', '2x2', NULL, 'backgrounds/good-moments-2x2.jpg', '{\"fw\":246,\"fh\":530,\"radius\":7,\"holes\":[[33,123,86,109],[128,123,85,109],[33,242,86,109],[128,242,80,109]]}', '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(7, 'PxT 2 x 2', '2x2', NULL, 'backgrounds/pxt-2x2.jpg', '{\"fw\":250,\"fh\":601,\"radius\":8,\"holes\":[[24,126,96,111],[135,126,96,111],[24,246,96,105],[135,246,96,105]]}', '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(8, 'Dream Bigger 2 x 3', '2x3', NULL, 'backgrounds/dream-bigger-2x3.png', '{\"fw\":1200,\"fh\":2880,\"radius\":51,\"holes\":[[98,560,476,403],[625,560,476,403],[98,1003,476,403],[625,1003,476,403],[98,1446,476,403],[625,1446,476,403]]}', '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(9, 'Good Moments 2 x 3', '2x3', NULL, 'backgrounds/good-moments-2x3.png', '{\"fw\":1200,\"fh\":2880,\"radius\":0,\"holes\":[[190,640,390,470],[620,640,390,470],[190,1155,390,470],[620,1155,390,470],[190,1670,390,470],[620,1670,390,470]]}', '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(10, 'PxT 2 x 3', '2x3', NULL, 'backgrounds/pxt-2x3.png', '{\"fw\":1200,\"fh\":2880,\"radius\":41,\"holes\":[[86,590,496,414],[617,590,496,414],[86,1038,496,414],[617,1038,496,414],[86,1486,496,414],[617,1486,496,414]]}', '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(11, 'Photobooth 2x2', '2x2', 'frames/photobooth-2x2.png', NULL, '{\"fw\":1200,\"fh\":1800,\"radius\":3,\"holes\":[[40,192,539,540],[620,192,539,540],[40,772,539,540],[620,772,539,540]]}', '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(12, 'Photobooth 2x3', '2x3', 'frames/photobooth-2x3.png', NULL, '{\"fw\":1200,\"fh\":1800,\"radius\":3,\"holes\":[[40,192,539,344],[620,192,539,344],[40,572,539,344],[620,572,539,344],[40,952,539,344],[620,952,539,344]]}', '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(13, 'Pixel to Reality 2x2', '2x2', 'frames/pixel-to-reality-2x2.png', NULL, '{\"fw\":1200,\"fh\":1800,\"radius\":3,\"holes\":[[40,192,539,540],[620,192,539,540],[40,772,539,540],[620,772,539,540]]}', '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(14, 'Pixel to Reality 2x3', '2x3', 'frames/pixel-to-reality-2x3.png', NULL, '{\"fw\":1200,\"fh\":1800,\"radius\":3,\"holes\":[[40,192,539,344],[620,192,539,344],[40,572,539,344],[620,572,539,344],[40,952,539,344],[620,952,539,344]]}', '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(15, 'RPL Pixel to Reality 2x2', '2x2', 'frames/rpl-pixel-to-reality-2x2.png', NULL, '{\"fw\":1200,\"fh\":1800,\"radius\":3,\"holes\":[[40,232,539,500],[620,232,539,500],[40,812,539,500],[620,812,539,500]]}', '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(16, 'RPL Pixel to Reality 2x3', '2x3', 'frames/rpl-pixel-to-reality-2x3.png', NULL, '{\"fw\":1200,\"fh\":1800,\"radius\":3,\"holes\":[[40,232,539,304],[620,232,539,304],[40,612,539,304],[620,612,539,304],[40,992,539,304],[620,992,539,304]]}', '2026-10-08 04:39:06', '2026-10-08 04:39:06'),
(17, 'Pixel Sky 2x2', '2x2', NULL, 'backgrounds/pixel-to-reality-sky.png', '{\"fw\":1333,\"fh\":2000,\"radius\":30,\"holes\":[[138,390,513,342],[681,390,513,342],[138,762,513,342],[681,762,513,342]]}', '2026-10-08 05:41:11', '2026-10-10 12:11:06'),
(18, 'Pixel Sky 2x3', '2x3', NULL, 'backgrounds/pixel-to-reality-sky.png', '{\"fw\":1333,\"fh\":2000,\"radius\":30,\"holes\":[[324,390,327,218],[681,390,327,218],[324,638,327,218],[681,638,327,218],[324,886,327,218],[681,886,327,218]]}', '2026-10-08 05:41:11', '2026-10-10 12:11:06');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `google_id`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin HOLD', 'admin@holdmoment.test', NULL, '$2y$12$bZm6euO1fFPy0TESjr21huAjELg0C2.q1waHTESzF1B1GslwKFqYS', NULL, 'admin', NULL, '2026-09-21 12:50:43', '2026-09-21 12:50:43'),
(2, 'Admin kedua', 'ezramuzzaqi@gmail.com', NULL, 'adminganteng', NULL, 'admin', NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `photos`
--
ALTER TABLE `photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `photos_user_id_foreign` (`user_id`),
  ADD KEY `photos_template_id_foreign` (`template_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `templates`
--
ALTER TABLE `templates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `photos`
--
ALTER TABLE `photos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `templates`
--
ALTER TABLE `templates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `photos`
--
ALTER TABLE `photos`
  ADD CONSTRAINT `photos_template_id_foreign` FOREIGN KEY (`template_id`) REFERENCES `templates` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `photos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
