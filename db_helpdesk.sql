-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 04:15 AM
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
-- Database: `db_helpdesk`
--

-- --------------------------------------------------------

--
-- Table structure for table `tb_chat`
--

CREATE TABLE `tb_chat` (
  `id` int(11) NOT NULL,
  `id_laporan` int(11) NOT NULL,
  `id_pengirim` int(11) NOT NULL,
  `nama_pengirim` varchar(100) NOT NULL,
  `role_pengirim` enum('siswa','admin','teknisi') NOT NULL,
  `pesan` text NOT NULL,
  `waktu_kirim` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_chat`
--

INSERT INTO `tb_chat` (`id`, `id_laporan`, `id_pengirim`, `nama_pengirim`, `role_pengirim`, `pesan`, `waktu_kirim`) VALUES
(1, 1, 3, 'Ahmad Fauzi', 'siswa', 'Pak Budi, kabelnya sudah diganti belum ya? Besok ada ujian.', '2026-11-12 15:41:56'),
(2, 1, 1, 'Pak Budi', 'teknisi', 'Sudah Pak Ahmad, tadi siang sudah saya tes nyala semua. Silakan dicek lagi.', '2026-11-12 15:41:56'),
(3, 2, 3, 'Siti Aminah', 'siswa', 'AC di lab komputer masih kurang dingin pak.', '2026-11-12 15:41:56'),
(4, 2, 2, 'Pak Joko', 'teknisi', 'Baik Bu Siti, nanti sore saya cek freonnya. Mohon ditunggu ya.', '2026-11-12 15:41:56'),
(5, 7, 1, 'Kepala Sarpras', 'admin', 'BAIK', '2026-12-02 09:03:48');

-- --------------------------------------------------------

--
-- Table structure for table `tb_laporan`
--

CREATE TABLE `tb_laporan` (
  `id` int(11) NOT NULL,
  `kode_tiket` varchar(10) DEFAULT NULL,
  `id_pelapor` int(11) NOT NULL,
  `nama_pelapor` varchar(100) NOT NULL,
  `lokasi` varchar(100) NOT NULL,
  `koordinat_x` int(11) DEFAULT NULL COMMENT 'Posisi horizontal pada denah (0-100%)',
  `koordinat_y` int(11) DEFAULT NULL COMMENT 'Posisi vertikal pada denah (0-100%)',
  `kategori` varchar(50) NOT NULL,
  `deskripsi` text NOT NULL,
  `foto_kerusakan` varchar(255) DEFAULT NULL COMMENT 'Nama file foto kerusakan awal',
  `status` enum('Pending','Diteruskan','Proses','Menunggu Konfirmasi','Selesai') DEFAULT 'Pending',
  `id_teknisi` int(11) DEFAULT NULL,
  `estimasi_selesai` datetime DEFAULT NULL COMMENT 'Target waktu selesai perbaikan',
  `tanggal_lapor` datetime DEFAULT current_timestamp(),
  `tanggapan_admin` text DEFAULT NULL,
  `foto_perbaikan` varchar(255) DEFAULT NULL COMMENT 'Nama file foto hasil perbaikan'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_laporan`
--

INSERT INTO `tb_laporan` (`id`, `kode_tiket`, `id_pelapor`, `nama_pelapor`, `lokasi`, `koordinat_x`, `koordinat_y`, `kategori`, `deskripsi`, `foto_kerusakan`, `status`, `id_teknisi`, `estimasi_selesai`, `tanggal_lapor`, `tanggapan_admin`, `foto_perbaikan`) VALUES
(1, 'TKT-00001', 3, 'Ahmad Fauzi', 'Ruang Kelas XII-RPL-1', 20, 30, 'Listrik', 'Kabel power ganti baru, tes nyala normal', 'rusak_1.jpg', 'Selesai', 1, '2026-11-15 14:00:00', '2026-11-12 15:41:55', 'Sudah diperbaiki Pak', 'perbaikan_1.jpg'),
(2, 'TKT-00002', 3, 'Siti Aminah', 'Lab Komputer', 50, 40, 'AC/Kipas', 'Filter AC dibersihkan', NULL, 'Selesai', 2, '2026-11-16 10:00:00', '2026-11-12 15:41:55', 'Filter sudah bersih', NULL),
(3, 'TKT-00003', 3, 'Rizky Pratama', 'Ruang Guru', 80, 60, 'Furniture', 'Kursi diperbaiki kuat', NULL, 'Selesai', 3, '2026-11-17 09:00:00', '2026-11-12 15:41:55', 'Kaki kursi sudah kokoh', NULL),
(4, 'TKT-00004', 3, 'Budi Santoso', 'Perpustakaan', 30, 70, 'AC/Kipas', 'AC dingin maksimal', NULL, 'Selesai', 2, '2026-11-20 13:00:00', '2026-11-12 15:41:55', 'Freon ditambah, tunggu verifikasi', NULL),
(5, 'TKT-00005', 3, 'Eka Putri', 'Aula', 60, 20, 'Listrik', 'Lampu sorot diganti', NULL, 'Selesai', 2, '2026-11-25 15:00:00', '2026-11-12 15:41:55', 'sudah ya', 'perbaikan_1794482365.png'),
(6, 'TKT-2F8E80', 3, 'siswa1', 'kelas 11 ph 1', NULL, NULL, 'AC/Kipas', 'ac nya kurang dingin', '', 'Selesai', 2, '2026-11-12 15:54:00', '2026-11-12 15:48:51', 'done, remot nya jgn di mainin lgi tanpa jeda, nanti error lagi', 'perbaikan_1794473801.png'),
(7, 'TKT-BDFCFF', 3, 'siswa1', 'kelas XI C', NULL, NULL, 'Furniture', 'patahh, goyang goyang', '', 'Diteruskan', 3, '2026-12-02 08:58:00', '2026-12-02 08:57:31', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tb_rating`
--

CREATE TABLE `tb_rating` (
  `id` int(11) NOT NULL,
  `id_laporan` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `nama_siswa` varchar(100) DEFAULT NULL,
  `bintang` int(11) NOT NULL CHECK (`bintang` between 1 and 5),
  `komentar` text DEFAULT NULL,
  `is_anonim` tinyint(1) DEFAULT 0,
  `wajib_evaluasi` tinyint(1) DEFAULT 0,
  `tanggal_review` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_rating`
--

INSERT INTO `tb_rating` (`id`, `id_laporan`, `id_siswa`, `nama_siswa`, `bintang`, `komentar`, `is_anonim`, `wajib_evaluasi`, `tanggal_review`) VALUES
(1, 1, 3, 'Ahmad Fauzi', 5, 'Mantap Pak Budi! Kabel diganti rapi dan sudah dites nyala semua.', 0, 0, '2026-11-12 15:41:56'),
(2, 1, 4, 'Siti Aminah', 2, 'Lumayan lama nunggunya Pak, padahal cuma ganti lampu.', 0, 0, '2026-11-12 15:41:56'),
(3, 2, 3, NULL, 4, 'AC dingin banget, tapi tolong bersihin filternya ya biar awet.', 1, 0, '2026-11-12 15:41:56'),
(4, 2, 5, 'Rizky Pratama', 1, 'Kecewa berat. Teknisi datang telat 2 jam tanpa kabar.', 0, 0, '2026-11-12 15:41:56'),
(5, 3, 6, 'Dewi Lestari', 5, 'Pak Asep terbaik! Kursi diperbaiki kuat banget, gak goyang lagi.', 0, 0, '2026-11-12 15:41:56'),
(6, 3, 7, NULL, 3, 'Oke lah sesuai ekspektasi. Saran aja, bawa peralatan lengkap.', 1, 0, '2026-11-12 15:41:56'),
(7, 4, 8, 'Budi Santoso', 4, 'Respon cepat Pak Joko. Kurang satu bintang karena sisa bor berantakan.', 0, 0, '2026-11-12 15:41:56'),
(8, 4, 9, NULL, 5, 'Anonim tapi tetap mau bilang: Kerja kerasnya appreciated banget!', 1, 0, '2026-11-12 15:41:56'),
(9, 5, 10, 'Eka Putri', 2, 'Kurang memuaskan. Katanya selesai ternyata masih bunyi bising.', 0, 0, '2026-11-12 15:41:56'),
(10, 5, 3, 'Ahmad Fauzi', 5, 'Revisi kemarin berhasil! Sekarang diam total dan dingin.', 0, 0, '2026-11-12 15:41:56'),
(11, 4, 3, '', 1, 'masih panas, ac nya masih ga  berasa huhuu', 1, 0, '2026-11-12 16:13:19'),
(12, 3, 3, '', 1, 'lamaaa bgt', 1, 0, '2026-11-12 18:20:13'),
(13, 6, 3, 'siswa1', 2, 'blablabla', 0, 0, '2026-11-17 12:35:44');

-- --------------------------------------------------------

--
-- Table structure for table `tb_teknisi`
--

CREATE TABLE `tb_teknisi` (
  `id` int(11) NOT NULL,
  `nama_teknisi` varchar(100) NOT NULL,
  `spesialisasi` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_teknisi`
--

INSERT INTO `tb_teknisi` (`id`, `nama_teknisi`, `spesialisasi`) VALUES
(1, 'Pak Budi', 'Listrik'),
(2, 'Pak Joko', 'AC & Kipas'),
(3, 'Pak Asep', 'Furniture');

-- --------------------------------------------------------

--
-- Table structure for table `tb_user`
--

CREATE TABLE `tb_user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','teknisi','siswa') DEFAULT 'siswa'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_user`
--

INSERT INTO `tb_user` (`id`, `username`, `password`, `role`) VALUES
(1, 'admin', 'admin123', 'admin'),
(2, 'teknisi', 'tek123', 'teknisi'),
(3, 'siswa1', 'siswa123', 'siswa');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tb_chat`
--
ALTER TABLE `tb_chat`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_laporan` (`id_laporan`);

--
-- Indexes for table `tb_laporan`
--
ALTER TABLE `tb_laporan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_tiket` (`kode_tiket`),
  ADD KEY `id_teknisi` (`id_teknisi`);

--
-- Indexes for table `tb_rating`
--
ALTER TABLE `tb_rating`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_laporan` (`id_laporan`);

--
-- Indexes for table `tb_teknisi`
--
ALTER TABLE `tb_teknisi`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_user`
--
ALTER TABLE `tb_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tb_chat`
--
ALTER TABLE `tb_chat`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tb_laporan`
--
ALTER TABLE `tb_laporan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tb_rating`
--
ALTER TABLE `tb_rating`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tb_teknisi`
--
ALTER TABLE `tb_teknisi`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tb_user`
--
ALTER TABLE `tb_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tb_chat`
--
ALTER TABLE `tb_chat`
  ADD CONSTRAINT `tb_chat_ibfk_1` FOREIGN KEY (`id_laporan`) REFERENCES `tb_laporan` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tb_laporan`
--
ALTER TABLE `tb_laporan`
  ADD CONSTRAINT `tb_laporan_ibfk_1` FOREIGN KEY (`id_teknisi`) REFERENCES `tb_teknisi` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `tb_rating`
--
ALTER TABLE `tb_rating`
  ADD CONSTRAINT `tb_rating_ibfk_1` FOREIGN KEY (`id_laporan`) REFERENCES `tb_laporan` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
