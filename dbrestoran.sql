-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 24, 2025 at 05:45 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dbrestoran`
--

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `idkategori` int NOT NULL,
  `kategori` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`idkategori`, `kategori`) VALUES
(1, 'Makanan'),
(2, 'Minuman '),
(5, 'Jus'),
(7, 'Roti'),
(9, 'Buah'),
(10, 'Sayuran');

-- --------------------------------------------------------

--
-- Table structure for table `mainorder`
--

CREATE TABLE `mainorder` (
  `idorder` int NOT NULL,
  `idpelanggan` int NOT NULL,
  `tglorder` date NOT NULL,
  `total` float NOT NULL DEFAULT '0',
  `bayar` float NOT NULL DEFAULT '0',
  `kembali` float NOT NULL DEFAULT '0',
  `status` float NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `mainorder`
--

INSERT INTO `mainorder` (`idorder`, `idpelanggan`, `tglorder`, `total`, `bayar`, `kembali`, `status`) VALUES
(1, 3, '2023-11-04', 20000, 20000, 0, 1),
(2, 3, '2023-11-04', 40000, 50000, 10000, 1),
(3, 3, '2023-11-04', 30000, 0, 0, 0),
(4, 3, '2024-02-17', 30000, 300000, 270000, 1);

-- --------------------------------------------------------

--
-- Table structure for table `menu`
--

CREATE TABLE `menu` (
  `idmenu` int NOT NULL,
  `idkategori` int NOT NULL,
  `menu` varchar(50) NOT NULL,
  `gambar` varchar(200) NOT NULL,
  `harga` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `menu`
--

INSERT INTO `menu` (`idmenu`, `idkategori`, `menu`, `gambar`, `harga`) VALUES
(1, 1, 'Rujak', 'rujak.jpg', 20000),
(3, 9, 'Durian', 'ACU_2020_08_21_16_19_09_534.jpg', 10000);

-- --------------------------------------------------------

--
-- Table structure for table `orderdetail`
--

CREATE TABLE `orderdetail` (
  `idorderdetail` int NOT NULL,
  `idorder` int NOT NULL,
  `idmenu` int NOT NULL,
  `jumlah` int NOT NULL,
  `hargajual` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `orderdetail`
--

INSERT INTO `orderdetail` (`idorderdetail`, `idorder`, `idmenu`, `jumlah`, `hargajual`) VALUES
(11, 1, 1, 1, 20000),
(12, 2, 1, 2, 20000),
(13, 3, 3, 1, 10000),
(14, 3, 1, 1, 20000);

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `idpelanggan` int NOT NULL,
  `pelanggan` varchar(100) NOT NULL,
  `alamat` varchar(200) NOT NULL,
  `telp` varchar(15) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `status` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`idpelanggan`, `pelanggan`, `alamat`, `telp`, `email`, `password`, `status`) VALUES
(1, 'Dio', 'Tuban', '08133338889', 'Dio@gmail.com', '1234', 1),
(3, 'Jouhar', 'Tambakboyo', '083111', 'aku@aku.com', '123', 1);

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `iduser` int NOT NULL,
  `user` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `level` varchar(50) NOT NULL,
  `status` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`iduser`, `user`, `email`, `password`, `level`, `status`) VALUES
(5, 'Koki', 'koki@gmail.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'Koki', 1),
(6, 'admin', 'admin@gmail.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'Admin', 1),
(7, 'Kasir', 'kasir@gmail.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'Kasir', 1);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vdetail`
-- (See below for the actual view)
--
CREATE TABLE `vdetail` (
`idorderdetail` int
,`idorder` int
,`idmenu` int
,`jumlah` int
,`hargajual` float
,`idpelanggan` int
,`tglorder` date
,`total` float
,`bayar` float
,`kembali` float
,`status` float
,`pelanggan` varchar(100)
,`alamat` varchar(200)
,`telp` varchar(15)
,`email` varchar(150)
,`password` varchar(255)
,`aktif` int
,`idkategori` int
,`menu` varchar(50)
,`gambar` varchar(200)
,`harga` float
,`kategori` varchar(50)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vorder`
-- (See below for the actual view)
--
CREATE TABLE `vorder` (
`idorder` int
,`idpelanggan` int
,`tglorder` date
,`total` float
,`bayar` float
,`kembali` float
,`status` float
,`pelanggan` varchar(100)
,`alamat` varchar(200)
,`telp` varchar(15)
,`email` varchar(150)
,`password` varchar(255)
,`aktif` int
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`idkategori`);

--
-- Indexes for table `mainorder`
--
ALTER TABLE `mainorder`
  ADD PRIMARY KEY (`idorder`);

--
-- Indexes for table `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`idmenu`);

