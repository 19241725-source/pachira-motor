-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: May 18, 2026 at 10:30 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `data_pachira_motor`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `password`, `photo`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', 'admin@pachira.com', '$2y$12$pc4pnytzzKlaLHEHzdYPY.sTUZJq3MiCp5CIp30NXRx8xzp9Hlgza', NULL, NULL, '2026-04-13 01:54:18', '2026-04-13 01:54:18');

-- --------------------------------------------------------

--
-- Table structure for table `articles`
--

CREATE TABLE `articles` (
  `id` bigint UNSIGNED NOT NULL,
  `admin_id` bigint UNSIGNED DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `excerpt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `logo`, `created_at`, `updated_at`) VALUES
(1, 'Toyota', NULL, '2026-04-26 18:12:03', '2026-04-26 18:12:03'),
(2, 'Honda', NULL, '2026-04-26 18:13:12', '2026-04-26 18:13:12'),
(3, 'Suzuki', NULL, '2026-04-26 18:13:29', '2026-04-26 18:13:29'),
(4, 'Mitsubishi', NULL, '2026-04-26 18:14:00', '2026-04-26 18:14:00'),
(5, 'Daihatsu', NULL, '2026-04-26 18:14:15', '2026-04-26 18:14:15'),
(6, 'Nissan', NULL, '2026-04-26 18:14:27', '2026-04-26 18:14:27'),
(7, 'Mazda', NULL, '2026-04-26 18:14:37', '2026-04-26 18:14:37'),
(8, 'Isuzu', NULL, '2026-04-26 18:14:47', '2026-04-26 18:14:47'),
(9, 'Wuling', NULL, '2026-04-26 18:14:59', '2026-04-26 18:14:59'),
(10, 'Hyundai', NULL, '2026-04-26 18:15:17', '2026-04-26 18:15:17'),
(11, 'Kia', NULL, '2026-04-26 18:15:33', '2026-04-26 18:15:33'),
(12, 'BMW', NULL, '2026-04-26 18:15:51', '2026-04-26 18:15:51'),
(13, 'Mercedes-Benz', NULL, '2026-04-26 18:16:04', '2026-04-26 18:16:04'),
(14, 'Chevrolet', NULL, '2026-04-26 18:16:22', '2026-04-26 18:16:22'),
(15, 'Ford', NULL, '2026-04-26 18:16:32', '2026-04-26 18:16:32'),
(16, 'Lexus', NULL, '2026-04-26 18:16:45', '2026-04-26 18:16:45'),
(17, 'MG', NULL, '2026-04-26 18:17:05', '2026-04-26 18:17:05'),
(18, 'Subaru', NULL, '2026-04-26 18:17:32', '2026-04-26 18:17:32'),
(19, 'Volkswagen', NULL, '2026-04-26 18:17:42', '2026-04-26 18:17:42'),
(20, 'Hino', NULL, '2026-04-26 18:17:54', '2026-04-26 18:17:54'),
(21, 'Datsun', NULL, '2026-04-26 18:18:35', '2026-04-26 18:18:35'),
(22, 'Chery', NULL, '2026-04-26 18:18:46', '2026-04-26 18:18:46');

-- --------------------------------------------------------

--
-- Table structure for table `careers`
--

CREATE TABLE `careers` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `department` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `experience` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `employment_type` enum('Full Time','Part Time','Contract','Freelance') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Full Time',
  `summary` text COLLATE utf8mb4_unicode_ci,
  `description` longtext COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `id` bigint UNSIGNED NOT NULL,
  `license_plate` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `admin_id` bigint UNSIGNED DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transmission` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Manual',
  `fuel_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Bensin',
  `seats` int NOT NULL DEFAULT '5',
  `engine_cc` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `body_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wheel_drive` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `has_bpkb` tinyint(1) NOT NULL DEFAULT '1',
  `has_stnk` tinyint(1) NOT NULL DEFAULT '1',
  `is_tax_active` tinyint(1) NOT NULL DEFAULT '1',
  `tax_expiry` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tax_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `tax_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `interest_rate` decimal(5,2) NOT NULL DEFAULT '6.00',
  `year` int NOT NULL,
  `price` decimal(15,2) NOT NULL,
  `purchase_price` decimal(15,2) NOT NULL DEFAULT '0.00',
  `registration_cost` decimal(15,2) NOT NULL DEFAULT '0.00',
  `tax_cost` decimal(15,2) NOT NULL DEFAULT '0.00',
  `shipping_cost` decimal(15,2) NOT NULL DEFAULT '0.00',
  `document_cost` decimal(15,2) NOT NULL DEFAULT '0.00',
  `other_costs` decimal(15,2) NOT NULL DEFAULT '0.00',
  `payment_options` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Cash',
  `min_dp` decimal(15,2) DEFAULT NULL,
  `installment` decimal(15,2) DEFAULT NULL,
  `tenor` int DEFAULT NULL,
  `mileage` int NOT NULL,
  `condition` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Available',
  `buyer_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buyer_phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buyer_address` text COLLATE utf8mb4_unicode_ci,
  `sold_at` date DEFAULT NULL,
  `final_sold_price` decimal(15,2) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`id`, `license_plate`, `admin_id`, `title`, `brand`, `model`, `transmission`, `fuel_type`, `seats`, `engine_cc`, `body_type`, `color`, `wheel_drive`, `has_bpkb`, `has_stnk`, `is_tax_active`, `tax_expiry`, `tax_amount`, `tax_status`, `interest_rate`, `year`, `price`, `purchase_price`, `registration_cost`, `tax_cost`, `shipping_cost`, `document_cost`, `other_costs`, `payment_options`, `min_dp`, `installment`, `tenor`, `mileage`, `condition`, `description`, `status`, `buyer_name`, `buyer_phone`, `buyer_address`, `sold_at`, `final_sold_price`, `is_featured`, `image_path`, `created_at`, `updated_at`) VALUES
