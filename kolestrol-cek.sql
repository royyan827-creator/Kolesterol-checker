-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jun 07, 2025 at 06:18 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.17

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kolestrol-cek`
--

-- --------------------------------------------------------

--
-- Table structure for table `hasil_pemeriksaan`
--

CREATE TABLE `hasil_pemeriksaan` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `ldl` decimal(6,2) NOT NULL,
  `hdl` decimal(6,2) NOT NULL,
  `total_kolesterol` decimal(6,2) NOT NULL,
  `trigliserida` decimal(6,2) NOT NULL,
  `kategori_ldl` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `kategori_hdl` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `kategori_total` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `kategori_tri` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `kategori_overall` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `keterangan` text COLLATE utf8mb4_general_ci NOT NULL,
  `tgl_periksa` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hasil_pemeriksaan`
--

INSERT INTO `hasil_pemeriksaan` (`id`, `user_id`, `ldl`, `hdl`, `total_kolesterol`, `trigliserida`, `kategori_ldl`, `kategori_hdl`, `kategori_total`, `kategori_tri`, `kategori_overall`, `keterangan`, `tgl_periksa`) VALUES
(1, 2, '76.00', '45.00', '205.00', '168.00', 'Optimal', 'Normal', 'Borderline High', 'Borderline High', 'Perlu Perhatian', '{\"ldl\":\"Optimal\",\"hdl\":\"Normal\",\"total\":\"Borderline High\",\"tri\":\"Borderline High\",\"overall\":\"Perlu Perhatian\"}', '2025-06-03'),
(2, 2, '76.00', '45.00', '205.00', '168.00', 'Optimal', 'Normal', 'Borderline High', 'Borderline High', 'Perlu Perhatian', '{\"ldl\":\"Optimal\",\"hdl\":\"Normal\",\"total\":\"Borderline High\",\"tri\":\"Borderline High\",\"overall\":\"Perlu Perhatian\"}', '2025-06-02'),
(3, 2, '90.00', '65.00', '220.00', '170.00', 'Optimal', 'Protective', 'Borderline High', 'Borderline High', 'Perlu Perhatian', '{\"ldl\":\"Optimal\",\"hdl\":\"Protective\",\"total\":\"Borderline High\",\"tri\":\"Borderline High\",\"overall\":\"Perlu Perhatian\"}', '2025-06-05'),
(4, 2, '90.00', '65.00', '220.00', '170.00', 'Optimal', 'Protective', 'Borderline High', 'Borderline High', 'Perlu Perhatian', '{\"ldl\":\"Optimal\",\"hdl\":\"Protective\",\"total\":\"Borderline High\",\"tri\":\"Borderline High\",\"overall\":\"Perlu Perhatian\"}', '2025-06-10'),
(5, 2, '80.00', '75.00', '215.00', '160.00', 'Optimal', 'Protective', 'Borderline High', 'Borderline High', 'Perlu Perhatian', '{\"ldl\":\"Optimal\",\"hdl\":\"Protective\",\"total\":\"Borderline High\",\"tri\":\"Borderline High\",\"overall\":\"Perlu Perhatian\"}', '2025-05-28'),
(6, 2, '100.00', '55.00', '200.00', '150.00', 'Near Optimal', 'Normal', 'Borderline High', 'Borderline High', 'Perlu Perhatian', '{\"ldl\":\"Near Optimal\",\"hdl\":\"Normal\",\"total\":\"Borderline High\",\"tri\":\"Borderline High\",\"overall\":\"Perlu Perhatian\"}', '2025-06-13'),
(19, 2, '90.00', '60.00', '195.00', '155.00', 'Optimal', 'Protective', 'Desirable', 'Borderline High', 'Perlu Perhatian', '{\"ldl\":\"Optimal\",\"hdl\":\"Protective\",\"total\":\"Desirable\",\"tri\":\"Borderline High\",\"overall\":\"Perlu Perhatian\"}', '2025-06-16'),
(20, 2, '150.00', '100.00', '240.00', '220.00', 'Borderline High', 'Protective', 'High', 'High', 'Tinggi/Gawat', '{\"ldl\":\"Borderline High\",\"hdl\":\"Protective\",\"total\":\"High\",\"tri\":\"High\",\"overall\":\"Tinggi\\/Gawat\"}', '2025-06-14');

