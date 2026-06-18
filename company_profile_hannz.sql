-- phpMyAdmin SQL Dump
-- version 4.5.1
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: 17 Jun 2026 pada 17.46
-- Versi Server: 10.1.16-MariaDB
-- PHP Version: 5.6.24

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `company_profile_hannz`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `contacts`
--

CREATE TABLE `contacts` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `message` text NOT NULL,
  `is_read` enum('0','1') NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `message`, `is_read`, `created_at`) VALUES
(1, 'Koko Munir', 'munirkoq@gmail.com', 'Halo, saya ingin konsultasi mengenai pembuatan website toko online. Berapa estimasi biaya dan waktu pengerjaannya?', '0', '2026-06-17 15:25:19'),
(2, 'Vita Telur', 'vitaegg@gmail.com', 'Selamat siang, apakah layanan digital marketing tersedia untuk skala UMKM?', '0', '2026-06-17 15:25:19'),
(3, 'Reza Kecap', 'reza@gmail.com', 'Saya tertarik dengan jasa\r\ndesain logo. Bisa minta portofolio?', '0', '2026-06-17 15:25:19'),
(4, 'Susshi', 'syusyanthi@gmail.com', 'Gak minat, gak tertarik. Ini pasti cuma scam!', '0', '2026-06-17 15:25:19');

-- --------------------------------------------------------

--
-- Struktur dari tabel `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `gallery`
--

INSERT INTO `gallery` (`id`, `caption`, `image`, `created_at`) VALUES
(1, 'Proyek Website Toko Online', 'toko-online.jpg', '2026-06-17 15:25:19'),
(2, 'Desain Logo Perusahaan Manufaktur', 'logo-manufaktur.jpg', '2026-06-17 15:25:19'),
(3, 'Workshop Digital Marketing 2026', 'workshop-2026.jpg', '2026-06-17 15:25:19'),
(4, 'Redesign Website Klinik', 'klinik-website.jpg', '2026-06-17 15:25:19');

-- --------------------------------------------------------

--
-- Struktur dari tabel `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('draft','published') NOT NULL DEFAULT 'draft',
  `user_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `posts`
--

INSERT INTO `posts` (`id`, `title`, `content`, `image`, `status`, `user_id`, `created_at`) VALUES
(1, 'Selamat Datang di Website Kami', 'Kami hadir untuk\r\nmemberikan solusi teknologi terbaik bagi bisnis Anda. Dengan\r\npengalaman lebih dari 5 tahun, kami siap membantu transformasi\r\ndigital perusahaan Anda.', NULL, 'published', 1, '2026-06-17 15:25:19'),
(2, 'Tips Membangun Brand Digital yang Kuat', 'Brand digital yang\r\nkuat dimulai dari identitas visual yang konsisten. Pastikan logo, warna, dan tone komunikasi Anda seragam di semua platform :).', NULL, 'published', 1, '2026-06-17 15:25:19'),
(3, 'Pentingnya Website untuk Bisnis Modern', 'Di era digital ini,\r\nwebsite bukan lagi pilihan melainkan kebutuhan. Tanpa kehadiran\r\nonline yang kuat, bisnis Anda berisiko tertinggal dari para kompetitor alin di luar sana.', NULL, 'published', 1, '2026-06-17 15:25:19'),
(4, 'Artikel Dalam Pengerjaan', 'Konten artikel ini masih dalam\r\nproses penulisan, mohon bersabar.', NULL, 'draft', 1, '2026-06-17 15:25:19');

-- --------------------------------------------------------

--
-- Struktur dari tabel `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` text,
  `icon` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `services`
--

INSERT INTO `services` (`id`, `title`, `description`, `icon`, `created_at`) VALUES
(1, 'Web Design', 'Pembuatan website profesional, responsif, dan\r\nSEO-friendly', 'fa-globe', '2026-06-17 15:25:19'),
(2, 'Digital Marketing', 'Strategi pemasaran digital untuk\r\nmeningkatkan penjualan bisnis Anda', 'fa-bullhorn', '2026-06-17 15:25:19'),
(3, 'Graphic Design', 'Desain logo, brosur, banner, dan materi\r\nvisual lainnya', 'fa-paint-brush', '2026-06-17 15:25:19'),
(4, 'IT Consulting', 'Konsultasi teknologi informasi dan transformasi\r\ndigital perusahaan', 'fa-laptop', '2026-06-17 15:25:19');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `created_at`) VALUES
(1, 'Administrator', 'admin@unwahas.com', 'admin123', '2026-06-17 15:25:19');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_user` (`user_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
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
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `fk_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
