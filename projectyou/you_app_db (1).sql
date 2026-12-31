-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: 31 ديسمبر 2026 الساعة 20:54
-- إصدار الخادم: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `you_app_db`
--

-- --------------------------------------------------------

--
-- بنية الجدول `sim_balances`
--

CREATE TABLE `sim_balances` (
  `id` int(11) NOT NULL,
  `subscriber_id` int(11) NOT NULL,
  `tariff_name` varchar(80) NOT NULL,
  `line_activation_date` datetime NOT NULL,
  `line_status` varchar(20) NOT NULL,
  `wasel_service` decimal(10,2) NOT NULL,
  `main_balance` decimal(10,2) NOT NULL,
  `internet_mb` decimal(10,2) NOT NULL,
  `sms_count` int(11) NOT NULL,
  `call_minutes` int(11) NOT NULL,
  `other_balance` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `sim_balances`
--

INSERT INTO `sim_balances` (`id`, `subscriber_id`, `tariff_name`, `line_activation_date`, `line_status`, `wasel_service`, `main_balance`, `internet_mb`, `sms_count`, `call_minutes`, `other_balance`) VALUES
(1, 1, 'تعرفة كلام', '2026-12-07 06:44:00', 'مفعل', 100.00, 500.00, 92.00, 1182, 812, 0.00),
(2, 2, 'تعرفة كلام', '2026-12-03 06:50:29', 'مفعل', 200.00, 300.00, 100.00, 200, 150, 0.00);

-- --------------------------------------------------------

--
-- بنية الجدول `subscribers`
--

CREATE TABLE `subscribers` (
  `id` int(11) NOT NULL,
  `phone_number` varchar(15) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `puk_code` varchar(20) NOT NULL,
  `puk2_code` varchar(20) NOT NULL,
  `city` varchar(80) NOT NULL,
  `account_activation_date` datetime NOT NULL,
  `roaming_status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- إرجاع أو استيراد بيانات الجدول `subscribers`
--

INSERT INTO `subscribers` (`id`, `phone_number`, `full_name`, `puk_code`, `puk2_code`, `city`, `account_activation_date`, `roaming_status`) VALUES
(1, '735545191', 'طه محمد محمد قاسم', '000000', '70321513', 'حي الحوبان', '2019-12-07 06:39:31', 'مفعل'),
(2, '733529092', 'عبده غالب فرحان الحذيفي', '00000', '70321589', 'العدين', '2026-12-08 06:48:41', 'مفعل');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `sim_balances`
--
ALTER TABLE `sim_balances`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subscriber_id` (`subscriber_id`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone_number` (`phone_number`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `sim_balances`
--
ALTER TABLE `sim_balances`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- قيود الجداول المُلقاة.
--

--
-- قيود الجداول `sim_balances`
--
ALTER TABLE `sim_balances`
  ADD CONSTRAINT `fk_sim_subscriner` FOREIGN KEY (`subscriber_id`) REFERENCES `subscribers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
