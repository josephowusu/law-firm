-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 27, 2025 at 03:53 PM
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
-- Database: `lawfirmv2_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `entity` varchar(64) NOT NULL,
  `entity_id` int(11) NOT NULL,
  `action` enum('CREATE','READ','UPDATE','DELETE','LOGIN','LOGOUT') NOT NULL,
  `meta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`meta`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `entity`, `entity_id`, `action`, `meta`, `created_at`) VALUES
(1, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456\",\"success\":true}', '2025-11-19 13:40:51'),
(2, NULL, 'auth', 0, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456\",\"success\":false,\"reason\":\"Invalid credentials\"}', '2025-11-19 13:40:51'),
(3, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456\",\"success\":true}', '2025-11-19 13:41:08'),
(4, 1, 'auth', 1, 'LOGOUT', '{\"username\":\"admin\",\"sessionId\":\"b8b3c1d0-6ea6-4140-bdf0-d2a76abcc0d7\"}', '2025-11-19 13:41:08'),
(5, NULL, 'auth', 0, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456\",\"success\":false,\"reason\":\"Invalid credentials\"}', '2025-11-19 13:41:08'),
(6, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:145.0) Gecko/20100101 Firefox/145.0\",\"success\":true}', '2025-11-19 15:29:09'),
(7, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456\",\"success\":true}', '2025-11-19 15:32:37'),
(8, 1, 'department', 4, 'CREATE', '{\"name\":\"Test Department\",\"description\":\"Created via API test\"}', '2025-11-19 15:32:37'),
(9, 1, 'role', 9, 'CREATE', '{\"name\":\"Test Role\",\"department_id\":4,\"description\":\"Created via API test\"}', '2025-11-19 15:32:37'),
(10, 1, 'department', 4, 'UPDATE', '{\"old\":{\"id\":4,\"name\":\"Test Department\",\"description\":\"Created via API test\",\"created_at\":\"2025-11-19T15:32:37.000Z\"},\"new\":{\"id\":4,\"name\":\"Test Department Updated\",\"description\":\"Created via API test\",\"created_at\":\"2025-11-19T15:32:37.000Z\"}}', '2025-11-19 15:32:37'),
(11, 1, 'role', 9, 'DELETE', '{\"name\":\"Test Role\",\"department_id\":4}', '2025-11-19 15:32:37'),
(12, 1, 'department', 4, 'DELETE', '{\"name\":\"Test Department Updated\"}', '2025-11-19 15:32:37'),
(13, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456\",\"success\":true}', '2025-11-19 17:11:53'),
(14, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456\",\"success\":true}', '2025-11-19 17:12:29'),
(15, 1, 'auth', 1, 'LOGOUT', '{\"username\":\"admin\",\"sessionId\":\"7318c20e-3a38-4024-bcaa-5d50b730009a\"}', '2025-11-19 17:27:19'),
(16, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:145.0) Gecko/20100101 Firefox/145.0\",\"success\":true}', '2025-11-19 17:27:35'),
(17, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456\",\"success\":true}', '2025-11-19 17:32:09'),
(18, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456\",\"success\":true}', '2025-11-19 17:35:04'),
(19, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456\",\"success\":true}', '2025-11-19 17:49:21'),
(20, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0\",\"success\":true}', '2025-11-19 19:16:27'),
(21, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:145.0) Gecko/20100101 Firefox/145.0\",\"success\":true}', '2025-11-19 19:55:03'),
(22, 1, 'auth', 1, 'LOGIN', '{\"username\":\"admin\",\"ip\":\"::1\",\"userAgent\":\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0\",\"success\":true}', '2025-11-25 15:29:28');

-- --------------------------------------------------------

--
-- Table structure for table `cases`
--

CREATE TABLE `cases` (
  `id` int(11) NOT NULL,
  `case_number` varchar(50) NOT NULL,
  `matter_id` varchar(50) DEFAULT NULL,
  `case_type` enum('Civil','Criminal','Corporate','Family','Property','Labour') NOT NULL,
  `case_status` enum('Active','Pending','Closed','Won','Lost') NOT NULL DEFAULT 'Active',
  `workflow_id` int(11) DEFAULT NULL,
  `current_stage` varchar(100) DEFAULT NULL,
  `client_id` int(11) NOT NULL,
  `lawyer_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `filing_date` date NOT NULL,
  `closing_date` date DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cases`
--

INSERT INTO `cases` (`id`, `case_number`, `matter_id`, `case_type`, `case_status`, `workflow_id`, `current_stage`, `client_id`, `lawyer_id`, `title`, `description`, `filing_date`, `closing_date`, `location`, `latitude`, `longitude`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'CASE0001', NULL, 'Property', 'Pending', NULL, NULL, 5, 4, 'Case Title 1', 'Description for case 1', '2023-09-10', NULL, 'New York', 40.71280000, -74.00600000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(2, 'CASE0002', NULL, 'Corporate', 'Lost', NULL, NULL, 1, 3, 'Case Title 2', 'Description for case 2', '2023-01-03', '2023-05-24', 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(3, 'CASE0003', NULL, 'Labour', 'Lost', NULL, NULL, 6, 4, 'Case Title 3', 'Description for case 3', '2023-01-14', '2023-04-29', 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(4, 'CASE0004', NULL, 'Criminal', 'Active', NULL, NULL, 4, 1, 'Case Title 4', 'Description for case 4', '2023-07-23', NULL, 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(5, 'CASE0005', NULL, 'Family', 'Won', NULL, NULL, 5, 4, 'Case Title 5', 'Description for case 5', '2023-08-02', '2023-10-02', 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(6, 'CASE0006', NULL, 'Family', 'Pending', NULL, NULL, 2, 4, 'Case Title 6', 'Description for case 6', '2023-01-23', NULL, 'Los Angeles', 34.05220000, -118.24370000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(7, 'CASE0007', NULL, 'Family', 'Won', NULL, NULL, 6, 3, 'Case Title 7', 'Description for case 7', '2023-11-02', '2023-11-17', 'Houston', 29.76040000, -95.36980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(8, 'CASE0008', NULL, 'Civil', 'Won', NULL, NULL, 2, 2, 'Case Title 8', 'Description for case 8', '2023-01-17', '2023-06-05', 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(9, 'CASE0009', NULL, 'Corporate', 'Active', NULL, NULL, 4, 3, 'Case Title 9', 'Description for case 9', '2023-02-17', NULL, 'Los Angeles', 34.05220000, -118.24370000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(10, 'CASE0010', NULL, 'Criminal', 'Closed', NULL, NULL, 1, 4, 'Case Title 10', 'Description for case 10', '2023-12-24', '2024-03-09', 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(11, 'CASE0011', NULL, 'Civil', 'Pending', NULL, NULL, 3, 4, 'Case Title 11', 'Description for case 11', '2023-06-26', NULL, 'Los Angeles', 34.05220000, -118.24370000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(12, 'CASE0012', NULL, 'Criminal', 'Closed', NULL, NULL, 6, 4, 'Case Title 12', 'Description for case 12', '2023-03-22', '2023-05-07', 'Los Angeles', 34.05220000, -118.24370000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(13, 'CASE0013', NULL, 'Corporate', 'Pending', NULL, NULL, 6, 1, 'Case Title 13', 'Description for case 13', '2023-02-08', NULL, 'Los Angeles', 34.05220000, -118.24370000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(14, 'CASE0014', NULL, 'Family', 'Won', NULL, NULL, 3, 1, 'Case Title 14', 'Description for case 14', '2023-02-04', '2023-06-29', 'Houston', 29.76040000, -95.36980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(15, 'CASE0015', NULL, 'Family', 'Pending', NULL, NULL, 3, 3, 'Case Title 15', 'Description for case 15', '2023-12-19', NULL, 'Phoenix', 33.44840000, -112.07400000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(16, 'CASE0016', NULL, 'Corporate', 'Active', NULL, NULL, 2, 1, 'Case Title 16', 'Description for case 16', '2023-09-24', NULL, 'New York', 40.71280000, -74.00600000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(17, 'CASE0017', NULL, 'Labour', 'Active', NULL, NULL, 5, 2, 'Case Title 17', 'Description for case 17', '2023-02-16', NULL, 'New York', 40.71280000, -74.00600000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(18, 'CASE0018', NULL, 'Corporate', 'Pending', NULL, NULL, 2, 4, 'Case Title 18', 'Description for case 18', '2023-11-14', NULL, 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(19, 'CASE0019', NULL, 'Labour', 'Won', NULL, NULL, 1, 3, 'Case Title 19', 'Description for case 19', '2023-08-07', '2023-11-07', 'New York', 40.71280000, -74.00600000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(20, 'CASE0020', NULL, 'Civil', 'Lost', NULL, NULL, 1, 3, 'Case Title 20', 'Description for case 20', '2023-02-01', '2023-07-05', 'New York', 40.71280000, -74.00600000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(21, 'CASE0021', NULL, 'Corporate', 'Pending', NULL, NULL, 4, 4, 'Case Title 21', 'Description for case 21', '2023-10-25', NULL, 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(22, 'CASE0022', NULL, 'Civil', 'Closed', NULL, NULL, 2, 2, 'Case Title 22', 'Description for case 22', '2023-04-24', '2023-10-13', 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(23, 'CASE0023', NULL, 'Criminal', 'Won', NULL, NULL, 2, 2, 'Case Title 23', 'Description for case 23', '2023-12-05', '2024-02-10', 'New York', 40.71280000, -74.00600000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(24, 'CASE0024', NULL, 'Corporate', 'Pending', NULL, NULL, 2, 1, 'Case Title 24', 'Description for case 24', '2023-06-11', NULL, 'Los Angeles', 34.05220000, -118.24370000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(25, 'CASE0025', NULL, 'Family', 'Won', NULL, NULL, 3, 2, 'Case Title 25', 'Description for case 25', '2023-02-09', '2023-06-18', 'New York', 40.71280000, -74.00600000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(26, 'CASE0026', NULL, 'Labour', 'Active', NULL, NULL, 4, 4, 'Case Title 26', 'Description for case 26', '2023-01-06', NULL, 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(27, 'CASE0027', NULL, 'Labour', 'Won', NULL, NULL, 6, 4, 'Case Title 27', 'Description for case 27', '2023-07-05', '2023-08-26', 'Phoenix', 33.44840000, -112.07400000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(28, 'CASE0028', NULL, 'Property', 'Active', NULL, NULL, 5, 3, 'Case Title 28', 'Description for case 28', '2023-12-21', NULL, 'New York', 40.71280000, -74.00600000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(29, 'CASE0029', NULL, 'Property', 'Won', NULL, NULL, 2, 1, 'Case Title 29', 'Description for case 29', '2023-04-16', '2023-08-25', 'Phoenix', 33.44840000, -112.07400000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(30, 'CASE0030', NULL, 'Labour', 'Closed', NULL, NULL, 4, 1, 'Case Title 30', 'Description for case 30', '2023-01-22', '2023-06-18', 'Houston', 29.76040000, -95.36980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(31, 'CASE0031', NULL, 'Civil', 'Lost', NULL, NULL, 6, 4, 'Case Title 31', 'Description for case 31', '2023-02-27', '2023-05-01', 'Los Angeles', 34.05220000, -118.24370000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(32, 'CASE0032', NULL, 'Criminal', 'Pending', NULL, NULL, 3, 1, 'Case Title 32', 'Description for case 32', '2023-03-01', NULL, 'Houston', 29.76040000, -95.36980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(33, 'CASE0033', NULL, 'Labour', 'Active', NULL, NULL, 3, 3, 'Case Title 33', 'Description for case 33', '2023-05-24', NULL, 'Los Angeles', 34.05220000, -118.24370000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(34, 'CASE0034', NULL, 'Property', 'Won', NULL, NULL, 2, 2, 'Case Title 34', 'Description for case 34', '2023-01-13', '2023-06-16', 'New York', 40.71280000, -74.00600000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(35, 'CASE0035', NULL, 'Criminal', 'Won', NULL, NULL, 4, 4, 'Case Title 35', 'Description for case 35', '2023-01-17', '2023-04-24', 'Houston', 29.76040000, -95.36980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(36, 'CASE0036', NULL, 'Criminal', 'Won', NULL, NULL, 3, 3, 'Case Title 36', 'Description for case 36', '2023-01-19', '2023-02-13', 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(37, 'CASE0037', NULL, 'Criminal', 'Pending', NULL, NULL, 2, 1, 'Case Title 37', 'Description for case 37', '2023-06-20', NULL, 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(38, 'CASE0038', NULL, 'Civil', 'Won', NULL, NULL, 6, 4, 'Case Title 38', 'Description for case 38', '2023-10-08', '2023-11-17', 'Phoenix', 33.44840000, -112.07400000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(39, 'CASE0039', NULL, 'Corporate', 'Lost', NULL, NULL, 1, 4, 'Case Title 39', 'Description for case 39', '2023-04-01', '2023-08-28', 'New York', 40.71280000, -74.00600000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(40, 'CASE0040', NULL, 'Labour', 'Won', NULL, NULL, 6, 2, 'Case Title 40', 'Description for case 40', '2023-03-09', '2023-08-01', 'Los Angeles', 34.05220000, -118.24370000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(41, 'CASE0041', NULL, 'Corporate', 'Pending', NULL, NULL, 1, 3, 'Case Title 41', 'Description for case 41', '2023-08-14', NULL, 'Chicago', 41.87810000, -87.62980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(42, 'CASE0042', NULL, 'Family', 'Won', NULL, NULL, 4, 2, 'Case Title 42', 'Description for case 42', '2023-11-05', '2024-01-06', 'Houston', 29.76040000, -95.36980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(43, 'CASE0043', NULL, 'Civil', 'Pending', NULL, NULL, 1, 1, 'Case Title 43', 'Description for case 43', '2023-03-06', NULL, 'Phoenix', 33.44840000, -112.07400000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(44, 'CASE0044', NULL, 'Family', 'Pending', NULL, NULL, 5, 3, 'Case Title 44', 'Description for case 44', '2023-07-23', NULL, 'Los Angeles', 34.05220000, -118.24370000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(45, 'CASE0045', NULL, 'Criminal', 'Lost', NULL, NULL, 1, 3, 'Case Title 45', 'Description for case 45', '2023-08-04', '2023-10-15', 'New York', 40.71280000, -74.00600000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(46, 'CASE0046', NULL, 'Criminal', 'Active', NULL, NULL, 4, 1, 'Case Title 46', 'Description for case 46', '2023-08-05', NULL, 'Phoenix', 33.44840000, -112.07400000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(47, 'CASE0047', NULL, 'Corporate', 'Closed', NULL, NULL, 3, 4, 'Case Title 47', 'Description for case 47', '2023-08-06', '2023-12-05', 'Houston', 29.76040000, -95.36980000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(48, 'CASE0048', NULL, 'Civil', 'Closed', NULL, NULL, 1, 1, 'Case Title 48', 'Description for case 48', '2023-04-16', '2023-06-17', 'New York', 40.71280000, -74.00600000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(49, 'CASE0049', NULL, 'Family', 'Won', NULL, NULL, 2, 2, 'Case Title 49', 'Description for case 49', '2023-10-09', '2023-11-23', 'Phoenix', 33.44840000, -112.07400000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(50, 'CASE0050', NULL, 'Corporate', 'Won', NULL, NULL, 6, 1, 'Case Title 50', 'Description for case 50', '2023-11-23', '2023-12-23', 'Phoenix', 33.44840000, -112.07400000, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19');

-- --------------------------------------------------------

--
-- Table structure for table `cause_list_imports`
--

CREATE TABLE `cause_list_imports` (
  `id` int(11) NOT NULL,
  `import_date` date NOT NULL,
  `court_type_id` int(11) DEFAULT NULL,
  `court_level` varchar(50) NOT NULL,
  `court_location` varchar(200) NOT NULL,
  `file_name` varchar(500) DEFAULT NULL,
  `total_cases` int(11) NOT NULL DEFAULT 0,
  `matched_cases` int(11) NOT NULL DEFAULT 0,
  `imported_by` int(11) NOT NULL,
  `imported_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `client_type` enum('Individual','Corporate','Government','NGO') NOT NULL,
  `name` varchar(200) NOT NULL,
  `email` varchar(190) DEFAULT NULL,
  `phone` varchar(40) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `client_type`, `name`, `email`, `phone`, `address`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Corporate', 'Acme Corporation', 'contact@acme.com', '+1-555-1001', '100 Business Park, Metro City', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(2, 'Individual', 'Alice Thompson', 'alice.thompson@email.com', '+1-555-1002', '200 Residential St, Suburb', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(3, 'Government', 'City Council', 'info@cityhall.gov', '+1-555-1003', '300 Municipal Blvd, Capital City', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(4, 'NGO', 'Charity Foundation', 'hello@charity.org', '+1-555-1004', '400 Nonprofit Way, Town', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(5, 'Individual', 'Bob Anderson', 'bob.anderson@email.com', '+1-555-1005', '500 Home Ave, Village', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(6, 'Corporate', 'Tech Startup Inc', 'support@techstartup.com', '+1-555-1006', '600 Innovation Dr, Tech City', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19');

-- --------------------------------------------------------

--
-- Table structure for table `conflict_checks`
--

CREATE TABLE `conflict_checks` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `check_query` varchar(500) NOT NULL COMMENT 'Search query used',
  `run_by` int(11) NOT NULL,
  `run_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `result_count` int(11) NOT NULL DEFAULT 0,
  `result_summary` text DEFAULT NULL COMMENT 'Summary of findings',
  `conflict_level` enum('None','Name Similar','Indirect','Direct') NOT NULL DEFAULT 'None',
  `override_flag` tinyint(1) NOT NULL DEFAULT 0,
  `override_by` int(11) DEFAULT NULL,
  `override_at` timestamp NULL DEFAULT NULL,
  `override_justification` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `conflict_parties`
--

CREATE TABLE `conflict_parties` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL COMMENT 'links to cases.id',
  `party_type` enum('Client','Related Party','Adverse Party','Counsel','Other') NOT NULL,
  `name` varchar(200) NOT NULL,
  `identifier` varchar(100) DEFAULT NULL COMMENT 'ID number, company reg, etc',
  `relationship` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `court_calendars`
--

CREATE TABLE `court_calendars` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL COMMENT 'Links to cases.id',
  `hearing_id` int(11) DEFAULT NULL COMMENT 'Links to existing hearings table if applicable',
  `court_type_id` int(11) DEFAULT NULL COMMENT 'Links to court_types table',
  `court_level` varchar(50) NOT NULL,
  `court_location` varchar(200) NOT NULL,
  `court_room` varchar(50) DEFAULT NULL,
  `judge_name` varchar(200) DEFAULT NULL,
  `docket_number` varchar(100) DEFAULT NULL,
  `hearing_date` date NOT NULL,
  `hearing_time` time DEFAULT NULL,
  `hearing_type` enum('Hearing','Motion','Trial','Ruling','Judgment','Mention','Case Management','Other') DEFAULT 'Hearing',
  `duration_minutes` int(11) DEFAULT 60,
  `status` enum('Scheduled','Confirmed','Postponed','Completed','Cancelled') DEFAULT 'Scheduled',
  `assigned_lawyer_id` int(11) NOT NULL,
  `notes` text DEFAULT NULL,
  `postponement_reason` text DEFAULT NULL,
  `outcome` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `court_types`
--

CREATE TABLE `court_types` (
  `id` int(11) NOT NULL,
  `court_level` enum('District Court','Circuit Court','High Court','Court of Appeal','Supreme Court') NOT NULL,
  `location` varchar(200) NOT NULL COMMENT 'City/Region in Ghana',
  `court_name` varchar(300) NOT NULL,
  `address` text DEFAULT NULL,
  `contact_phone` varchar(50) DEFAULT NULL,
  `contact_email` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `court_types`
--

INSERT INTO `court_types` (`id`, `court_level`, `location`, `court_name`, `address`, `contact_phone`, `contact_email`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Supreme Court', 'Accra', 'Supreme Court of Ghana', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(2, 'Court of Appeal', 'Accra', 'Court of Appeal - Accra', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(3, 'Court of Appeal', 'Kumasi', 'Court of Appeal - Kumasi', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(4, 'High Court', 'Accra', 'High Court (Commercial Division) - Accra', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(5, 'High Court', 'Accra', 'High Court (General Jurisdiction) - Accra', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(6, 'High Court', 'Accra', 'High Court (Criminal Division) - Accra', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(7, 'High Court', 'Kumasi', 'High Court - Kumasi', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(8, 'High Court', 'Takoradi', 'High Court - Takoradi', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(9, 'High Court', 'Tamale', 'High Court - Tamale', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(10, 'High Court', 'Cape Coast', 'High Court - Cape Coast', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(11, 'Circuit Court', 'Accra', 'Circuit Court - Accra', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(12, 'Circuit Court', 'Tema', 'Circuit Court - Tema', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(13, 'Circuit Court', 'Kumasi', 'Circuit Court - Kumasi', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(14, 'Circuit Court', 'Takoradi', 'Circuit Court - Takoradi', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(15, 'Circuit Court', 'Tamale', 'Circuit Court - Tamale', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(16, 'District Court', 'Accra', 'District Court - Accra', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(17, 'District Court', 'Tema', 'District Court - Tema', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(18, 'District Court', 'Kumasi', 'District Court - Kumasi', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(19, 'District Court', 'Takoradi', 'District Court - Takoradi', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39'),
(20, 'District Court', 'Tamale', 'District Court - Tamale', NULL, NULL, NULL, 1, '2025-11-25 18:49:39', '2025-11-25 18:49:39');

-- --------------------------------------------------------

--
-- Table structure for table `custody_events`
--

CREATE TABLE `custody_events` (
  `id` int(11) NOT NULL,
  `evidence_id` int(11) NOT NULL,
  `event_type` enum('Collected','Labeled','Transferred','Stored','Retrieved','Presented','Returned','Disposed','Photographed','Examined') NOT NULL,
  `event_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `from_person` varchar(200) DEFAULT NULL COMMENT 'Person transferring custody',
  `to_person` varchar(200) DEFAULT NULL COMMENT 'Person receiving custody',
  `location` varchar(300) DEFAULT NULL,
  `purpose` text DEFAULT NULL,
  `witness_name` varchar(200) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `recorded_by` int(11) NOT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` int(11) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Litigation', 'Handles all litigation and dispute resolution cases', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(2, 'Corporate', 'Corporate law, compliance, and business advisory', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(3, 'Family Law', 'Family matters, divorce, and custody cases', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19');

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

CREATE TABLE `documents` (
  `id` int(11) NOT NULL,
  `case_id` int(11) NOT NULL,
  `document_type` varchar(100) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` int(11) NOT NULL,
  `uploaded_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `documents`
--

INSERT INTO `documents` (`id`, `case_id`, `document_type`, `file_name`, `file_path`, `file_size`, `uploaded_by`, `created_at`) VALUES
(1, 27, 'Motion', 'document_1.pdf', '/uploads/documents/document_1.pdf', 736479, 1, '2025-11-19 13:37:19'),
(2, 40, 'Order', 'document_2.pdf', '/uploads/documents/document_2.pdf', 3783782, 1, '2025-11-19 13:37:19'),
(3, 39, 'Order', 'document_3.pdf', '/uploads/documents/document_3.pdf', 3155328, 1, '2025-11-19 13:37:19'),
(4, 12, 'Contract', 'document_4.pdf', '/uploads/documents/document_4.pdf', 4452207, 1, '2025-11-19 13:37:19'),
(5, 3, 'Order', 'document_5.pdf', '/uploads/documents/document_5.pdf', 2098897, 1, '2025-11-19 13:37:19'),
(6, 1, 'Evidence', 'document_6.pdf', '/uploads/documents/document_6.pdf', 2414350, 1, '2025-11-19 13:37:19'),
(7, 16, 'Evidence', 'document_7.pdf', '/uploads/documents/document_7.pdf', 1996427, 1, '2025-11-19 13:37:19'),
(8, 37, 'Brief', 'document_8.pdf', '/uploads/documents/document_8.pdf', 3446748, 1, '2025-11-19 13:37:19'),
(9, 8, 'Evidence', 'document_9.pdf', '/uploads/documents/document_9.pdf', 4415243, 1, '2025-11-19 13:37:19'),
(10, 18, 'Motion', 'document_10.pdf', '/uploads/documents/document_10.pdf', 3842156, 1, '2025-11-19 13:37:19'),
(11, 47, 'Brief', 'document_11.pdf', '/uploads/documents/document_11.pdf', 849091, 1, '2025-11-19 13:37:19'),
(12, 48, 'Correspondence', 'document_12.pdf', '/uploads/documents/document_12.pdf', 3911366, 1, '2025-11-19 13:37:19'),
(13, 49, 'Contract', 'document_13.pdf', '/uploads/documents/document_13.pdf', 1873611, 1, '2025-11-19 13:37:19'),
(14, 5, 'Evidence', 'document_14.pdf', '/uploads/documents/document_14.pdf', 1209958, 1, '2025-11-19 13:37:19'),
(15, 31, 'Evidence', 'document_15.pdf', '/uploads/documents/document_15.pdf', 3678529, 1, '2025-11-19 13:37:19'),
(16, 27, 'Order', 'document_16.pdf', '/uploads/documents/document_16.pdf', 2794463, 1, '2025-11-19 13:37:19'),
(17, 6, 'Brief', 'document_17.pdf', '/uploads/documents/document_17.pdf', 3156458, 1, '2025-11-19 13:37:19'),
(18, 16, 'Correspondence', 'document_18.pdf', '/uploads/documents/document_18.pdf', 4755565, 1, '2025-11-19 13:37:19'),
(19, 24, 'Brief', 'document_19.pdf', '/uploads/documents/document_19.pdf', 1299212, 1, '2025-11-19 13:37:19'),
(20, 23, 'Correspondence', 'document_20.pdf', '/uploads/documents/document_20.pdf', 4356632, 1, '2025-11-19 13:37:19'),
(21, 27, 'Evidence', 'document_21.pdf', '/uploads/documents/document_21.pdf', 5038553, 1, '2025-11-19 13:37:19'),
(22, 41, 'Evidence', 'document_22.pdf', '/uploads/documents/document_22.pdf', 4002871, 1, '2025-11-19 13:37:19'),
(23, 39, 'Contract', 'document_23.pdf', '/uploads/documents/document_23.pdf', 2304277, 1, '2025-11-19 13:37:19'),
(24, 16, 'Brief', 'document_24.pdf', '/uploads/documents/document_24.pdf', 3441317, 1, '2025-11-19 13:37:19'),
(25, 6, 'Brief', 'document_25.pdf', '/uploads/documents/document_25.pdf', 3468897, 1, '2025-11-19 13:37:19'),
(26, 31, 'Contract', 'document_26.pdf', '/uploads/documents/document_26.pdf', 1923237, 1, '2025-11-19 13:37:19'),
(27, 40, 'Brief', 'document_27.pdf', '/uploads/documents/document_27.pdf', 4484271, 1, '2025-11-19 13:37:19'),
(28, 44, 'Brief', 'document_28.pdf', '/uploads/documents/document_28.pdf', 2633583, 1, '2025-11-19 13:37:19'),
(29, 16, 'Motion', 'document_29.pdf', '/uploads/documents/document_29.pdf', 689652, 1, '2025-11-19 13:37:19'),
(30, 5, 'Brief', 'document_30.pdf', '/uploads/documents/document_30.pdf', 4308036, 1, '2025-11-19 13:37:19'),
(31, 11, 'Motion', 'document_31.pdf', '/uploads/documents/document_31.pdf', 3844292, 1, '2025-11-19 13:37:19'),
(32, 27, 'Brief', 'document_32.pdf', '/uploads/documents/document_32.pdf', 696176, 1, '2025-11-19 13:37:19'),
(33, 22, 'Contract', 'document_33.pdf', '/uploads/documents/document_33.pdf', 3212518, 1, '2025-11-19 13:37:19'),
(34, 39, 'Contract', 'document_34.pdf', '/uploads/documents/document_34.pdf', 3252475, 1, '2025-11-19 13:37:19'),
(35, 21, 'Correspondence', 'document_35.pdf', '/uploads/documents/document_35.pdf', 4619702, 1, '2025-11-19 13:37:19');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(11) NOT NULL,
  `employee_number` varchar(50) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `surname` varchar(100) NOT NULL,
  `dob` date NOT NULL,
  `phone` varchar(40) NOT NULL,
  `email` varchar(190) NOT NULL,
  `address` text NOT NULL,
  `department_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `employee_number`, `first_name`, `middle_name`, `surname`, `dob`, `phone`, `email`, `address`, `department_id`, `role_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'EMP001', 'John', 'Michael', 'Doe', '1985-05-15', '+1-555-0101', 'john.doe@lawfirm.com', '123 Legal St, Law City', 1, 1, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(2, 'EMP002', 'Jane', NULL, 'Smith', '1990-08-22', '+1-555-0102', 'jane.smith@lawfirm.com', '456 Justice Ave, Law City', 1, 2, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(3, 'EMP003', 'Robert', 'James', 'Johnson', '1988-03-10', '+1-555-0103', 'robert.johnson@lawfirm.com', '789 Court Rd, Law City', 2, 5, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(4, 'EMP004', 'Emily', 'Grace', 'Williams', '1992-11-05', '+1-555-0104', 'emily.williams@lawfirm.com', '321 Lawyer Ln, Law City', 3, 7, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(5, 'EMP005', 'Michael', NULL, 'Brown', '1987-07-18', '+1-555-0105', 'michael.brown@lawfirm.com', '654 Advocate Blvd, Law City', 1, 4, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(6, 'EMP006', 'Sarah', 'Ann', 'Davis', '1991-02-14', '+1-555-0106', 'sarah.davis@lawfirm.com', '987 Counsel Ct, Law City', 2, 6, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(7, 'EMP007', 'David', 'Lee', 'Martinez', '1989-09-25', '+1-555-0107', 'david.martinez@lawfirm.com', '147 Barrister Way, Law City', 3, 8, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(8, 'EMP008', 'Lisa', NULL, 'Garcia', '1993-04-30', '+1-555-0108', 'lisa.garcia@lawfirm.com', '258 Attorney St, Law City', 1, 3, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(9, 'EMP009', 'James', 'William', 'Rodriguez', '1986-12-08', '+1-555-0109', 'james.rodriguez@lawfirm.com', '369 Solicitor Ave, Law City', 2, 5, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(10, 'EMP010', 'Patricia', 'Marie', 'Wilson', '1994-06-20', '+1-555-0110', 'patricia.wilson@lawfirm.com', '741 Legal Plaza, Law City', 3, 7, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19');

-- --------------------------------------------------------

--
-- Table structure for table `evidence_items`
--

CREATE TABLE `evidence_items` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `exhibit_label` varchar(50) NOT NULL COMMENT 'e.g., Exhibit A, Exhibit 1',
  `description` text NOT NULL,
  `evidence_type` enum('Document','Physical Object','Digital File','Audio Recording','Video Recording','Photograph','Other') NOT NULL,
  `file_path` varchar(500) DEFAULT NULL COMMENT 'Path to stored file if digital',
  `file_hash` varchar(128) DEFAULT NULL COMMENT 'SHA-256 hash for integrity',
  `file_size_bytes` bigint(20) DEFAULT NULL,
  `file_mime_type` varchar(100) DEFAULT NULL,
  `collection_date` date DEFAULT NULL,
  `collection_location` varchar(300) DEFAULT NULL,
  `collected_by` varchar(200) DEFAULT NULL,
  `current_state` enum('Collected','Labeled','Stored','In Transit','Presented','Returned','Disposed') DEFAULT 'Collected',
  `storage_location` varchar(300) DEFAULT NULL,
  `is_sealed` tinyint(1) NOT NULL DEFAULT 0,
  `seal_number` varchar(100) DEFAULT NULL,
  `linked_hearing_id` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `exhibit_lists`
--

CREATE TABLE `exhibit_lists` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `list_name` varchar(200) NOT NULL,
  `hearing_date` date DEFAULT NULL,
  `generated_for` varchar(200) DEFAULT NULL COMMENT 'e.g., Trial, Motion hearing',
  `file_path` varchar(500) DEFAULT NULL COMMENT 'Path to generated PDF',
  `evidence_items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'Array of evidence IDs included' CHECK (json_valid(`evidence_items`)),
  `generated_by` int(11) NOT NULL,
  `generated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` int(11) NOT NULL,
  `case_id` int(11) DEFAULT NULL,
  `category` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `expense_date` date NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `expenses`
--

INSERT INTO `expenses` (`id`, `case_id`, `category`, `description`, `amount`, `expense_date`, `created_at`, `updated_at`) VALUES
(1, 43, 'Travel', 'Expense for Travel', 1699.81, '2024-10-04', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(2, 18, 'Court Fees', 'Expense for Court Fees', 2500.80, '2024-02-07', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(3, 4, 'Travel', 'Expense for Travel', 3428.97, '2024-07-22', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(4, 4, 'Court Fees', 'Expense for Court Fees', 313.94, '2024-10-16', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(5, 16, 'Travel', 'Expense for Travel', 4594.88, '2024-06-12', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(6, 13, 'Office Supplies', 'Expense for Office Supplies', 4468.71, '2024-09-15', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(7, 24, 'Expert Witness', 'Expense for Expert Witness', 2013.94, '2024-11-25', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(8, 37, 'Travel', 'Expense for Travel', 1907.27, '2024-04-14', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(9, 17, 'Travel', 'Expense for Travel', 853.70, '2024-02-18', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(10, 42, 'Expert Witness', 'Expense for Expert Witness', 3627.09, '2024-11-19', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(11, 13, 'Research', 'Expense for Research', 766.92, '2024-07-23', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(12, 40, 'Travel', 'Expense for Travel', 4268.90, '2024-04-06', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(13, 45, 'Filing Fees', 'Expense for Filing Fees', 4082.05, '2024-01-18', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(14, 18, 'Travel', 'Expense for Travel', 453.50, '2024-10-25', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(15, 36, 'Filing Fees', 'Expense for Filing Fees', 1214.65, '2024-05-06', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(16, 6, 'Filing Fees', 'Expense for Filing Fees', 4624.21, '2024-01-12', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(17, 24, 'Office Supplies', 'Expense for Office Supplies', 2600.70, '2024-10-26', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(18, 24, 'Research', 'Expense for Research', 3635.12, '2024-02-05', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(19, 13, 'Research', 'Expense for Research', 4937.34, '2024-02-29', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(20, 32, 'Court Fees', 'Expense for Court Fees', 4248.76, '2024-08-01', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(21, 30, 'Court Fees', 'Expense for Court Fees', 798.81, '2024-05-20', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(22, 22, 'Travel', 'Expense for Travel', 1548.09, '2024-07-13', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(23, 24, 'Research', 'Expense for Research', 4273.39, '2024-03-04', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(24, 36, 'Court Fees', 'Expense for Court Fees', 1889.05, '2024-10-25', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(25, 15, 'Research', 'Expense for Research', 2494.03, '2024-10-15', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(26, 31, 'Filing Fees', 'Expense for Filing Fees', 4853.73, '2024-08-14', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(27, 20, 'Travel', 'Expense for Travel', 1491.08, '2024-10-16', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(28, 37, 'Office Supplies', 'Expense for Office Supplies', 395.05, '2024-09-06', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(29, 21, 'Office Supplies', 'Expense for Office Supplies', 1679.19, '2024-11-19', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(30, 22, 'Filing Fees', 'Expense for Filing Fees', 234.86, '2024-01-05', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(31, 1, 'Research', 'Expense for Research', 2222.60, '2024-01-05', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(32, 46, 'Expert Witness', 'Expense for Expert Witness', 100.23, '2024-07-03', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(33, 23, 'Expert Witness', 'Expense for Expert Witness', 1401.33, '2024-02-13', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(34, 20, 'Filing Fees', 'Expense for Filing Fees', 1708.78, '2024-10-14', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(35, 17, 'Expert Witness', 'Expense for Expert Witness', 2282.92, '2024-04-01', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(36, 40, 'Court Fees', 'Expense for Court Fees', 5041.73, '2024-07-23', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(37, 44, 'Court Fees', 'Expense for Court Fees', 2961.75, '2024-11-04', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(38, 2, 'Court Fees', 'Expense for Court Fees', 2858.38, '2024-08-03', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(39, 28, 'Travel', 'Expense for Travel', 4466.51, '2024-07-13', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(40, 33, 'Travel', 'Expense for Travel', 3566.02, '2024-03-10', '2025-11-19 13:37:19', '2025-11-19 13:37:19');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `case_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL CHECK (`rating` between 1 and 5),
  `comments` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `case_id`, `client_id`, `rating`, `comments`, `created_at`) VALUES
(1, 3, 6, 3, 'Could improve communication', '2025-11-19 13:37:19'),
(2, 6, 1, 4, 'Outstanding legal representation', '2025-11-19 13:37:19'),
(3, 29, 3, 2, 'Very satisfied with the outcome', '2025-11-19 13:37:19'),
(4, 15, 2, 2, 'Very satisfied with the outcome', '2025-11-19 13:37:19'),
(5, 49, 3, 4, 'Outstanding legal representation', '2025-11-19 13:37:19'),
(6, 35, 6, 5, 'Met expectations', '2025-11-19 13:37:19'),
(7, 7, 1, 1, 'Excellent service and professional handling', '2025-11-19 13:37:19'),
(8, 49, 4, 4, 'Outstanding legal representation', '2025-11-19 13:37:19'),
(9, 36, 2, 5, 'Met expectations', '2025-11-19 13:37:19'),
(10, 5, 1, 1, 'Excellent service and professional handling', '2025-11-19 13:37:19'),
(11, 26, 5, 3, 'Could improve communication', '2025-11-19 13:37:19'),
(12, 44, 5, 2, 'Very satisfied with the outcome', '2025-11-19 13:37:19'),
(13, 45, 4, 2, 'Very satisfied with the outcome', '2025-11-19 13:37:19'),
(14, 47, 2, 2, 'Very satisfied with the outcome', '2025-11-19 13:37:19'),
(15, 4, 3, 3, 'Could improve communication', '2025-11-19 13:37:19'),
(16, 35, 5, 1, 'Excellent service and professional handling', '2025-11-19 13:37:19'),
(17, 31, 6, 2, 'Very satisfied with the outcome', '2025-11-19 13:37:19'),
(18, 16, 3, 1, 'Excellent service and professional handling', '2025-11-19 13:37:19'),
(19, 25, 4, 1, 'Excellent service and professional handling', '2025-11-19 13:37:19'),
(20, 8, 5, 3, 'Could improve communication', '2025-11-19 13:37:19');

-- --------------------------------------------------------

--
-- Table structure for table `hearings`
--

CREATE TABLE `hearings` (
  `id` int(11) NOT NULL,
  `case_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `hearing_date` datetime NOT NULL,
  `location` varchar(200) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hearings`
--

INSERT INTO `hearings` (`id`, `case_id`, `title`, `hearing_date`, `location`, `notes`, `created_at`, `updated_at`) VALUES
(1, 40, 'Hearing 1', '2024-12-25 13:00:00', 'Houston Courthouse', 'Notes for hearing 1', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(2, 1, 'Hearing 2', '2024-11-17 12:00:00', 'Los Angeles Courthouse', 'Notes for hearing 2', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(3, 30, 'Hearing 3', '2024-12-15 11:00:00', 'Phoenix Courthouse', 'Notes for hearing 3', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(4, 29, 'Hearing 4', '2024-11-01 13:00:00', 'New York Courthouse', 'Notes for hearing 4', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(5, 43, 'Hearing 5', '2024-11-05 10:00:00', 'New York Courthouse', 'Notes for hearing 5', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(6, 5, 'Hearing 6', '2024-11-08 11:00:00', 'Los Angeles Courthouse', 'Notes for hearing 6', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(7, 3, 'Hearing 7', '2024-12-05 09:00:00', 'Chicago Courthouse', 'Notes for hearing 7', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(8, 1, 'Hearing 8', '2024-11-25 09:00:00', 'Houston Courthouse', 'Notes for hearing 8', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(9, 9, 'Hearing 9', '2024-11-24 15:00:00', 'Phoenix Courthouse', 'Notes for hearing 9', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(10, 21, 'Hearing 10', '2024-12-08 10:00:00', 'New York Courthouse', 'Notes for hearing 10', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(11, 19, 'Hearing 11', '2024-12-22 11:00:00', 'Phoenix Courthouse', 'Notes for hearing 11', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(12, 48, 'Hearing 12', '2024-12-15 09:00:00', 'New York Courthouse', 'Notes for hearing 12', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(13, 6, 'Hearing 13', '2024-11-23 10:00:00', 'New York Courthouse', 'Notes for hearing 13', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(14, 46, 'Hearing 14', '2024-11-25 11:00:00', 'Chicago Courthouse', 'Notes for hearing 14', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(15, 36, 'Hearing 15', '2024-11-12 13:00:00', 'Phoenix Courthouse', 'Notes for hearing 15', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(16, 37, 'Hearing 16', '2024-11-24 14:00:00', 'Houston Courthouse', 'Notes for hearing 16', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(17, 21, 'Hearing 17', '2024-12-11 15:00:00', 'Los Angeles Courthouse', 'Notes for hearing 17', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(18, 36, 'Hearing 18', '2024-11-24 13:00:00', 'New York Courthouse', 'Notes for hearing 18', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(19, 35, 'Hearing 19', '2024-11-14 09:00:00', 'Houston Courthouse', 'Notes for hearing 19', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(20, 23, 'Hearing 20', '2024-12-28 14:00:00', 'Houston Courthouse', 'Notes for hearing 20', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(21, 22, 'Hearing 21', '2024-11-06 13:00:00', 'Chicago Courthouse', 'Notes for hearing 21', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(22, 35, 'Hearing 22', '2024-12-20 11:00:00', 'New York Courthouse', 'Notes for hearing 22', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(23, 43, 'Hearing 23', '2024-12-02 08:00:00', 'Phoenix Courthouse', 'Notes for hearing 23', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(24, 39, 'Hearing 24', '2024-12-16 13:00:00', 'Chicago Courthouse', 'Notes for hearing 24', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(25, 30, 'Hearing 25', '2024-11-08 13:00:00', 'Houston Courthouse', 'Notes for hearing 25', '2025-11-19 13:37:19', '2025-11-19 13:37:19');

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` int(11) NOT NULL,
  `invoice_number` varchar(50) NOT NULL,
  `case_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `paid_amount` decimal(15,2) NOT NULL DEFAULT 0.00,
  `invoice_date` date NOT NULL,
  `due_date` date NOT NULL,
  `status` enum('Draft','Sent','Paid','Overdue','Cancelled') NOT NULL DEFAULT 'Draft',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`id`, `invoice_number`, `case_id`, `client_id`, `amount`, `paid_amount`, `invoice_date`, `due_date`, `status`, `created_at`, `updated_at`) VALUES
(1, 'INV00001', 18, 5, 7036.09, 7036.09, '2024-09-05', '2024-10-05', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(2, 'INV00002', 20, 1, 31273.10, 30258.43, '2024-01-26', '2024-02-25', 'Overdue', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(3, 'INV00003', 35, 3, 12778.44, 9747.84, '2024-06-19', '2024-07-19', 'Overdue', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(4, 'INV00004', 11, 6, 43903.54, 43903.54, '2024-09-24', '2024-10-24', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(5, 'INV00005', 32, 3, 13643.20, 13643.20, '2024-05-24', '2024-06-23', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(6, 'INV00006', 39, 4, 29405.60, 29405.60, '2024-06-11', '2024-07-11', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(7, 'INV00007', 5, 2, 14325.00, 14325.00, '2024-09-18', '2024-10-18', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(8, 'INV00008', 40, 6, 42631.62, 42631.62, '2024-05-24', '2024-06-23', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(9, 'INV00009', 27, 1, 35904.72, 20479.31, '2024-05-10', '2024-06-09', 'Overdue', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(10, 'INV00010', 48, 2, 6861.23, 6861.23, '2024-03-12', '2024-04-11', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(11, 'INV00011', 7, 2, 45271.78, 45271.78, '2024-09-30', '2024-10-30', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(12, 'INV00012', 12, 4, 20078.80, 20078.80, '2024-06-14', '2024-07-14', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(13, 'INV00013', 27, 6, 8700.01, 8700.01, '2024-03-14', '2024-04-13', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(14, 'INV00014', 6, 4, 35441.22, 35441.22, '2024-08-10', '2024-09-09', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(15, 'INV00015', 32, 2, 9749.96, 6707.22, '2024-02-27', '2024-03-28', 'Overdue', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(16, 'INV00016', 3, 6, 15526.07, 15526.07, '2024-08-20', '2024-09-19', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(17, 'INV00017', 6, 3, 23497.10, 23497.10, '2024-10-11', '2024-11-10', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(18, 'INV00018', 27, 3, 29679.07, 16993.45, '2024-04-04', '2024-05-04', 'Overdue', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(19, 'INV00019', 21, 1, 11678.42, 11678.42, '2024-04-08', '2024-05-08', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(20, 'INV00020', 10, 3, 13611.37, 13611.37, '2024-01-18', '2024-02-17', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(21, 'INV00021', 39, 6, 31234.39, 31234.39, '2024-01-01', '2024-01-31', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(22, 'INV00022', 35, 4, 53764.62, 42201.23, '2024-04-06', '2024-05-06', 'Overdue', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(23, 'INV00023', 20, 6, 52942.62, 45127.67, '2024-05-03', '2024-06-02', 'Overdue', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(24, 'INV00024', 30, 4, 38775.73, 23081.74, '2024-03-04', '2024-04-03', 'Overdue', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(25, 'INV00025', 49, 2, 26897.78, 2756.98, '2024-09-17', '2024-10-17', 'Overdue', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(26, 'INV00026', 15, 3, 10006.94, 10006.94, '2024-07-10', '2024-08-09', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(27, 'INV00027', 39, 3, 12422.34, 12422.34, '2024-10-16', '2024-11-15', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(28, 'INV00028', 44, 3, 44826.14, 44826.14, '2024-07-06', '2024-08-05', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(29, 'INV00029', 34, 2, 10129.44, 10129.44, '2024-01-16', '2024-02-15', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(30, 'INV00030', 25, 5, 12085.31, 12085.31, '2024-10-09', '2024-11-08', 'Paid', '2025-11-19 13:37:19', '2025-11-19 13:37:19');

-- --------------------------------------------------------

--
-- Table structure for table `kyc_profiles`
--

CREATE TABLE `kyc_profiles` (
  `id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `id_type` enum('Ghana Card','Passport','Voter ID','SSNIT','Driver License','Other') NOT NULL,
  `id_number` varchar(100) NOT NULL,
  `id_expiry_date` date DEFAULT NULL,
  `id_document_path` varchar(500) DEFAULT NULL COMMENT 'Encrypted file path',
  `source_of_funds` varchar(200) DEFAULT NULL,
  `pep_flag` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Politically Exposed Person',
  `pep_notes` text DEFAULT NULL,
  `aml_checklist` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT 'AML/KYC checklist items' CHECK (json_valid(`aml_checklist`)),
  `risk_rating` enum('Low','Medium','High') DEFAULT NULL,
  `reviewed_by` int(11) DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `next_review_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lawyers`
--

CREATE TABLE `lawyers` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `bar_number` varchar(50) NOT NULL,
  `specialization` varchar(120) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lawyers`
--

INSERT INTO `lawyers` (`id`, `employee_id`, `bar_number`, `specialization`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 3, 'BAR2015001', 'Corporate Law', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(2, 4, 'BAR2017002', 'Family Law', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(3, 9, 'BAR2014003', 'Corporate Law', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(4, 10, 'BAR2018004', 'Family Law', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19');

-- --------------------------------------------------------

--
-- Table structure for table `matter_id_config`
--

CREATE TABLE `matter_id_config` (
  `id` int(11) NOT NULL,
  `pattern` varchar(100) NOT NULL COMMENT 'e.g., YEAR-DEPT-SEQ or DEPT/YEAR/SEQ',
  `prefix` varchar(20) DEFAULT NULL,
  `sep_char` varchar(5) NOT NULL DEFAULT '-' COMMENT 'Separator character',
  `include_year` tinyint(1) NOT NULL DEFAULT 1,
  `include_dept` tinyint(1) NOT NULL DEFAULT 1,
  `sequence_start` int(11) NOT NULL DEFAULT 1,
  `sequence_padding` int(11) NOT NULL DEFAULT 4 COMMENT 'Zero padding: 4 = 0001',
  `current_sequence` int(11) NOT NULL DEFAULT 0,
  `reset_yearly` tinyint(1) NOT NULL DEFAULT 1,
  `last_reset_year` int(11) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matter_id_config`
--

INSERT INTO `matter_id_config` (`id`, `pattern`, `prefix`, `sep_char`, `include_year`, `include_dept`, `sequence_start`, `sequence_padding`, `current_sequence`, `reset_yearly`, `last_reset_year`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'YEAR-DEPT-SEQ', NULL, '-', 1, 1, 1, 4, 0, 1, NULL, 1, '2025-11-25 18:16:27', '2025-11-25 18:16:27'),
(2, 'YEAR-DEPT-SEQ', NULL, '-', 1, 1, 1, 4, 0, 1, NULL, 1, '2025-11-25 18:17:16', '2025-11-25 18:17:16'),
(3, 'YEAR-DEPT-SEQ', NULL, '-', 1, 1, 1, 4, 0, 1, NULL, 1, '2025-11-25 18:18:12', '2025-11-25 18:18:12'),
(4, 'YEAR-DEPT-SEQ', NULL, '-', 1, 1, 1, 4, 0, 1, NULL, 1, '2025-11-25 18:49:38', '2025-11-25 18:49:38'),
(5, 'YEAR-DEPT-SEQ', NULL, '-', 1, 1, 1, 4, 0, 1, NULL, 1, '2025-11-25 18:50:09', '2025-11-25 18:50:09');

-- --------------------------------------------------------

--
-- Table structure for table `matter_stages`
--

CREATE TABLE `matter_stages` (
  `id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `stage` varchar(100) NOT NULL,
  `stage_order` int(11) NOT NULL DEFAULT 0,
  `started_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `ended_at` timestamp NULL DEFAULT NULL,
  `sla_hours` int(11) DEFAULT NULL COMMENT 'SLA in hours for this stage',
  `sla_due_at` timestamp NULL DEFAULT NULL,
  `is_overdue` tinyint(1) NOT NULL DEFAULT 0,
  `transition_reason` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `transitioned_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `department_id` int(11) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` text NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `department_id`, `name`, `description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Admin', 'Full system administrator', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(2, 1, 'Manager', 'Department manager with elevated privileges', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(3, 1, 'Clerk', 'Administrative clerk', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(4, 1, 'Viewer', 'Read-only access', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(5, 2, 'Senior Lawyer', 'Senior corporate lawyer', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(6, 2, 'Associate', 'Associate lawyer', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(7, 3, 'Family Lawyer', 'Family law specialist', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(8, 3, 'Mediator', 'Family mediation specialist', 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` char(36) NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `last_used_at` datetime DEFAULT NULL,
  `expires_at` datetime NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `created_at`, `last_used_at`, `expires_at`, `ip`, `user_agent`) VALUES
('05fd6204-7f73-4806-9039-c87f81579d6e', 1, '2025-11-19 20:16:27', '2025-11-19 20:34:52', '2025-11-20 20:16:27', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0'),
('24e58c1b-ffc1-42de-97e7-905734d7f3ab', 1, '2025-11-19 16:32:37', '2025-11-19 16:32:37', '2025-11-20 16:32:37', '::1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456'),
('27b8f3e4-82bf-4c6b-8063-585e55550e32', 1, '2025-11-19 18:27:35', '2025-11-19 20:40:53', '2025-11-20 18:27:35', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:145.0) Gecko/20100101 Firefox/145.0'),
('35fba72b-4a93-4da7-aba7-cd17d8e448d4', 1, '2025-11-19 14:40:51', '2025-11-19 14:40:51', '2025-11-20 14:40:51', '::1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456'),
('4ac31f94-4745-4480-8e1f-af8e701b91e5', 1, '2025-11-19 18:49:21', '2025-11-19 18:49:21', '2025-11-20 18:49:21', '::1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456'),
('7528acc9-04a8-4a5e-912a-b58679b5b35e', 1, '2025-11-19 18:12:29', '2025-11-19 18:12:29', '2025-11-20 18:12:29', '::1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456'),
('a332fb46-0eb7-4099-b60b-aab7ec509c06', 1, '2025-11-19 18:35:04', '2025-11-19 18:35:04', '2025-11-20 18:35:04', '::1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456'),
('ae9de14e-c30b-45b2-a997-8d72e431b371', 1, '2025-11-25 16:29:28', '2025-11-26 10:17:06', '2025-11-26 16:29:28', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0'),
('e6f34ebe-2107-44bb-a53b-0744de0d5786', 1, '2025-11-19 18:11:53', '2025-11-19 18:11:53', '2025-11-20 18:11:53', '::1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456'),
('e9c1badb-e70d-4bd7-b357-7aa3d19ed2bd', 1, '2025-11-19 18:32:09', '2025-11-19 18:32:09', '2025-11-20 18:32:09', '::1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-GB) WindowsPowerShell/5.1.19041.6456'),
('f77affb5-034e-4328-80c2-e8f80b674a9a', 1, '2025-11-19 20:55:03', '2025-11-20 07:38:09', '2025-11-20 20:55:03', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:145.0) Gecko/20100101 Firefox/145.0');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `username` varchar(120) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `department_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `employee_id`, `username`, `password_hash`, `department_id`, `role_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'admin', '$argon2id$v=19$m=65536,t=3,p=4$TmhTit5TIec0cnze/R7yVQ$91egZk+i9OEbz1md6qB2NJ6a6WPDlJEi0gtajSUWalE', 1, 1, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(2, 2, 'manager', '$argon2id$v=19$m=65536,t=3,p=4$FWz7Aw/O7n15qPKnE7pcrg$/rf5Jx+GSi2ykfNs3zNWzXhrEgfUTOwukBKDF5abc/0', 1, 2, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19'),
(3, 5, 'viewer', '$argon2id$v=19$m=65536,t=3,p=4$6Bh6upCKIsf02mHmBuW5Ag$XxinXtjbYm23ol8fQbt8wYtbXbl4K1FdXH1BGTyb9eo', 1, 4, 1, '2025-11-19 13:37:19', '2025-11-19 13:37:19');

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_matter_evidence`
-- (See below for the actual view)
--
CREATE TABLE `vw_matter_evidence` (
`id` int(11)
,`matter_id` int(11)
,`matter_number` varchar(50)
,`exhibit_label` varchar(50)
,`description` text
,`evidence_type` enum('Document','Physical Object','Digital File','Audio Recording','Video Recording','Photograph','Other')
,`current_state` enum('Collected','Labeled','Stored','In Transit','Presented','Returned','Disposed')
,`file_hash` varchar(128)
,`collection_date` date
,`is_sealed` tinyint(1)
,`storage_location` varchar(300)
,`custody_events_count` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_todays_calendar`
-- (See below for the actual view)
--
CREATE TABLE `vw_todays_calendar` (
`id` int(11)
,`matter_id` int(11)
,`matter_number` varchar(50)
,`matter_title` varchar(200)
,`court_level` varchar(50)
,`court_location` varchar(200)
,`court_room` varchar(50)
,`judge_name` varchar(200)
,`hearing_date` date
,`hearing_time` time
,`hearing_type` enum('Hearing','Motion','Trial','Ruling','Judgment','Mention','Case Management','Other')
,`status` enum('Scheduled','Confirmed','Postponed','Completed','Cancelled')
,`assigned_lawyer_id` int(11)
,`lawyer_name` varchar(201)
,`client_name` varchar(200)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_users_listing`
-- (See below for the actual view)
--
CREATE TABLE `v_users_listing` (
`id` int(11)
,`employee_name` varchar(302)
,`username` varchar(120)
,`department_name` varchar(120)
,`role_name` varchar(120)
,`is_active` tinyint(1)
,`created_at` timestamp
,`updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Table structure for table `workflow_config`
--

CREATE TABLE `workflow_config` (
  `id` int(11) NOT NULL,
  `workflow_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `stages` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT 'Array of stage objects with name, order, sla_hours' CHECK (json_valid(`stages`)),
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `workflow_config`
--

INSERT INTO `workflow_config` (`id`, `workflow_name`, `description`, `stages`, `is_default`, `is_active`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'Standard Case Workflow', 'Default workflow for most legal matters', '[\r\n    {\"name\": \"Intake\", \"order\": 1, \"sla_hours\": 24},\r\n    {\"name\": \"Filed\", \"order\": 2, \"sla_hours\": 168},\r\n    {\"name\": \"Discovery\", \"order\": 3, \"sla_hours\": 720},\r\n    {\"name\": \"Pre-Trial\", \"order\": 4, \"sla_hours\": 168},\r\n    {\"name\": \"Hearing\", \"order\": 5, \"sla_hours\": 48},\r\n    {\"name\": \"Judgment\", \"order\": 6, \"sla_hours\": 72},\r\n    {\"name\": \"Enforcement\", \"order\": 7, \"sla_hours\": 720},\r\n    {\"name\": \"Closed\", \"order\": 8, \"sla_hours\": null}\r\n  ]', 1, 1, NULL, '2025-11-25 18:16:27', '2025-11-25 18:16:27');

-- --------------------------------------------------------

--
-- Structure for view `vw_matter_evidence`
--
DROP TABLE IF EXISTS `vw_matter_evidence`;

CREATE OR REPLACE VIEW `vw_matter_evidence`  AS SELECT `ei`.`id` AS `id`, `ei`.`matter_id` AS `matter_id`, `c`.`matter_id` AS `matter_number`, `ei`.`exhibit_label` AS `exhibit_label`, `ei`.`description` AS `description`, `ei`.`evidence_type` AS `evidence_type`, `ei`.`current_state` AS `current_state`, `ei`.`file_hash` AS `file_hash`, `ei`.`collection_date` AS `collection_date`, `ei`.`is_sealed` AS `is_sealed`, `ei`.`storage_location` AS `storage_location`, count(`ce`.`id`) AS `custody_events_count` FROM ((`evidence_items` `ei` join `cases` `c` on(`c`.`id` = `ei`.`matter_id`)) left join `custody_events` `ce` on(`ce`.`evidence_id` = `ei`.`id`)) GROUP BY `ei`.`id` ORDER BY `ei`.`exhibit_label` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_todays_calendar`
--
DROP TABLE IF EXISTS `vw_todays_calendar`;

CREATE OR REPLACE VIEW `vw_todays_calendar`  AS SELECT `cc`.`id` AS `id`, `cc`.`matter_id` AS `matter_id`, `c`.`matter_id` AS `matter_number`, `c`.`title` AS `matter_title`, `cc`.`court_level` AS `court_level`, `cc`.`court_location` AS `court_location`, `cc`.`court_room` AS `court_room`, `cc`.`judge_name` AS `judge_name`, `cc`.`hearing_date` AS `hearing_date`, `cc`.`hearing_time` AS `hearing_time`, `cc`.`hearing_type` AS `hearing_type`, `cc`.`status` AS `status`, `cc`.`assigned_lawyer_id` AS `assigned_lawyer_id`, concat(`e`.`first_name`,' ',`e`.`surname`) AS `lawyer_name`, `cl`.`name` AS `client_name` FROM ((((`court_calendars` `cc` join `cases` `c` on(`c`.`id` = `cc`.`matter_id`)) join `lawyers` `l` on(`l`.`id` = `cc`.`assigned_lawyer_id`)) join `employees` `e` on(`e`.`id` = `l`.`employee_id`)) join `clients` `cl` on(`cl`.`id` = `c`.`client_id`)) WHERE `cc`.`hearing_date` = curdate() AND `cc`.`status` in ('Scheduled','Confirmed') ORDER BY `cc`.`hearing_time` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `v_users_listing`
--
DROP TABLE IF EXISTS `v_users_listing`;

CREATE OR REPLACE VIEW `v_users_listing`  AS SELECT `u`.`id` AS `id`, concat(`e`.`first_name`,' ',ifnull(concat(`e`.`middle_name`,' '),''),`e`.`surname`) AS `employee_name`, `u`.`username` AS `username`, `d`.`name` AS `department_name`, `r`.`name` AS `role_name`, `u`.`is_active` AS `is_active`, `u`.`created_at` AS `created_at`, `u`.`updated_at` AS `updated_at` FROM (((`users` `u` join `employees` `e` on(`e`.`id` = `u`.`employee_id`)) join `departments` `d` on(`d`.`id` = `u`.`department_id`)) join `roles` `r` on(`r`.`id` = `u`.`role_id`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_entity` (`entity`,`entity_id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_created` (`created_at`);

--
-- Indexes for table `cases`
--
ALTER TABLE `cases`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `case_number` (`case_number`),
  ADD KEY `idx_case_number` (`case_number`),
  ADD KEY `idx_type` (`case_type`),
  ADD KEY `idx_status` (`case_status`),
  ADD KEY `idx_client` (`client_id`),
  ADD KEY `idx_lawyer` (`lawyer_id`),
  ADD KEY `idx_dates` (`filing_date`,`closing_date`),
  ADD KEY `idx_workflow` (`workflow_id`),
  ADD KEY `idx_current_stage` (`current_stage`),
  ADD KEY `idx_matter_id` (`matter_id`);

--
-- Indexes for table `cause_list_imports`
--
ALTER TABLE `cause_list_imports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_date` (`import_date`),
  ADD KEY `idx_court` (`court_type_id`),
  ADD KEY `idx_imported_by` (`imported_by`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_type` (`client_type`),
  ADD KEY `idx_active` (`is_active`),
  ADD KEY `idx_name` (`name`);

--
-- Indexes for table `conflict_checks`
--
ALTER TABLE `conflict_checks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_matter` (`matter_id`),
  ADD KEY `idx_run_by` (`run_by`),
  ADD KEY `idx_conflict_level` (`conflict_level`),
  ADD KEY `idx_override` (`override_flag`),
  ADD KEY `fk_check_override` (`override_by`);

--
-- Indexes for table `conflict_parties`
--
ALTER TABLE `conflict_parties`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_matter` (`matter_id`),
  ADD KEY `idx_name` (`name`),
  ADD KEY `idx_identifier` (`identifier`);
ALTER TABLE `conflict_parties` ADD FULLTEXT KEY `idx_name_search` (`name`);

--
-- Indexes for table `court_calendars`
--
ALTER TABLE `court_calendars`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_matter` (`matter_id`),
  ADD KEY `idx_hearing` (`hearing_id`),
  ADD KEY `idx_court_type` (`court_type_id`),
  ADD KEY `idx_date` (`hearing_date`),
  ADD KEY `idx_lawyer` (`assigned_lawyer_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_datetime` (`hearing_date`,`hearing_time`),
  ADD KEY `fk_calendar_creator` (`created_by`),
  ADD KEY `idx_clash_detection` (`assigned_lawyer_id`,`hearing_date`,`hearing_time`,`status`),
  ADD KEY `idx_room_schedule` (`court_location`,`court_room`,`hearing_date`,`hearing_time`);

--
-- Indexes for table `court_types`
--
ALTER TABLE `court_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_court` (`court_level`,`location`,`court_name`),
  ADD KEY `idx_location` (`location`),
  ADD KEY `idx_level` (`court_level`),
  ADD KEY `idx_active` (`is_active`);

--
-- Indexes for table `custody_events`
--
ALTER TABLE `custody_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_evidence` (`evidence_id`),
  ADD KEY `idx_event_type` (`event_type`),
  ADD KEY `idx_event_date` (`event_date`),
  ADD KEY `idx_recorded_by` (`recorded_by`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD KEY `idx_active` (`is_active`),
  ADD KEY `idx_name` (`name`);

--
-- Indexes for table `documents`
--
ALTER TABLE `documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_case` (`case_id`),
  ADD KEY `idx_type` (`document_type`),
  ADD KEY `idx_uploaded` (`uploaded_by`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employee_number` (`employee_number`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_employee_number` (`employee_number`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_dept` (`department_id`),
  ADD KEY `idx_role` (`role_id`),
  ADD KEY `idx_active` (`is_active`);

--
-- Indexes for table `evidence_items`
--
ALTER TABLE `evidence_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_matter` (`matter_id`),
  ADD KEY `idx_exhibit` (`exhibit_label`),
  ADD KEY `idx_state` (`current_state`),
  ADD KEY `idx_type` (`evidence_type`),
  ADD KEY `idx_hearing` (`linked_hearing_id`),
  ADD KEY `fk_evidence_creator` (`created_by`);
ALTER TABLE `evidence_items` ADD FULLTEXT KEY `idx_description` (`description`);

--
-- Indexes for table `exhibit_lists`
--
ALTER TABLE `exhibit_lists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_matter` (`matter_id`),
  ADD KEY `idx_hearing_date` (`hearing_date`),
  ADD KEY `fk_exhibit_list_generator` (`generated_by`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_case` (`case_id`),
  ADD KEY `idx_category` (`category`),
  ADD KEY `idx_date` (`expense_date`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_case` (`case_id`),
  ADD KEY `idx_client` (`client_id`),
  ADD KEY `idx_rating` (`rating`);

--
-- Indexes for table `hearings`
--
ALTER TABLE `hearings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_case` (`case_id`),
  ADD KEY `idx_date` (`hearing_date`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoice_number` (`invoice_number`),
  ADD KEY `idx_invoice_number` (`invoice_number`),
  ADD KEY `idx_case` (`case_id`),
  ADD KEY `idx_client` (`client_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_dates` (`invoice_date`,`due_date`);

--
-- Indexes for table `kyc_profiles`
--
ALTER TABLE `kyc_profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_client` (`client_id`),
  ADD KEY `idx_id_number` (`id_number`),
  ADD KEY `idx_pep` (`pep_flag`),
  ADD KEY `idx_risk` (`risk_rating`),
  ADD KEY `fk_kyc_reviewer` (`reviewed_by`);

--
-- Indexes for table `lawyers`
--
ALTER TABLE `lawyers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bar_number` (`bar_number`),
  ADD KEY `idx_employee` (`employee_id`),
  ADD KEY `idx_active` (`is_active`);

--
-- Indexes for table `matter_id_config`
--
ALTER TABLE `matter_id_config`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `matter_stages`
--
ALTER TABLE `matter_stages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_matter` (`matter_id`),
  ADD KEY `idx_stage` (`stage`),
  ADD KEY `idx_started` (`started_at`),
  ADD KEY `idx_sla_due` (`sla_due_at`),
  ADD KEY `idx_overdue` (`is_overdue`),
  ADD KEY `fk_stage_user` (`transitioned_by`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_role_dept` (`department_id`,`name`),
  ADD KEY `idx_dept` (`department_id`),
  ADD KEY `idx_active` (`is_active`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `idx_username` (`username`),
  ADD KEY `idx_employee` (`employee_id`),
  ADD KEY `idx_active` (`is_active`),
  ADD KEY `fk_users_dept` (`department_id`),
  ADD KEY `fk_users_role` (`role_id`);

--
-- Indexes for table `workflow_config`
--
ALTER TABLE `workflow_config`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `workflow_name` (`workflow_name`),
  ADD KEY `idx_active` (`is_active`),
  ADD KEY `idx_default` (`is_default`),
  ADD KEY `fk_workflow_creator` (`created_by`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `cases`
--
ALTER TABLE `cases`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `cause_list_imports`
--
ALTER TABLE `cause_list_imports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `conflict_checks`
--
ALTER TABLE `conflict_checks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `conflict_parties`
--
ALTER TABLE `conflict_parties`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `court_calendars`
--
ALTER TABLE `court_calendars`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `court_types`
--
ALTER TABLE `court_types`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `custody_events`
--
ALTER TABLE `custody_events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `documents`
--
ALTER TABLE `documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `evidence_items`
--
ALTER TABLE `evidence_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `exhibit_lists`
--
ALTER TABLE `exhibit_lists`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `hearings`
--
ALTER TABLE `hearings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `kyc_profiles`
--
ALTER TABLE `kyc_profiles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lawyers`
--
ALTER TABLE `lawyers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `matter_id_config`
--
ALTER TABLE `matter_id_config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `matter_stages`
--
ALTER TABLE `matter_stages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `workflow_config`
--
ALTER TABLE `workflow_config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `cases`
--
ALTER TABLE `cases`
  ADD CONSTRAINT `fk_cases_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_cases_lawyer` FOREIGN KEY (`lawyer_id`) REFERENCES `lawyers` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `cause_list_imports`
--
ALTER TABLE `cause_list_imports`
  ADD CONSTRAINT `fk_import_court` FOREIGN KEY (`court_type_id`) REFERENCES `court_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_import_user` FOREIGN KEY (`imported_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `conflict_checks`
--
ALTER TABLE `conflict_checks`
  ADD CONSTRAINT `fk_check_matter` FOREIGN KEY (`matter_id`) REFERENCES `cases` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_check_override` FOREIGN KEY (`override_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_check_user` FOREIGN KEY (`run_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `conflict_parties`
--
ALTER TABLE `conflict_parties`
  ADD CONSTRAINT `fk_conflict_matter` FOREIGN KEY (`matter_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `court_calendars`
--
ALTER TABLE `court_calendars`
  ADD CONSTRAINT `fk_calendar_court` FOREIGN KEY (`court_type_id`) REFERENCES `court_types` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_calendar_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_calendar_hearing` FOREIGN KEY (`hearing_id`) REFERENCES `hearings` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_calendar_lawyer` FOREIGN KEY (`assigned_lawyer_id`) REFERENCES `lawyers` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_calendar_matter` FOREIGN KEY (`matter_id`) REFERENCES `cases` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `custody_events`
--
ALTER TABLE `custody_events`
  ADD CONSTRAINT `fk_custody_evidence` FOREIGN KEY (`evidence_id`) REFERENCES `evidence_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_custody_recorder` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `documents`
--
ALTER TABLE `documents`
  ADD CONSTRAINT `fk_documents_case` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_documents_user` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `fk_emp_dept` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_emp_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `evidence_items`
--
ALTER TABLE `evidence_items`
  ADD CONSTRAINT `fk_evidence_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_evidence_hearing` FOREIGN KEY (`linked_hearing_id`) REFERENCES `hearings` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_evidence_matter` FOREIGN KEY (`matter_id`) REFERENCES `cases` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `exhibit_lists`
--
ALTER TABLE `exhibit_lists`
  ADD CONSTRAINT `fk_exhibit_list_generator` FOREIGN KEY (`generated_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_exhibit_list_matter` FOREIGN KEY (`matter_id`) REFERENCES `cases` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `fk_expenses_case` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `feedback`
--
ALTER TABLE `feedback`
  ADD CONSTRAINT `fk_feedback_case` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_feedback_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `hearings`
--
ALTER TABLE `hearings`
  ADD CONSTRAINT `fk_hearings_case` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `fk_invoices_case` FOREIGN KEY (`case_id`) REFERENCES `cases` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_invoices_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `kyc_profiles`
--
ALTER TABLE `kyc_profiles`
  ADD CONSTRAINT `fk_kyc_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_kyc_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `lawyers`
--
ALTER TABLE `lawyers`
  ADD CONSTRAINT `fk_lawyers_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `matter_stages`
--
ALTER TABLE `matter_stages`
  ADD CONSTRAINT `fk_stage_matter` FOREIGN KEY (`matter_id`) REFERENCES `cases` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_stage_user` FOREIGN KEY (`transitioned_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `roles`
--
ALTER TABLE `roles`
  ADD CONSTRAINT `fk_roles_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `sessions`
--
ALTER TABLE `sessions`
  ADD CONSTRAINT `fk_sessions_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_dept` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_users_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `workflow_config`
--
ALTER TABLE `workflow_config`
  ADD CONSTRAINT `fk_workflow_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
