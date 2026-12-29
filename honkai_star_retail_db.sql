-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 08, 2026 at 05:48 PM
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
-- Database: `honkai_star_retail_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `resources`
--

CREATE TABLE `resources` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `type` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `stock` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `price` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `resources`
--

INSERT INTO `resources` (`id`, `name`, `type`, `description`, `stock`, `image`, `price`, `created_at`) VALUES
(1, 'Energy Drink', 'consumable', 'Restores energy quickly', 45, 'soda 1-Photoroom.png', 10, '2026-05-12 07:57:32'),
(2, 'Stellar Jade x160', 'In-Game Item', 'Mata uang premium Honkai: Star Rail. Digunakan untuk melakukan 1x pull di Warp banner.', 49, 'StellarJade.png', 3, '2026-06-08 15:13:23'),
(3, 'Stellar Jade x1600', 'In-Game Item', 'Paket hemat Stellar Jade untuk 10x pull sekaligus. Cocok untuk kejarin banner limited!', 29, 'StellarJade.png', 28, '2026-06-08 15:13:23'),
(4, 'Trailblaze Power Refill', 'In-Game Item', 'Isi ulang 60 Trailblaze Power untuk farming material dan relic. Max 6x per hari.', 80, 'TrailblazePowerRefill.png', 2, '2026-06-08 15:13:23'),
(5, 'Undying Ember x50', 'In-Game Item', 'Mata uang event yang bisa ditukar koleksi eksklusif di Merit Shop.', 60, 'UndyingEmbers.png', 5, '2026-06-08 15:13:23'),
(6, 'Relic Remains Pack', 'In-Game Item', 'Berisi 5 Relic Remains untuk crafting relic pilihan di Artisan of Destruction.', 40, 'RelicRemain.png', 10, '2026-06-08 15:13:23'),
(7, 'Star Rail Pass x10', 'In-Game Item', 'Tiket gacha standar untuk Departure Warp dan Standard Banner. Langsung masuk ke akun.', 25, 'StarRailPass.png', 15, '2026-06-08 15:13:23'),
(8, 'Star Rail Special Pass x10', 'In-Game Item', 'Tiket gacha eksklusif untuk Limited Character dan Light Cone Banner.', 20, 'StarRailSpecialPass.png', 20, '2026-06-08 15:13:23'),
(9, 'Kafka Acrylic Figure', 'Figure', 'Figur akrilik Kafka dengan pose ikonik. Tinggi 20cm, dilengkapi stand dan packaging eksklusif.', 15, 'KafkaAcrylicFigure.png', 35, '2026-06-08 15:13:23'),
(10, 'Silver Wolf Plush', 'Plush', 'Boneka plush Silver Wolf ukuran 30cm. Bahan super lembut, cocok untuk pajangan atau peluk-pelukin.', 20, 'SilverWolfPlush.png', 25, '2026-06-08 15:13:23'),
(11, 'Blade PVC Figure', 'Figure', 'Figur PVC Blade skala 1/7, tinggi 28cm. Detail cat berkualitas tinggi, pose battle stance.', 10, 'BladePVCFigure.png', 90, '2026-06-08 15:13:23'),
(12, 'Trailblazer Hoodie', 'Apparel', 'Hoodie premium dengan motif logo Trailblaze. Bahan fleece tebal, tersedia ukuran S–XXL. Warna hitam dengan aksen ungu.', 25, 'TrailblazerHoodie.png', 50, '2026-06-08 15:13:23'),
(13, 'HSR Characters Keychain Set', 'Keychain', 'Set 6 gantungan kunci karakter: Kafka, Silver Wolf, Blade, Jing Yuan, Luocha, dan Fu Xuan. Bahan akrilik 5mm.', 35, 'HSRCharactersSet.png', 16, '2026-06-08 15:13:23'),
(14, 'Astral Express Poster Set', 'Poster', 'Set 4 poster A3 art official Honkai: Star Rail. Dicetak di kertas glossy 200gsm, siap dibingkai.', 30, 'AstralExpressPosterSet.png', 13, '2026-06-08 15:13:23'),
(15, 'Pom-Pom Plush XL', 'Plush', 'Maskot Astral Express dalam ukuran jumbo 45cm. Lucu banget, detail pompom di badannya akurat.', 18, 'Pom-PomXL.png', 40, '2026-06-08 15:13:23'),
(16, 'HSR Artbook Vol.1', 'Collectible', 'Buku seni resmi Honkai: Star Rail Volume 1. 200 halaman ilustrasi karakter, environment, dan konsep awal game.', 10, 'HSRArtbookVol_1.png', 45, '2026-06-08 15:13:23');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `resource_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `total_price` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

-- Sample rows removed: create accounts through the app.

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('admin','user') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

-- Sample rows removed: create accounts through the app.

--
-- Indexes for dumped tables
--

--
-- Indexes for table `resources`
--
ALTER TABLE `resources`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `resources`
--
ALTER TABLE `resources`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