(26, NULL, 1, 'HONDA BRIO E MT TH 2024', 'Honda', 'Brio E', 'Manual / MT', 'Bensin', 4, '1200', 'LCGC', 'Hitam', 'FWD (Front Wheel Drive)', 1, 1, 1, '2029', 0.00, 'Active', 6.00, 2024, 178000000.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 'Cash & Kredit', 30000000.00, 4100000.00, 59, 16248, 'Bekas (Sangat Baik)', 'Dp 30jt\r\nAngs 4.100.000/59x\r\n\r\nHarga Rp. 178.000.000\r\n-———————————————\r\nINFO LEBIH LANJUT : ANNISA\r\nTELP : 0852 4556 7272\r\nWA : http://wasap.my/+6285245567272\r\n\r\nKondisi Mobil :\r\n👉Tangan pertama\r\n👉Interior Full Ori Pabrikan\r\n👉Jok Tebal\r\n👉Kaki kaki empuk\r\n👉Pajak Panjang\r\n👉Mesin Halus\r\n👉Body Mulus\r\n👉Surat menyurat lengkap\r\n\r\n📍 Lokasi : PACHIRA MOTOR\r\nJL. DR SUTOMO NO 6-8B Pontianak\r\n( Sebelum Lampu Merah Sebelah Kanan )\r\n•\r\n•\r\nMELAYANI :\r\n✅ Pembelian CASH & KREDIT\r\n✅ Tukar Tambah Mobil Bekas Anda\r\n✅ Penawaran & Kesepakatan Harga Terbaik\r\n✅ Proses Kredit Dibantu Sampai Lolos*', 'Available', NULL, NULL, NULL, NULL, 178000000.00, 1, 'cars/JAc3JeuPnizUFl4rqiT0VIXrcwv6i7p01dKKuedB.webp', '2026-05-10 23:02:33', '2026-05-11 21:36:57'),
(27, NULL, 1, 'HONDA CRV 2.0 AT TH 2010', 'Honda', 'CRV', 'Matic - CVT', 'Bensin', 7, '1997', 'CROSSOVER', 'Silver', 'FWD (Front Wheel Drive)', 1, 1, 1, '2026', 0.00, 'Active', 6.00, 2010, 137000000.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 'Cash & Kredit', 35000000.00, 3440000.00, 59, 187154, 'Bekas (Sangat Baik)', 'HONDA CRV 2.0 AT TH 2010\r\n\r\nDp 35jt\r\nAngs 3.440.000/47x\r\n\r\nHarga Rp. 137.000.000\r\n-———————————————\r\nINFO LEBIH LANJUT : ANNISA\r\nTELP : 0852 4556 7272\r\nWA : http://wasap.my/+6285245567272\r\n\r\nKondisi Mobil :\r\n👉Tangan pertama\r\n👉Interior Full Ori Pabrikan\r\n👉Jok Tebal\r\n👉Kaki kaki empuk\r\n👉Pajak Panjang\r\n👉Mesin Halus\r\n👉Body Mulus\r\n👉Surat menyurat lengkap\r\n\r\n📍 Lokasi : PACHIRA MOTOR\r\nJL. DR SUTOMO NO 6-8B Pontianak\r\n( Sebelum Lampu Merah Sebelah Kanan )\r\n•\r\n•\r\nMELAYANI :\r\n✅ Pembelian CASH & KREDIT\r\n✅ Tukar Tambah Mobil Bekas Anda\r\n✅ Penawaran & Kesepakatan Harga Terbaik\r\n✅ Proses Kredit Dibantu Sampai Lolos*', 'Available', NULL, NULL, NULL, NULL, 137000000.00, 0, 'cars/n8lwqZMVGNbyZRYzofRdmzLlXSgOVioTH2tFXPSt.webp', '2026-05-10 23:29:30', '2026-05-11 21:36:32'),
(28, NULL, 1, 'TOYOTA VENTURER BENSIN AT TH 2020', 'Toyota', 'Innova Venturer', 'Manual / MT', 'Bensin', 6, '2.000', 'MPV', 'Grey Metalik', 'RWD (Rear Wheel Drive)', 1, 1, 1, '2030', 0.00, 'Active', 6.00, 2020, 375000000.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 'Cash & Kredit', 30000000.00, 8920000.00, 59, 48507, 'Bekas (Sangat Baik)', 'INFO LEBIH LANJUT : ANNISA\r\nTELP : 0852 4556 7272\r\nWA : http://wasap.my/+6285245567272\r\n\r\nKondisi Mobil :\r\n👉Tangan pertama\r\n👉Interior Full Ori Pabrikan\r\n👉Jok Tebal\r\n👉Kaki kaki empuk\r\n👉Pajak Panjang\r\n👉Mesin Halus\r\n👉Body Mulus\r\n👉Surat menyurat lengkap\r\n\r\nBUKA SENIN - SABTU\r\nJAM 07.00 - 17.00 WIB\r\n\r\n📍 Lokasi : PACHIRA MOTOR\r\nJL. DR SUTOMO NO 6-8B Pontianak\r\n( Sebelum Lampu Merah Sebelah Kanan )\r\n•\r\n•\r\nMELAYANI :\r\n✅ Pembelian CASH & KREDIT\r\n✅ Tukar Tambah Mobil Bekas Anda\r\n✅ Penawaran & Kesepakatan Harga Terbaik\r\n✅ Proses Kredit Dibantu Sampai Lolos*', 'Available', NULL, NULL, NULL, NULL, 375000000.00, 0, 'cars/2t0LbsJfDi2jlqlDpf32W1ezBXJmrndzoPOPiTBE.webp', '2026-05-11 20:07:35', '2026-05-11 21:41:20');