-- --------------------------------------------------------

--
-- Table structure for table `makanan`
--

CREATE TABLE `makanan` (
  `id` int NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `kategori` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_general_ci,
  `manfaat` text COLLATE utf8mb4_general_ci,
  `gambar` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `makanan`
--

INSERT INTO `makanan` (`id`, `nama`, `kategori`, `deskripsi`, `manfaat`, `gambar`, `created_at`) VALUES
(1, 'Gandum Utuh', 'Serat', '', 'Serat larut dapat membantu menurunkan kolesterol LDL (kolesterol jahat)', NULL, '2025-06-02 07:17:45'),
(2, 'Gandum Utuh', 'Serat', '', 'Serat larut dapat membantu menurunkan kolesterol LDL (kolesterol jahat)', NULL, '2025-06-02 07:21:05'),
(3, 'Gandum Utuh', 'Serat', '', 'Serat larut dapat membantu menurunkan kolesterol LDL (kolesterol jahat)', 'staf3.jpg', '2025-06-02 07:21:12'),
(4, 'Gandum Utuh', 'Serat', 'Gandum utuh, seperti oatmeal, adalah sumber serat larut yang sangat baik. Serat larut dapat membantu menurunkan kolesterol LDL (kolesterol jahat) dengan cara mengikat kolesterol dalam sistem pencernaan dan mengeluarkannya dari tubuh. Mengonsumsi semangkuk bubur oatmeal dengan potongan buah setiap pagi adalah cara yang mudah dan efektif untuk memulai hari dengan baik.', 'Serat larut dapat membantu menurunkan kolesterol LDL (kolesterol jahat)', NULL, '2025-06-02 07:21:50');

-- --------------------------------------------------------

--
-- Table structure for table `olahraga`
--

CREATE TABLE `olahraga` (
  `id` int NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `jenis` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_general_ci,
  `durasi` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `manfaat` text COLLATE utf8mb4_general_ci,
  `gambar` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `olahraga`
--

INSERT INTO `olahraga` (`id`, `nama`, `jenis`, `deskripsi`, `durasi`, `manfaat`, `gambar`, `created_at`) VALUES
(1, 'Jalan Cepat', 'Kardio', 'Berjalan cepat di trotoar atau treadmill', '30 menit/hari', 'Meningkatkan detak jantung, membantu menurunkan LDL dan menaikkan HDL', NULL, '2025-06-02 07:51:28');

-- --------------------------------------------------------

--
-- Table structure for table `tb_kolestrol`
--

CREATE TABLE `tb_kolestrol` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `total_kolestrol` float NOT NULL,
  `ldl` decimal(6,2) NOT NULL,
  `hdl` float NOT NULL,
  `trigliserida` float NOT NULL,
  `keterangan` text COLLATE utf8mb4_general_ci NOT NULL,
  `tgl_periksa` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `fullname` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `role` enum('Pengguna','Admin') COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password`, `fullname`, `role`) VALUES
(1, 'admin@gmail', '202cb962ac59075b964b07152d234b70', 'Admin 1', 'Admin'),
(2, 'pengguna@gmail.com', '202cb962ac59075b964b07152d234b70', 'Pengguna 1', 'Pengguna');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `hasil_pemeriksaan`
--
ALTER TABLE `hasil_pemeriksaan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `makanan`
--
ALTER TABLE `makanan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `olahraga`
--
ALTER TABLE `olahraga`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_kolestrol`
--
ALTER TABLE `tb_kolestrol`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `hasil_pemeriksaan`
--
ALTER TABLE `hasil_pemeriksaan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `makanan`
--
ALTER TABLE `makanan`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `olahraga`
--
ALTER TABLE `olahraga`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tb_kolestrol`
--
ALTER TABLE `tb_kolestrol`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tb_kolestrol`
--
ALTER TABLE `tb_kolestrol`
  ADD CONSTRAINT `tb_kolestrol_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
