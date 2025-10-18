-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jun 28, 2025 at 04:20 PM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `waterrefillingstation`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

DROP TABLE IF EXISTS `activity_log`;
CREATE TABLE IF NOT EXISTS `activity_log` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `activity_type` varchar(50) NOT NULL,
  `description` text NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=139 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_log`
--

INSERT INTO `activity_log` (`log_id`, `user_id`, `activity_type`, `description`, `ip_address`, `created_at`) VALUES
(1, 1, 'profile_update', 'Updated profile information', NULL, '2025-06-16 14:33:41'),
(2, 1, 'profile_update', 'Updated profile information', NULL, '2025-06-16 14:33:48'),
(3, 1, 'profile_update', 'Updated profile information', NULL, '2025-06-16 14:33:56'),
(4, 1, 'profile_update', 'Updated profile information', NULL, '2025-06-16 14:34:09'),
(5, 1, 'profile_update', 'Updated profile information', NULL, '2025-06-16 14:34:15'),
(6, 1, 'profile_update', 'Updated profile information', NULL, '2025-06-16 14:34:28'),
(7, 1, 'profile_update', 'Updated profile information', NULL, '2025-06-16 14:37:04'),
(8, 1, 'profile_update', 'Updated profile information', NULL, '2025-06-16 14:37:10'),
(9, 1, 'password_change', 'Changed account password', NULL, '2025-06-16 14:37:26'),
(10, 1, 'branch_create', 'Created new branch: 1', NULL, '2025-06-16 14:50:49'),
(11, 1, 'branch_delete', 'Deleted branch: ', NULL, '2025-06-16 14:50:56'),
(12, 1, 'branch_delete', 'Deleted branch: ', NULL, '2025-06-16 14:51:01'),
(13, 1, 'branch_delete', 'Deleted branch: ', NULL, '2025-06-16 14:51:09'),
(14, 1, 'branch_delete', 'Deleted branch: ', NULL, '2025-06-16 14:54:38'),
(15, 1, 'branch_update', 'Updated branch: a', NULL, '2025-06-16 14:55:03'),
(16, 1, 'branch_delete', 'Deleted branch: ', NULL, '2025-06-16 14:55:07'),
(17, 1, 'branch_create', 'Created new branch: d', NULL, '2025-06-16 14:59:32'),
(18, 1, 'admin_create', 'Created new branch admin: Lazareto', NULL, '2025-06-16 15:03:07'),
(19, 1, 'admin_create', 'Created new branch admin: Calero', NULL, '2025-06-16 15:04:03'),
(20, 1, 'admin_update', 'Updated branch admin info: Branch Admin 11', NULL, '2025-06-16 15:12:12'),
(21, 1, 'admin_update', 'Updated branch admin info: Branch Admin 1', NULL, '2025-06-16 15:12:17'),
(22, 1, 'admin_create', 'Created new branch admin: asd', NULL, '2025-06-16 15:12:30'),
(23, 1, 'admin_delete', 'Deactivated branch admin: asd', NULL, '2025-06-16 15:12:34'),
(24, 1, 'branch_create', 'Created new branch: 1', NULL, '2025-06-16 15:14:56'),
(25, 1, 'branch_delete', 'Deleted branch: 1', NULL, '2025-06-16 15:15:00'),
(26, 1, 'logout', 'User logged out', NULL, '2025-06-16 15:24:20'),
(27, 2, 'login', 'User logged in', NULL, '2025-06-16 15:25:21'),
(28, 1, 'login', 'User logged in', NULL, '2025-06-16 15:26:20'),
(29, 1, 'logout', 'User logged out', NULL, '2025-06-16 15:30:31'),
(30, 2, 'login', 'User logged in', NULL, '2025-06-16 15:31:23'),
(31, 2, 'logout', 'User logged out', NULL, '2025-06-16 15:49:21'),
(32, 1, 'login', 'User logged in', NULL, '2025-06-16 15:49:31'),
(33, 1, 'logout', 'User logged out', NULL, '2025-06-16 15:50:10'),
(34, 1, 'login', 'User logged in', NULL, '2025-06-16 15:50:15'),
(35, 1, 'logout', 'User logged out', NULL, '2025-06-16 15:51:23'),
(36, 2, 'login', 'User logged in', NULL, '2025-06-16 15:51:29'),
(37, 2, 'logout', 'User logged out', NULL, '2025-06-16 16:01:25'),
(38, 5, 'registration', 'New customer registered', NULL, '2025-06-16 16:23:40'),
(39, 5, 'login', 'User logged in', NULL, '2025-06-16 16:24:03'),
(40, 5, 'profile_update', 'Updated profile information', NULL, '2025-06-16 16:25:15'),
(41, 5, 'profile_update', 'Updated profile information', NULL, '2025-06-16 16:25:18'),
(42, 5, 'logout', 'User logged out', NULL, '2025-06-16 16:30:04'),
(43, 3, 'login', 'User logged in', NULL, '2025-06-16 16:30:16'),
(44, 3, 'task_create', 'Created new task: test', NULL, '2025-06-16 16:31:04'),
(45, 3, 'task_update', 'Updated task #1 status to: in_progress', NULL, '2025-06-16 16:31:09'),
(46, 3, 'logout', 'User logged out', NULL, '2025-06-16 16:31:21'),
(47, 5, 'login', 'User logged in', NULL, '2025-06-16 16:31:29'),
(48, 5, 'appointment_scheduled', 'New maintenance appointment scheduled for 2025-06-18 08:00:00', NULL, '2025-06-16 16:41:48'),
(49, 5, 'appointment_cancelled', 'Appointment #1 cancelled', NULL, '2025-06-16 16:49:17'),
(50, 5, 'refill_requested', 'Refill order #1 created for Round (5 gallons)', NULL, '2025-06-17 04:01:22'),
(51, 5, 'refill_requested', 'Refill order #2 created for Round (5 gallons)', NULL, '2025-06-17 05:56:47'),
(52, 5, 'logout', 'User logged out', NULL, '2025-06-17 05:56:55'),
(53, 3, 'login', 'User logged in', NULL, '2025-06-17 05:57:01'),
(54, 1, 'login', 'User logged in', NULL, '2025-06-26 11:20:18'),
(55, 1, 'logout', 'User logged out', NULL, '2025-06-26 11:20:55'),
(56, 2, 'login', 'User logged in', NULL, '2025-06-26 11:21:04'),
(57, 2, 'logout', 'User logged out', NULL, '2025-06-26 11:21:43'),
(58, 5, 'login', 'User logged in', NULL, '2025-06-26 11:22:25'),
(59, 5, 'logout', 'User logged out', NULL, '2025-06-26 11:23:00'),
(60, 3, 'login', 'User logged in', NULL, '2025-06-26 11:23:13'),
(61, 3, 'product_created', 'Added new product: 1', NULL, '2025-06-26 11:28:34'),
(62, 3, 'logout', 'User logged out', NULL, '2025-06-26 11:28:51'),
(63, 5, 'login', 'User logged in', NULL, '2025-06-26 11:28:57'),
(64, 5, 'order_placed', 'Order #3 placed', NULL, '2025-06-26 11:34:54'),
(65, 5, 'logout', 'User logged out', NULL, '2025-06-26 11:35:07'),
(66, 3, 'login', 'User logged in', NULL, '2025-06-26 11:35:16'),
(67, 3, 'logout', 'User logged out', NULL, '2025-06-26 11:46:45'),
(68, 5, 'login', 'User logged in', NULL, '2025-06-26 11:46:52'),
(69, 5, 'logout', 'User logged out', NULL, '2025-06-26 12:21:38'),
(70, 3, 'login', 'User logged in', NULL, '2025-06-26 12:21:45'),
(71, 3, 'logout', 'User logged out', NULL, '2025-06-26 12:25:40'),
(72, 5, 'login', 'User logged in', NULL, '2025-06-26 12:25:50'),
(73, 5, 'logout', 'User logged out', NULL, '2025-06-26 12:26:04'),
(74, 3, 'login', 'User logged in', NULL, '2025-06-26 12:26:09'),
(75, 3, 'logout', 'User logged out', NULL, '2025-06-26 12:58:43'),
(76, 5, 'login', 'User logged in', NULL, '2025-06-26 12:58:50'),
(77, 5, 'logout', 'User logged out', NULL, '2025-06-26 12:58:59'),
(78, 3, 'login', 'User logged in', NULL, '2025-06-26 12:59:08'),
(79, 3, 'order_status_update', 'Updated order #3 status to processing', NULL, '2025-06-26 12:59:19'),
(80, 3, 'logout', 'User logged out', NULL, '2025-06-26 12:59:25'),
(81, 1, 'login', 'User logged in', NULL, '2025-06-26 12:59:30'),
(82, 1, 'logout', 'User logged out', NULL, '2025-06-26 13:21:46'),
(83, 3, 'login', 'User logged in', NULL, '2025-06-26 13:21:52'),
(84, 3, 'logout', 'User logged out', NULL, '2025-06-26 13:21:56'),
(85, 5, 'login', 'User logged in', NULL, '2025-06-26 13:22:03'),
(86, 5, 'logout', 'User logged out', NULL, '2025-06-26 13:22:08'),
(87, 3, 'login', 'User logged in', NULL, '2025-06-26 19:16:09'),
(88, 3, 'order_completed', 'Completed order #3 for customer Customer 1', NULL, '2025-06-26 19:33:51'),
(89, 3, 'logout', 'User logged out', NULL, '2025-06-26 19:53:14'),
(90, 1, 'login', 'User logged in', NULL, '2025-06-26 19:53:19'),
(91, 1, 'logout', 'User logged out', NULL, '2025-06-26 22:13:11'),
(92, 3, 'login', 'User logged in', NULL, '2025-06-26 22:13:24'),
(93, 3, 'product_deleted', 'Deleted product ID: 1', NULL, '2025-06-26 22:33:40'),
(94, 3, 'logout', 'User logged out', NULL, '2025-06-28 14:08:14'),
(95, 1, 'login', 'User logged in', NULL, '2025-06-28 14:08:24'),
(96, 1, 'logout', 'User logged out', NULL, '2025-06-28 14:40:57'),
(97, 3, 'login', 'User logged in', NULL, '2025-06-28 14:41:07'),
(98, 3, 'product_created', 'Added new product: Water', NULL, '2025-06-28 14:41:45'),
(99, 3, 'logout', 'User logged out', NULL, '2025-06-28 14:41:56'),
(100, 1, 'login', 'User logged in', NULL, '2025-06-28 14:42:07'),
(101, 1, 'logout', 'User logged out', NULL, '2025-06-28 14:44:04'),
(102, 5, 'login', 'User logged in', NULL, '2025-06-28 14:44:13'),
(103, 5, 'order_placed', 'Order #4 placed', NULL, '2025-06-28 14:44:39'),
(104, 5, 'logout', 'User logged out', NULL, '2025-06-28 14:44:44'),
(105, 3, 'login', 'User logged in', NULL, '2025-06-28 14:44:52'),
(106, 3, 'order_status_update', 'Updated order #4 status to delivered', NULL, '2025-06-28 14:45:06'),
(107, 3, 'logout', 'User logged out', NULL, '2025-06-28 14:45:18'),
(108, 1, 'login', 'User logged in', NULL, '2025-06-28 14:45:24'),
(109, 1, 'logout', 'User logged out', NULL, '2025-06-28 14:56:23'),
(110, 5, 'login', 'User logged in', NULL, '2025-06-28 14:56:29'),
(111, 5, 'logout', 'User logged out', NULL, '2025-06-28 14:56:36'),
(112, 3, 'login', 'User logged in', NULL, '2025-06-28 14:56:40'),
(113, 3, 'logout', 'User logged out', NULL, '2025-06-28 14:57:10'),
(114, 5, 'login', 'User logged in', NULL, '2025-06-28 14:57:16'),
(115, 5, 'order_placed', 'Order #5 placed', NULL, '2025-06-28 15:00:48'),
(116, 5, 'order_cancelled', 'Order #5 cancelled by customer', NULL, '2025-06-28 15:15:52'),
(117, 5, 'order_cancelled', 'Order #1 cancelled by customer', NULL, '2025-06-28 15:16:01'),
(118, 5, 'logout', 'User logged out', NULL, '2025-06-28 15:33:20'),
(119, 1, 'login', 'User logged in', NULL, '2025-06-28 15:33:26'),
(120, 1, 'logout', 'User logged out', NULL, '2025-06-28 15:38:20'),
(121, 3, 'login', 'User logged in', NULL, '2025-06-28 15:38:25'),
(122, 3, 'logout', 'User logged out', NULL, '2025-06-28 15:38:35'),
(123, 5, 'login', 'User logged in', NULL, '2025-06-28 15:38:40'),
(124, 5, 'logout', 'User logged out', NULL, '2025-06-28 15:38:46'),
(125, 1, 'login', 'User logged in', NULL, '2025-06-28 15:39:28'),
(126, 1, 'logout', 'User logged out', NULL, '2025-06-28 15:48:24'),
(127, 3, 'login', 'User logged in', NULL, '2025-06-28 15:48:28'),
(128, 3, 'logout', 'User logged out', NULL, '2025-06-28 15:48:44'),
(129, 5, 'login', 'User logged in', NULL, '2025-06-28 15:48:50'),
(130, 5, 'logout', 'User logged out', NULL, '2025-06-28 15:49:00'),
(131, 5, 'login', 'User logged in', NULL, '2025-06-28 15:51:58'),
(132, 5, 'logout', 'User logged out', NULL, '2025-06-28 15:56:03'),
(133, 5, 'login', 'User logged in', NULL, '2025-06-28 15:56:50'),
(134, 5, 'logout', 'User logged out', NULL, '2025-06-28 16:00:26'),
(135, 5, 'login', 'User logged in', NULL, '2025-06-28 16:00:31'),
(136, 5, 'logout', 'User logged out', NULL, '2025-06-28 16:04:53'),
(137, 5, 'login', 'User logged in', NULL, '2025-06-28 16:05:12'),
(138, 5, 'logout', 'User logged out', NULL, '2025-06-28 16:19:58');

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
CREATE TABLE IF NOT EXISTS `appointments` (
  `appointment_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  `appointment_date` datetime NOT NULL,
  `status` enum('scheduled','completed','cancelled') DEFAULT 'scheduled',
  `service_type` enum('delivery','maintenance','installation') NOT NULL,
  `notes` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`appointment_id`),
  KEY `customer_id` (`customer_id`),
  KEY `branch_id` (`branch_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`appointment_id`, `customer_id`, `branch_id`, `appointment_date`, `status`, `service_type`, `notes`, `created_at`) VALUES
(1, 5, 2, '2025-06-18 08:00:00', 'cancelled', 'maintenance', '1123', '2025-06-16 16:41:48');

-- --------------------------------------------------------

--
-- Table structure for table `barangays`
--

DROP TABLE IF EXISTS `barangays`;
CREATE TABLE IF NOT EXISTS `barangays` (
  `barangay_id` int NOT NULL AUTO_INCREMENT,
  `barangay_name` varchar(100) NOT NULL,
  `branch_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`barangay_id`),
  KEY `branch_id` (`branch_id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barangays`
--

INSERT INTO `barangays` (`barangay_id`, `barangay_name`, `branch_id`, `created_at`) VALUES
(2, 'Barangay 2', 1, '2025-06-16 16:20:52'),
(1, 'Barangay 1', 1, '2025-06-16 16:20:52'),
(3, 'Barangay 3', 1, '2025-06-16 16:20:52'),
(4, 'Barangay 4', 2, '2025-06-16 16:20:52'),
(5, 'Barangay 5', 2, '2025-06-16 16:20:52'),
(6, 'Barangay 6', 2, '2025-06-16 16:20:52');

-- --------------------------------------------------------

--
-- Table structure for table `branches`
--

DROP TABLE IF EXISTS `branches`;
CREATE TABLE IF NOT EXISTS `branches` (
  `branch_id` int NOT NULL AUTO_INCREMENT,
  `branch_name` varchar(100) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`branch_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `branches`
--

INSERT INTO `branches` (`branch_id`, `branch_name`, `created_at`) VALUES
(1, 'Lazareto', '2025-06-16 14:11:50'),
(2, 'Calero', '2025-06-16 14:11:50');

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

DROP TABLE IF EXISTS `inventory`;
CREATE TABLE IF NOT EXISTS `inventory` (
  `inventory_id` int NOT NULL AUTO_INCREMENT,
  `branch_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int NOT NULL DEFAULT '0',
  `low_stock_threshold` int DEFAULT '10',
  `last_updated` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`inventory_id`),
  KEY `branch_id` (`branch_id`),
  KEY `product_id` (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`inventory_id`, `branch_id`, `product_id`, `quantity`, `low_stock_threshold`, `last_updated`) VALUES
(2, 2, 2, 1, 1, '2025-06-28 15:00:48');

-- --------------------------------------------------------

--
-- Table structure for table `loyalty`
--

DROP TABLE IF EXISTS `loyalty`;
CREATE TABLE IF NOT EXISTS `loyalty` (
  `loyalty_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `years_of_loyalty` int DEFAULT '0',
  `reward_level` varchar(50) DEFAULT NULL,
  `points` int DEFAULT '0',
  `last_calculated` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`loyalty_id`),
  UNIQUE KEY `customer_id` (`customer_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `loyalty`
--

INSERT INTO `loyalty` (`loyalty_id`, `customer_id`, `years_of_loyalty`, `reward_level`, `points`, `last_calculated`) VALUES
(1, 5, 1, NULL, 100, '2025-06-16 16:23:40');

-- --------------------------------------------------------

--
-- Table structure for table `maintenance_schedule`
--

DROP TABLE IF EXISTS `maintenance_schedule`;
CREATE TABLE IF NOT EXISTS `maintenance_schedule` (
  `schedule_id` int NOT NULL AUTO_INCREMENT,
  `branch_id` int DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `status` enum('scheduled','in_progress','completed','cancelled') DEFAULT 'scheduled',
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`schedule_id`),
  KEY `branch_id` (`branch_id`),
  KEY `created_by` (`created_by`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `maintenance_schedule`
--

INSERT INTO `maintenance_schedule` (`schedule_id`, `branch_id`, `title`, `description`, `start_date`, `end_date`, `status`, `created_by`, `created_at`) VALUES
(1, 2, 'test', 'test', '2025-06-28 23:36:00', '2025-06-29 23:36:00', 'cancelled', 1, '2025-06-28 15:36:52'),
(2, 2, 'zxczxc', 'zxcxzc', '2025-06-28 23:42:00', '2025-06-29 23:42:00', 'in_progress', 1, '2025-06-28 15:42:47'),
(3, 2, 'asd', 'asd', '2025-06-28 23:48:00', '2025-06-30 23:48:00', 'scheduled', 1, '2025-06-28 15:48:18');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
CREATE TABLE IF NOT EXISTS `messages` (
  `message_id` int NOT NULL AUTO_INCREMENT,
  `sender_id` int DEFAULT NULL,
  `receiver_id` int DEFAULT NULL,
  `message_text` text NOT NULL,
  `timestamp` datetime DEFAULT CURRENT_TIMESTAMP,
  `is_read` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`message_id`),
  KEY `sender_id` (`sender_id`),
  KEY `receiver_id` (`receiver_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`message_id`, `sender_id`, `receiver_id`, `message_text`, `timestamp`, `is_read`) VALUES
(1, 5, 3, 'yo', '2025-06-17 00:30:01', 1),
(2, 5, 3, 'yo', '2025-06-26 20:26:02', 1),
(3, 3, 5, 'bruh', '2025-06-26 20:58:40', 1),
(4, 3, 5, 'Dear Customer 1,\n\nYour order #3 has been delivered successfully.\nThank you for your business!\n\n\nRegards,\nWater Refilling Station', '2025-06-27 03:33:51', 1);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
CREATE TABLE IF NOT EXISTS `notifications` (
  `notification_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `type` enum('maintenance','loyalty_reward','order_update','system') NOT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`notification_id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`notification_id`, `user_id`, `title`, `message`, `type`, `is_read`, `created_at`) VALUES
(1, 3, 'New Maintenance Schedule', 'A new maintenance has been scheduled for your branch from June 28, 2025 11:36 PM to June 29, 2025 11:36 PM.\n\nDetails: test\n\nSchedule ID: 1', 'maintenance', 0, '2025-06-28 15:36:52'),
(2, 5, 'Upcoming Maintenance Notice', 'Our branch will undergo maintenance from June 28, 2025 11:36 PM to June 29, 2025 11:36 PM.\n\nDetails: test', 'maintenance', 1, '2025-06-28 15:36:52'),
(3, 3, 'Maintenance Has been cancelled', 'Maintenance schedule for Calero has been cancelled.\n\nDetails: test\nPeriod: Jun 28, 2025 11:36 PM to Jun 29, 2025 11:36 PM', 'maintenance', 0, '2025-06-28 15:42:29'),
(4, 5, 'Maintenance Has been cancelled', 'Maintenance schedule for Calero has been cancelled.\n\nDetails: test\nPeriod: Jun 28, 2025 11:36 PM to Jun 29, 2025 11:36 PM', 'maintenance', 1, '2025-06-28 15:42:29'),
(5, 3, 'New Maintenance Schedule', 'A new maintenance has been scheduled for your branch from June 28, 2025 11:42 PM to June 29, 2025 11:42 PM.\n\nDetails: zxcxzc\n\nSchedule ID: 2', 'maintenance', 0, '2025-06-28 15:42:47'),
(6, 5, 'Upcoming Maintenance Notice', 'Our branch will undergo maintenance from June 28, 2025 11:42 PM to June 29, 2025 11:42 PM.\n\nDetails: zxcxzc', 'maintenance', 1, '2025-06-28 15:42:47'),
(7, 3, 'Maintenance Has started', 'Maintenance schedule for Calero has started.\n\nDetails: zxcxzc\nPeriod: Jun 28, 2025 11:42 PM to Jun 29, 2025 11:42 PM', 'maintenance', 0, '2025-06-28 15:42:50'),
(8, 5, 'Maintenance Has started', 'Maintenance schedule for Calero has started.\n\nDetails: zxcxzc\nPeriod: Jun 28, 2025 11:42 PM to Jun 29, 2025 11:42 PM', 'maintenance', 1, '2025-06-28 15:42:50'),
(9, 3, 'New Maintenance Schedule', 'A new maintenance has been scheduled for your branch from June 28, 2025 11:48 PM to June 30, 2025 11:48 PM.\n\nDetails: asd\n\nSchedule ID: 3', 'maintenance', 0, '2025-06-28 15:48:18'),
(10, 5, 'Upcoming Maintenance Notice', 'Our branch will undergo maintenance from June 28, 2025 11:48 PM to June 30, 2025 11:48 PM.\n\nDetails: asd', 'maintenance', 1, '2025-06-28 15:48:18'),
(11, 5, 'Loyalty Reward Available! 🎉', 'Congratulations Customer 1! 🎉\n\nYour account is now 1 year old!\n\nYou\'ve earned:\n- 100 loyalty points\n- Silver Member: 10% discount on your next order\n\nVisit Calero branch to claim your loyalty rewards. Don\'t forget to show this notification to our staff!\n\nThank you for your continued trust in our service! 💧', 'loyalty_reward', 0, '2025-06-28 16:05:12'),
(12, 3, 'Customer Loyalty Reward Due', 'Customer Customer 1 has reached 1 year of loyalty!\n\nReward Details:\n- Added 100 loyalty points\n- Eligible for: Silver Member: 10% discount on your next order\n\nPlease assist when they visit to claim their rewards.', 'loyalty_reward', 0, '2025-06-28 16:05:12');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE IF NOT EXISTS `orders` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `customer_id` int DEFAULT NULL,
  `branch_id` int DEFAULT NULL,
  `order_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `status` enum('pending','processing','delivered','cancelled') DEFAULT 'pending',
  `total_amount` decimal(10,2) NOT NULL,
  `delivery_date` datetime DEFAULT NULL,
  `sitio_purok` varchar(100) DEFAULT NULL,
  `delivery_address` text,
  `notes` text,
  PRIMARY KEY (`order_id`),
  KEY `customer_id` (`customer_id`),
  KEY `branch_id` (`branch_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `branch_id`, `order_date`, `status`, `total_amount`, `delivery_date`, `sitio_purok`, `delivery_address`, `notes`) VALUES
(1, 5, 2, '2025-06-17 12:01:22', 'cancelled', 35.00, '2025-06-18 08:00:00', NULL, NULL, '...\nCancelled by customer on 2025-06-28 23:16:01'),
(2, 5, 2, '2025-06-17 13:56:47', 'pending', 35.00, '2025-06-17 14:30:00', NULL, NULL, 'asd'),
(3, 5, 2, '2025-06-26 19:34:54', 'delivered', 1.00, '2025-06-26 16:34:00', 'test', 'Barangay 4, test', '\n[2025-06-26 20:59:19] Status updated to processing. Notes: otw\n[2025-06-27 03:33:51] Order marked as delivered by Branch Admin 2'),
(4, 5, 2, '2025-06-28 22:44:39', 'delivered', 5.00, '2025-06-28 15:44:00', 'test', 'Barangay 4, test', '...\n[2025-06-28 22:45:06] Status updated to delivered. Notes: asd'),
(5, 5, 2, '2025-06-28 23:00:48', 'cancelled', 5.00, '2025-06-28 16:00:00', 'test', 'Barangay 4, test', '\nCancelled by customer on 2025-06-28 23:15:52');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

DROP TABLE IF EXISTS `order_details`;
CREATE TABLE IF NOT EXISTS `order_details` (
  `order_detail_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`order_detail_id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`order_detail_id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, 1, 1, 30.00),
(2, 1, 3, 1, 5.00),
(3, 2, 1, 1, 30.00),
(4, 2, 3, 1, 5.00),
(5, 3, 1, 1, 1.00),
(6, 4, 2, 1, 5.00),
(7, 5, 2, 1, 5.00);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `product_name` varchar(100) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text,
  `image_path` varchar(255) DEFAULT NULL,
  `category` enum('container','dispenser','refill','accessory') NOT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `price`, `description`, `image_path`, `category`, `status`, `created_at`) VALUES
(2, 'Water', 5.00, '...', NULL, 'container', 'active', '2025-06-28 14:41:45');

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

DROP TABLE IF EXISTS `system_settings`;
CREATE TABLE IF NOT EXISTS `system_settings` (
  `setting_id` int NOT NULL AUTO_INCREMENT,
  `setting_key` varchar(50) NOT NULL,
  `setting_value` text,
  `setting_description` text,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`setting_id`),
  UNIQUE KEY `setting_key` (`setting_key`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`setting_id`, `setting_key`, `setting_value`, `setting_description`, `updated_at`) VALUES
(1, 'company_name', 'Water Refilling Station', 'Company name displayed throughout the system', '2025-06-16 14:29:18'),
(2, 'contact_email', '', 'Primary contact email for the business', '2025-06-16 14:29:18'),
(3, 'contact_phone', '', 'Primary contact phone number', '2025-06-16 14:29:18'),
(4, 'business_hours', '8:00 AM - 5:00 PM', 'Regular business hours', '2025-06-16 14:29:18'),
(5, 'minimum_order', '1', 'Minimum quantity per order', '2025-06-16 14:29:18'),
(6, 'delivery_fee', '50', 'Standard delivery fee in pesos', '2025-06-16 14:29:18'),
(7, 'loyalty_points_ratio', '1', 'Points earned per peso spent', '2025-06-16 14:29:18'),
(8, 'maintenance_alert_days', '30', 'Days before maintenance due to show alert', '2025-06-16 14:29:18'),
(9, 'low_stock_threshold', '10', 'Product quantity to trigger low stock alert', '2025-06-16 14:29:18'),
(10, 'max_appointments_per_day', '10', 'Maximum number of appointments allowed per day', '2025-06-16 14:29:18'),
(11, 'sms_notifications', '0', 'Enable SMS notifications (1 for enabled, 0 for disabled)', '2025-06-16 14:29:18'),
(12, 'email_notifications', '1', 'Enable email notifications (1 for enabled, 0 for disabled)', '2025-06-16 14:29:18');

-- --------------------------------------------------------

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
CREATE TABLE IF NOT EXISTS `tasks` (
  `task_id` int NOT NULL AUTO_INCREMENT,
  `branch_id` int DEFAULT NULL,
  `task_type` enum('maintenance','compliance') NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text,
  `due_date` datetime NOT NULL,
  `status` enum('pending','in_progress','completed') DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`task_id`),
  KEY `branch_id` (`branch_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tasks`
--

INSERT INTO `tasks` (`task_id`, `branch_id`, `task_type`, `title`, `description`, `due_date`, `status`, `created_at`) VALUES
(1, 2, 'maintenance', 'test', 'test', '2025-06-17 00:31:00', 'in_progress', '2025-06-16 16:31:04');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `role` enum('customer','branch_admin','super_admin') NOT NULL,
  `branch_id` int DEFAULT NULL,
  `barangay_id` int DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `sitio_purok` varchar(100) DEFAULT NULL,
  `registration_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `last_login` datetime DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `branch_id` (`branch_id`),
  KEY `barangay_id` (`barangay_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password`, `email`, `role`, `branch_id`, `barangay_id`, `name`, `contact_number`, `sitio_purok`, `registration_date`, `last_login`, `status`) VALUES
(1, 'superadmin', '$2y$10$W2lQP2QYa4NCzDnZ4xtBuuDZZPLwJXFP/TWNMtE2stRGdMO/NiD3i', 'superadmin@water.com', 'super_admin', NULL, NULL, 'Super Admin', '09123456789', NULL, '2025-06-16 22:11:50', '2025-06-28 23:39:28', 'active'),
(2, 'Lazareto', '$2y$10$W2lQP2QYa4NCzDnZ4xtBuuDZZPLwJXFP/TWNMtE2stRGdMO/NiD3i', 'branchadmin1@water.com', 'branch_admin', 1, NULL, 'Branch Admin 1', '09123456788', NULL, '2025-06-16 23:03:07', '2025-06-26 19:21:04', 'active'),
(3, 'Calero', '$2y$10$W2lQP2QYa4NCzDnZ4xtBuuDZZPLwJXFP/TWNMtE2stRGdMO/NiD3i', 'branchadmin2@water.com', 'branch_admin', 2, NULL, 'Branch Admin 2', '09123456787', NULL, '2025-06-16 23:04:03', '2025-06-28 23:48:28', 'active'),
(5, 'customer1', '$2y$10$W2lQP2QYa4NCzDnZ4xtBuuDZZPLwJXFP/TWNMtE2stRGdMO/NiD3i', 'customer1@water.com', 'customer', 2, 4, 'Customer 1', '09123456781', 'test', '2024-06-17 00:23:40', '2025-06-29 00:05:12', 'active');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
