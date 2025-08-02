-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 14, 2025 at 11:40 PM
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
-- Database: `lab_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `product_id` varchar(20) NOT NULL,
  `product_name` varchar(100) DEFAULT NULL,
  `product_type` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `product_id`, `product_name`, `product_type`, `created_at`) VALUES
(1, 'PRD20230001', 'supply', 'load test', '2025-05-23 19:00:00'),
(7, 'PRD20230002', 'Circuit', 'load test', '2025-05-17 19:00:00'),
(9, 'PRD20230008', 'dvd', 'current test', '2025-02-08 19:00:00'),
(10, 'PRD20230010', 'fan', 'load test', '2025-05-14 19:00:00'),
(13, 'PRD20230011', 'dvds', 'load test', '2025-05-07 19:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `signup`
--

CREATE TABLE `signup` (
  `id` int(11) NOT NULL,
  `Name` varchar(50) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Password` varchar(20) DEFAULT NULL,
  `role` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `signup`
--

INSERT INTO `signup` (`id`, `Name`, `Email`, `Password`, `role`) VALUES
(2, 'Anamta', 'anamta@gmail.com', '1234', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `tests`
--

CREATE TABLE `tests` (
  `test_id` int(11) NOT NULL,
  `product_id` varchar(50) DEFAULT NULL,
  `test_type` varchar(100) DEFAULT NULL,
  `test_result` varchar(50) DEFAULT NULL,
  `tested_at` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tests`
--

INSERT INTO `tests` (`test_id`, `product_id`, `test_type`, `test_result`, `tested_at`) VALUES
(1, 'PRD20230012', 'Load Test', 'In Progress', '2025-05-22'),
(2, 'PRD20230011', 'Load Test', 'Passed', '2025-05-08'),
(4, 'PRD20230009', 'Load Test', 'Passed', '2025-05-02');

-- --------------------------------------------------------

--
-- Table structure for table `test_records`
--

CREATE TABLE `test_records` (
  `id` int(11) NOT NULL,
  `product_id` varchar(20) DEFAULT NULL,
  `test_id` varchar(20) DEFAULT NULL,
  `product_type` varchar(50) DEFAULT NULL,
  `test_type` varchar(50) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'In Progress',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `Total_product` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `test_records`
--

INSERT INTO `test_records` (`id`, `product_id`, `test_id`, `product_type`, `test_type`, `status`, `created_at`, `Total_product`) VALUES
(1, 'PRD20230003', 'TST20254463', 'capacitor', 'voltage', 'In Progress', '2025-04-30 12:29:42', 8),
(2, 'PRD20230004', 'TST20254386', 'fuse', 'current', 'Fail', '2025-04-30 12:32:22', 8),
(3, 'PRD20230005', 'TST20255070', 'fuse', 'trip test', 'In Progress', '2025-04-30 12:43:29', 8),
(4, 'PRD20230007', 'TST20259320', 'Switch Gear', 'Voltage Test', 'Passed', '2025-04-30 13:26:25', 8),
(5, 'PRD20230009', 'TST20256322', 'capacitor', 'Load Test', 'In Progress', '2025-05-02 10:08:41', 8),
(8, 'PRD20230016', 'TST20258214', 'fuse', 'current', 'In Progress', '2025-05-03 10:49:19', 8),
(9, 'PRD20230012', 'TST20255787', 'fuse', 'load', 'In Progress', '2025-05-03 10:53:04', 8),
(11, 'PRD20230013', 'TST20258085', 'fuse', 'current', 'In Progress', '2025-05-10 11:23:15', 8);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `signup`
--
ALTER TABLE `signup`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tests`
--
ALTER TABLE `tests`
  ADD PRIMARY KEY (`test_id`);

--
-- Indexes for table `test_records`
--
ALTER TABLE `test_records`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `signup`
--
ALTER TABLE `signup`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tests`
--
ALTER TABLE `tests`
  MODIFY `test_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `test_records`
--
ALTER TABLE `test_records`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
