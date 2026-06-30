-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 09, 2026 at 10:35 AM
-- Server version: 5.7.33
-- PHP Version: 7.4.19

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `klinik_gizi`
--

-- --------------------------------------------------------

--
-- Table structure for table `ahli_gizi`
--

CREATE TABLE `ahli_gizi` (
  `Id_ahligizi` varchar(11) NOT NULL,
  `Nm_ahligizi` varchar(50) NOT NULL,
  `Spesialisasi` varchar(50) NOT NULL,
  `No_hp` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_konsultasi`
--

CREATE TABLE `jadwal_konsultasi` (
  `Id_jadwal` varchar(11) NOT NULL,
  `Id_pasien` varchar(11) NOT NULL,
  `Id_ahligizi` varchar(11) NOT NULL,
  `Tanggal` date NOT NULL,
  `Jam` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `konsultasi`
--

CREATE TABLE `konsultasi` (
  `Id_konsultasi` varchar(11) NOT NULL,
  `Id_pasien` varchar(11) NOT NULL,
  `Id_ahligizi` varchar(11) NOT NULL,
  `Keluhan` text NOT NULL,
  `Saran` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `monitoring_gizi`
--

CREATE TABLE `monitoring_gizi` (
  `Id_monitoring` varchar(11) NOT NULL,
  `Id_pasien` varchar(11) NOT NULL,
  `Tanggal` date NOT NULL,
  `Berat_badan` decimal(5,2) NOT NULL,
  `Catatan` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `pasien`
--

CREATE TABLE `pasien` (
  `Id_pasien` varchar(11) NOT NULL,
  `Nm_pasien` varchar(100) NOT NULL,
  `Jenkel` enum('Laki-laki','Perempuan') NOT NULL,
  `Tgl_lahir` date NOT NULL,
  `Alamat` varchar(200) NOT NULL,
  `No_hp` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `Id_bayar` varchar(11) NOT NULL,
  `Id_pasien` varchar(11) NOT NULL,
  `Tanggal_bayar` date NOT NULL,
  `Total_bayar` decimal(10,2) NOT NULL,
  `Metode_bayar` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `pemeriksaan_gizi`
--

CREATE TABLE `pemeriksaan_gizi` (
  `Id_periksa` varchar(11) NOT NULL,
  `Id_pasien` varchar(11) NOT NULL,
  `Berat_badan` decimal(5,2) NOT NULL,
  `Tinggi_badan` decimal(4,2) NOT NULL,
  `IMT` decimal(5,2) NOT NULL,
  `Tanggal_periksa` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `program_diet`
--

CREATE TABLE `program_diet` (
  `Id_program` varchar(11) NOT NULL,
  `Id_pasien` varchar(11) NOT NULL,
  `Nm_program` varchar(100) NOT NULL,
  `Durasihari` int(3) NOT NULL,
  `Keterangan` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `Id_user` int(11) NOT NULL,
  `Username` varchar(100) NOT NULL,
  `Password` varchar(50) NOT NULL,
  `Role` enum('admin','ahli gizi','pasien') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`Id_user`, `Username`, `Password`, `Role`) VALUES
(1, 'Admin', '12345', 'admin'),
(2, 'AhliGizi', '12345', 'ahli gizi'),
(3, 'Pasien', '12345', 'pasien');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `ahli_gizi`
--
ALTER TABLE `ahli_gizi`
  ADD PRIMARY KEY (`Id_ahligizi`);

--
-- Indexes for table `jadwal_konsultasi`
--
ALTER TABLE `jadwal_konsultasi`
  ADD PRIMARY KEY (`Id_jadwal`),
  ADD KEY `Id_ahligizi` (`Id_ahligizi`),
  ADD KEY `Id_pasien` (`Id_pasien`);

--
-- Indexes for table `konsultasi`
--
ALTER TABLE `konsultasi`
  ADD PRIMARY KEY (`Id_konsultasi`),
  ADD KEY `Id_ahligizi` (`Id_ahligizi`),
  ADD KEY `Id_pasien` (`Id_pasien`);

--
-- Indexes for table `monitoring_gizi`
--
ALTER TABLE `monitoring_gizi`
  ADD PRIMARY KEY (`Id_monitoring`),
  ADD KEY `Id_pasien` (`Id_pasien`);

--
-- Indexes for table `pasien`
--
ALTER TABLE `pasien`
  ADD PRIMARY KEY (`Id_pasien`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`Id_bayar`),
  ADD KEY `Id_pasien` (`Id_pasien`);

--
-- Indexes for table `pemeriksaan_gizi`
--
ALTER TABLE `pemeriksaan_gizi`
  ADD PRIMARY KEY (`Id_periksa`),
  ADD KEY `Id_pasien` (`Id_pasien`);

--
-- Indexes for table `program_diet`
--
ALTER TABLE `program_diet`
  ADD PRIMARY KEY (`Id_program`),
  ADD KEY `Id_pasien` (`Id_pasien`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`Id_user`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `jadwal_konsultasi`
--
ALTER TABLE `jadwal_konsultasi`
  ADD CONSTRAINT `jadwal_konsultasi_ibfk_1` FOREIGN KEY (`Id_ahligizi`) REFERENCES `ahli_gizi` (`Id_ahligizi`),
  ADD CONSTRAINT `jadwal_konsultasi_ibfk_2` FOREIGN KEY (`Id_pasien`) REFERENCES `pasien` (`Id_pasien`);

--
-- Constraints for table `konsultasi`
--
ALTER TABLE `konsultasi`
  ADD CONSTRAINT `konsultasi_ibfk_1` FOREIGN KEY (`Id_ahligizi`) REFERENCES `ahli_gizi` (`Id_ahligizi`),
  ADD CONSTRAINT `konsultasi_ibfk_2` FOREIGN KEY (`Id_pasien`) REFERENCES `pasien` (`Id_pasien`);

--
-- Constraints for table `monitoring_gizi`
--
ALTER TABLE `monitoring_gizi`
  ADD CONSTRAINT `monitoring_gizi_ibfk_1` FOREIGN KEY (`Id_pasien`) REFERENCES `pasien` (`Id_pasien`);

--
-- Constraints for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`Id_pasien`) REFERENCES `pasien` (`Id_pasien`);

--
-- Constraints for table `pemeriksaan_gizi`
--
ALTER TABLE `pemeriksaan_gizi`
  ADD CONSTRAINT `pemeriksaan_gizi_ibfk_1` FOREIGN KEY (`Id_pasien`) REFERENCES `pasien` (`Id_pasien`);

--
-- Constraints for table `program_diet`
--
ALTER TABLE `program_diet`
  ADD CONSTRAINT `program_diet_ibfk_1` FOREIGN KEY (`Id_pasien`) REFERENCES `pasien` (`Id_pasien`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