-- --------------------------------------------------------

--
-- Table structure for table `car_images`
--

CREATE TABLE `car_images` (
  `id` bigint UNSIGNED NOT NULL,
  `car_id` bigint UNSIGNED NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `car_images`
--

INSERT INTO `car_images` (`id`, `car_id`, `image_path`, `sort_order`, `created_at`, `updated_at`) VALUES
(9, 26, 'cars/gallery/llyHW1ywalpw0USXyaf4L4DlkbeOXYbfW9pXIfBH.webp', 0, '2026-05-10 23:04:39', '2026-05-10 23:04:39'),
(10, 26, 'cars/gallery/jMac38RG1hVDfIvTjRBtIxOcW7Q0XapFTYe9YUYu.webp', 0, '2026-05-10 23:04:56', '2026-05-10 23:04:56'),
(11, 26, 'cars/gallery/epNJU5No2c9FMKuCjHt1SaUJJShugEBoATnPY1pA.webp', 0, '2026-05-10 23:05:24', '2026-05-10 23:05:24'),
(12, 26, 'cars/gallery/Dj5BFztQGY72e4S2isx4505XGzfEQLRnfYBFg4O4.webp', 0, '2026-05-10 23:05:42', '2026-05-10 23:05:42'),
(13, 27, 'cars/gallery/QTLuVZNsEPPqD81W6V6jqjq8tOEjVSemlZwLinFw.webp', 0, '2026-05-10 23:29:30', '2026-05-10 23:29:30'),
(18, 27, 'cars/gallery/TBfhpg09EQGB7YezaqOoyBpPYveknjLJIAzkQb5Y.webp', 0, '2026-05-10 23:37:06', '2026-05-10 23:37:06'),
(19, 27, 'cars/gallery/wQH0i27Hhzb5aDyNzxQoSYxMm1LbIfEANFZ0qtvr.webp', 0, '2026-05-10 23:37:06', '2026-05-10 23:37:06'),
(20, 27, 'cars/gallery/nRbjFCROtM1QiBhbl0fb7XyQXV6lBOSzTnJLeWYV.webp', 0, '2026-05-10 23:37:06', '2026-05-10 23:37:06'),
(21, 27, 'cars/gallery/ulJaRhxLwkE75miywtoOQKWSCvfCT1ytdq870fg9.webp', 0, '2026-05-10 23:37:06', '2026-05-10 23:37:06'),
(22, 27, 'cars/gallery/BAjreoK92TMqJWLGBmkJ4cjptqPgVijelouo7QWG.webp', 0, '2026-05-10 23:37:06', '2026-05-10 23:37:06'),
(23, 28, 'cars/gallery/IBLNPaupoYymosjoq02p32wr9fmOonsqnCxPhAuj.webp', 0, '2026-05-11 20:07:36', '2026-05-11 20:07:36'),
(24, 28, 'cars/gallery/hXd3FeVqeEo07uW46Pt63WLA79eCI5Qjx5H3pcgR.webp', 0, '2026-05-11 20:07:36', '2026-05-11 20:07:36'),
(25, 28, 'cars/gallery/bzhzh00UtKmFRlx7azKMXoN7I7nHN3m51n6MPEPK.webp', 0, '2026-05-11 20:07:36', '2026-05-11 20:07:36'),
(26, 28, 'cars/gallery/jK7QydkbW9OdHM8tS9G909bU0c6xwHuOMfjOeGZN.webp', 0, '2026-05-11 20:07:37', '2026-05-11 20:07:37');

-- --------------------------------------------------------

--
-- Table structure for table `car_types`
--

CREATE TABLE `car_types` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon_svg` text COLLATE utf8mb4_unicode_ci,
  `icon_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `car_types`
--

INSERT INTO `car_types` (`id`, `name`, `slug`, `icon_svg`, `icon_path`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'HATCHBACK', 'hatchback', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M21 16.5c0 .8-.7 1.5-1.5 1.5s-1.5-.7-1.5-1.5.7-1.5 1.5-1.5 1.5.7 1.5 1.5zm-15 0c0 .8-.7 1.5-1.5 1.5s-1.5-.7-1.5-1.5.7-1.5 1.5-1.5 1.5.7 1.5 1.5zm16-4.5v3h-1.1c-.5-1.7-2-3-3.9-3s-3.4 1.3-3.9 3h-2.2c-.5-1.7-2-3-3.9-3s-3.4 1.3-3.9 3H2v-3l2.5-3.5h11l3.5 3.5h3z\"/></svg>', 'icons/DsUkHvU637Wkh9jDnqVfOycuK2AF4EeOaiaBux9K.jpg', 2, 1, '2026-04-28 02:22:36', '2026-04-28 18:27:26'),
(2, 'SUV', 'suv', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M22 13v3h-1.1c-.5-1.7-2-3-3.9-3s-3.4 1.3-3.9 3h-2.2c-.5-1.7-2-3-3.9-3s-3.4 1.3-3.9 3H2V11l2-3h14l4 5zM7 17a1 1 0 110-2 1 1 0 010 2zm10 0a1 1 0 110-2 1 1 0 010 2z\"/></svg>', 'icons/5m2aYXwRuq5YaYbSTprBtd4P6vRk2OpXsLIZY47S.jpg', 10, 1, '2026-04-28 02:22:36', '2026-04-28 18:46:55'),
(3, 'SEDAN', 'sedan', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M18.92 6.01C18.72 5.42 18.16 5 17.5 5h-11c-.66 0-1.21.42-1.42 1.01L3 12v8c0 .55.45 1 1 1h1c.55 0 1-.45 1-1v-1h12v1c0 .55.45 1 1 1h1c.55 0 1-.45 1-1v-8l-2.08-5.99zM6.5 16c-.83 0-1.5-.67-1.5-1.5S5.67 13 6.5 13s1.5.67 1.5 1.5S7.33 16 6.5 16zm11 0c-.83 0-1.5-.67-1.5-1.5s.67-1.5 1.5-1.5 1.5.67 1.5 1.5-.67 1.5-1.5 1.5zM5 11l1.5-4.5h11L19 11H5z\"/></svg>', 'icons/oJN8qkJBIFteK4W60ROu5XpbeoFVWJRSEYTlekZh.jpg', 9, 1, '2026-04-28 02:22:36', '2026-04-28 18:45:09'),
(4, 'MPV', 'mpv', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M22 11l-3-4H5L2 11v6h2a3 3 0 006 0h4a3 3 0 006 0h2v-6zM7 18a1 1 0 110-2 1 1 0 010 2zm10 0a1 1 0 110-2 1 1 0 010 2z\"/></svg>', 'icons/7whECG2lzhXn2ErSynhWuesaCzH0UN7JbzlrCUMb.jpg', 7, 1, '2026-04-28 02:22:36', '2026-04-28 18:41:44'),
(5, 'TRUCK', 'truck', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M20 8h-3V4H3c-1.1 0-2 .9-2 2v11h2c0 1.66 1.34 3 3 3s3-1.34 3-3h6c0 1.66 1.34 3 3 3s3-1.34 3-3h2v-5l-3-4zM6 18.5c-.83 0-1.5-.67-1.5-1.5s.67-1.5 1.5-1.5 1.5.67 1.5 1.5-.67 1.5-1.5 1.5zm12 0c-.83 0-1.5-.67-1.5-1.5s.67-1.5 1.5-1.5 1.5.67 1.5 1.5-.67 1.5-1.5 1.5z\"/></svg>', 'icons/Sd8AI0AmRHeGLHWqfjk5sw2Cb1Mhh8tNe4vFQ1Tx.jpg', 11, 1, '2026-04-28 02:22:36', '2026-04-28 18:48:39'),
(6, 'BLINDVAN', 'blindvan', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M21 11l-3-4H6L3 11v5h2a3 3 0 006 0h2a3 3 0 006 0h2v-5zM7 17a1 1 0 110-2 1 1 0 010 2zm10 0a1 1 0 110-2 1 1 0 010 2z\"/></svg>', 'icons/7bUCzx1JSV3abHNd5UikkhdvBABMDW40MWOB4fLs.jpg', 1, 1, '2026-04-28 02:22:36', '2026-04-28 19:00:36'),
(7, 'LOW SUV', 'low-suv', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M22 13v3h-1.1c-.5-1.7-2-3-3.9-3s-3.4 1.3-3.9 3h-2.2c-.5-1.7-2-3-3.9-3s-3.4 1.3-3.9 3H2V11l2-3h14l4 5zM7 17a1 1 0 110-2 1 1 0 010 2zm10 0a1 1 0 110-2 1 1 0 010 2z\"/></svg>', 'icons/DV5Xhbx8AVPnZwjBOMNgcqnjD1a9TNajHBfycu1Q.jpg', 3, 1, '2026-04-28 02:50:14', '2026-04-28 18:28:52'),
(8, 'JEEP', 'jeep', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M22 13v2h-2v-2h-2v2H6v-2H4v2H2v-2l1-4h18l1 4zM7 17a1 1 0 110-2 1 1 0 010 2zm10 0a1 1 0 110-2 1 1 0 010 2z\"/></svg>', 'icons/igWDALSHpLzScg2griDgnpTueSUoTk3WI7vbN5at.jpg', 4, 1, '2026-04-28 02:50:14', '2026-04-28 18:30:59'),
(9, 'LCGC', 'lcgc', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M18.92 6.01C18.72 5.42 18.16 5 17.5 5h-11c-.66 0-1.21.42-1.42 1.01L3 12v8c0 .55.45 1 1 1h1c.55 0 1-.45 1-1v-1h12v1c0 .55.45 1 1 1h1c.55 0 1-.45 1-1v-8l-2.08-5.99z\"/></svg>', 'icons/aaqZCvzSLet8Zp9SXIzPRkcOs9ex9NBevVVuHHwP.jpg', 5, 1, '2026-04-28 02:50:14', '2026-04-28 18:35:46'),
(10, 'MINIBUS', 'minibus', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M4 16c0 .55.45 1 1 1h1c.55 0 1-.45 1-1s-.45-1-1-1H5c-.55 0-1 .45-1 1zm12 0c0 .55.45 1 1 1h1c.55 0 1-.45 1-1s-.45-1-1-1h-1c-.55 0-1 .45-1 1zM20 2H4c-1.1 0-2 .9-2 2v12c0 1.1.9 2 2 2h1c0 1.66 1.34 3 3 3s3-1.34 3-3h2c0 1.66 1.34 3 3 3s3-1.34 3-3h1c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zM7 13H4V9h3v4zm5 0H9V9h3v4zm5 0h-3V9h3v4z\"/></svg>', 'icons/w0r8bJFOHPdnCNrEB6MWZ4ld4xnL7T2gS3b9pXUn.jpg', 6, 1, '2026-04-28 02:50:15', '2026-04-28 18:37:59'),
(11, 'PICKUP', 'pickup', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M21 11l-3-4h-4V4H3c-1.1 0-2 .9-2 2v11h2a3 3 0 006 0h6a3 3 0 006 0h2v-6zM7 17a1 1 0 110-2 1 1 0 010 2zm10 0a1 1 0 110-2 1 1 0 010 2z\"/></svg>', 'icons/VUSUbg0hvFwKgHX85cs7i1VHvx16e5K0OVpHsWON.jpg', 8, 1, '2026-04-28 02:50:15', '2026-04-28 18:43:34'),
(12, 'SUPER CAB', 'super-cab', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M21 11l-3-4h-4V4H3c-1.1 0-2 .9-2 2v11h2a3 3 0 006 0h6a3 3 0 006 0h2v-6zM7 17a1 1 0 110-2 1 1 0 010 2zm10 0a1 1 0 110-2 1 1 0 010 2z\"/></svg>', 'icons/MuCqoq9juscjRvq9OVBfFqQrzIdrDLagyJIrBRXC.jpg', 12, 1, '2026-04-28 02:50:15', '2026-04-28 18:50:05'),
(13, 'VAN', 'van', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M20 8h-3V4H3c-1.1 0-2 .9-2 2v11h2c0 1.66 1.34 3 3 3s3-1.34 3-3h10c0 1.66 1.34 3 3 3s3-1.34 3-3h2v-5l-3-4z\"/></svg>', 'icons/Fh66qJEOdCr31eDoAtrfxLqQoMFjqMaBbbqcXlWd.jpg', 13, 1, '2026-04-28 02:50:15', '2026-04-28 18:51:34'),
(14, 'BOX', 'box', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M3 4c-1.1 0-2 .9-2 2v11h2a3 3 0 006 0h10a3 3 0 006 0h2V6c0-1.1-.9-2-2-2H3zm4 13a1 1 0 110-2 1 1 0 010 2z\"/></svg>', 'icons/01HdRUp6sYfLSk50fNdE9Ee7DuyGVYfIzOa9CCxS.jpg', 14, 1, '2026-04-28 02:50:15', '2026-04-28 18:53:03'),
(15, 'DOUBLE CABIN', 'double-cabin', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M21 11l-3-4h-4V4H3c-1.1 0-2 .9-2 2v11h2a3 3 0 006 0h6a3 3 0 006 0h2v-6zM7 17a1 1 0 110-2 1 1 0 010 2zm10 0a1 1 0 110-2 1 1 0 010 2z\"/></svg>', 'icons/Z5RNhCHmkumGz44CmmHBkELRRdOMe7EHl70mjaVt.jpg', 15, 1, '2026-04-28 02:50:15', '2026-04-28 18:54:31'),
(16, 'S - CROSS', 's-cross', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M22 13v3h-1.1c-.5-1.7-2-3-3.9-3s-3.4 1.3-3.9 3h-2.2c-.5-1.7-2-3-3.9-3s-3.4 1.3-3.9 3H2V11l2-3h14l4 5zM7 17a1 1 0 110-2 1 1 0 010 2zm10 0a1 1 0 110-2 1 1 0 010 2z\"/></svg>', 'icons/6Mns6UldJEZJHNwjMqUNqjcQpqe75S7GslvNCoJC.jpg', 16, 1, '2026-04-28 02:50:15', '2026-04-28 18:55:45'),
(17, 'DUMP TRUCK', 'dump-truck', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M20 8h-3V4H3c-1.1 0-2 .9-2 2v11h2c0 1.66 1.34 3 3 3s3-1.34 3-3h6c0 1.66 1.34 3 3 3s3-1.34 3-3h2v-5l-3-4zM6 18.5c-.83 0-1.5-.67-1.5-1.5s.67-1.5 1.5-1.5 1.5.67 1.5 1.5-.67 1.5-1.5 1.5zm12 0c-.83 0-1.5-.67-1.5-1.5s.67-1.5 1.5-1.5 1.5.67 1.5 1.5-.67 1.5-1.5 1.5z\"/></svg>', 'icons/QE1F9DyQlsXj3jRvGJ282ngL0yGfDR7tfSDUR9CI.jpg', 17, 1, '2026-04-28 02:50:15', '2026-04-28 18:57:08'),
(18, 'CROSSOVER', 'crossover', '<svg viewBox=\"0 0 24 24\" fill=\"currentColor\"><path d=\"M22 13v3h-1.1c-.5-1.7-2-3-3.9-3s-3.4 1.3-3.9 3h-2.2c-.5-1.7-2-3-3.9-3s-3.4 1.3-3.9 3H2V11l2-3h14l4 5zM7 17a1 1 0 110-2 1 1 0 010 2zm10 0a1 1 0 110-2 1 1 0 010 2z\"/></svg>', 'icons/xF4Ci05l1qiJZ6g5n13qXAdOhqFLZr6HRULoHEGk.jpg', 18, 1, '2026-04-28 02:50:15', '2026-04-28 18:58:51');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `csr_posts`
--

CREATE TABLE `csr_posts` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `summary` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_date` date DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint UNSIGNED NOT NULL,
  `question` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `answer` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `guest_messages`
--

CREATE TABLE `guest_messages` (
  `id` bigint UNSIGNED NOT NULL,
  `session_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `sent_by` enum('guest','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'guest',
  `admin_id` bigint UNSIGNED DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `guest_messages`
--

INSERT INTO `guest_messages` (`id`, `session_id`, `name`, `message`, `sent_by`, `admin_id`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 'VI6raqCazlm2u50Sl1VTpxOsDmzgSZ1v3nuQHDcx', 'Guest', 'HAI', 'guest', NULL, 1, '2026-04-20 02:46:18', '2026-04-20 02:48:20'),
(2, 'VI6raqCazlm2u50Sl1VTpxOsDmzgSZ1v3nuQHDcx', NULL, 'HAI JUGA', 'admin', 1, 0, '2026-04-20 02:48:20', '2026-04-20 02:48:20');

-- --------------------------------------------------------

--
-- Table structure for table `insurance_claims`
--

CREATE TABLE `insurance_claims` (
  `id` bigint UNSIGNED NOT NULL,
  `car_id` bigint UNSIGNED NOT NULL,
  `customer_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `policy_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `claim_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'Jenis klaim: Perbaikan, Kecelakaan, Kehilangan, dll',
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` enum('Pending','Processing','Approved','Rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `claim_date` date NOT NULL,
  `estimated_cost` decimal(15,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `admin_id` bigint UNSIGNED NOT NULL,
  `sent_by` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `user_id`, `admin_id`, `sent_by`, `message`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'user', 'hai', 1, '2026-04-13 17:18:29', '2026-04-13 17:18:50');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_11_000000_create_admins_table', 1),
(2, '2014_10_12_000000_create_users_table', 1),
(3, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(4, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2026_04_06_022429_create_messages_table', 1),
(7, '2026_04_06_100000_create_cars_table', 1),
(8, '2026_04_06_100001_create_transactions_table', 1),
(9, '2026_04_08_000000_add_credit_system_to_cars_table', 1),
(10, '2026_04_08_000001_fix_cars_table_columns', 1),
(11, '2026_04_10_080214_create_car_images_table', 1),
(12, '2026_04_10_081459_add_luxury_fields_to_cars_table', 1),
(13, '2026_04_13_083509_create_categories_table', 1),
(14, '2026_04_14_004443_add_google_id_to_users_table', 2),
(15, '2026_04_14_005817_create_wishlists_table', 3),
(16, '2026_04_15_015133_add_google_to_users_table', 4),
(17, '2026_04_20_074617_add_document_fields_to_cars_table', 5),
(19, '2026_04_20_081045_create_sales_people_table', 7),
(20, '2026_04_20_081101_update_transactions_table_for_admin_finance', 7),
(21, '2026_04_20_080645_create_insurance_claims_table', 8),
(22, '2026_04_20_093010_create_guest_messages_table', 9),
(23, '2026_04_21_051541_add_body_type_to_cars_table', 10),
(24, '2026_04_21_052208_add_body_type_to_cars_table', 10),
(25, '2026_04_21_190000_create_articles_table', 11),
(26, '2026_04_21_190100_create_pages_table', 11),
(27, '2026_04_21_190200_create_careers_table', 11),
(28, '2026_04_21_190300_create_csr_posts_table', 11),
(29, '2026_04_21_190400_create_faqs_table', 11),
(30, '2026_04_27_000000_create_brands_table', 12),
(31, '2026_04_27_000001_add_hpp_and_tax_to_cars_table', 12),
(32, '2026_04_27_012303_add_color_and_wheel_drive_to_cars_table', 13),
(33, '2026_04_28_005129_add_sold_details_to_cars_table', 13),
(34, '2026_04_28_005134_create_settings_table', 13),
(35, '2026_04_28_055540_add_license_plate_to_cars_table', 14),
(36, '2026_04_28_091839_create_car_types_table', 15);

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `eyebrow` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `intro` text COLLATE utf8mb4_unicode_ci,
  `content` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `title`, `slug`, `eyebrow`, `intro`, `content`, `created_at`, `updated_at`) VALUES
(1, 'Panduan Konsultasi', 'panduan-konsultasi', 'Panduan', 'Konsultasi membantu calon pembeli memilih unit, menyesuaikan budget, dan memahami langkah terbaik sebelum transaksi dilakukan.', 'Langkah Konsultasi\nPilih unit yang paling menarik perhatian Anda dari katalog mobil.\nHubungi admin melalui WhatsApp untuk cek stok, kondisi unit, dan informasi awal.\nSampaikan kebutuhan penggunaan, budget, dan preferensi transmisi atau tipe bodi.\nTim kami akan membantu mengarahkan ke unit yang paling sesuai.\n\nYang Bisa Dikonsultasikan\nKetersediaan unit terbaru.\nPerbandingan beberapa unit dengan budget yang sama.\nEstimasi pembayaran cash atau kredit.\nPersiapan kunjungan ke lokasi.', '2026-04-21 05:26:26', '2026-04-21 05:26:26'),
(2, 'Panduan Tukar Tambah', 'panduan-tukar-tambah', 'Panduan', 'Program tukar tambah memudahkan Anda upgrade kendaraan tanpa harus menjual unit lama sendiri terlebih dahulu.', 'Alur Tukar Tambah\nKirim data mobil lama seperti merk, tipe, tahun, kilometer, dan foto terbaru.\nTim kami melakukan appraisal awal untuk memberikan estimasi nilai tukar tambah.\nPilih unit pengganti yang Anda incar dari katalog Pachira Motor.\nKami bantu hitungkan selisih pembayaran dan opsi pelunasannya.\n\nDokumen yang Umum Disiapkan\nSTNK dan BPKB kendaraan lama.\nKTP pemilik kendaraan.\nRiwayat servis bila tersedia.\nFoto eksterior dan interior unit lama.', '2026-04-21 05:26:26', '2026-04-21 05:26:26'),
(3, 'Panduan Kredit Mobil', 'panduan-kredit-mobil', 'Panduan', 'Kami membantu calon pembeli memahami simulasi kredit, persyaratan, dan alur pengajuan sebelum unit dibawa pulang.', 'Tahapan Pengajuan\nPilih unit yang ingin diajukan.\nDiskusikan simulasi DP, tenor, dan estimasi angsuran dengan admin.\nLengkapi dokumen pengajuan sesuai kebutuhan leasing.\nTunggu hasil evaluasi dan lanjut ke proses serah terima unit jika disetujui.\n\nCatatan Penting\nBesaran DP dan angsuran mengikuti profil pengajuan dan kebijakan leasing.\nPersetujuan kredit tidak bersifat otomatis.\nData yang lengkap mempercepat proses verifikasi.', '2026-04-21 05:26:26', '2026-04-21 05:26:26'),
(4, 'Tentang Kami', 'tentang-kami', 'Profil', 'Pachira Motor hadir sebagai showroom mobil bekas yang fokus pada transparansi unit, pelayanan responsif, dan pengalaman beli yang lebih nyaman.', 'Fokus Kami\nMenyajikan pilihan unit dengan informasi yang lebih jelas.\nMembantu pembeli menentukan opsi cash, kredit, atau tukar tambah.\nMembangun komunikasi yang cepat dan mudah dipahami.\n\nKomitmen Layanan\nRespons cepat melalui WhatsApp.\nPendampingan selama proses pemilihan unit.\nDukungan konsultasi sebelum dan saat transaksi berjalan.', '2026-04-21 05:26:26', '2026-04-21 05:26:26'),
(5, 'Kunjungi Kami', 'kunjungi-kami', 'Lokasi', 'Kami membuka kesempatan bagi calon pembeli untuk melihat unit secara langsung, berdiskusi dengan tim, dan melakukan pengecekan awal di lokasi.', 'Informasi Lokasi\nAlamat: Jl. DR. Sutomo No. 6B, Pontianak.\nTelepon/WhatsApp: +62 852 4556 7272.\nSilakan konfirmasi jadwal kunjungan lebih dulu untuk memastikan unit tersedia.\n\nSaat Berkunjung\nSampaikan unit yang ingin dilihat.\nBawa identitas bila ingin lanjut ke proses administrasi.\nTanyakan detail kondisi, dokumen, dan opsi pembayaran kepada tim kami.', '2026-04-21 05:26:26', '2026-04-21 05:26:26'),
(7, 'Kebijakan Privasi', 'kebijakan-privasi', 'Privasi', 'Kami menjaga informasi yang Anda kirimkan saat menghubungi Pachira Motor dan menggunakannya hanya untuk keperluan komunikasi layanan.', 'Data yang Dapat Dikumpulkan\nNama dan nomor kontak yang Anda kirimkan melalui WhatsApp atau formulir.\nInformasi kebutuhan pembelian, kredit, atau tukar tambah.\nData unit lama jika Anda mengajukan appraisal.\n\nPenggunaan Data\nMenjawab pertanyaan dan kebutuhan layanan.\nMenyiapkan simulasi kredit atau appraisal tukar tambah.\nMengatur kunjungan dan tindak lanjut transaksi.', '2026-04-21 05:26:26', '2026-04-21 05:26:26'),
(8, 'Pilih unit terbaru dengan informasi yang langsung terbaca.', 'beranda-mobil-terbaru', 'Mobil Terbaru', 'Setiap kartu menampilkan foto, spesifikasi utama, harga, dan akses cepat ke admin agar proses pencarian unit terasa lebih efisien.', 'Section ini tampil di halaman pertama.\nUbah judul, eyebrow, atau intro dari admin agar beranda langsung ikut berubah.', '2026-04-22 07:19:59', '2026-04-22 07:19:59'),
(9, 'Syarat & Ketentuan', 'syarat-ketentuan', 'Pachira Motor', 'Informasi penting sebelum lanjut ke proses pembelian.', 'Prosedur Pembelian & Administrasi\nUntuk pembelian cash, calon pembeli cukup menyiapkan identitas dasar dan data pendukung seperlunya.\nSimulasi kredit menyesuaikan profil, tenor, DP, dan kebijakan leasing saat proses pengajuan berjalan.\nStatus ketersediaan unit dapat berubah sewaktu-waktu, sehingga konfirmasi langsung ke admin sangat disarankan.\nPengecekan fisik, riwayat servis, dan dokumen tetap disarankan dilakukan saat visit atau closing.', '2026-04-28 02:12:07', '2026-04-28 02:12:07');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sales_people`
--

CREATE TABLE `sales_people` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `commission_rate` decimal(5,2) NOT NULL DEFAULT '0.00',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint UNSIGNED NOT NULL,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'operational_hours_mon_sat', '08:00 - 17:00 WIB', NULL, '2026-05-10 19:39:20'),
(2, 'operational_hours_sun', '09:00 - 15:00 WIB', NULL, '2026-05-10 19:39:20'),
(3, 'showroom_address', 'Komp. Ruko lido, Jl. Dr. Sutomo No.6B, Sungai Bangkong, Kec. Pontianak Kota, Kota Pontianak, Kalimantan Barat 78113, Indonesia', NULL, '2026-04-28 01:42:19'),
(4, 'closed_reason', '', '2026-04-27 23:25:40', '2026-04-28 02:03:48'),
(5, 'is_closed', '0', '2026-04-27 23:25:40', '2026-04-29 20:29:19'),
(6, 'store_photo', 'settings/U40SSnhRq8vhNpLKGrNrzCPRuxiY4UqILK7I7pfv.jpg', '2026-04-27 23:25:40', '2026-04-27 23:53:47');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `sales_person_id` bigint UNSIGNED DEFAULT NULL,
  `type` enum('Purchase','Sale') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Sale',
  `buying_price` decimal(15,2) NOT NULL DEFAULT '0.00',
  `selling_price` decimal(15,2) NOT NULL DEFAULT '0.00',
  `discount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `other_costs` decimal(15,2) NOT NULL DEFAULT '0.00',
  `net_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `profit` decimal(15,2) NOT NULL DEFAULT '0.00',
  `commission_amount` decimal(15,2) NOT NULL DEFAULT '0.00',
  `car_id` bigint UNSIGNED NOT NULL,
  `transaction_date` date NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `payment_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `google_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `google_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `google_id`, `name`, `email`, `password`, `google_token`, `photo`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Budi Pelanggan', 'user@pachira.com', '$2y$12$7wNfjtGLcR7g/nA7JzM.IOeoKB3MMVZOmfEGFA82MwDSj8PsIseqq', NULL, NULL, NULL, '2026-04-13 01:54:18', '2026-04-13 01:54:18'),
(2, '104903202972596900212', 'VALENTINUS YOGA', 'valentinusyoga5@gmail.com', '$2y$12$LBMYS8cuPQsT7TXdkFG72.hjfBXQtsK/ZxWvDsaa0UYSx2LYFxzpm', 'NULL.a0Aa7MYiriLDQ5YxbdTlYGdDj--ImPAZkIfx5tW1NFe_wfQnVE5eISgB6xOiDt3-8Ug_HZfZ8vOoBxaNdo4jsGusYMVIF3-4O0k7HSpbjpSjfO6DgD9w5seDuBEfM3TF32y-Hp0LokEGZIHsPu9Ds1dbJT2IN3jrEeI8xHC3gVOXK_DLsRWk6kTDaoc9T53CTDovyzfUkaCgYKAboSARISFQHGX2Mi2mjseZYKoeJLCIYfFKrtUQ0206', NULL, NULL, '2026-04-15 20:46:16', '2026-04-15 20:46:16');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `car_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`);

--
-- Indexes for table `articles`
--
ALTER TABLE `articles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `articles_slug_unique` (`slug`),
  ADD KEY `articles_admin_id_foreign` (`admin_id`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_name_unique` (`name`);

--
-- Indexes for table `careers`
--
ALTER TABLE `careers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cars_admin_id_foreign` (`admin_id`);

--
-- Indexes for table `car_images`
--
ALTER TABLE `car_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `car_images_car_id_foreign` (`car_id`);

--
-- Indexes for table `car_types`
--
ALTER TABLE `car_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `car_types_name_unique` (`name`),
  ADD UNIQUE KEY `car_types_slug_unique` (`slug`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `csr_posts`
--
ALTER TABLE `csr_posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `csr_posts_slug_unique` (`slug`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `guest_messages`
--
ALTER TABLE `guest_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `guest_messages_session_id_index` (`session_id`);

--
-- Indexes for table `insurance_claims`
--
ALTER TABLE `insurance_claims`
  ADD PRIMARY KEY (`id`),
  ADD KEY `insurance_claims_car_id_foreign` (`car_id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `messages_user_id_foreign` (`user_id`),
  ADD KEY `messages_admin_id_foreign` (`admin_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pages_slug_unique` (`slug`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `sales_people`
--
ALTER TABLE `sales_people`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_user_id_foreign` (`user_id`),
  ADD KEY `transactions_car_id_foreign` (`car_id`),
  ADD KEY `transactions_sales_person_id_foreign` (`sales_person_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wishlists_user_id_car_id_unique` (`user_id`,`car_id`),
  ADD KEY `wishlists_car_id_foreign` (`car_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `articles`
--
ALTER TABLE `articles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `careers`
--
ALTER TABLE `careers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cars`
--
ALTER TABLE `cars`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `car_images`
--
ALTER TABLE `car_images`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `car_types`
--
ALTER TABLE `car_types`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `csr_posts`
--
ALTER TABLE `csr_posts`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `guest_messages`
--
ALTER TABLE `guest_messages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `insurance_claims`
--
ALTER TABLE `insurance_claims`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sales_people`
--
ALTER TABLE `sales_people`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `articles`
--
ALTER TABLE `articles`
  ADD CONSTRAINT `articles_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cars`
--
ALTER TABLE `cars`
  ADD CONSTRAINT `cars_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `car_images`
--
ALTER TABLE `car_images`
  ADD CONSTRAINT `car_images_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `insurance_claims`
--
ALTER TABLE `insurance_claims`
  ADD CONSTRAINT `insurance_claims_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admins` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_sales_person_id_foreign` FOREIGN KEY (`sales_person_id`) REFERENCES `sales_people` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_car_id_foreign` FOREIGN KEY (`car_id`) REFERENCES `cars` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
