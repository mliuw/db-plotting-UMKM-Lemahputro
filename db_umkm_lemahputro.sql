-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 12 Bulan Mei 2026 pada 20.48
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_umkm_lemahputro`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `izin_plotting`
--

CREATE TABLE `izin_plotting` (
  `Id_Izin` varchar(5) NOT NULL,
  `NIK` char(16) NOT NULL,
  `Id_Zona` varchar(5) NOT NULL,
  `No_Lapak` int(2) NOT NULL,
  `Sisi_Jalan` varchar(6) NOT NULL,
  `Tgl_Plotting` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kebersihan`
--

CREATE TABLE `kebersihan` (
  `Id_Kebersihan` varchar(5) NOT NULL,
  `Id_Izin` varchar(5) NOT NULL,
  `Tgl_Bayar` date NOT NULL,
  `Nominal` int(6) NOT NULL DEFAULT 0,
  `Status` enum('Paid','Unpaid') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pedagang`
--

CREATE TABLE `pedagang` (
  `NIK` char(16) NOT NULL,
  `Nama` varchar(35) NOT NULL,
  `Jenis_Usaha` varchar(30) NOT NULL,
  `No_HP` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `zona`
--

CREATE TABLE `zona` (
  `Id_Zona` varchar(5) NOT NULL,
  `Lebar_Sisa` float NOT NULL DEFAULT 0,
  `Kondisi_Lampu` enum('Terang','Redup','Mati') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `izin_plotting`
--
ALTER TABLE `izin_plotting`
  ADD PRIMARY KEY (`Id_Izin`),
  ADD KEY `NIK` (`NIK`),
  ADD KEY `Id_Zona` (`Id_Zona`);

--
-- Indeks untuk tabel `kebersihan`
--
ALTER TABLE `kebersihan`
  ADD PRIMARY KEY (`Id_Kebersihan`),
  ADD KEY `Id_Izin` (`Id_Izin`);

--
-- Indeks untuk tabel `pedagang`
--
ALTER TABLE `pedagang`
  ADD PRIMARY KEY (`NIK`);

--
-- Indeks untuk tabel `zona`
--
ALTER TABLE `zona`
  ADD PRIMARY KEY (`Id_Zona`);

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `izin_plotting`
--
ALTER TABLE `izin_plotting`
  ADD CONSTRAINT `izin_plotting_ibfk_1` FOREIGN KEY (`NIK`) REFERENCES `pedagang` (`NIK`),
  ADD CONSTRAINT `izin_plotting_ibfk_2` FOREIGN KEY (`Id_Zona`) REFERENCES `zona` (`Id_Zona`);

--
-- Ketidakleluasaan untuk tabel `kebersihan`
--
ALTER TABLE `kebersihan`
  ADD CONSTRAINT `kebersihan_ibfk_1` FOREIGN KEY (`Id_Izin`) REFERENCES `izin_plotting` (`Id_Izin`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */; 