--
-- Indexes for table `orderdetail`
--
ALTER TABLE `orderdetail`
  ADD PRIMARY KEY (`idorderdetail`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`idpelanggan`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`iduser`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `idkategori` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `menu`
--
ALTER TABLE `menu`
  MODIFY `idmenu` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `orderdetail`
--
ALTER TABLE `orderdetail`
  MODIFY `idorderdetail` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `idpelanggan` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `iduser` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

-- --------------------------------------------------------

--
-- Structure for view `vdetail`
--
DROP TABLE IF EXISTS `vdetail`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vdetail`  AS SELECT `orderdetail`.`idorderdetail` AS `idorderdetail`, `orderdetail`.`idorder` AS `idorder`, `orderdetail`.`idmenu` AS `idmenu`, `orderdetail`.`jumlah` AS `jumlah`, `orderdetail`.`hargajual` AS `hargajual`, `mainorder`.`idpelanggan` AS `idpelanggan`, `mainorder`.`tglorder` AS `tglorder`, `mainorder`.`total` AS `total`, `mainorder`.`bayar` AS `bayar`, `mainorder`.`kembali` AS `kembali`, `mainorder`.`status` AS `status`, `pelanggan`.`pelanggan` AS `pelanggan`, `pelanggan`.`alamat` AS `alamat`, `pelanggan`.`telp` AS `telp`, `pelanggan`.`email` AS `email`, `pelanggan`.`password` AS `password`, `pelanggan`.`status` AS `aktif`, `menu`.`idkategori` AS `idkategori`, `menu`.`menu` AS `menu`, `menu`.`gambar` AS `gambar`, `menu`.`harga` AS `harga`, `kategori`.`kategori` AS `kategori` FROM ((((`orderdetail` join `mainorder` on((`orderdetail`.`idorder` = `mainorder`.`idorder`))) join `pelanggan` on((`mainorder`.`idpelanggan` = `pelanggan`.`idpelanggan`))) join `menu` on((`orderdetail`.`idmenu` = `menu`.`idmenu`))) join `kategori` on((`menu`.`idkategori` = `kategori`.`idkategori`))) ;

-- --------------------------------------------------------

--
-- Structure for view `vorder`
--
DROP TABLE IF EXISTS `vorder`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vorder`  AS SELECT `mainorder`.`idorder` AS `idorder`, `mainorder`.`idpelanggan` AS `idpelanggan`, `mainorder`.`tglorder` AS `tglorder`, `mainorder`.`total` AS `total`, `mainorder`.`bayar` AS `bayar`, `mainorder`.`kembali` AS `kembali`, `mainorder`.`status` AS `status`, `pelanggan`.`pelanggan` AS `pelanggan`, `pelanggan`.`alamat` AS `alamat`, `pelanggan`.`telp` AS `telp`, `pelanggan`.`email` AS `email`, `pelanggan`.`password` AS `password`, `pelanggan`.`status` AS `aktif` FROM (`pelanggan` join `mainorder` on((`pelanggan`.`idpelanggan` = `mainorder`.`idpelanggan`))) ;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
