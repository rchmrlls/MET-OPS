-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 03, 2026 at 01:52 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.35

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `metfood_qb`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(80) NOT NULL,
  `entity_type` varchar(80) NOT NULL,
  `entity_id` bigint(20) UNSIGNED DEFAULT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `employee_id`, `action`, `entity_type`, `entity_id`, `details`, `ip_address`, `created_at`) VALUES
(1, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-13 08:50:48'),
(2, 1, 'LOGIN', 'employee', 1, 'Successful login', '192.168.1.134', '2026-10-13 08:52:28'),
(3, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-13 09:10:07'),
(4, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-13 09:10:12'),
(5, 1, 'CREATE', 'withdrawal', 1, 'Saved withdrawal 2026-101001 with 1 line(s)', '::1', '2026-10-13 09:12:04'),
(6, 1, 'CREATE', 'withdrawal', 2, 'Saved withdrawal 2026-101002 with 2 line(s)', '::1', '2026-10-13 09:59:41'),
(7, 1, 'SAVE_DRAFT', 'invoice', 2, 'Saved invoice draft for 2026-101002 with 2 line(s)', '::1', '2026-10-13 10:00:54'),
(8, 1, 'CREATE', 'withdrawal', 3, 'Saved withdrawal 2026-101003 with 1 line(s)', '::1', '2026-10-13 10:05:42'),
(9, 1, 'CREATE', 'withdrawal', 4, 'Saved withdrawal 2026-101004 with 2 line(s)', '::1', '2026-10-13 10:16:42'),
(10, 1, 'UPDATE', 'withdrawal', 4, 'Saved withdrawal 2026-101004 with 3 line(s)', '::1', '2026-10-13 10:19:10'),
(11, 1, 'UPDATE', 'withdrawal', 3, 'Saved withdrawal 2026-101003 with 2 line(s)', '::1', '2026-10-13 10:19:34'),
(12, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-13 10:21:17'),
(13, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-13 10:21:25'),
(14, 1, 'CREATE', 'employee', 2, 'Created employee john as Employee', '::1', '2026-10-13 10:36:47'),
(15, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-13 10:37:09'),
(16, 1, 'CREATE', 'withdrawal', 5, 'Saved withdrawal 2026-101005 with 1 line(s)', '::1', '2026-10-13 10:47:21'),
(17, 1, 'CREATE', 'product', 5, 'Created product LUTOSA', '::1', '2026-10-13 11:29:23'),
(18, 1, 'CREATE', 'withdrawal', 6, 'Saved withdrawal 2026-101006 with 1 line(s)', '::1', '2026-10-13 11:30:00'),
(19, 1, 'UPDATE', 'withdrawal', 6, 'Saved withdrawal 2026-101006 with 1 line(s)', '::1', '2026-10-13 11:36:58'),
(20, 1, 'UPDATE', 'withdrawal', 6, 'Saved withdrawal 2026-101006 with 1 line(s)', '::1', '2026-10-13 11:37:10'),
(21, 1, 'UPDATE', 'withdrawal', 6, 'Saved withdrawal 2026-101006 with 1 line(s)', '::1', '2026-10-13 11:37:21'),
(22, 1, 'UPDATE', 'product', 1, 'Updated product CHICKEN POPPERS', '::1', '2026-10-13 11:48:27'),
(23, 1, 'UPDATE', 'product', 4, 'Updated product BEEF PATTY', '::1', '2026-10-13 11:48:33'),
(24, 2, 'LOGOUT', 'employee', 2, 'User signed out', '::1', '2026-10-13 11:51:00'),
(25, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-13 11:51:33'),
(26, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-14 08:16:37'),
(27, 1, 'UPDATE', 'withdrawal', 6, 'Saved withdrawal 2026-101006 with 1 line(s)', '::1', '2026-10-14 12:57:07'),
(28, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-14 12:59:48'),
(29, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-14 12:59:54'),
(30, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-14 13:00:08'),
(31, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-14 13:01:20'),
(32, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-14 13:01:37'),
(33, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-15 07:46:07'),
(34, 1, 'UPDATE', 'product', 5, 'Updated product LUTOSA', '::1', '2026-10-15 07:49:03'),
(35, 1, 'UPDATE', 'product', 5, 'Updated product LUTOSA', '::1', '2026-10-15 08:05:43'),
(36, 1, 'UPDATE', 'client', 1, 'Updated client Sample Client A', '::1', '2026-10-15 08:05:52'),
(37, 1, 'UPDATE', 'client', 1, 'Updated client Sample Client A', '::1', '2026-10-15 08:05:56'),
(38, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-15 08:09:12'),
(39, 1, 'UPDATE', 'product', 1, 'Updated product CHICKEN POPPERS', '::1', '2026-10-15 08:27:50'),
(40, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-15 09:27:43'),
(41, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-15 09:42:23'),
(42, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-15 09:43:49'),
(43, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-15 09:46:10'),
(44, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-15 09:46:24'),
(45, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-15 09:46:59'),
(46, 1, 'UPDATE', 'product', 1, 'Updated product CHICKEN POPPERS 200g', '::1', '2026-10-15 09:47:48'),
(47, 1, 'UPDATE', 'product', 1, 'Updated product CHICKEN POPPERS 200g', '::1', '2026-10-15 09:48:08'),
(48, 1, 'CREATE', 'withdrawal', 7, 'Saved withdrawal 2026-101007 with 2 line(s)', '::1', '2026-10-15 09:49:16'),
(49, 1, 'UPDATE', 'product', 5, 'Updated product LUTOSA', '::1', '2026-10-15 09:54:00'),
(50, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-15 10:19:45'),
(51, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-15 10:22:22'),
(52, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-15 10:27:31'),
(53, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-15 10:27:36'),
(54, 2, 'LOGOUT', 'employee', 2, 'User signed out', '::1', '2026-10-15 10:27:46'),
(55, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-15 10:27:54'),
(56, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-15 11:00:28'),
(57, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-15 12:28:41'),
(58, 1, 'CREATE', 'withdrawal', 8, 'Saved withdrawal 2026-101008 with 1 line(s)', '::1', '2026-10-15 12:39:40'),
(59, 1, 'SAVE_DRAFT', 'invoice', 8, 'Saved invoice draft for 2026-101008 with 1 line(s)', '::1', '2026-10-15 12:40:35'),
(60, 1, 'UPDATE', 'client', 1, 'Updated client Puregold', '::1', '2026-10-15 12:50:39'),
(61, 1, 'UPDATE', 'client', 2, 'Updated client SM', '::1', '2026-10-15 12:50:46'),
(62, 1, 'UPDATE', 'client', 3, 'Updated client Alfamart', '::1', '2026-10-15 12:50:55'),
(63, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-15 13:34:43'),
(64, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-15 13:34:49'),
(65, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-15 13:35:13'),
(66, 1, 'DELETE', 'product', 4, 'Permanently deleted unused product', '::1', '2026-10-15 14:31:58'),
(67, 1, 'DELETE', 'product', 5, 'Permanently deleted unused product', '::1', '2026-10-15 14:33:15'),
(68, 1, 'DELETE', 'product', 1, 'Permanently deleted unused product', '::1', '2026-10-15 14:33:29'),
(69, 1, 'DELETE', 'product', 2, 'Permanently deleted unused product', '::1', '2026-10-15 14:33:41'),
(70, 1, 'CREATE', 'product', 458, 'Created product POTATO NOISETTES', '::1', '2026-10-15 15:05:42'),
(71, 1, 'CREATE', 'product', 459, 'Created product 10/10 FS CAJUN', '::1', '2026-10-15 15:07:30'),
(72, 1, 'DEACTIVATE', 'product', 459, 'Updated product 10/10 FS CAJUN', '::1', '2026-10-15 15:07:39'),
(73, 1, 'CREATE', 'product', 460, 'Created product 10/10 STRAIGHTCUT XTRA CRISPY', '::1', '2026-10-15 15:13:17'),
(74, 1, 'CREATE', 'product', 461, 'Created product 7/7 FINEST SHOESTRING XTRA CRISPY', '::1', '2026-10-15 15:18:12'),
(75, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-16 07:52:21'),
(76, 1, 'UPDATE', 'product', 460, 'Updated product 10/10 STRAIGHTCUT XTRA CRISPY', '::1', '2026-10-16 07:53:19'),
(77, 1, 'UPDATE', 'product', 461, 'Updated product 7/7 FINEST SHOESTRING XTRA CRISPY', '::1', '2026-10-16 07:53:23'),
(78, 1, 'CREATE', 'product', 462, 'Created product 10/10 STRAIGHTCUT SKIN-ON', '::1', '2026-10-16 08:06:28'),
(79, 1, 'CREATE', 'product', 463, 'Created product 14/14 THICK CUT FRIES', '::1', '2026-10-16 08:07:12'),
(80, 1, 'CREATE', 'product', 464, 'Created product 5/5 SKINNY SKIN-ON', '::1', '2026-10-16 08:09:41'),
(81, 1, 'CREATE', 'product', 465, 'Created product CRUNCHY HASH BROWN', '::1', '2026-10-16 08:11:02'),
(82, 1, 'CREATE', 'product', 466, 'Created product CRUNCHY OVAL HASH BROWN', '::1', '2026-10-16 08:11:52'),
(83, 1, 'CREATE', 'product', 467, 'Created product MASHED POTATO', '::1', '2026-10-16 08:13:10'),
(84, 1, 'CREATE', 'product', 468, 'Created product SPICY WEDGES', '::1', '2026-10-16 08:14:38'),
(85, 1, 'CREATE', 'product', 469, 'Created product POTATO WEDGES', '::1', '2026-10-16 08:15:05'),
(86, 1, 'CREATE', 'product', 470, 'Created product CRINKLE CUT', '::1', '2026-10-16 08:16:02'),
(87, 1, 'UPDATE', 'product', 504, 'Updated product 10/10 CLASSIC CUT FRIES 1KG', '::1', '2026-10-16 08:23:01'),
(88, 1, 'UPDATE', 'product', 552, 'Updated product 10/10 CRISPY COATED 6X2KG', '::1', '2026-10-16 08:30:28'),
(89, 1, 'DEACTIVATE', 'product', 473, 'Updated product 10/10 FS CAJUN', '::1', '2026-10-16 08:31:01'),
(90, 1, 'UPDATE', 'product', 512, 'Updated product 10/10 STRAIGHTCUT 2KG CHINA', '::1', '2026-10-16 08:32:04'),
(91, 1, 'UPDATE', 'product', 476, 'Updated product 10/10 STRAIGHTCUT SKIN-ON', '::1', '2026-10-16 08:33:02'),
(92, 1, 'UPDATE', 'product', 552, 'Updated product 10/10 CRISPY COATED 6X2KG', '::1', '2026-10-16 08:40:14'),
(93, 1, 'UPDATE', 'product', 474, 'Updated product 10/10 STRAIGHTCUT XTRA CRISPY', '::1', '2026-10-16 08:41:17'),
(94, 1, 'UPDATE', 'product', 502, 'Updated product 10/18 STEAK FRIES 2.5KG', '::1', '2026-10-16 08:41:50'),
(95, 1, 'UPDATE', 'product', 545, 'Updated product 12/12 CRINKLE CUT CHINA 10X1KG', '::1', '2026-10-16 08:42:07'),
(96, 1, 'UPDATE', 'product', 540, 'Updated product 13/13 STRAIGHTCUT', '::1', '2026-10-16 08:43:04'),
(97, 1, 'UPDATE', 'product', 477, 'Updated product 14/14 THICK CUT FRIES', '::1', '2026-10-16 08:46:25'),
(98, 1, 'UPDATE', 'product', 478, 'Updated product 5/5 SKINNY SKIN-ON', '::1', '2026-10-16 08:48:02'),
(99, 1, 'UPDATE', 'product', 551, 'Updated product 7/7 CRISPY COATED 6X2KG', '::1', '2026-10-16 08:50:19'),
(100, 1, 'DEACTIVATE', 'product', 471, 'Updated product 7/7 SHOESTRING 1 KILO', '::1', '2026-10-16 08:57:53'),
(101, 1, 'UPDATE', 'product', 533, 'Updated product 7/7 SHOESTRING 1 KILO NEW PACK', '::1', '2026-10-16 08:58:32'),
(102, 1, 'UPDATE', 'product', 487, 'Updated product 7/7 SHOESTRING 2 KILO CHINA', '::1', '2026-10-16 08:59:52'),
(103, 1, 'UPDATE', 'product', 486, 'Updated product 7/7 THIN CUT SHOESTRING', '::1', '2026-10-16 09:04:17'),
(104, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-16 09:06:32'),
(105, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-16 09:06:46'),
(106, 1, 'UPDATE', 'product', 516, 'Updated product 7/7 THINCUT SHOESTRING 24x400g', '::1', '2026-10-16 09:08:17'),
(107, 1, 'UPDATE', 'product', 542, 'Updated product CHICKEN BREAST CHUNKS 1KG', '::1', '2026-10-16 09:09:10'),
(108, 1, 'UPDATE', 'product', 494, 'Updated product WHITE FISHBALL 500gx24', '::1', '2026-10-16 09:20:44'),
(109, 1, 'UPDATE', 'product', 511, 'Updated product SWEET POTATO', '::1', '2026-10-16 09:21:37'),
(110, 1, 'UPDATE', 'product', 539, 'Updated product SQUID INK CALAMARI RING', '::1', '2026-10-16 09:25:02'),
(111, 1, 'UPDATE', 'product', 526, 'Updated product SPINACH BALL 20 X 500G', '::1', '2026-10-16 09:26:17'),
(112, 1, 'UPDATE', 'product', 491, 'Updated product SPICY WEDGES 750G', '::1', '2026-10-16 09:27:35'),
(113, 1, 'UPDATE', 'product', 491, 'Updated product SPICY WEDGES 750G', '::1', '2026-10-16 09:29:04'),
(114, 1, 'UPDATE', 'product', 482, 'Updated product SPICY WEDGES', '::1', '2026-10-16 09:29:34'),
(115, 1, 'UPDATE', 'product', 543, 'Updated product SHREDDED CHICKEN 1KG', '::1', '2026-10-16 09:30:25'),
(116, 1, 'UPDATE', 'product', 492, 'Updated product SEA URCHIN 190G X 40', '::1', '2026-10-16 09:32:09'),
(117, 1, 'UPDATE', 'product', 507, 'Updated product SAVEMORE 2KG', '::1', '2026-10-16 09:32:39'),
(118, 1, 'UPDATE', 'product', 506, 'Updated product SAVEMORE 1KG', '::1', '2026-10-16 09:34:01'),
(119, 1, 'UPDATE', 'product', 493, 'Updated product SALMON FLAVOURED 175G X 40', '::1', '2026-10-16 09:34:46'),
(120, 1, 'UPDATE', 'product', 528, 'Updated product RUSTIC POTATO SLICES 2.5KG', '::1', '2026-10-16 09:35:06'),
(121, 1, 'UPDATE', 'product', 527, 'Updated product ROSTIS WITH ONION TASTE 1 KG', '::1', '2026-10-16 09:36:29'),
(122, 1, 'UPDATE', 'product', 520, 'Updated product PRAWN FLAVOURED BALL', '::1', '2026-10-16 09:38:14'),
(123, 1, 'UPDATE', 'product', 483, 'Updated product POTATO WEDGES', '::1', '2026-10-16 09:40:22'),
(124, 1, 'UPDATE', 'product', 513, 'Updated product POTATO NOISETTES 750G', '::1', '2026-10-16 09:40:49'),
(125, 1, 'UPDATE', 'product', 472, 'Updated product POTATO NOISETTES', '::1', '2026-10-16 09:41:04'),
(126, 1, 'UPDATE', 'product', 534, 'Updated product POTATO FLAKES 10X1KG', '::1', '2026-10-16 09:41:19'),
(127, 1, 'UPDATE', 'product', 490, 'Updated product POTATO CRUNCHIES', '::1', '2026-10-16 09:41:36'),
(128, 1, 'UPDATE', 'product', 514, 'Updated product POTATO CROQUETTES 750G', '::1', '2026-10-16 09:42:01'),
(129, 1, 'UPDATE', 'product', 535, 'Updated product NATURAL CUT ONION RING', '::1', '2026-10-16 09:42:34'),
(130, 1, 'UPDATE', 'product', 564, 'Updated product MIXED VEGGIES 2WAY', '::1', '2026-10-16 09:43:46'),
(131, 1, 'UPDATE', 'product', 508, 'Updated product MIXED VEGGIES 20x500g', '::1', '2026-10-16 09:44:08'),
(132, 1, 'UPDATE', 'product', 544, 'Updated product MIXED VEGGIES 10X1KG', '::1', '2026-10-16 09:44:25'),
(133, 1, 'UPDATE', 'product', 510, 'Updated product MIXED BERRIES', '::1', '2026-10-16 09:44:48'),
(134, 1, 'UPDATE', 'product', 481, 'Updated product MASHED POTATO', '::1', '2026-10-16 09:45:37'),
(135, 1, 'UPDATE', 'product', 503, 'Updated product KRISSPY CRINKLE CUT 1KG', '::1', '2026-10-16 09:45:57'),
(136, 1, 'UPDATE', 'product', 529, 'Updated product KOREAN STYLE FISHCAKE', '::1', '2026-10-16 09:46:19'),
(137, 1, 'UPDATE', 'product', 489, 'Updated product KDHY 7/7 SHOESTRING 2KG', '::1', '2026-10-16 09:46:39'),
(138, 1, 'UPDATE', 'product', 521, 'Updated product JUMBO FISH BEAN CURD 350g', '::1', '2026-10-16 09:47:03'),
(139, 1, 'UPDATE', 'product', 497, 'Updated product JAPANESE FISH TOFU 160gx40', '::1', '2026-10-16 09:47:21'),
(140, 1, 'UPDATE', 'product', 515, 'Updated product HASH BROWN MINI 4 X 2.5 KG', '::1', '2026-10-16 09:50:35'),
(141, 1, 'UPDATE', 'product', 550, 'Updated product GRILLED TENDER CHUNKS 200GX25', '::1', '2026-10-16 09:50:57'),
(142, 1, 'UPDATE', 'product', 557, 'Updated product GC PAPER WRAPPED CHICKEN 240GX40', '::1', '2026-10-16 09:51:38'),
(143, 1, 'UPDATE', 'product', 556, 'Updated product GC PANDAN CHICKEN 240GX40', '::1', '2026-10-16 09:51:57'),
(144, 1, 'UPDATE', 'product', 555, 'Updated product GC HERITAGE CHICKEN 200X40', '::1', '2026-10-16 09:52:16'),
(145, 1, 'UPDATE', 'product', 554, 'Updated product GC HERB SALAD 100GX50', '::1', '2026-10-16 09:52:31'),
(146, 1, 'UPDATE', 'product', 558, 'Updated product GC HAINANESE 190g x48', '::1', '2026-10-16 09:52:47'),
(147, 1, 'UPDATE', 'product', 561, 'Updated product GC GRILLED BBQ MD 300GX24', '::1', '2026-10-16 09:53:06'),
(148, 1, 'UPDATE', 'product', 479, 'Updated product CRUNCHY HASH BROWN', '::1', '2026-10-16 09:53:29'),
(149, 1, 'UPDATE', 'product', 484, 'Updated product CRINKLE CUT', '::1', '2026-10-16 09:53:42'),
(150, 1, 'UPDATE', 'product', 549, 'Updated product CLASSIC FRIED CHICKEN 600G X 16', '::1', '2026-10-16 09:53:58'),
(151, 1, 'UPDATE', 'product', 546, 'Updated product CHICKEN SHREDDED 250G X 40', '::1', '2026-10-16 09:55:19'),
(152, 1, 'UPDATE', 'product', 541, 'Updated product CHICKEN POPPIN\' BITES 500G', '::1', '2026-10-16 09:55:31'),
(153, 1, 'UPDATE', 'product', 548, 'Updated product CHICKEN POPPIN\' BITES 200G X 25', '::1', '2026-10-16 09:55:46'),
(154, 1, 'UPDATE', 'product', 547, 'Updated product CHICKEN CHUNKS 250G X 40', '::1', '2026-10-16 09:56:04'),
(155, 1, 'UPDATE', 'product', 509, 'Updated product CALIFORNIA MIXED', '::1', '2026-10-16 09:56:26'),
(156, 1, 'UPDATE', 'product', 560, 'Updated product BTS NEW ORLEANS MIDDLE WING 24X300G', '::1', '2026-10-16 09:56:56'),
(157, 1, 'UPDATE', 'product', 563, 'Updated product BTS CRISPY CHICKEN SKIN 24X300G', '::1', '2026-10-16 09:57:12'),
(158, 1, 'UPDATE', 'product', 559, 'Updated product BTS BUFFALO MIDDLE WINGS 24X300G', '::1', '2026-10-16 09:57:24'),
(159, 1, 'UPDATE', 'product', 538, 'Updated product BREADER MOZZARELLA CHEESE', '::1', '2026-10-16 09:57:38'),
(160, 1, 'UPDATE', 'product', 536, 'Updated product BREADED JALAPENO WITH CHEESE', '::1', '2026-10-16 09:57:50'),
(161, 1, 'UPDATE', 'product', 525, 'Updated product BLUEBERRY 20 X 500G', '::1', '2026-10-16 09:59:16'),
(162, 1, 'UPDATE', 'product', 519, 'Updated product BEEF BALL W/ MOZZA 300g', '::1', '2026-10-16 09:59:38'),
(163, 1, 'UPDATE', 'product', 537, 'Updated product BATTERED ONION RING', '::1', '2026-10-16 09:59:51'),
(164, 1, 'UPDATE', 'product', 502, 'Updated product 10/18 STEAK FRIES 2.5KG', '::1', '2026-10-16 10:22:01'),
(165, 1, 'CREATE', 'withdrawal', 9, 'Saved withdrawal 2026-101001 with 1 line(s)', '::1', '2026-10-16 10:30:44'),
(166, 1, 'UPDATE', 'withdrawal', 9, 'Saved withdrawal 2026-101001 with 1 line(s)', '::1', '2026-10-16 10:34:14'),
(167, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-16 10:49:04'),
(168, 1, 'UPDATE', 'product', 562, 'Updated product GC GARLICKY ADOBO MD 300G X 24', '::1', '2026-10-16 11:14:41'),
(169, 1, 'UPDATE', 'product', 553, 'Updated product GC GARLICKY ADOBO 200GX40', '::1', '2026-10-16 11:15:23'),
(170, 1, 'UPDATE', 'product', 485, 'Updated product FROZEN KERNEL CORN', '::1', '2026-10-16 11:16:28'),
(171, 1, 'UPDATE', 'product', 518, 'Updated product FROZEN STRAWBERRY', '::1', '2026-10-16 11:17:52'),
(172, 1, 'CREATE', 'withdrawal', 10, 'Saved withdrawal 2026-101050 with 2 line(s)', '::1', '2026-10-16 11:27:15'),
(173, 1, 'UPDATE', 'withdrawal', 9, 'Saved withdrawal 2026-101001 with 1 line(s)', '::1', '2026-10-16 11:28:48'),
(174, 1, 'UPDATE', 'withdrawal', 9, 'Saved withdrawal 2026-101001 with 1 line(s)', '::1', '2026-10-16 11:37:49'),
(175, 1, 'UPDATE', 'withdrawal', 9, 'Saved withdrawal 2026-101001 with 1 line(s)', '::1', '2026-10-16 11:38:17'),
(176, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-16 13:58:59'),
(177, 1, 'GRANT', 'employee_permission', 2, 'Granted manage_products_sites to john', '::1', '2026-10-16 14:01:23'),
(178, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-16 14:01:34'),
(179, 1, 'REVOKE', 'employee_permission', 2, 'Revoked manage_products_sites from john', '::1', '2026-10-16 14:01:46'),
(180, 1, 'REVOKE', 'employee_permission', 2, 'Revoked manage_products_sites from john', '::1', '2026-10-16 14:01:49'),
(181, 2, 'UPDATE', 'withdrawal', 9, 'Saved withdrawal 2026-101001 with 1 line(s)', '::1', '2026-10-16 14:11:00'),
(182, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-17 07:29:08'),
(183, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-17 07:53:58'),
(184, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-17 07:56:44'),
(185, 1, 'SAVE_DRAFT', 'invoice', 9, 'Saved invoice draft for 2026-101001 with 1 line(s)', '::1', '2026-10-17 08:22:29'),
(186, 1, 'UPDATE', 'product', 533, 'Updated product 7/7 SHOESTRING 1 KILO NEW PACK', '::1', '2026-10-17 08:50:49'),
(187, 1, 'UPDATE', 'product', 550, 'Updated product GRILLED TENDER CHUNKS 200GX25', '::1', '2026-10-17 08:51:03'),
(188, 1, 'CREATE', 'withdrawal', 11, 'Saved withdrawal 2026-101002 with 2 line(s)', '::1', '2026-10-17 08:51:44'),
(189, 1, 'SAVE_DRAFT', 'invoice', 10, 'Saved invoice draft for 2026-101002 with 2 line(s)', '::1', '2026-10-17 08:52:32'),
(190, 1, 'SAVE_DRAFT', 'invoice', 10, 'Saved invoice draft for 2026-101002 with 2 line(s)', '::1', '2026-10-17 08:55:33'),
(191, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-17 13:26:17'),
(192, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-17 13:26:57'),
(193, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-19 07:53:44'),
(194, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-19 08:04:20'),
(195, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-19 09:14:13'),
(196, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-19 09:14:36'),
(197, 2, 'LOGOUT', 'employee', 2, 'User signed out', '::1', '2026-10-19 09:58:21'),
(198, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-19 10:06:19'),
(199, 2, 'LOGOUT', 'employee', 2, 'User signed out', '::1', '2026-10-19 10:15:13'),
(200, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-19 10:17:19'),
(201, 2, 'LOGOUT', 'employee', 2, 'User signed out', '::1', '2026-10-19 10:18:19'),
(202, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-19 10:18:24'),
(203, 1, 'UPDATE', 'client', 2, 'Updated client SM', '::1', '2026-10-19 10:18:30'),
(204, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-19 10:18:43'),
(205, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-19 10:18:48'),
(206, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-19 10:55:34'),
(207, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-19 10:56:58'),
(208, 1, 'UPDATE', 'site', 2, 'Updated site Branch A', '::1', '2026-10-19 11:05:02'),
(209, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-20 07:54:00'),
(210, 1, 'CREATE', 'withdrawal', 12, 'Saved withdrawal 2026-101003 with 1 line(s)', '::1', '2026-10-20 09:46:47'),
(211, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-20 09:51:54'),
(212, 1, 'CREATE', 'withdrawal', 13, 'Saved withdrawal 2026-101175 with 1 line(s)', '::1', '2026-10-20 09:52:56'),
(213, 1, 'UPDATE', 'site', 2, 'Updated site High Tower', '::1', '2026-10-20 09:55:09'),
(214, 1, 'UPDATE', 'site', 3, 'Updated site Columbia Fruit Traders', '::1', '2026-10-20 09:56:36'),
(215, 1, 'UPDATE', 'site', 1, 'Updated site Drop Ship', '::1', '2026-10-20 09:56:50'),
(216, 1, 'UPDATE', 'site', 2, 'Updated site High Tower Cold Storage', '::1', '2026-10-20 09:57:08'),
(217, 1, 'CREATE', 'site', 4, 'Created site Met Food Office', '::1', '2026-10-20 09:57:21'),
(218, 1, 'CREATE', 'site', 5, 'Created site Polar Bear Freezing & Storage C', '::1', '2026-10-20 09:58:02'),
(219, 1, 'CREATE', 'site', 6, 'Created site QC Warehouse', '::1', '2026-10-20 09:58:12'),
(220, 1, 'CREATE', 'site', 7, 'Created site Toplis Logistics Inc', '::1', '2026-10-20 09:58:30'),
(221, 1, 'UPDATE', 'client', 26, 'Updated client VIKINGS', '::1', '2026-10-20 10:09:03'),
(222, 2, 'LOGIN', 'employee', 2, 'Successful login', '192.168.1.134', '2026-10-20 10:16:10'),
(223, 1, 'CREATE', 'employee', 3, 'Created employee mfc-allen as Employee', '::1', '2026-10-20 10:19:19'),
(224, NULL, 'LOGIN', 'employee', 3, 'Successful login', '192.168.1.45', '2026-10-20 10:20:55'),
(225, NULL, 'CREATE', 'withdrawal', 14, 'Saved withdrawal 2026-101176 with 1 line(s)', '192.168.1.45', '2026-10-20 10:21:25'),
(226, NULL, 'LOGOUT', 'employee', 3, 'User signed out', '192.168.1.45', '2026-10-20 10:22:36'),
(227, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-20 11:49:54'),
(228, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-20 11:50:00'),
(229, 1, 'UPDATE', 'client', 3, 'Updated client Alfamart', '::1', '2026-10-20 11:51:28'),
(230, 1, 'DEACTIVATE', 'site', 6, 'Updated site QC Warehouse', '::1', '2026-10-20 11:53:11'),
(231, 1, 'DEACTIVATE', 'site', 5, 'Updated site Polar Bear Freezing & Storage C', '::1', '2026-10-20 11:53:17'),
(232, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-20 12:47:27'),
(233, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-20 12:51:10'),
(234, 2, 'LOGOUT', 'employee', 2, 'User signed out', '::1', '2026-10-20 12:51:13'),
(235, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-20 12:51:19'),
(236, 2, 'LOGOUT', 'employee', 2, 'User signed out', '::1', '2026-10-20 14:14:43'),
(237, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-21 07:54:00'),
(238, 2, 'LOGIN', 'employee', 2, 'Successful login', '192.168.1.134', '2026-10-21 08:08:22'),
(239, 1, 'CREATE', 'withdrawal', 15, 'Saved withdrawal 2026-101175 with 1 line(s)', '::1', '2026-10-21 08:45:06'),
(240, 1, 'UPDATE', 'withdrawal', 15, 'Saved withdrawal 2026-101175 with 1 line(s)', '::1', '2026-10-21 08:46:11'),
(241, 1, 'UPDATE', 'withdrawal', 15, 'Saved withdrawal 2026-101175 with 1 line(s)', '::1', '2026-10-21 08:47:30'),
(242, 1, 'SAVE_DRAFT', 'sales_order', 3, 'Saved local Sales Order draft 2775 for withdrawal 2026-101175 with 1 line(s)', '::1', '2026-10-21 08:48:13'),
(243, 1, 'CREATE', 'withdrawal', 16, 'Saved withdrawal 2026-101176 with 1 line(s)', '::1', '2026-10-21 08:49:11'),
(244, 1, 'SAVE_DRAFT', 'invoice', 12, 'Saved invoice draft for 2026-101176 with 1 line(s)', '::1', '2026-10-21 08:49:46'),
(245, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-21 09:08:18'),
(246, 1, 'SAVE_DRAFT', 'invoice', 12, 'Saved invoice draft for 2026-101176 with 1 line(s)', '::1', '2026-10-21 09:46:26'),
(247, 1, 'SAVE_DRAFT', 'sales_order', 3, 'Saved local Sales Order draft 2775 for withdrawal 2026-101175 with 1 line(s)', '::1', '2026-10-21 09:46:44'),
(248, 1, 'SAVE_DRAFT', 'invoice', 12, 'Saved invoice draft for 2026-101176 with 1 line(s)', '::1', '2026-10-21 09:49:45'),
(249, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-21 12:50:12'),
(250, 1, 'DEACTIVATE', 'site', 7, 'Updated site Toplis Logistics Inc', '::1', '2026-10-21 12:51:38'),
(251, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-21 14:39:38'),
(252, NULL, 'LOGIN_FAILED', 'authentication', NULL, 'Invalid credentials', '::1', '2026-10-22 08:23:00'),
(253, NULL, 'LOGIN_FAILED', 'authentication', NULL, 'Invalid credentials', '::1', '2026-10-22 08:23:13'),
(254, NULL, 'LOGIN', 'employee', 3, 'Successful login', '::1', '2026-10-22 08:23:27'),
(255, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-22 08:56:22'),
(256, 1, 'ACTIVATE', 'site', 5, 'Updated site Polar Bear Freezing & Storage C', '::1', '2026-10-22 09:10:27'),
(257, 1, 'ACTIVATE', 'site', 6, 'Updated site QC Warehouse', '::1', '2026-10-22 09:10:34'),
(258, 1, 'ACTIVATE', 'site', 7, 'Updated site Toplis Logistics Inc', '::1', '2026-10-22 09:10:38'),
(259, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-22 10:05:44'),
(260, NULL, 'LOGIN', 'employee', 3, 'Successful login', '::1', '2026-10-22 13:01:34'),
(261, NULL, 'CREATE', 'withdrawal', 17, 'Saved withdrawal 2026-101177 with 7 line(s)', '::1', '2026-10-22 13:04:35'),
(262, NULL, 'SAVE_DRAFT', 'invoice', 13, 'Saved invoice draft for 2026-101177 with 7 line(s)', '::1', '2026-10-22 13:05:04'),
(263, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-23 08:55:05'),
(264, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-23 13:26:18'),
(265, NULL, 'LOGIN_FAILED', 'authentication', NULL, 'Invalid credentials', '::1', '2026-10-23 13:26:25'),
(266, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-23 13:26:33'),
(267, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-26 08:54:21'),
(268, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-26 10:26:09'),
(269, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-26 11:39:48'),
(270, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-26 11:40:14'),
(271, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-26 11:41:57'),
(272, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-26 11:42:06'),
(273, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-26 11:42:19'),
(274, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-26 11:42:42'),
(275, 2, 'LOGIN', 'employee', 2, 'Successful login', '192.168.1.134', '2026-10-26 13:17:36'),
(276, 1, 'UPDATE', 'product', 530, 'Updated product FUZHOU', '::1', '2026-10-26 14:45:50'),
(277, 1, 'UPDATE', 'product', 480, 'Updated product CRUNCHY OVAL HASH BROWN', '::1', '2026-10-26 14:55:30'),
(278, 1, 'UPDATE', 'product', 531, 'Updated product FISHBALL WITH SALTED EGG', '::1', '2026-10-26 14:57:30'),
(279, 1, 'UPDATE', 'product', 499, 'Updated product CUTTLE FISH BALL W/ SQUID INK 160GX40', '::1', '2026-10-26 15:08:19'),
(280, 1, 'UPDATE', 'product', 496, 'Updated product FRIED FISH BALL 500gx24', '::1', '2026-10-26 15:09:33'),
(281, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-27 07:57:32'),
(282, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-27 11:31:27'),
(283, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-27 11:31:36'),
(284, 2, 'LOGOUT', 'employee', 2, 'User signed out', '::1', '2026-10-27 11:31:38'),
(285, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-27 11:31:42'),
(286, 2, 'LOGOUT', 'employee', 2, 'User signed out', '::1', '2026-10-27 11:31:44'),
(287, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-27 11:31:51'),
(288, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-28 12:03:23'),
(289, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-29 09:32:47'),
(290, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-29 09:33:18'),
(291, 2, 'LOGOUT', 'employee', 2, 'User signed out', '::1', '2026-10-29 09:33:21'),
(292, NULL, 'LOGIN', 'employee', 3, 'Successful login', '::1', '2026-10-29 09:33:33'),
(293, NULL, 'LOGOUT', 'employee', 3, 'User signed out', '::1', '2026-10-29 09:33:36'),
(294, 1, 'DELETE', 'site', 6, 'Permanently deleted unused site', '::1', '2026-10-29 10:03:39'),
(295, 1, 'CREATE', 'site', 8, 'Created site QC Warehouse', '::1', '2026-10-29 10:03:44'),
(296, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-29 14:01:12'),
(297, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-30 08:40:08'),
(298, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-30 10:16:09'),
(299, 2, 'LOGIN', 'employee', 2, 'Successful login', '192.168.1.134', '2026-10-30 12:54:03'),
(300, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-30 13:08:13'),
(301, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-30 13:14:19'),
(302, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-30 13:14:30'),
(303, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-30 13:14:32'),
(304, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-10-30 13:14:37'),
(305, 2, 'LOGOUT', 'employee', 2, 'User signed out', '::1', '2026-10-30 13:14:40'),
(306, NULL, 'LOGIN', 'employee', 3, 'Successful login', '::1', '2026-10-30 13:14:51'),
(307, NULL, 'LOGOUT', 'employee', 3, 'User signed out', '::1', '2026-10-30 13:16:49'),
(308, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-30 13:16:56'),
(309, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-10-30 13:17:38'),
(310, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-10-30 13:17:45'),
(311, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-03 07:52:49'),
(312, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-03 07:53:00'),
(313, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-03 08:24:48'),
(314, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-03 10:25:08'),
(315, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-03 10:25:13'),
(316, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-03 10:56:26'),
(317, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-03 12:54:19'),
(318, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-03 12:54:25'),
(319, 1, 'SAVE_DRAFT', 'invoice', 13, 'Saved invoice draft for 2026-101177 with 7 line(s)', '::1', '2026-11-03 13:46:43'),
(320, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-03 13:48:22'),
(321, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-03 13:48:28'),
(322, 1, 'SAVE_DRAFT', 'invoice', 13, 'Saved invoice draft for 2026-101177 with 7 line(s)', '::1', '2026-11-03 13:49:05'),
(323, 1, 'SAVE_DRAFT', 'invoice', 13, 'Saved invoice draft for 2026-101177 with 7 line(s)', '::1', '2026-11-03 14:05:58'),
(324, 1, 'SAVE_DRAFT', 'invoice', 13, 'Saved invoice draft for 2026-101177 with 7 line(s)', '::1', '2026-11-03 14:06:50'),
(325, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-04 09:46:07'),
(326, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-04 10:26:02'),
(327, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-04 10:26:07'),
(328, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-04 10:30:08'),
(329, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-04 10:53:20'),
(330, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-04 10:53:28'),
(331, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-05 11:32:15'),
(332, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-05 13:14:56'),
(333, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-06 08:06:41'),
(334, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-06 08:45:27'),
(335, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-06 08:45:41'),
(336, 1, 'UPDATE', 'site', 3, 'Updated site Columbia Fruit Traders', '::1', '2026-11-06 08:48:47'),
(337, 1, 'UPDATE', 'site', 1, 'Updated site Drop Ship', '::1', '2026-11-06 08:48:54'),
(338, 1, 'UPDATE', 'site', 2, 'Updated site High Tower Cold Storage', '::1', '2026-11-06 08:49:05'),
(339, 1, 'UPDATE', 'site', 4, 'Updated site MET Food Office', '::1', '2026-11-06 08:49:12'),
(340, 1, 'UPDATE', 'site', 5, 'Updated site Polar Bear Freezing & Storage C', '::1', '2026-11-06 08:49:21'),
(341, 1, 'UPDATE', 'site', 8, 'Updated site QC Warehouse', '::1', '2026-11-06 08:49:28'),
(342, 1, 'UPDATE', 'site', 7, 'Updated site Toplis Logistics Inc', '::1', '2026-11-06 08:49:34'),
(343, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-06 09:40:25'),
(344, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-06 09:40:41'),
(345, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-06 09:49:34'),
(346, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-06 09:49:39'),
(347, 1, 'QUEUE_PREVIEWED_EXPORT', 'qb_export', 13, 'Created pending preview-only invoice export 5b112e8f-1242-46ea-8cf4-a4b00533c10c', '::1', '2026-11-06 09:52:43'),
(348, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-06 10:47:45'),
(349, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-06 10:47:50'),
(350, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-06 11:06:36'),
(351, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-06 11:06:42'),
(352, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-06 11:10:30'),
(353, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-06 11:10:35'),
(354, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-07 07:46:54'),
(355, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-09 08:03:09'),
(356, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-09 08:03:27'),
(357, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-09 08:04:30'),
(358, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-09 08:29:34'),
(359, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-09 08:29:41'),
(360, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-09 08:51:26'),
(361, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-09 09:03:00'),
(362, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-10 08:14:23'),
(363, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-10 09:10:35'),
(364, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-10 09:10:50'),
(365, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-10 10:30:29'),
(366, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-10 12:00:35'),
(367, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-10 12:00:44'),
(368, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-11 08:21:20'),
(369, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-11 08:25:19'),
(370, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-11 08:53:47'),
(371, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-11 10:58:05'),
(372, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-11 11:31:46'),
(373, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-11 11:31:51'),
(374, 1, 'SAVE_DRAFT', 'invoice', 13, 'Saved invoice draft for 2026-101177 with 7 line(s)', '::1', '2026-11-11 11:38:15'),
(375, 1, 'SAVE_DRAFT', 'invoice', 13, 'Saved invoice draft for 2026-101177 with 7 line(s)', '::1', '2026-11-11 11:42:51'),
(376, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-12 09:53:11'),
(377, 1, 'SAVE_DRAFT', 'invoice', 13, 'Saved invoice draft for 2026-101177 with 7 line(s)', '::1', '2026-11-12 10:12:14'),
(378, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-12 13:22:36'),
(379, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-19 08:13:23'),
(380, 1, 'DELETE', 'site', 10, 'Permanently deleted unused site', '::1', '2026-11-19 08:35:23'),
(381, 1, 'DELETE', 'site', 11, 'Permanently deleted unused site', '::1', '2026-11-19 08:35:26'),
(382, 1, 'CREATE', 'withdrawal', 18, 'Saved withdrawal 2026-101001 with 1 line(s)', '::1', '2026-11-19 11:01:45'),
(383, 1, 'SAVE_DRAFT', 'invoice', 15, 'Saved invoice draft for 2026-101001 with 1 line(s)', '::1', '2026-11-19 11:02:22'),
(384, 1, 'SAVE_DRAFT', 'invoice', 15, 'Saved invoice draft for 2026-101001 with 1 line(s)', '::1', '2026-11-19 11:04:27'),
(385, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-20 13:05:46'),
(386, 1, 'CREATE', 'withdrawal', 19, 'Saved withdrawal 2026-101002 with 2 line(s)', '::1', '2026-11-20 13:54:10'),
(387, 1, 'UPDATE', 'product', 533, 'Updated product 7/7 SHOESTRING 1 KILO NEW PACK', '::1', '2026-11-20 13:55:10'),
(388, 1, 'SAVE_DRAFT', 'invoice', 16, 'Saved invoice draft for 2026-101002 with 2 line(s)', '::1', '2026-11-20 13:56:14'),
(389, 1, 'CREATE', 'withdrawal', 20, 'Saved withdrawal 2026-101003 with 1 line(s)', '::1', '2026-11-20 14:16:04'),
(390, 1, 'UPDATE', 'withdrawal', 20, 'Saved withdrawal 2026-101003 with 1 line(s)', '::1', '2026-11-20 14:17:19'),
(391, 1, 'UPDATE', 'withdrawal', 20, 'Saved withdrawal 2026-101003 with 1 line(s)', '::1', '2026-11-20 14:18:04'),
(392, 1, 'CREATE', 'withdrawal', 21, 'Saved withdrawal 2026-101001 with 1 line(s)', '::1', '2026-11-20 14:22:18'),
(393, 1, 'SAVE_DRAFT', 'invoice', 18, 'Saved invoice draft for 2026-101001 with 1 line(s)', '::1', '2026-11-20 14:32:27'),
(394, 1, 'SAVE_DRAFT', 'invoice', 18, 'Saved invoice draft for 2026-101001 with 1 line(s)', '::1', '2026-11-20 14:32:45'),
(395, 1, 'SAVE_DRAFT', 'invoice', 18, 'Saved invoice draft for 2026-101001 with 1 line(s)', '::1', '2026-11-20 14:36:00'),
(396, 1, 'SAVE_DRAFT', 'invoice', 18, 'Saved invoice draft for 2026-101001 with 1 line(s)', '::1', '2026-11-20 14:36:11'),
(397, 1, 'SAVE_DRAFT', 'invoice', 18, 'Saved invoice draft for 2026-101001 with 1 line(s)', '::1', '2026-11-20 14:55:31'),
(398, 1, 'SAVE_DRAFT', 'invoice', 18, 'Saved invoice draft for 2026-101001 with 1 line(s)', '::1', '2026-11-20 15:36:33'),
(399, 1, 'SAVE_DRAFT', 'invoice', 18, 'Saved invoice draft for 2026-101001 with 1 line(s)', '::1', '2026-11-20 15:36:44'),
(400, 1, 'SAVE_DRAFT', 'invoice', 18, 'Saved invoice draft for 2026-101001 with 1 line(s)', '::1', '2026-11-20 15:37:06'),
(401, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-21 10:09:54'),
(402, 1, 'UPDATE', 'product', 504, 'Updated product 10/10 CLASSIC CUT FRIES 1KG', '::1', '2026-11-21 13:47:06'),
(403, 1, 'UPDATE', 'product', 552, 'Updated product 10/10 CRISPY COATED 6X2KG', '::1', '2026-11-21 13:48:48'),
(404, 1, 'UPDATE', 'product', 512, 'Updated product 10/10 STRAIGHTCUT 2KG CHINA', '::1', '2026-11-21 13:49:16'),
(405, 1, 'UPDATE', 'product', 476, 'Updated product 10/10 STRAIGHTCUT SKIN-ON', '::1', '2026-11-21 13:49:37'),
(406, 1, 'UPDATE', 'product', 545, 'Updated product 12/12 CRINKLE CUT CHINA 10X1KG', '::1', '2026-11-21 13:49:56'),
(407, 1, 'UPDATE', 'product', 540, 'Updated product 13/13 STRAIGHTCUT', '::1', '2026-11-21 13:50:12'),
(408, 1, 'UPDATE', 'product', 477, 'Updated product 14/14 THICK CUT FRIES', '::1', '2026-11-21 13:51:00'),
(409, 1, 'UPDATE', 'product', 478, 'Updated product 5/5 SKINNY SKIN-ON', '::1', '2026-11-21 13:51:16'),
(410, 1, 'UPDATE', 'product', 551, 'Updated product 7/7 CRISPY COATED 6X2KG', '::1', '2026-11-21 13:51:35'),
(411, 1, 'UPDATE', 'product', 487, 'Updated product 7/7 SHOESTRING 2 KILO CHINA', '::1', '2026-11-21 13:52:03'),
(412, 1, 'UPDATE', 'product', 516, 'Updated product 7/7 THINCUT SHOESTRING 24x400g', '::1', '2026-11-21 13:52:49'),
(413, 1, 'DELETE', 'product', 568, 'Permanently deleted unused product', '::1', '2026-11-21 13:53:00'),
(414, 1, 'UPDATE', 'product', 537, 'Updated product BATTERED ONION RING', '::1', '2026-11-21 13:55:06'),
(415, 1, 'UPDATE', 'product', 513, 'Updated product POTATO NOISETTES 750G', '::1', '2026-11-21 13:57:38'),
(416, 1, 'UPDATE', 'product', 474, 'Updated product 10/10 STRAIGHTCUT XTRA CRISPY', '::1', '2026-11-21 13:58:14'),
(417, 1, 'UPDATE', 'product', 476, 'Updated product 10/10 STRAIGHTCUT SKIN-ON', '::1', '2026-11-21 13:59:22'),
(418, 1, 'UPDATE', 'product', 479, 'Updated product CRUNCHY HASH BROWN', '::1', '2026-11-21 13:59:59'),
(419, 1, 'UPDATE', 'product', 480, 'Updated product CRUNCHY OVAL HASH BROWN', '::1', '2026-11-21 14:00:23'),
(420, 1, 'UPDATE', 'product', 481, 'Updated product MASHED POTATO', '::1', '2026-11-21 14:00:35'),
(421, 1, 'UPDATE', 'product', 482, 'Updated product SPICY WEDGES', '::1', '2026-11-21 14:00:53'),
(422, 1, 'UPDATE', 'product', 483, 'Updated product POTATO WEDGES', '::1', '2026-11-21 14:01:04'),
(423, 1, 'UPDATE', 'product', 484, 'Updated product CRINKLE CUT', '::1', '2026-11-21 14:01:31'),
(424, 1, 'UPDATE', 'product', 485, 'Updated product FROZEN KERNEL CORN', '::1', '2026-11-21 14:01:43'),
(425, 1, 'UPDATE', 'product', 489, 'Updated product KDHY 7/7 SHOESTRING 2KG', '::1', '2026-11-21 14:06:23'),
(426, 1, 'UPDATE', 'product', 490, 'Updated product POTATO CRUNCHIES', '::1', '2026-11-21 14:06:41'),
(427, 1, 'UPDATE', 'product', 491, 'Updated product SPICY WEDGES 750G', '::1', '2026-11-21 14:06:58'),
(428, 1, 'UPDATE', 'product', 492, 'Updated product SEA URCHIN 190G X 40', '::1', '2026-11-21 14:07:28'),
(429, 1, 'UPDATE', 'product', 493, 'Updated product SALMON FLAVOURED 175G X 40', '::1', '2026-11-21 14:08:42'),
(430, 1, 'UPDATE', 'product', 494, 'Updated product WHITE FISHBALL 500gx24', '::1', '2026-11-21 14:09:03'),
(431, 1, 'UPDATE', 'product', 496, 'Updated product FRIED FISH BALL 500gx24', '::1', '2026-11-21 14:09:35'),
(432, 1, 'UPDATE', 'product', 497, 'Updated product JAPANESE FISH TOFU 160gx40', '::1', '2026-11-21 14:14:33'),
(433, 1, 'UPDATE', 'product', 499, 'Updated product CUTTLE FISH BALL W/ SQUID INK 160GX40', '::1', '2026-11-21 14:14:59'),
(434, 1, 'UPDATE', 'product', 502, 'Updated product 10/18 STEAK FRIES 2.5KG', '::1', '2026-11-21 14:15:26'),
(435, 1, 'UPDATE', 'product', 503, 'Updated product KRISSPY CRINKLE CUT 1KG', '::1', '2026-11-21 14:15:38'),
(436, 1, 'UPDATE', 'product', 506, 'Updated product SAVEMORE 1KG', '::1', '2026-11-21 14:16:05'),
(437, 1, 'UPDATE', 'product', 507, 'Updated product SAVEMORE 2KG', '::1', '2026-11-21 14:16:20'),
(438, 1, 'UPDATE', 'product', 508, 'Updated product MIXED VEGGIES 20x500g', '::1', '2026-11-21 14:16:33'),
(439, 1, 'UPDATE', 'product', 509, 'Updated product CALIFORNIA MIXED', '::1', '2026-11-21 14:16:47'),
(440, 1, 'UPDATE', 'product', 514, 'Updated product POTATO CROQUETTES 750G', '::1', '2026-11-21 14:17:22'),
(441, 1, 'UPDATE', 'product', 515, 'Updated product HASH BROWN MINI 4 X 2.5 KG', '::1', '2026-11-21 14:17:36'),
(442, 1, 'UPDATE', 'product', 518, 'Updated product FROZEN STRAWBERRY', '::1', '2026-11-21 14:18:22'),
(443, 1, 'UPDATE', 'product', 519, 'Updated product BEEF BALL W/ MOZZA 300g', '::1', '2026-11-21 14:18:40'),
(444, 1, 'UPDATE', 'product', 520, 'Updated product PRAWN FLAVOURED BALL', '::1', '2026-11-21 14:18:54'),
(445, 1, 'UPDATE', 'product', 521, 'Updated product JUMBO FISH BEAN CURD 350g', '::1', '2026-11-21 14:19:19'),
(446, 1, 'UPDATE', 'product', 525, 'Updated product BLUEBERRY 20 X 500G', '::1', '2026-11-21 14:19:46'),
(447, 1, 'UPDATE', 'product', 526, 'Updated product SPINACH BALL 20 X 500G', '::1', '2026-11-21 14:20:05'),
(448, 1, 'UPDATE', 'product', 527, 'Updated product ROSTIS WITH ONION TASTE 1 KG', '::1', '2026-11-21 14:20:19'),
(449, 1, 'UPDATE', 'product', 528, 'Updated product RUSTIC POTATO SLICES 2.5KG', '::1', '2026-11-21 14:20:30'),
(450, 1, 'UPDATE', 'product', 529, 'Updated product KOREAN STYLE FISHCAKE', '::1', '2026-11-21 14:20:46'),
(451, 1, 'UPDATE', 'product', 530, 'Updated product FUZHOU', '::1', '2026-11-21 14:21:00'),
(452, 1, 'UPDATE', 'product', 531, 'Updated product FISHBALL WITH SALTED EGG', '::1', '2026-11-21 14:21:22'),
(453, 1, 'UPDATE', 'product', 534, 'Updated product POTATO FLAKES 10X1KG', '::1', '2026-11-21 14:23:51'),
(454, 1, 'UPDATE', 'product', 535, 'Updated product NATURAL CUT ONION RING', '::1', '2026-11-21 14:24:11'),
(455, 1, 'UPDATE', 'product', 536, 'Updated product BREADED JALAPENO WITH CHEESE', '::1', '2026-11-21 14:24:38'),
(456, 1, 'UPDATE', 'product', 537, 'Updated product BATTERED ONION RING', '::1', '2026-11-21 14:24:55'),
(457, 1, 'UPDATE', 'product', 538, 'Updated product BREADER MOZZARELLA CHEESE', '::1', '2026-11-21 14:25:06'),
(458, 1, 'UPDATE', 'product', 539, 'Updated product SQUID INK CALAMARI RING', '::1', '2026-11-21 14:25:17'),
(459, 1, 'UPDATE', 'product', 541, 'Updated product CHICKEN POPPIN\' BITES 500G', '::1', '2026-11-21 14:25:30'),
(460, 1, 'UPDATE', 'product', 542, 'Updated product CHICKEN BREAST CHUNKS 1KG', '::1', '2026-11-21 14:25:40'),
(461, 1, 'UPDATE', 'product', 543, 'Updated product SHREDDED CHICKEN 1KG', '::1', '2026-11-21 14:25:48'),
(462, 1, 'UPDATE', 'product', 544, 'Updated product MIXED VEGGIES 10X1KG', '::1', '2026-11-21 14:25:56'),
(463, 1, 'UPDATE', 'product', 546, 'Updated product CHICKEN SHREDDED 250G X 40', '::1', '2026-11-21 14:26:12'),
(464, 1, 'UPDATE', 'product', 547, 'Updated product CHICKEN CHUNKS 250G X 40', '::1', '2026-11-21 14:26:21'),
(465, 1, 'UPDATE', 'product', 548, 'Updated product CHICKEN POPPIN\' BITES 200G X 25', '::1', '2026-11-21 14:26:30'),
(466, 1, 'UPDATE', 'product', 549, 'Updated product CLASSIC FRIED CHICKEN 600G X 16', '::1', '2026-11-21 14:26:42'),
(467, 1, 'UPDATE', 'product', 550, 'Updated product GRILLED TENDER CHUNKS 200GX25', '::1', '2026-11-21 14:26:54'),
(468, 1, 'UPDATE', 'product', 553, 'Updated product GC GARLICKY ADOBO 200GX40', '::1', '2026-11-21 14:27:20'),
(469, 1, 'UPDATE', 'product', 554, 'Updated product GC HERB SALAD 100GX50', '::1', '2026-11-21 14:27:31'),
(470, 1, 'UPDATE', 'product', 555, 'Updated product GC HERITAGE CHICKEN 200X40', '::1', '2026-11-21 14:27:42'),
(471, 1, 'UPDATE', 'product', 556, 'Updated product GC PANDAN CHICKEN 240GX40', '::1', '2026-11-21 14:27:55'),
(472, 1, 'UPDATE', 'product', 557, 'Updated product GC PAPER WRAPPED CHICKEN 240GX40', '::1', '2026-11-21 14:28:09'),
(473, 1, 'UPDATE', 'product', 557, 'Updated product GC PAPER WRAPPED CHICKEN 240GX40', '::1', '2026-11-21 14:28:15'),
(474, 1, 'UPDATE', 'product', 558, 'Updated product GC HAINANESE 190g x48', '::1', '2026-11-21 14:28:29'),
(475, 1, 'UPDATE', 'product', 559, 'Updated product BTS BUFFALO MIDDLE WINGS 24X300G', '::1', '2026-11-21 14:28:41'),
(476, 1, 'UPDATE', 'product', 560, 'Updated product BTS NEW ORLEANS MIDDLE WING 24X300G', '::1', '2026-11-21 14:28:53'),
(477, 1, 'UPDATE', 'product', 561, 'Updated product GC GRILLED BBQ MD 300GX24', '::1', '2026-11-21 14:29:04'),
(478, 1, 'UPDATE', 'product', 562, 'Updated product GC GARLICKY ADOBO MD 300G X 24', '::1', '2026-11-21 14:29:14'),
(479, 1, 'UPDATE', 'product', 563, 'Updated product BTS CRISPY CHICKEN SKIN 24X300G', '::1', '2026-11-21 14:29:24'),
(480, 1, 'UPDATE', 'product', 564, 'Updated product MIXED VEGGIES 2WAY', '::1', '2026-11-21 14:29:34'),
(481, 1, 'CREATE', 'withdrawal', 22, 'Saved withdrawal 2026-101002 with 1 line(s)', '::1', '2026-11-21 14:30:47'),
(482, 1, 'UPDATE', 'product', 504, 'Updated product 10/10 CLASSIC CUT FRIES 1KG', '::1', '2026-11-21 16:05:30'),
(483, 1, 'UPDATE', 'product', 533, 'Updated product 7/7 SHOESTRING 1 KILO NEW PACK', '::1', '2026-11-21 16:05:48'),
(484, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-23 08:14:43'),
(485, 1, 'UPDATE', 'product', 552, 'Updated product 10/10 CRISPY COATED 6X2KG', '::1', '2026-11-23 08:15:43'),
(486, 1, 'UPDATE', 'product', 512, 'Updated product 10/10 STRAIGHTCUT 2KG CHINA', '::1', '2026-11-23 08:15:49'),
(487, 1, 'UPDATE', 'product', 476, 'Updated product 10/10 STRAIGHTCUT SKIN-ON', '::1', '2026-11-23 08:15:55'),
(488, 1, 'UPDATE', 'product', 474, 'Updated product 10/10 STRAIGHTCUT XTRA CRISPY', '::1', '2026-11-23 08:16:11'),
(489, 1, 'UPDATE', 'product', 474, 'Updated product 10/10 STRAIGHTCUT XTRA CRISPY', '::1', '2026-11-23 08:16:21'),
(490, 1, 'UPDATE', 'product', 502, 'Updated product 10/18 STEAK FRIES 2.5KG', '::1', '2026-11-23 08:16:27'),
(491, 1, 'UPDATE', 'product', 545, 'Updated product 12/12 CRINKLE CUT CHINA 10X1KG', '::1', '2026-11-23 08:16:34'),
(492, 1, 'UPDATE', 'product', 540, 'Updated product 13/13 STRAIGHTCUT', '::1', '2026-11-23 08:16:40'),
(493, 1, 'UPDATE', 'product', 472, 'Updated product POTATO NOISETTES', '::1', '2026-11-23 08:19:15'),
(494, 1, 'UPDATE', 'product', 477, 'Updated product 14/14 THICK CUT FRIES', '::1', '2026-11-23 08:19:51'),
(495, 1, 'UPDATE', 'product', 478, 'Updated product 5/5 SKINNY SKIN-ON', '::1', '2026-11-23 08:20:02'),
(496, 1, 'UPDATE', 'product', 479, 'Updated product CRUNCHY HASH BROWN', '::1', '2026-11-23 08:20:09'),
(497, 1, 'UPDATE', 'product', 480, 'Updated product CRUNCHY OVAL HASH BROWN', '::1', '2026-11-23 08:20:51'),
(498, 1, 'UPDATE', 'product', 481, 'Updated product MASHED POTATO', '::1', '2026-11-23 08:21:00'),
(499, 1, 'UPDATE', 'product', 482, 'Updated product SPICY WEDGES', '::1', '2026-11-23 08:21:11'),
(500, 1, 'UPDATE', 'product', 483, 'Updated product POTATO WEDGES', '::1', '2026-11-23 08:21:20'),
(501, 1, 'UPDATE', 'product', 484, 'Updated product CRINKLE CUT', '::1', '2026-11-23 08:21:29'),
(502, 1, 'UPDATE', 'product', 485, 'Updated product FROZEN KERNEL CORN', '::1', '2026-11-23 08:21:37'),
(503, 1, 'UPDATE', 'product', 487, 'Updated product 7/7 SHOESTRING 2 KILO CHINA', '::1', '2026-11-23 08:21:49'),
(504, 1, 'UPDATE', 'product', 489, 'Updated product KDHY 7/7 SHOESTRING 2KG', '::1', '2026-11-23 08:22:03'),
(505, 1, 'UPDATE', 'product', 490, 'Updated product POTATO CRUNCHIES', '::1', '2026-11-23 08:22:32'),
(506, 1, 'UPDATE', 'product', 491, 'Updated product SPICY WEDGES 750G', '::1', '2026-11-23 08:22:41'),
(507, 1, 'UPDATE', 'product', 492, 'Updated product SEA URCHIN 190G X 40', '::1', '2026-11-23 08:23:00');
INSERT INTO `activity_logs` (`id`, `employee_id`, `action`, `entity_type`, `entity_id`, `details`, `ip_address`, `created_at`) VALUES
(508, 1, 'UPDATE', 'product', 493, 'Updated product SALMON FLAVOURED 175G X 40', '::1', '2026-11-23 08:23:15'),
(509, 1, 'UPDATE', 'product', 494, 'Updated product WHITE FISHBALL 500gx24', '::1', '2026-11-23 08:23:26'),
(510, 1, 'UPDATE', 'product', 496, 'Updated product FRIED FISH BALL 500gx24', '::1', '2026-11-23 08:23:39'),
(511, 1, 'UPDATE', 'product', 497, 'Updated product JAPANESE FISH TOFU 160gx40', '::1', '2026-11-23 08:23:49'),
(512, 1, 'UPDATE', 'product', 499, 'Updated product CUTTLE FISH BALL W/ SQUID INK 160GX40', '::1', '2026-11-23 08:24:24'),
(513, 1, 'UPDATE', 'product', 503, 'Updated product KRISSPY CRINKLE CUT 1KG', '::1', '2026-11-23 08:24:51'),
(514, 1, 'UPDATE', 'product', 506, 'Updated product SAVEMORE 1KG', '::1', '2026-11-23 08:25:07'),
(515, 1, 'UPDATE', 'product', 507, 'Updated product SAVEMORE 2KG', '::1', '2026-11-23 08:25:19'),
(516, 1, 'UPDATE', 'product', 508, 'Updated product MIXED VEGGIES 20x500g', '::1', '2026-11-23 08:25:30'),
(517, 1, 'UPDATE', 'product', 509, 'Updated product CALIFORNIA MIXED', '::1', '2026-11-23 08:25:37'),
(518, 1, 'UPDATE', 'product', 513, 'Updated product POTATO NOISETTES 750G', '::1', '2026-11-23 08:26:08'),
(519, 1, 'UPDATE', 'product', 514, 'Updated product POTATO CROQUETTES 750G', '::1', '2026-11-23 08:26:14'),
(520, 1, 'UPDATE', 'product', 515, 'Updated product HASH BROWN MINI 4 X 2.5 KG', '::1', '2026-11-23 08:26:22'),
(521, 1, 'UPDATE', 'product', 516, 'Updated product 7/7 THINCUT SHOESTRING 24x400g', '::1', '2026-11-23 08:26:37'),
(522, 1, 'UPDATE', 'product', 518, 'Updated product FROZEN STRAWBERRY', '::1', '2026-11-23 08:26:54'),
(523, 1, 'UPDATE', 'product', 519, 'Updated product BEEF BALL W/ MOZZA 300g', '::1', '2026-11-23 08:47:54'),
(524, 1, 'UPDATE', 'product', 520, 'Updated product PRAWN FLAVOURED BALL', '::1', '2026-11-23 08:48:26'),
(525, 1, 'UPDATE', 'product', 521, 'Updated product JUMBO FISH BEAN CURD 350g', '::1', '2026-11-23 08:48:38'),
(526, 1, 'UPDATE', 'product', 525, 'Updated product BLUEBERRY 20 X 500G', '::1', '2026-11-23 08:48:53'),
(527, 1, 'UPDATE', 'product', 526, 'Updated product SPINACH BALL 20 X 500G', '::1', '2026-11-23 08:49:00'),
(528, 1, 'UPDATE', 'product', 527, 'Updated product ROSTIS WITH ONION TASTE 1 KG', '::1', '2026-11-23 08:49:08'),
(529, 1, 'UPDATE', 'product', 528, 'Updated product RUSTIC POTATO SLICES 2.5KG', '::1', '2026-11-23 08:49:16'),
(530, 1, 'UPDATE', 'product', 529, 'Updated product KOREAN STYLE FISHCAKE', '::1', '2026-11-23 08:51:41'),
(531, 1, 'UPDATE', 'product', 530, 'Updated product FUZHOU', '::1', '2026-11-23 08:51:50'),
(532, 1, 'UPDATE', 'product', 531, 'Updated product FISHBALL WITH SALTED EGG', '::1', '2026-11-23 08:52:03'),
(533, 1, 'UPDATE', 'product', 534, 'Updated product POTATO FLAKES 10X1KG', '::1', '2026-11-23 08:53:50'),
(534, 1, 'UPDATE', 'product', 504, 'Updated product 10/10 CLASSIC CUT FRIES 1KG', '::1', '2026-11-23 08:54:09'),
(535, 1, 'UPDATE', 'product', 535, 'Updated product NATURAL CUT ONION RING', '::1', '2026-11-23 08:54:20'),
(536, 1, 'UPDATE', 'product', 536, 'Updated product BREADED JALAPENO WITH CHEESE', '::1', '2026-11-23 08:54:27'),
(537, 1, 'UPDATE', 'product', 537, 'Updated product BATTERED ONION RING', '::1', '2026-11-23 08:54:35'),
(538, 1, 'UPDATE', 'product', 538, 'Updated product BREADER MOZZARELLA CHEESE', '::1', '2026-11-23 08:54:41'),
(539, 1, 'UPDATE', 'product', 539, 'Updated product SQUID INK CALAMARI RING', '::1', '2026-11-23 08:54:49'),
(540, 1, 'UPDATE', 'product', 541, 'Updated product CHICKEN POPPIN\' BITES 500G', '::1', '2026-11-23 08:55:00'),
(541, 1, 'UPDATE', 'product', 542, 'Updated product CHICKEN BREAST CHUNKS 1KG', '::1', '2026-11-23 08:55:06'),
(542, 1, 'UPDATE', 'product', 543, 'Updated product SHREDDED CHICKEN 1KG', '::1', '2026-11-23 08:55:14'),
(543, 1, 'UPDATE', 'product', 544, 'Updated product MIXED VEGGIES 10X1KG', '::1', '2026-11-23 08:55:20'),
(544, 1, 'UPDATE', 'product', 546, 'Updated product CHICKEN SHREDDED 250G X 40', '::1', '2026-11-23 08:55:33'),
(545, 1, 'UPDATE', 'product', 547, 'Updated product CHICKEN CHUNKS 250G X 40', '::1', '2026-11-23 08:55:41'),
(546, 1, 'UPDATE', 'product', 548, 'Updated product CHICKEN POPPIN\' BITES 200G X 25', '::1', '2026-11-23 08:55:47'),
(547, 1, 'UPDATE', 'product', 549, 'Updated product CLASSIC FRIED CHICKEN 600G X 16', '::1', '2026-11-23 08:55:54'),
(548, 1, 'UPDATE', 'product', 550, 'Updated product GRILLED TENDER CHUNKS 200GX25', '::1', '2026-11-23 08:56:03'),
(549, 1, 'UPDATE', 'product', 551, 'Updated product 7/7 CRISPY COATED 6X2KG', '::1', '2026-11-23 08:56:11'),
(550, 1, 'UPDATE', 'product', 553, 'Updated product GC GARLICKY ADOBO 200GX40', '::1', '2026-11-23 08:56:22'),
(551, 1, 'UPDATE', 'product', 554, 'Updated product GC HERB SALAD 100GX50', '::1', '2026-11-23 08:56:28'),
(552, 1, 'UPDATE', 'product', 555, 'Updated product GC HERITAGE CHICKEN 200X40', '::1', '2026-11-23 08:56:34'),
(553, 1, 'UPDATE', 'product', 556, 'Updated product GC PANDAN CHICKEN 240GX40', '::1', '2026-11-23 08:56:41'),
(554, 1, 'UPDATE', 'product', 557, 'Updated product GC PAPER WRAPPED CHICKEN 240GX40', '::1', '2026-11-23 08:57:00'),
(555, 1, 'UPDATE', 'product', 558, 'Updated product GC HAINANESE 190g x48', '::1', '2026-11-23 08:57:08'),
(556, 1, 'UPDATE', 'product', 559, 'Updated product BTS BUFFALO MIDDLE WINGS 24X300G', '::1', '2026-11-23 08:57:16'),
(557, 1, 'UPDATE', 'product', 560, 'Updated product BTS NEW ORLEANS MIDDLE WING 24X300G', '::1', '2026-11-23 08:57:25'),
(558, 1, 'UPDATE', 'product', 561, 'Updated product GC GRILLED BBQ MD 300GX24', '::1', '2026-11-23 08:57:32'),
(559, 1, 'UPDATE', 'product', 562, 'Updated product GC GARLICKY ADOBO MD 300G X 24', '::1', '2026-11-23 08:57:39'),
(560, 1, 'UPDATE', 'product', 563, 'Updated product BTS CRISPY CHICKEN SKIN 24X300G', '::1', '2026-11-23 08:57:47'),
(561, 1, 'UPDATE', 'product', 564, 'Updated product MIXED VEGGIES 2WAY', '::1', '2026-11-23 08:57:53'),
(562, 1, 'CREATE', 'withdrawal', 23, 'Saved withdrawal 2026-101002 with 1 line(s)', '::1', '2026-11-23 09:08:30'),
(563, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-23 09:59:53'),
(564, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-23 09:59:58'),
(565, 1, 'CREATE', 'withdrawal', 24, 'Saved withdrawal 2026-101003 with 1 line(s)', '::1', '2026-11-23 10:45:58'),
(566, 1, 'UPDATE', 'withdrawal', 24, 'Saved withdrawal 2026-101003 with 1 line(s)', '::1', '2026-11-23 10:49:54'),
(567, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-11-23 11:32:37'),
(568, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-23 11:32:46'),
(569, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-23 15:32:07'),
(570, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-24 09:11:12'),
(571, 1, 'UPDATE', 'product', 504, 'Updated product 10/10 CLASSIC CUT FRIES 1KG', '::1', '2026-11-24 09:58:23'),
(572, 1, 'UPDATE', 'product', 552, 'Updated product 10/10 CRISPY COATED 6X2KG', '::1', '2026-11-24 09:58:40'),
(573, 1, 'UPDATE', 'product', 512, 'Updated product 10/10 STRAIGHTCUT 2KG CHINA', '::1', '2026-11-24 09:58:49'),
(574, 1, 'UPDATE', 'product', 476, 'Updated product 10/10 STRAIGHTCUT SKIN-ON', '::1', '2026-11-24 09:58:54'),
(575, 1, 'UPDATE', 'product', 472, 'Updated product POTATO NOISETTES', '::1', '2026-11-24 09:59:50'),
(576, 1, 'UPDATE', 'product', 474, 'Updated product 10/10 STRAIGHTCUT XTRA CRISPY', '::1', '2026-11-24 09:59:59'),
(577, 1, 'UPDATE', 'product', 509, 'Updated product CALIFORNIA MIXED', '::1', '2026-11-24 10:02:29'),
(578, 1, 'UPDATE', 'product', 510, 'Updated product MIXED BERRIES', '::1', '2026-11-24 10:02:38'),
(579, 1, 'UPDATE', 'product', 544, 'Updated product MIXED VEGGIES 10X1KG', '::1', '2026-11-24 10:02:46'),
(580, 1, 'UPDATE', 'product', 508, 'Updated product MIXED VEGGIES 20x500g', '::1', '2026-11-24 10:02:57'),
(581, 1, 'UPDATE', 'product', 564, 'Updated product MIXED VEGGIES 2WAY', '::1', '2026-11-24 10:03:05'),
(582, 1, 'CREATE', 'withdrawal', 25, 'Saved withdrawal 2026-101004 with 2 line(s)', '::1', '2026-11-24 10:04:29'),
(583, 1, 'SAVE_DRAFT', 'invoice', 21, 'Saved invoice draft for 2026-101004 with 2 line(s)', '::1', '2026-11-24 10:05:04'),
(584, 1, 'SAVE_DRAFT', 'invoice', 21, 'Saved invoice draft for 2026-101004 with 2 line(s)', '::1', '2026-11-24 10:59:30'),
(585, 2, 'LOGIN', 'employee', 2, 'Successful login', '::1', '2026-11-24 13:36:36'),
(586, 2, 'LOGOUT', 'employee', 2, 'User signed out', '::1', '2026-11-24 13:37:47'),
(587, 1, 'CREATE', 'withdrawal', 26, 'Saved withdrawal 2026-101005 with 1 line(s)', '::1', '2026-11-24 14:13:23'),
(588, 1, 'UPDATE', 'withdrawal', 26, 'Saved withdrawal 2026-101005 with 2 line(s)', '::1', '2026-11-24 14:13:48'),
(589, 1, 'UPDATE', 'withdrawal', 26, 'Saved withdrawal 2026-101005 with 2 line(s)', '::1', '2026-11-24 14:24:19'),
(590, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-25 08:00:12'),
(591, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-26 09:42:28'),
(592, 2, 'LOGIN', 'employee', 2, 'Successful login', '192.168.1.192', '2026-11-26 10:15:34'),
(593, 2, 'LOGOUT', 'employee', 2, 'User signed out', '192.168.1.192', '2026-11-26 10:16:06'),
(594, 1, 'CREATE', 'withdrawal', 27, 'Saved withdrawal 2026-101006 with 1 line(s)', '::1', '2026-11-26 10:22:01'),
(595, 1, 'SAVE_DRAFT', 'sales_order', 7, 'Saved local Sales Order draft 3000 for withdrawal 2026-101006 with 1 line(s)', '::1', '2026-11-26 10:22:32'),
(596, 1, 'SAVE_DRAFT', 'sales_order', 7, 'Saved local Sales Order draft 3000 for withdrawal 2026-101006 with 1 line(s)', '::1', '2026-11-26 10:25:17'),
(597, 1, 'SAVE_DRAFT', 'invoice', 22, 'Saved invoice draft for 2026-101003 with 1 line(s)', '::1', '2026-11-26 14:22:52'),
(598, 1, 'SAVE_DRAFT', 'invoice', 22, 'Saved invoice draft for 2026-101003 with 1 line(s)', '::1', '2026-11-26 14:23:13'),
(599, 1, 'SAVE_DRAFT', 'invoice', 23, 'Saved invoice draft for 2026-101005 with 2 line(s)', '::1', '2026-11-26 14:34:19'),
(600, 1, 'UPDATE', 'client', 2341, 'Updated client 11 PA Venue Food Ventures Inc. / Bldg A', '::1', '2026-11-26 15:08:58'),
(601, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-27 09:24:27'),
(602, 1, 'CREATE', 'withdrawal', 28, 'Saved withdrawal 2026-101007 with 2 line(s)', '::1', '2026-11-27 09:36:51'),
(603, 1, 'SAVE_DRAFT', 'invoice', 24, 'Saved invoice draft for 2026-101007 with 1 line(s)', '::1', '2026-11-27 09:37:38'),
(604, 1, 'CREATE', 'employee', 4, 'Created employee mfc-allen as Admin', '::1', '2026-11-27 09:41:39'),
(605, 4, 'LOGIN', 'employee', 4, 'Successful login', '192.168.1.45', '2026-11-27 09:42:06'),
(606, 4, 'CREATE', 'client', 2378, 'Created client JEFFREY', '192.168.1.45', '2026-11-27 09:44:06'),
(607, 4, 'UPDATE', 'client', 2378, 'Updated client JEFFREY DE LOS SANTOS', '192.168.1.45', '2026-11-27 09:44:30'),
(608, 4, 'CREATE', 'withdrawal', 29, 'Saved withdrawal 2026-102569 with 1 line(s)', '192.168.1.45', '2026-11-27 09:45:14'),
(609, 1, 'SAVE_DRAFT', 'invoice', 25, 'Saved invoice draft for 2026-102569 with 1 line(s)', '::1', '2026-11-27 09:57:22'),
(610, 1, 'SAVE_DRAFT', 'invoice', 25, 'Saved invoice draft for 2026-102569 with 1 line(s)', '::1', '2026-11-27 10:03:26'),
(611, 4, 'LOGIN', 'employee', 4, 'Successful login', '::1', '2026-11-27 10:33:17'),
(612, 4, 'LOGOUT', 'employee', 4, 'User signed out', '::1', '2026-11-27 10:33:44'),
(613, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-27 10:33:57'),
(614, 4, 'LOGIN', 'employee', 4, 'Successful login', '::1', '2026-11-27 10:35:48'),
(615, 4, 'LOGOUT', 'employee', 4, 'User signed out', '::1', '2026-11-27 10:41:10'),
(616, 4, 'CREATE', 'withdrawal', 30, 'Saved withdrawal 2026-102570 with 2 line(s)', '192.168.1.45', '2026-11-27 11:06:55'),
(617, 4, 'UPDATE', 'withdrawal', 30, 'Saved withdrawal 2026-102570 with 2 line(s)', '192.168.1.45', '2026-11-27 11:07:59'),
(618, 4, 'CREATE', 'withdrawal', 31, 'Saved withdrawal 2026-102571 with 1 line(s)', '192.168.1.45', '2026-11-27 11:10:00'),
(619, 4, 'CREATE', 'withdrawal', 32, 'Saved withdrawal 2026-102572 with 3 line(s)', '192.168.1.45', '2026-11-27 11:12:11'),
(620, 4, 'CREATE', 'withdrawal', 33, 'Saved withdrawal 2026-102573 with 3 line(s)', '192.168.1.45', '2026-11-27 11:13:53'),
(621, 4, 'CREATE', 'withdrawal', 34, 'Saved withdrawal 2026-102574 with 3 line(s)', '192.168.1.45', '2026-11-27 11:15:33'),
(622, 4, 'CREATE', 'withdrawal', 35, 'Saved withdrawal 2026-102575 with 3 line(s)', '192.168.1.45', '2026-11-27 11:16:48'),
(623, 4, 'CREATE', 'withdrawal', 36, 'Saved withdrawal 2026-102576 with 3 line(s)', '192.168.1.45', '2026-11-27 11:17:43'),
(624, 4, 'CREATE', 'withdrawal', 37, 'Saved withdrawal 2026-102577 with 3 line(s)', '192.168.1.45', '2026-11-27 11:18:45'),
(625, 4, 'CREATE', 'withdrawal', 38, 'Saved withdrawal 2026-102578 with 3 line(s)', '192.168.1.45', '2026-11-27 11:23:42'),
(626, 4, 'CREATE', 'withdrawal', 39, 'Saved withdrawal 2026-102579 with 2 line(s)', '192.168.1.45', '2026-11-27 11:25:35'),
(627, 4, 'CREATE', 'withdrawal', 40, 'Saved withdrawal 2026-102580 with 3 line(s)', '192.168.1.45', '2026-11-27 11:26:58'),
(628, 4, 'UPDATE', 'withdrawal', 40, 'Saved withdrawal 2026-102580 with 3 line(s)', '192.168.1.45', '2026-11-27 11:27:20'),
(629, 4, 'CREATE', 'withdrawal', 41, 'Saved withdrawal 2026-102581 with 2 line(s)', '192.168.1.45', '2026-11-27 11:28:38'),
(630, 4, 'CREATE', 'withdrawal', 42, 'Saved withdrawal 2026-102582 with 3 line(s)', '192.168.1.45', '2026-11-27 11:30:30'),
(631, 4, 'CREATE', 'withdrawal', 43, 'Saved withdrawal 2026-102583 with 1 line(s)', '192.168.1.45', '2026-11-27 11:31:21'),
(632, 4, 'CREATE', 'withdrawal', 44, 'Saved withdrawal 2026-102584 with 3 line(s)', '192.168.1.45', '2026-11-27 11:32:48'),
(633, 4, 'CREATE', 'withdrawal', 45, 'Saved withdrawal 2026-102585 with 3 line(s)', '192.168.1.45', '2026-11-27 11:33:54'),
(634, 4, 'CREATE', 'withdrawal', 46, 'Saved withdrawal 2026-102586 with 3 line(s)', '192.168.1.45', '2026-11-27 11:35:13'),
(635, 4, 'CREATE', 'withdrawal', 47, 'Saved withdrawal 2026-102587 with 3 line(s)', '192.168.1.45', '2026-11-27 11:36:19'),
(636, 4, 'CREATE', 'withdrawal', 48, 'Saved withdrawal 2026-102588 with 1 line(s)', '192.168.1.45', '2026-11-27 11:37:03'),
(637, 4, 'CREATE', 'withdrawal', 49, 'Saved withdrawal 2026-102589 with 2 line(s)', '192.168.1.45', '2026-11-27 11:39:33'),
(638, 4, 'CREATE', 'withdrawal', 50, 'Saved withdrawal 2026-102590 with 3 line(s)', '192.168.1.45', '2026-11-27 11:40:33'),
(639, 4, 'CREATE', 'withdrawal', 51, 'Saved withdrawal 2026-102591 with 3 line(s)', '192.168.1.45', '2026-11-27 11:42:13'),
(640, 4, 'CREATE', 'withdrawal', 52, 'Saved withdrawal 2026-102592 with 3 line(s)', '192.168.1.45', '2026-11-27 11:43:39'),
(641, 4, 'CREATE', 'withdrawal', 53, 'Saved withdrawal 2026-102593 with 3 line(s)', '192.168.1.45', '2026-11-27 11:45:58'),
(642, 4, 'CREATE', 'withdrawal', 54, 'Saved withdrawal 2026-102594 with 3 line(s)', '192.168.1.45', '2026-11-27 11:47:33'),
(643, 4, 'CREATE', 'withdrawal', 55, 'Saved withdrawal 2026-102595 with 3 line(s)', '192.168.1.45', '2026-11-27 11:48:57'),
(644, 4, 'CREATE', 'withdrawal', 56, 'Saved withdrawal 2026-102596 with 3 line(s)', '192.168.1.45', '2026-11-27 11:50:00'),
(645, 4, 'CREATE', 'withdrawal', 57, 'Saved withdrawal 2026-102597 with 3 line(s)', '192.168.1.45', '2026-11-27 11:50:54'),
(646, 4, 'CREATE', 'withdrawal', 58, 'Saved withdrawal 2026-102598 with 2 line(s)', '192.168.1.45', '2026-11-27 11:53:00'),
(647, 4, 'CREATE', 'withdrawal', 59, 'Saved withdrawal 2026-102599 with 3 line(s)', '192.168.1.45', '2026-11-27 11:55:21'),
(648, 4, 'CREATE', 'withdrawal', 60, 'Saved withdrawal 2026-102600 with 1 line(s)', '192.168.1.45', '2026-11-27 12:00:31'),
(649, 4, 'CREATE', 'client', 2379, 'Created client DURABUILD', '192.168.1.45', '2026-11-27 12:12:04'),
(650, 4, 'CREATE', 'withdrawal', 61, 'Saved withdrawal 2026-102601 with 2 line(s)', '192.168.1.45', '2026-11-27 12:13:24'),
(651, 4, 'UPDATE', 'withdrawal', 60, 'Saved withdrawal 2026-102600 with 1 line(s)', '192.168.1.45', '2026-11-27 12:21:59'),
(652, 4, 'CREATE', 'withdrawal', 62, 'Saved withdrawal 2026-102602 with 3 line(s)', '192.168.1.45', '2026-11-27 12:34:48'),
(653, 4, 'UPDATE', 'withdrawal', 62, 'Saved withdrawal 2026-102602 with 3 line(s)', '192.168.1.45', '2026-11-27 12:35:38'),
(654, 4, 'CREATE', 'withdrawal', 63, 'Saved withdrawal 2026-102603 with 2 line(s)', '192.168.1.45', '2026-11-27 12:37:05'),
(655, 1, 'SAVE_DRAFT', 'invoice', 27, 'Saved invoice draft for 2026-102601 with 2 line(s)', '::1', '2026-11-27 12:38:12'),
(656, 4, 'CREATE', 'withdrawal', 64, 'Saved withdrawal 2026-102604 with 3 line(s)', '192.168.1.45', '2026-11-27 12:38:42'),
(657, 4, 'CREATE', 'withdrawal', 65, 'Saved withdrawal 2026-102605 with 8 line(s)', '192.168.1.45', '2026-11-27 12:56:04'),
(658, 4, 'CREATE', 'withdrawal', 66, 'Saved withdrawal 2026-102606 with 1 line(s)', '192.168.1.45', '2026-11-27 13:29:38'),
(659, 4, 'CREATE', 'withdrawal', 67, 'Saved withdrawal 2026-102607 with 3 line(s)', '192.168.1.45', '2026-11-27 13:31:44'),
(660, 4, 'CREATE', 'withdrawal', 68, 'Saved withdrawal 2026-102608 with 1 line(s)', '192.168.1.45', '2026-11-27 13:56:03'),
(661, 4, 'CREATE', 'withdrawal', 69, 'Saved withdrawal 2026-102609 with 1 line(s)', '192.168.1.45', '2026-11-27 14:12:27'),
(662, 4, 'CREATE', 'withdrawal', 70, 'Saved withdrawal 2026-102610 with 1 line(s)', '192.168.1.45', '2026-11-27 14:13:30'),
(663, 4, 'UPDATE', 'withdrawal', 70, 'Saved withdrawal 2026-102610 with 1 line(s)', '192.168.1.45', '2026-11-27 14:13:35'),
(664, 1, 'SAVE_DRAFT', 'invoice', 28, 'Saved invoice draft for 2026-102606 with 1 line(s)', '::1', '2026-11-27 14:21:06'),
(665, 4, 'CREATE', 'withdrawal', 71, 'Saved withdrawal 2026-102611 with 2 line(s)', '192.168.1.45', '2026-11-27 14:57:25'),
(666, 4, 'CREATE', 'withdrawal', 72, 'Saved withdrawal 2026-102612 with 3 line(s)', '192.168.1.45', '2026-11-27 15:21:50'),
(667, 4, 'UPDATE', 'withdrawal', 72, 'Saved withdrawal 2026-102612 with 3 line(s)', '192.168.1.45', '2026-11-27 15:21:54'),
(668, 4, 'CREATE', 'withdrawal', 73, 'Saved withdrawal 2026-102613 with 2 line(s)', '192.168.1.45', '2026-11-27 15:23:41'),
(669, 4, 'CREATE', 'withdrawal', 74, 'Saved withdrawal 2026-102614 with 1 line(s)', '192.168.1.45', '2026-11-27 15:24:16'),
(670, 4, 'CREATE', 'withdrawal', 75, 'Saved withdrawal 2026-102615 with 1 line(s)', '192.168.1.45', '2026-11-27 15:25:06'),
(671, 4, 'UPDATE', 'withdrawal', 75, 'Saved withdrawal 2026-102615 with 1 line(s)', '192.168.1.45', '2026-11-27 15:25:11'),
(672, 4, 'CREATE', 'withdrawal', 76, 'Saved withdrawal 2026-102616 with 2 line(s)', '192.168.1.45', '2026-11-27 15:25:51'),
(673, 4, 'CREATE', 'withdrawal', 77, 'Saved withdrawal 2026-102617 with 1 line(s)', '192.168.1.45', '2026-11-27 15:26:37'),
(674, 1, 'SAVE_DRAFT', 'invoice', 29, 'Saved invoice draft for 2026-102610 with 1 line(s)', '::1', '2026-11-27 15:28:37'),
(675, 1, 'SAVE_DRAFT', 'invoice', 30, 'Saved invoice draft for 2026-102611 with 2 line(s)', '::1', '2026-11-27 15:33:28'),
(676, 4, 'CREATE', 'withdrawal', 78, 'Saved withdrawal 2026-102618 with 3 line(s)', '192.168.1.45', '2026-11-27 15:34:14'),
(677, 1, 'SAVE_DRAFT', 'invoice', 31, 'Saved invoice draft for 2026-102612 with 3 line(s)', '::1', '2026-11-27 15:35:51'),
(678, 1, 'SAVE_DRAFT', 'invoice', 31, 'Saved invoice draft for 2026-102612 with 3 line(s)', '::1', '2026-11-27 15:36:14'),
(679, 1, 'SAVE_DRAFT', 'invoice', 31, 'Saved invoice draft for 2026-102612 with 3 line(s)', '::1', '2026-11-27 15:36:44'),
(680, 1, 'SAVE_DRAFT', 'invoice', 32, 'Saved invoice draft for 2026-102613 with 2 line(s)', '::1', '2026-11-27 15:38:30'),
(681, 4, 'CREATE', 'withdrawal', 79, 'Saved withdrawal 2026-102619 with 2 line(s)', '192.168.1.45', '2026-11-27 15:38:55'),
(682, 1, 'SAVE_DRAFT', 'invoice', 33, 'Saved invoice draft for 2026-102614 with 1 line(s)', '::1', '2026-11-27 15:40:36'),
(683, 1, 'SAVE_DRAFT', 'invoice', 33, 'Saved invoice draft for 2026-102614 with 1 line(s)', '::1', '2026-11-27 15:41:05'),
(684, 1, 'SAVE_DRAFT', 'invoice', 33, 'Saved invoice draft for 2026-102614 with 1 line(s)', '::1', '2026-11-27 15:41:19'),
(685, 4, 'CREATE', 'withdrawal', 80, 'Saved withdrawal 2026-102620 with 2 line(s)', '192.168.1.45', '2026-11-27 15:42:37'),
(686, 4, 'UPDATE', 'withdrawal', 80, 'Saved withdrawal 2026-102620 with 2 line(s)', '192.168.1.45', '2026-11-27 15:42:42'),
(687, 1, 'SAVE_DRAFT', 'invoice', 34, 'Saved invoice draft for 2026-102615 with 1 line(s)', '::1', '2026-11-27 15:47:45'),
(688, 1, 'SAVE_DRAFT', 'invoice', 35, 'Saved invoice draft for 2026-102616 with 2 line(s)', '::1', '2026-11-27 15:48:29'),
(689, 4, 'CREATE', 'withdrawal', 81, 'Saved withdrawal 2026-102621 with 6 line(s)', '192.168.1.45', '2026-11-27 15:48:33'),
(690, 4, 'UPDATE', 'withdrawal', 81, 'Saved withdrawal 2026-102621 with 6 line(s)', '192.168.1.45', '2026-11-27 15:48:59'),
(691, 4, 'CREATE', 'withdrawal', 82, 'Saved withdrawal 2026-102622 with 3 line(s)', '192.168.1.45', '2026-11-27 15:50:30'),
(692, 4, 'CREATE', 'withdrawal', 83, 'Saved withdrawal 2026-102623 with 2 line(s)', '192.168.1.45', '2026-11-27 15:52:36'),
(693, 4, 'CREATE', 'withdrawal', 84, 'Saved withdrawal 2026-102624 with 2 line(s)', '192.168.1.45', '2026-11-27 15:54:32'),
(694, 4, 'CREATE', 'withdrawal', 85, 'Saved withdrawal 2026-102625 with 2 line(s)', '192.168.1.45', '2026-11-27 15:56:35'),
(695, 1, 'SAVE_DRAFT', 'invoice', 37, 'Saved invoice draft for 2026-102619 with 1 line(s)', '::1', '2026-11-27 15:59:54'),
(696, 1, 'SAVE_DRAFT', 'invoice', 37, 'Saved invoice draft for 2026-102619 with 1 line(s)', '::1', '2026-11-27 16:00:16'),
(697, 4, 'CREATE', 'client', 2382, 'Created client MAM LESLIE', '192.168.1.45', '2026-11-27 16:01:26'),
(698, 4, 'CREATE', 'withdrawal', 86, 'Saved withdrawal 2026-102626 with 1 line(s)', '192.168.1.45', '2026-11-27 16:02:21'),
(699, 4, 'CREATE', 'withdrawal', 87, 'Saved withdrawal 2026-102627 with 1 line(s)', '192.168.1.45', '2026-11-27 16:04:11'),
(700, 4, 'UPDATE', 'withdrawal', 87, 'Saved withdrawal 2026-102627 with 1 line(s)', '192.168.1.45', '2026-11-27 16:04:21'),
(701, 4, 'UPDATE', 'withdrawal', 87, 'Saved withdrawal 2026-102627 with 1 line(s)', '192.168.1.45', '2026-11-27 16:04:27'),
(702, 4, 'CREATE', 'withdrawal', 88, 'Saved withdrawal 2026-102628 with 1 line(s)', '192.168.1.45', '2026-11-27 16:05:36'),
(703, 4, 'CREATE', 'withdrawal', 89, 'Saved withdrawal 2026-102629 with 1 line(s)', '192.168.1.45', '2026-11-27 16:08:57'),
(704, 4, 'CREATE', 'client', 2383, 'Created client ALVIC STORE', '192.168.1.45', '2026-11-27 16:09:51'),
(705, 4, 'CREATE', 'withdrawal', 90, 'Saved withdrawal 2026-102630 with 2 line(s)', '192.168.1.45', '2026-11-27 16:11:05'),
(706, 4, 'CREATE', 'withdrawal', 91, 'Saved withdrawal 2026-102631 with 2 line(s)', '192.168.1.45', '2026-11-27 16:12:07'),
(707, 4, 'CREATE', 'withdrawal', 92, 'Saved withdrawal 2026-102632 with 2 line(s)', '192.168.1.45', '2026-11-27 16:13:03'),
(708, 4, 'CREATE', 'withdrawal', 93, 'Saved withdrawal 2026-102633 with 1 line(s)', '192.168.1.45', '2026-11-27 16:13:36'),
(709, 4, 'CREATE', 'withdrawal', 94, 'Saved withdrawal 2026-102634 with 2 line(s)', '192.168.1.45', '2026-11-27 16:14:30'),
(710, 4, 'CREATE', 'withdrawal', 95, 'Saved withdrawal 2026-102635 with 2 line(s)', '192.168.1.45', '2026-11-27 16:15:55'),
(711, 4, 'CREATE', 'withdrawal', 96, 'Saved withdrawal 2026-102636 with 3 line(s)', '192.168.1.45', '2026-11-27 16:18:14'),
(712, 4, 'CREATE', 'withdrawal', 97, 'Saved withdrawal 2026-102637 with 2 line(s)', '192.168.1.45', '2026-11-27 16:20:07'),
(713, 4, 'CREATE', 'withdrawal', 98, 'Saved withdrawal 2026-102638 with 2 line(s)', '192.168.1.45', '2026-11-27 16:21:11'),
(714, 4, 'CREATE', 'withdrawal', 99, 'Saved withdrawal 2026-102639 with 3 line(s)', '192.168.1.45', '2026-11-27 16:35:40'),
(715, 4, 'CREATE', 'withdrawal', 100, 'Saved withdrawal 2026-102640 with 2 line(s)', '192.168.1.45', '2026-11-27 16:40:02'),
(716, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-11-28 12:54:35'),
(717, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-12-01 09:41:16'),
(718, 4, 'LOGIN', 'employee', 4, 'Successful login', '192.168.1.45', '2026-12-01 09:52:27'),
(719, 4, 'CREATE', 'withdrawal', 101, 'Saved withdrawal 2026-102641 with 2 line(s)', '192.168.1.45', '2026-12-01 09:55:37'),
(720, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-12-01 10:09:08'),
(721, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-12-01 10:41:10'),
(722, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-12-01 10:41:18'),
(723, 1, 'CREATE', 'product', 571, 'Created product asdf', '::1', '2026-12-01 11:10:39'),
(724, 1, 'DELETE', 'product', 571, 'Permanently deleted unused product', '::1', '2026-12-01 11:11:02'),
(725, 1, 'CREATE', 'withdrawal', 102, 'Saved withdrawal 2026-102642 with 1 line(s)', '::1', '2026-12-01 11:22:24'),
(726, 1, 'DEACTIVATE', 'site', 7, 'Updated site Toplis Logistics Inc', '::1', '2026-12-01 11:35:06'),
(727, 1, 'SAVE_DRAFT', 'invoice', 34, 'Saved invoice draft for 2026-102615 with 1 line(s)', '::1', '2026-12-01 11:40:40'),
(728, 1, 'UPDATE', 'product', 575, 'Updated product GC KOREAN BOKKI SKEWERS 150GX40', '::1', '2026-12-01 13:00:55'),
(729, 1, 'UPDATE', 'product', 574, 'Updated product GC JAVA BBQ SKEWERS 150GX40', '::1', '2026-12-01 13:01:49'),
(730, 1, 'UPDATE', 'product', 576, 'Updated product GC MALA CHICKEN SKEWERS 150GX40', '::1', '2026-12-01 13:02:29'),
(731, 1, 'UPDATE', 'product', 577, 'Updated product GC MEDITERRANEAN SKEWERS 150GX40', '::1', '2026-12-01 13:03:33'),
(732, 1, 'UPDATE', 'product', 572, 'Updated product GC CHICKEN SATAY SKEWERS 150GX40', '::1', '2026-12-01 13:04:09'),
(733, 1, 'UPDATE', 'product', 573, 'Updated product GC JAPANESE TERAYAKI SKEWERS 150GX40', '::1', '2026-12-01 13:05:32'),
(734, 1, 'CREATE', 'withdrawal', 103, 'Saved withdrawal 2026-102642 with 3 line(s)', '::1', '2026-12-01 13:09:39'),
(735, 1, 'UPDATE', 'withdrawal', 103, 'Saved withdrawal 2026-102642 with 3 line(s)', '::1', '2026-12-01 13:11:54'),
(736, 4, 'CREATE', 'withdrawal', 104, 'Saved withdrawal 2026-102637 with 1 line(s)', '192.168.1.45', '2026-12-01 13:36:29'),
(737, 4, 'CREATE', 'withdrawal', 105, 'Saved withdrawal 2026-102638 with 1 line(s)', '192.168.1.45', '2026-12-01 13:37:08'),
(738, 4, 'CREATE', 'withdrawal', 106, 'Saved withdrawal 2026-102639 with 1 line(s)', '192.168.1.45', '2026-12-01 13:38:56'),
(739, 4, 'CREATE', 'withdrawal', 107, 'Saved withdrawal 2026-102640 with 2 line(s)', '192.168.1.45', '2026-12-01 13:40:52'),
(740, 4, 'UPDATE', 'withdrawal', 107, 'Saved withdrawal 2026-102640 with 2 line(s)', '192.168.1.45', '2026-12-01 13:41:35'),
(741, 4, 'UPDATE', 'withdrawal', 106, 'Saved withdrawal 2026-102639 with 1 line(s)', '192.168.1.45', '2026-12-01 13:41:56'),
(742, 4, 'UPDATE', 'withdrawal', 105, 'Saved withdrawal 2026-102638 with 1 line(s)', '192.168.1.45', '2026-12-01 13:42:10'),
(743, 4, 'UPDATE', 'withdrawal', 104, 'Saved withdrawal 2026-102637 with 1 line(s)', '192.168.1.45', '2026-12-01 13:42:31'),
(744, 4, 'CREATE', 'withdrawal', 108, 'Saved withdrawal 2026-102641 with 6 line(s)', '192.168.1.45', '2026-12-01 13:46:40'),
(745, 4, 'UPDATE', 'withdrawal', 104, 'Saved withdrawal 2026-102637 with 1 line(s)', '192.168.1.45', '2026-12-01 13:47:10'),
(746, 4, 'UPDATE', 'withdrawal', 104, 'Saved withdrawal 2026-102637 with 1 line(s)', '192.168.1.45', '2026-12-01 13:47:24'),
(747, 1, 'SAVE_DRAFT', 'invoice', 40, 'Saved invoice draft for 2026-102637 with 1 line(s)', '::1', '2026-12-01 14:29:05'),
(748, 1, 'SAVE_DRAFT', 'invoice', 41, 'Saved invoice draft for 2026-102638 with 1 line(s)', '::1', '2026-12-01 14:29:39'),
(749, 1, 'SAVE_DRAFT', 'invoice', 42, 'Saved invoice draft for 2026-102639 with 1 line(s)', '::1', '2026-12-01 14:29:57'),
(750, 1, 'SAVE_DRAFT', 'invoice', 43, 'Saved invoice draft for 2026-102640 with 2 line(s)', '::1', '2026-12-01 14:30:42'),
(751, 1, 'SAVE_DRAFT', 'invoice', 43, 'Saved invoice draft for 2026-102640 with 2 line(s)', '::1', '2026-12-01 14:31:01'),
(752, 1, 'SAVE_DRAFT', 'invoice', 44, 'Saved invoice draft for 2026-102641 with 6 line(s)', '::1', '2026-12-01 14:41:24'),
(753, 1, 'SAVE_DRAFT', 'invoice', 42, 'Saved invoice draft for 2026-102639 with 1 line(s)', '::1', '2026-12-01 14:42:18'),
(754, 4, 'CREATE', 'withdrawal', 109, 'Saved withdrawal 2026-102642 with 3 line(s)', '192.168.1.45', '2026-12-01 15:04:36'),
(755, 1, 'GRANT', 'employee_permission', 4, 'Granted manage_products_sites to mfc-allen', '::1', '2026-12-01 15:05:33'),
(756, 4, 'LOGOUT', 'employee', 4, 'User signed out', '192.168.1.45', '2026-12-01 15:06:11'),
(757, 4, 'LOGIN', 'employee', 4, 'Successful login', '192.168.1.45', '2026-12-01 15:06:16'),
(758, 1, 'GRANT', 'employee_permission', 4, 'Granted manage_products_sites to mfc-allen', '::1', '2026-12-01 15:06:27'),
(759, 1, 'GRANT', 'employee_permission', 4, 'Granted manage_products_sites to mfc-allen', '::1', '2026-12-01 15:06:28'),
(760, 4, 'LOGOUT', 'employee', 4, 'User signed out', '192.168.1.45', '2026-12-01 15:06:55'),
(761, 4, 'LOGIN', 'employee', 4, 'Successful login', '192.168.1.45', '2026-12-01 15:06:57'),
(762, 4, 'CREATE', 'client', 2384, 'Created client ZARA', '192.168.1.45', '2026-12-01 15:07:06'),
(763, 4, 'CREATE', 'withdrawal', 110, 'Saved withdrawal 2026-102643 with 1 line(s)', '192.168.1.45', '2026-12-01 15:07:36'),
(764, 4, 'UPDATE', 'withdrawal', 105, 'Saved withdrawal 2026-102638 with 1 line(s)', '192.168.1.45', '2026-12-01 15:11:10'),
(765, 1, 'SAVE_DRAFT', 'invoice', 45, 'Saved invoice draft for 2026-102643 with 1 line(s)', '::1', '2026-12-01 15:11:44'),
(766, 4, 'UPDATE', 'withdrawal', 104, 'Saved withdrawal 2026-102637 with 1 line(s)', '192.168.1.45', '2026-12-01 15:12:21'),
(767, 1, 'UPDATE', 'client', 2384, 'Updated client ZARA', '::1', '2026-12-01 15:12:23'),
(768, 1, 'SAVE_DRAFT', 'invoice', 45, 'Saved invoice draft for 2026-102643 with 1 line(s)', '::1', '2026-12-01 15:12:32'),
(769, 1, 'SAVE_DRAFT', 'invoice', 46, 'Saved invoice draft for 2026-102642 with 3 line(s)', '::1', '2026-12-01 15:20:54'),
(770, 4, 'CREATE', 'withdrawal', 111, 'Saved withdrawal 2026-102644 with 2 line(s)', '192.168.1.45', '2026-12-01 15:21:19'),
(771, 4, 'CREATE', 'withdrawal', 112, 'Saved withdrawal 2026-102645 with 1 line(s)', '192.168.1.45', '2026-12-01 15:22:03'),
(772, 4, 'CREATE', 'client', 2385, 'Created client Gary Siopao and Siomai Foods Corner', '192.168.1.45', '2026-12-01 15:46:24'),
(773, 4, 'CREATE', 'withdrawal', 113, 'Saved withdrawal 2026-102646 with 1 line(s)', '192.168.1.45', '2026-12-01 15:47:17'),
(774, 4, 'CREATE', 'withdrawal', 114, 'Saved withdrawal 2026-102647 with 4 line(s)', '192.168.1.45', '2026-12-01 15:59:28'),
(775, 4, 'UPDATE', 'withdrawal', 114, 'Saved withdrawal 2026-102647 with 4 line(s)', '192.168.1.45', '2026-12-01 15:59:34'),
(776, 4, 'CREATE', 'withdrawal', 115, 'Saved withdrawal 2026-102648 with 12 line(s)', '192.168.1.45', '2026-12-01 16:09:00'),
(777, 4, 'CREATE', 'withdrawal', 116, 'Saved withdrawal 2026-102649 with 6 line(s)', '192.168.1.45', '2026-12-01 16:13:34'),
(778, 4, 'CREATE', 'withdrawal', 117, 'Saved withdrawal 2026-102650 with 7 line(s)', '192.168.1.45', '2026-12-01 16:15:49'),
(779, 4, 'CREATE', 'withdrawal', 118, 'Saved withdrawal 2026-102651 with 1 line(s)', '192.168.1.45', '2026-12-01 16:17:08'),
(780, 4, 'CREATE', 'withdrawal', 119, 'Saved withdrawal 2026-102652 with 1 line(s)', '192.168.1.45', '2026-12-01 16:18:25'),
(781, 4, 'CREATE', 'withdrawal', 120, 'Saved withdrawal 2026-102653 with 2 line(s)', '192.168.1.45', '2026-12-01 16:20:38'),
(782, 4, 'CREATE', 'withdrawal', 121, 'Saved withdrawal 2026-102654 with 2 line(s)', '192.168.1.45', '2026-12-01 16:22:08'),
(783, 4, 'CREATE', 'withdrawal', 122, 'Saved withdrawal 2026-102655 with 2 line(s)', '192.168.1.45', '2026-12-01 16:23:44'),
(784, 4, 'CREATE', 'client', 2386, 'Created client 31 NORTH ASIA HOT POT INC- TONG YANG SOUTHMALL', '192.168.1.45', '2026-12-01 16:25:01'),
(785, 4, 'CREATE', 'withdrawal', 123, 'Saved withdrawal 2026-102656 with 2 line(s)', '192.168.1.45', '2026-12-01 16:26:09'),
(786, 4, 'CREATE', 'withdrawal', 124, 'Saved withdrawal 2026-102657 with 1 line(s)', '192.168.1.45', '2026-12-01 16:33:55'),
(787, 4, 'CREATE', 'withdrawal', 125, 'Saved withdrawal 2026-102658 with 2 line(s)', '192.168.1.45', '2026-12-01 16:35:21'),
(788, 4, 'CREATE', 'client', 2387, 'Created client LUXENT HOTEL', '192.168.1.45', '2026-12-01 16:36:16'),
(789, 4, 'CREATE', 'withdrawal', 126, 'Saved withdrawal 2026-102659 with 1 line(s)', '192.168.1.45', '2026-12-01 16:37:53'),
(790, 4, 'CREATE', 'withdrawal', 127, 'Saved withdrawal 2026-102660 with 1 line(s)', '192.168.1.45', '2026-12-01 16:39:08'),
(791, 4, 'CREATE', 'withdrawal', 128, 'Saved withdrawal 2026-102661 with 1 line(s)', '192.168.1.45', '2026-12-01 16:39:44'),
(792, 4, 'CREATE', 'withdrawal', 129, 'Saved withdrawal 2026-102662 with 1 line(s)', '192.168.1.45', '2026-12-01 16:40:04'),
(793, 4, 'UPDATE', 'withdrawal', 129, 'Saved withdrawal 2026-102662 with 1 line(s)', '192.168.1.45', '2026-12-01 16:40:11'),
(794, 1, 'SAVE_DRAFT', 'invoice', 47, 'Saved invoice draft for 2026-102651 with 1 line(s)', '::1', '2026-12-01 16:40:22'),
(795, 4, 'CREATE', 'withdrawal', 130, 'Saved withdrawal 2026-102663 with 1 line(s)', '192.168.1.45', '2026-12-01 16:40:34'),
(796, 4, 'UPDATE', 'withdrawal', 130, 'Saved withdrawal 2026-102663 with 1 line(s)', '192.168.1.45', '2026-12-01 16:40:57'),
(797, 1, 'SAVE_DRAFT', 'invoice', 47, 'Saved invoice draft for 2026-102651 with 1 line(s)', '::1', '2026-12-01 16:41:40'),
(798, 4, 'CREATE', 'withdrawal', 131, 'Saved withdrawal 2026-102664 with 2 line(s)', '192.168.1.45', '2026-12-01 16:41:54'),
(799, 1, 'SAVE_DRAFT', 'invoice', 47, 'Saved invoice draft for 2026-102651 with 1 line(s)', '::1', '2026-12-01 16:43:54'),
(800, 4, 'CREATE', 'withdrawal', 132, 'Saved withdrawal 2026-102665 with 1 line(s)', '192.168.1.45', '2026-12-01 16:44:17'),
(801, 1, 'SAVE_DRAFT', 'invoice', 48, 'Saved invoice draft for 2026-102652 with 1 line(s)', '::1', '2026-12-01 16:44:28'),
(802, 1, 'SAVE_DRAFT', 'invoice', 49, 'Saved invoice draft for 2026-102653 with 1 line(s)', '::1', '2026-12-01 16:47:01'),
(803, 4, 'CREATE', 'withdrawal', 133, 'Saved withdrawal 2026-102666 with 1 line(s)', '192.168.1.45', '2026-12-01 16:48:54'),
(804, 4, 'CREATE', 'withdrawal', 134, 'Saved withdrawal 2026-102667 with 1 line(s)', '192.168.1.45', '2026-12-01 16:50:25'),
(805, 4, 'CREATE', 'withdrawal', 135, 'Saved withdrawal 2026-102668 with 2 line(s)', '192.168.1.45', '2026-12-01 16:51:31'),
(806, 4, 'CREATE', 'withdrawal', 136, 'Saved withdrawal 2026-102669 with 2 line(s)', '192.168.1.45', '2026-12-01 16:52:04'),
(807, 4, 'CREATE', 'withdrawal', 137, 'Saved withdrawal 2026-102670 with 2 line(s)', '192.168.1.45', '2026-12-01 16:52:33'),
(808, 4, 'CREATE', 'client', 2388, 'Created client HRT', '192.168.1.45', '2026-12-01 16:54:02'),
(809, 4, 'CREATE', 'withdrawal', 138, 'Saved withdrawal 2026-102671 with 1 line(s)', '192.168.1.45', '2026-12-01 16:55:51'),
(810, 4, 'UPDATE', 'withdrawal', 138, 'Saved withdrawal 2026-102671 with 1 line(s)', '192.168.1.45', '2026-12-01 16:56:42'),
(811, 4, 'UPDATE', 'withdrawal', 123, 'Saved withdrawal 2026-102656 with 2 line(s)', '192.168.1.45', '2026-12-01 16:57:31'),
(812, 4, 'CREATE', 'client', 2389, 'Created client SRI FOOD DELIGHT INC', '192.168.1.45', '2026-12-01 16:58:55'),
(813, 4, 'CREATE', 'withdrawal', 139, 'Saved withdrawal 2026-102672 with 2 line(s)', '192.168.1.45', '2026-12-01 17:00:16'),
(814, 4, 'CREATE', 'withdrawal', 140, 'Saved withdrawal 2026-102673 with 1 line(s)', '192.168.1.45', '2026-12-01 17:12:45'),
(815, 4, 'UPDATE', 'withdrawal', 115, 'Saved withdrawal 2026-102648 with 12 line(s)', '192.168.1.45', '2026-12-01 17:20:43'),
(816, 4, 'CREATE', 'client', 2390, 'Created client MEAT PLUS', '192.168.1.45', '2026-12-01 17:31:04'),
(817, 4, 'CREATE', 'withdrawal', 141, 'Saved withdrawal 2026-102674 with 1 line(s)', '192.168.1.45', '2026-12-01 17:32:16'),
(818, 4, 'CREATE', 'withdrawal', 142, 'Saved withdrawal 2026-102675 with 1 line(s)', '192.168.1.45', '2026-12-01 17:43:44'),
(819, 4, 'CREATE', 'client', 2391, 'Created client MENDOZA', '192.168.1.45', '2026-12-01 17:44:20'),
(820, 4, 'CREATE', 'withdrawal', 143, 'Saved withdrawal 2026-102676 with 2 line(s)', '192.168.1.45', '2026-12-01 17:44:44'),
(821, 4, 'UPDATE', 'withdrawal', 123, 'Saved withdrawal 2026-102656 with 2 line(s)', '192.168.1.45', '2026-12-01 17:53:44'),
(822, 4, 'UPDATE', 'withdrawal', 125, 'Saved withdrawal 2026-102658 with 2 line(s)', '192.168.1.45', '2026-12-01 17:55:39'),
(823, 4, 'CREATE', 'withdrawal', 144, 'Saved withdrawal 2026-102677 with 1 line(s)', '192.168.1.45', '2026-12-01 17:57:15'),
(824, 4, 'CREATE', 'withdrawal', 145, 'Saved withdrawal 2026-102678 with 1 line(s)', '192.168.1.45', '2026-12-01 18:26:15'),
(825, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-12-02 08:06:30'),
(826, 1, 'CREATE', 'withdrawal', 146, 'Saved withdrawal 2026-102679 with 1 line(s)', '::1', '2026-12-02 08:51:42'),
(827, 1, 'SAVE_DRAFT', 'sales_order', 8, 'Saved local Sales Order draft 3000 for withdrawal 2026-102679 with 1 line(s)', '::1', '2026-12-02 08:52:15'),
(828, 1, 'UPDATE', 'withdrawal', 146, 'Saved withdrawal 2026-102679 with 1 line(s)', '::1', '2026-12-02 08:58:13'),
(829, 1, 'UPDATE', 'client', 2391, 'Updated client Mendoza Store', '::1', '2026-12-02 09:00:55'),
(830, 1, 'UPDATE', 'client', 2390, 'Updated client Subic Duty Free Shop, Inc.', '::1', '2026-12-02 09:02:43'),
(831, 1, 'UPDATE', 'client', 2389, 'Updated client SRI Food Delight, Inc.', '::1', '2026-12-02 09:03:33'),
(832, 1, 'UPDATE', 'client', 2388, 'Updated client HRT VENTURES CORPORATION', '::1', '2026-12-02 09:04:19'),
(833, 4, 'LOGIN', 'employee', 4, 'Successful login', '192.168.1.45', '2026-12-02 11:09:17'),
(834, 4, 'CREATE', 'withdrawal', 147, 'Saved withdrawal 2026-102680 with 5 line(s)', '192.168.1.45', '2026-12-02 11:13:12'),
(835, 4, 'CREATE', 'withdrawal', 148, 'Saved withdrawal 2026-102681 with 1 line(s)', '192.168.1.45', '2026-12-02 11:15:57'),
(836, 4, 'CREATE', 'withdrawal', 149, 'Saved withdrawal 2026-102682 with 2 line(s)', '192.168.1.45', '2026-12-02 11:18:04'),
(837, 4, 'CREATE', 'withdrawal', 150, 'Saved withdrawal 2026-102683 with 1 line(s)', '192.168.1.45', '2026-12-02 11:20:33'),
(838, 4, 'CREATE', 'withdrawal', 151, 'Saved withdrawal 2026-102684 with 2 line(s)', '192.168.1.45', '2026-12-02 11:21:41'),
(839, 4, 'CREATE', 'withdrawal', 152, 'Saved withdrawal 2026-102685 with 6 line(s)', '192.168.1.45', '2026-12-02 11:25:38'),
(840, 4, 'CREATE', 'withdrawal', 153, 'Saved withdrawal 2026-102686 with 1 line(s)', '192.168.1.45', '2026-12-02 11:27:00'),
(841, 4, 'UPDATE', 'withdrawal', 153, 'Saved withdrawal 2026-102686 with 1 line(s)', '192.168.1.45', '2026-12-02 11:30:07'),
(842, 4, 'CREATE', 'withdrawal', 154, 'Saved withdrawal 2026-102687 with 3 line(s)', '192.168.1.45', '2026-12-02 11:31:25'),
(843, 4, 'UPDATE', 'withdrawal', 154, 'Saved withdrawal 2026-102687 with 3 line(s)', '192.168.1.45', '2026-12-02 11:32:02'),
(844, 4, 'CREATE', 'withdrawal', 155, 'Saved withdrawal 2026-102688 with 4 line(s)', '192.168.1.45', '2026-12-02 11:35:07'),
(845, 4, 'UPDATE', 'withdrawal', 155, 'Saved withdrawal 2026-102688 with 4 line(s)', '192.168.1.45', '2026-12-02 11:35:34'),
(846, 4, 'CREATE', 'withdrawal', 156, 'Saved withdrawal 2026-102689 with 1 line(s)', '192.168.1.45', '2026-12-02 11:36:29'),
(847, 4, 'UPDATE', 'withdrawal', 156, 'Saved withdrawal 2026-102689 with 1 line(s)', '192.168.1.45', '2026-12-02 12:53:59'),
(848, 4, 'CREATE', 'withdrawal', 157, 'Saved withdrawal 2026-102690 with 3 line(s)', '192.168.1.45', '2026-12-02 13:02:59'),
(849, 4, 'CREATE', 'withdrawal', 158, 'Saved withdrawal 2026-102691 with 12 line(s)', '192.168.1.45', '2026-12-02 13:14:08'),
(850, 4, 'UPDATE', 'withdrawal', 158, 'Saved withdrawal 2026-102691 with 12 line(s)', '192.168.1.45', '2026-12-02 13:24:28'),
(851, 4, 'CREATE', 'withdrawal', 159, 'Saved withdrawal 2026-102692 with 2 line(s)', '192.168.1.45', '2026-12-02 13:33:23'),
(852, 4, 'CREATE', 'withdrawal', 160, 'Saved withdrawal 2026-102693 with 3 line(s)', '192.168.1.45', '2026-12-02 13:39:04'),
(853, 4, 'CREATE', 'withdrawal', 161, 'Saved withdrawal 2026-102694 with 1 line(s)', '192.168.1.45', '2026-12-02 13:48:40'),
(854, 4, 'CREATE', 'client', 2392, 'Created client NOBLE HOUSE BUSINESS INC', '192.168.1.45', '2026-12-02 13:54:12'),
(855, 4, 'CREATE', 'withdrawal', 162, 'Saved withdrawal 2026-102695 with 1 line(s)', '192.168.1.45', '2026-12-02 13:55:14'),
(856, 4, 'UPDATE', 'withdrawal', 162, 'Saved withdrawal 2026-102695 with 1 line(s)', '192.168.1.45', '2026-12-02 13:55:29'),
(857, 4, 'CREATE', 'client', 2393, 'Created client CNE Distributor Pasig', '192.168.1.45', '2026-12-02 13:56:22'),
(858, 4, 'CREATE', 'withdrawal', 163, 'Saved withdrawal 2026-102696 with 4 line(s)', '192.168.1.45', '2026-12-02 13:57:50'),
(859, 4, 'UPDATE', 'withdrawal', 163, 'Saved withdrawal 2026-102696 with 4 line(s)', '192.168.1.45', '2026-12-02 13:58:30'),
(860, 4, 'CREATE', 'withdrawal', 164, 'Saved withdrawal 2026-102697 with 4 line(s)', '192.168.1.45', '2026-12-02 14:00:19'),
(861, 4, 'CREATE', 'withdrawal', 165, 'Saved withdrawal 2026-102698 with 6 line(s)', '192.168.1.45', '2026-12-02 14:03:18'),
(862, 4, 'CREATE', 'withdrawal', 166, 'Saved withdrawal 2026-102699 with 2 line(s)', '192.168.1.45', '2026-12-02 14:06:12'),
(863, 4, 'CREATE', 'withdrawal', 167, 'Saved withdrawal 2026-102700 with 1 line(s)', '192.168.1.45', '2026-12-02 14:07:55'),
(864, 4, 'CREATE', 'withdrawal', 168, 'Saved withdrawal 2026-102701 with 1 line(s)', '192.168.1.45', '2026-12-02 14:08:31'),
(865, 4, 'CREATE', 'withdrawal', 169, 'Saved withdrawal 2026-102702 with 2 line(s)', '192.168.1.45', '2026-12-02 14:09:16'),
(866, 4, 'CREATE', 'withdrawal', 170, 'Saved withdrawal 2026-102703 with 3 line(s)', '192.168.1.45', '2026-12-02 14:10:16'),
(867, 4, 'CREATE', 'withdrawal', 171, 'Saved withdrawal 2026-102704 with 4 line(s)', '192.168.1.45', '2026-12-02 14:11:44'),
(868, 4, 'CREATE', 'withdrawal', 172, 'Saved withdrawal 2026-102705 with 4 line(s)', '192.168.1.45', '2026-12-02 14:13:30'),
(869, 4, 'UPDATE', 'withdrawal', 172, 'Saved withdrawal 2026-102705 with 4 line(s)', '192.168.1.45', '2026-12-02 14:14:49'),
(870, 4, 'CREATE', 'withdrawal', 173, 'Saved withdrawal 2026-102706 with 4 line(s)', '192.168.1.45', '2026-12-02 14:16:18'),
(871, 4, 'UPDATE', 'withdrawal', 173, 'Saved withdrawal 2026-102706 with 4 line(s)', '192.168.1.45', '2026-12-02 14:18:36'),
(872, 4, 'CREATE', 'withdrawal', 174, 'Saved withdrawal 2026-102707 with 2 line(s)', '192.168.1.45', '2026-12-02 14:19:18'),
(873, 4, 'UPDATE', 'withdrawal', 174, 'Saved withdrawal 2026-102707 with 2 line(s)', '192.168.1.45', '2026-12-02 14:31:41'),
(874, 4, 'CREATE', 'withdrawal', 175, 'Saved withdrawal 2026-102708 with 1 line(s)', '192.168.1.45', '2026-12-02 14:32:04'),
(875, 4, 'CREATE', 'client', 2394, 'Created client SAYSON', '192.168.1.45', '2026-12-02 14:59:42'),
(876, 4, 'CREATE', 'withdrawal', 176, 'Saved withdrawal 2026-102709 with 2 line(s)', '192.168.1.45', '2026-12-02 15:00:26'),
(877, 4, 'CREATE', 'withdrawal', 177, 'Saved withdrawal 2026-102710 with 2 line(s)', '192.168.1.45', '2026-12-02 15:31:52'),
(878, 4, 'CREATE', 'withdrawal', 178, 'Saved withdrawal 2026-102711 with 1 line(s)', '192.168.1.45', '2026-12-02 15:58:13'),
(879, 4, 'UPDATE', 'withdrawal', 178, 'Saved withdrawal 2026-102711 with 1 line(s)', '192.168.1.45', '2026-12-02 15:58:28'),
(880, 4, 'CREATE', 'withdrawal', 179, 'Saved withdrawal 2026-102712 with 1 line(s)', '192.168.1.45', '2026-12-02 16:11:23'),
(881, 4, 'CREATE', 'withdrawal', 180, 'Saved withdrawal 2026-102713 with 1 line(s)', '192.168.1.45', '2026-12-02 16:26:51'),
(882, 4, 'CREATE', 'withdrawal', 181, 'Saved withdrawal 2026-102714 with 6 line(s)', '192.168.1.45', '2026-12-02 16:32:00'),
(883, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-12-02 18:02:48'),
(884, 4, 'CREATE', 'withdrawal', 182, 'Saved withdrawal 2026-102715 with 14 line(s)', '192.168.1.45', '2026-12-02 18:29:40'),
(885, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-12-03 07:59:56'),
(886, 1, 'LOGOUT', 'employee', 1, 'User signed out', '::1', '2026-12-03 08:35:12'),
(887, 1, 'LOGIN', 'employee', 1, 'Successful login', '::1', '2026-12-03 08:35:29'),
(888, 4, 'LOGIN', 'employee', 4, 'Successful login', '192.168.1.45', '2026-12-03 08:49:25'),
(889, 4, 'CREATE', 'withdrawal', 183, 'Saved withdrawal 2026-102716 with 2 line(s)', '192.168.1.45', '2026-12-03 08:51:19');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `client_name` varchar(180) NOT NULL,
  `qb_list_id` varchar(100) DEFAULT NULL,
  `tin` varchar(40) DEFAULT NULL,
  `business_address` text DEFAULT NULL,
  `payment_terms` varchar(100) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`id`, `client_name`, `qb_list_id`, `tin`, `business_address`, `payment_terms`, `active`, `created_at`) VALUES
(1601, '222 Kaffe', NULL, '250 651 076', '222 Don Basilio Bautista blvd', NULL, 1, '2026-11-19 10:43:04'),
(1602, '2447 Store Remy Chan', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1603, '3Jem Food Products Marketing', NULL, NULL, 'LG B86 Bloomfields Bagumbayan Teresa Rizal', NULL, 1, '2026-11-19 10:43:04'),
(1604, '3 Sisters', NULL, NULL, 'Blumentrit,Manila', NULL, 1, '2026-11-19 10:43:04'),
(1605, '7evendays coffee', NULL, NULL, '22 droveskies-autocare taft avenue manila', NULL, 1, '2026-11-19 10:43:04'),
(1606, '7TWENTY7 AMERICAN DINER', NULL, NULL, 'COVELANDIA RD.BINAKAYAN CONGBALAY-', NULL, 1, '2026-11-19 10:43:04'),
(1607, '8 fish', NULL, NULL, 'Crystal cold storage, Inc. L404 Radial', NULL, 1, '2026-11-19 10:43:04'),
(1608, '80/20 Burger', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1609, 'A.HILARIO TRUCKING SERVICES', NULL, NULL, '133 Dalidig Balagtas Bulacan', NULL, 1, '2026-11-19 10:43:04'),
(1610, 'ABDULRASHID PANDACA', NULL, NULL, 'ARLEGUI,QUIAPO MANILA', NULL, 1, '2026-11-19 10:43:04'),
(1611, 'Abigail Food Cart', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1612, 'ACDP Consumer Goods Trading', NULL, NULL, 'MOR Compound Señorita St.', NULL, 1, '2026-11-19 10:43:04'),
(1613, 'Ada Pamatpat', NULL, NULL, '202 Regidor St., Santisima Cruz, Sta. Cru', NULL, 1, '2026-11-19 10:43:04'),
(1614, 'ADDIE\'S STEAKHOUSE', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1615, 'Adiol Trading OPC', NULL, '750 918 603 000', '14 freedom St. Veterans Village Pasong Tamo Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(1616, 'Aerol Food Store', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1617, 'AG Finance Inc.', NULL, NULL, 'unit 220', NULL, 1, '2026-11-19 10:43:04'),
(1618, 'Aga Simbulan', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1619, 'Ahl Sacar', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1620, 'Arm Forces of the Philippines Commissary and Exchange Service', NULL, NULL, 'Camp General Emilio Aguinaldo Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(1621, 'Arm Forces of the Philippines Commissary and Exchange Service.', NULL, NULL, 'VILLAMOR', NULL, 1, '2026-11-19 10:43:04'),
(1622, 'Airol Store', NULL, NULL, 'GMA Cavite Public Market', NULL, 1, '2026-11-19 10:43:04'),
(1623, 'AILEEN OLABRE', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1624, 'AIZA OLABRE', NULL, NULL, 'PASIG CITY', NULL, 1, '2026-11-19 10:43:04'),
(1625, 'Albrighton Corporation', NULL, '248-131-479-005', 'Km 81 Maharlika Highway Brgy San Roque San Pablo City', NULL, 1, '2026-11-19 10:43:04'),
(1626, 'Allegria Milktea shop', NULL, NULL, 'Pick UP San Andres Alaminos Laguna black gate ,near san andres chapel', NULL, 1, '2026-11-19 10:43:04'),
(1627, 'Al-jen Frozen Food Trading', NULL, NULL, 'Nagrumbuan,City of Cauayan', NULL, 1, '2026-11-19 10:43:04'),
(1628, 'Aldrin Ragas', NULL, NULL, '143 Legaspi st. Legaspi village makati', NULL, 1, '2026-11-19 10:43:04'),
(1629, 'Alexandra Puno', NULL, NULL, 'Samar st.Sampaloc Manila', NULL, 1, '2026-11-19 10:43:04'),
(1630, 'Alfamart Trading Philippines, Inc.', NULL, '008 685 624 000', 'Alfamart Center,Blk 1, Lot 3,4 & 5,Daiichi Industrial Park Special Economic Zone,Maguyam,Silang Cavite 4118', NULL, 1, '2026-11-19 10:43:04'),
(1631, 'Alphaland Balesin Island Club Inc.', NULL, '007 903 532 000', 'Balesin Island Polillo Quezon', NULL, 1, '2026-11-19 10:43:04'),
(1632, 'Ali Makati Hotel Property Inc.', NULL, NULL, '#1 Raffles Drive Makati City', NULL, 1, '2026-11-19 10:43:04'),
(1633, 'Aling Glenda Monster Porkchop', NULL, NULL, 'B6 L36 Gentian st.Camella homes 1', NULL, 1, '2026-11-19 10:43:04'),
(1634, 'All Link Hotel and Resorts Group Lmt. Inc', NULL, NULL, 'Fourpoints by Sheraton Boracay', NULL, 1, '2026-11-19 10:43:04'),
(1635, 'AllAboutFried Food Concession Services', NULL, NULL, 'blk 1 Lot 37 Ayala st.Kahaya place', NULL, 1, '2026-11-19 10:43:04'),
(1636, 'Almacen', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1637, 'Alvarez Frozen Food Depot', NULL, '364-451-195-000', NULL, NULL, 1, '2026-11-19 10:43:04'),
(1638, 'Alvarez Store', NULL, NULL, 'Quinta Market Quiapo Manila', NULL, 1, '2026-11-19 10:43:04'),
(1639, 'Alvin Rubio', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1640, 'AM-PHIL FOODS CONCEPTS,INC.', NULL, '004 520 642 000', 'UNIT 1402 Atlanta centre 31 Annapolis st. San Juan', NULL, 1, '2026-11-19 10:43:04'),
(1641, 'Amphie Store', NULL, NULL, 'Infront of Binan Public Market', NULL, 1, '2026-11-19 10:43:04'),
(1642, 'Amaco Inc.', NULL, '009-836-926-000', 'Space no.P107006 Level 7 Cyberpark Tower', NULL, 1, '2026-11-19 10:43:04'),
(1643, 'AMBR Food and Beverages OPC', NULL, NULL, '96 a 18th avenue quezon city', NULL, 1, '2026-11-19 10:43:04'),
(1644, 'American Bean Restaurant Inc.', NULL, NULL, 'International School University', NULL, 1, '2026-11-19 10:43:04'),
(1645, 'AMERICAN WINGHOUSE SUMULONG', NULL, NULL, 'ANTIPOLO CITY', NULL, 1, '2026-11-19 10:43:04'),
(1646, 'Amihan Trading Corporation', NULL, NULL, '010-136-705-000', NULL, 1, '2026-11-19 10:43:04'),
(1647, 'Amy Urgino', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1648, 'Amy Daidy Store Corp.', NULL, NULL, 'Cabuyao Banay-Banay Laguna', NULL, 1, '2026-11-19 10:43:04'),
(1649, 'Andok\'s Litson Corp.', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1650, 'Angela Lauchengco', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1651, 'Angel & John Store', NULL, NULL, 'San Pablo Public Market', NULL, 1, '2026-11-19 10:43:04'),
(1652, 'ANGIELA SULLA', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1653, 'Anna Store', NULL, NULL, 'SBS BUILDING 441-F NUMACIA ST.BINONDO', NULL, 1, '2026-11-19 10:43:04'),
(1654, 'Anne Omadto', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1655, 'April De Luna', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1656, 'AR J\'s Frozen Foods', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1657, 'Arcielo Food Trading', NULL, NULL, 'Kalentong Market', NULL, 1, '2026-11-19 10:43:04'),
(1658, 'Aries Luntok', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1659, 'ARJ\'S FROZEN FOODS', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1660, 'Arzen Trucking', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1661, 'AT Catering Services opc', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1662, 'JJ AT8 Marketing', NULL, NULL, '23 cadena De Amor Ext. Barangay wawa Taguig City', NULL, 1, '2026-11-19 10:43:04'),
(1663, 'Ate Baby\'s Carinderia', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1664, 'Auro Chocolate Cafe Inc.', NULL, '602 699 886 000', 'Fabtech Bldg. Santiago St.paseo de Magallanes Commercial Center', NULL, 1, '2026-11-19 10:43:04'),
(1665, 'AYIE STORE', NULL, NULL, 'Paco Market', NULL, 1, '2026-11-19 10:43:04'),
(1666, 'Baby Zarte', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1667, 'Balai Yllana Food Services', NULL, NULL, '25 North Lane Greymarville Subd Talon Dos', NULL, 1, '2026-11-19 10:43:04'),
(1668, 'Bamboo Intramuros Corp.', NULL, NULL, 'Intramuros manila', NULL, 1, '2026-11-19 10:43:04'),
(1669, 'Baristart Coffee', NULL, NULL, '26th Street Taguig city', NULL, 1, '2026-11-19 10:43:04'),
(1670, 'Bar-Bits Store', NULL, NULL, 'Cabuyao Banay-Banay (Katabi ng JAC MEATSHOP (GSL)', NULL, 1, '2026-11-19 10:43:04'),
(1671, 'Bayside Supermarket Corporation', NULL, '673 944 507 00000', 'Paliwas 3021 Obando Bulacan Philippines', NULL, 1, '2026-11-19 10:43:04'),
(1672, 'BBO Frosty Frozen Food Enterprises', NULL, NULL, 'Public Market Dagupan Cenrto City', NULL, 1, '2026-11-19 10:43:04'),
(1673, 'Bea Binene', NULL, NULL, 'Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(1674, 'Bea Pecho', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1675, 'Bean N\' Cup', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1676, 'Beanstalk café', NULL, NULL, '565 san andres alaminos laguna', NULL, 1, '2026-11-19 10:43:04'),
(1677, 'Ben\'s Halo-Halo Ice Cream', NULL, '158 934 126 00000', 'Dona Aurora St., Cor. Doña Trinidad St.,Cristina Park Subdivision Bagong Bayan II-A 400 San pablo Laguna', NULL, 1, '2026-11-19 10:43:04'),
(1678, 'Berlin Tumnob', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1679, 'BEST VALUE FACTORY OUTLET CORP.', NULL, NULL, '#62 Calle Industria St. Bagumbayan Quezon', NULL, 1, '2026-11-19 10:43:04'),
(1680, 'Beverly Jean Halaman', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1681, 'BICENTENNIAL FOOD CONGLOMERATE CORP', NULL, NULL, '27 tomas morato cor scout albano', NULL, 1, '2026-11-19 10:43:04'),
(1682, 'Bicho Bites Inc.', NULL, '653 628 891 00000', NULL, NULL, 1, '2026-11-19 10:43:04'),
(1683, 'BIGG\'S INC.', NULL, NULL, '#2 E. Fausto drive san felipe naga city', NULL, 1, '2026-11-19 10:43:04'),
(1684, 'BITES & TEAS FOOD STALL', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1685, 'Blissful V\'s Consumer Goods Trading', NULL, NULL, 'Acedera St. Cabamba Taal Batangas', NULL, 1, '2026-11-19 10:43:04'),
(1686, 'BMTC Distributors Inc', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1687, 'Bonie Tan', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1688, 'Boracay Seascapes Inc.', NULL, '008-440-226-000', 'Sitio Punta Bunga,', NULL, 1, '2026-11-19 10:43:04'),
(1689, 'BORRO MANILA', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1690, 'BR Marketing', NULL, NULL, 'West Triangle Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(1691, 'BR Corporate Services Inc.', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1692, 'Brewers Haven Inc.', NULL, NULL, 'goodwill bldg. basement parking sen gil', NULL, 1, '2026-11-19 10:43:04'),
(1693, 'Brix HT', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1694, 'BUKID INC.', NULL, NULL, 'DGA training institute cainta rizal', NULL, 1, '2026-11-19 10:43:04'),
(1695, 'Café Angela Food House', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1696, 'California Steaks', NULL, '636-295-790-00000', 'SM San Lazaro Santa Cruz Manila', NULL, 1, '2026-11-19 10:43:04'),
(1697, 'Calle Rizal Cafe', NULL, NULL, '#55 M.L. Quezon Avenue Extension.', NULL, 1, '2026-11-19 10:43:04'),
(1698, 'Camabela Meatshop', NULL, NULL, 'Camabela Meatshop', NULL, 1, '2026-11-19 10:43:04'),
(1699, 'CAMILLE LEE', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1700, 'Canbro Concepts Holdings Inc.', NULL, '006-456-476-000', '21 Begonia St., Tahanan Village', NULL, 1, '2026-11-19 10:43:04'),
(1701, 'Candy and Cherry Mktg. Corp', NULL, '009-205-895-000', '161 quezon avenue brgy san isidro angono', NULL, 1, '2026-11-19 10:43:04'),
(1702, 'Carmela Sison', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1703, 'CAROL TIU', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1704, 'CARRIEDO TOURIST DEVELOPMENT INC.', NULL, NULL, '635 KATUBUSAN ST.RIZAL AVE STA.CRUZ MANIL', NULL, 1, '2026-11-19 10:43:04'),
(1705, 'Casa Jardin De Mellizo', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1706, 'Wholesale Commodity and Exchange Incorporated', NULL, '000 150 640 000', 'Cash and Carry Building Bet. Filmore and SS Highway Palanan, 1235 City of Makati, NCR 4th District, PH', NULL, 1, '2026-11-19 10:43:04'),
(1707, 'Catgie Frozen Goods', NULL, NULL, 'blk 15 fiesta home castellos zambales', NULL, 1, '2026-11-19 10:43:04'),
(1708, 'CATHERINE ANN SOLEDAD', NULL, '301-423-351-000', '1402 Morong  Malinta Valenzuela City', NULL, 1, '2026-11-19 10:43:04'),
(1709, 'CBY Foods', NULL, NULL, 'Serrano Subd. 8 Dalisay Valenzuela', NULL, 1, '2026-11-19 10:43:04'),
(1710, 'CELO FOOD CORPORATION', NULL, NULL, '14 Laguna Street Barangay Bago Bantay', NULL, 1, '2026-11-19 10:43:04'),
(1711, 'Cess Santos', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1712, 'CFTRI Distribution Corp.', NULL, '009-317-343-000', 'Unit 1A-9 Crismin Warehouses Final Drive', NULL, 1, '2026-11-19 10:43:04'),
(1713, 'CGM Food Corp.', NULL, '010 771 017 00000', 'L64 B6 PHASE 2-1 TIERRA VISTA  AYANA', NULL, 1, '2026-11-19 10:43:04'),
(1714, 'CHARISSE BAUTISTA', NULL, NULL, '67 CRISMOR AVE.ELVINDA VILLAGE,SPL', NULL, 1, '2026-11-19 10:43:04'),
(1715, 'Charlotte\'s Minimart', NULL, NULL, 'Barangay Poblacion 5,Coron Palawan National Highway', NULL, 1, '2026-11-19 10:43:04'),
(1716, 'Chick N\' Fries', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1717, 'Chef Mikey', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1718, 'Chim Miranda', NULL, NULL, 'No.6 Doña Elena St., Doña Justa Village 1', NULL, 1, '2026-11-19 10:43:04'),
(1719, 'Christine Salonga', NULL, NULL, 'Christine Salonga', NULL, 1, '2026-11-19 10:43:04'),
(1720, 'Christy Balatucan', NULL, NULL, 'Drop to Carmona cavite', NULL, 1, '2026-11-19 10:43:04'),
(1721, 'RB Corporate Services Inc.', NULL, '767 021 014 000', '201 Ruperto Cristobal', NULL, 1, '2026-11-19 10:43:04'),
(1722, 'Ciso\'s Grill Meat Stop and Restaurant', NULL, NULL, '283 Del Monte Ave. Brgy Manresa', NULL, 1, '2026-11-19 10:43:04'),
(1723, 'CKM Gourmet Food Hub', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1724, 'Clarissa Kit', NULL, NULL, '174 F. Manalo st Ext.San Juan City', NULL, 1, '2026-11-19 10:43:04'),
(1725, 'Clarissa Vitug', NULL, NULL, 'Balanga Bataan', NULL, 1, '2026-11-19 10:43:04'),
(1726, 'Clark Freeport Trading Resources Inc.', NULL, '007-247-935-000', 'Unit 32a Philexecel Bus Park', NULL, 1, '2026-11-19 10:43:04'),
(1727, 'Cloddeth Allyza', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1728, 'CMM Supreme', NULL, '654 933 832 00000', 'CMM Supreme Consumer', NULL, 1, '2026-11-19 10:43:04'),
(1729, 'Cold Brew Corporation', NULL, NULL, '438 Elcano Sreet', NULL, 1, '2026-11-19 10:43:04'),
(1730, 'Cookie\'s Coffee Shop and Restaurant', NULL, '655 355 191 000', 'Brgy 30-B Santa Maria Along Rodolfo Fariñas Bypass Road, Laoag City, Ilocos Norte, 2900', NULL, 1, '2026-11-19 10:43:04'),
(1731, 'Coral Kitchen', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1732, 'Cow Wow Sausage Haus', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1733, 'Cravefast Inc.', NULL, NULL, 'My Town Los Angeles Kalayaan Ave.', NULL, 1, '2026-11-19 10:43:04'),
(1734, 'Cravers Corner', NULL, NULL, '042 Malunggay Street', NULL, 1, '2026-11-19 10:43:04'),
(1735, 'Daisy Salipot', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1736, 'Dailymoods Consumer Goods Trading', NULL, '779-005-658-00000', 'Maria Natividad, Corner Aurora', NULL, 1, '2026-11-19 10:43:04'),
(1737, 'Daniel Geronimo', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1738, 'DANIEL SOBREPEÑA', NULL, NULL, '680 CAROLA SAMPALOC MANILA', NULL, 1, '2026-11-19 10:43:04'),
(1739, 'David\'s Delicious Food Processing Corp.', NULL, NULL, 'Gatampia Compound Sitio batong Dalig Brgy San Juan Tatay Rizal ( Infront of Taytay New Market )', NULL, 1, '2026-11-19 10:43:04'),
(1740, 'DEAN AND DELUCA PHILIPPINES INC.', NULL, '008-697-400-003', 'G/F Ore Central Bldg. 9th ave cor. 31st', NULL, 1, '2026-11-19 10:43:04'),
(1741, 'D\' Hidden Brew Coffee shop', NULL, NULL, 'Purok 6 Brgy. Banago Nagcarlan Laguna Philippines', NULL, 1, '2026-11-19 10:43:04'),
(1742, 'Dean list KTV bar', NULL, NULL, 'Blk 4 lot 5 Central Ave. Dasmarinas', NULL, 1, '2026-11-19 10:43:04'),
(1743, 'Decebelle Montefrio', NULL, NULL, '81 sct.Gandla st.Diliman Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(1744, 'Dee Hwa Liong Academy', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1745, 'Delfin Tolentino', NULL, NULL, '7E Mahabagin st. Teachers Village', NULL, 1, '2026-11-19 10:43:04'),
(1746, 'Del Monton Frozen Foods', NULL, NULL, 'Noveleta Public Market', NULL, 1, '2026-11-19 10:43:04'),
(1747, 'Delectable Feast Corporation', NULL, '631 137 823 00000', 'Mezzanine Flr Alexcy One Bldg. #51 Presidents Ave. Parañaque City', NULL, 1, '2026-11-19 10:43:04'),
(1748, 'Dianne\'s Cold Storage', NULL, NULL, 'cavite city public market', NULL, 1, '2026-11-19 10:43:04'),
(1749, 'DINER 55', NULL, NULL, '#134 V Luna extension sikatuna village', NULL, 1, '2026-11-19 10:43:04'),
(1750, 'DKD Noventa Burger Kiosk', NULL, NULL, '026 San Pedro Street,', NULL, 1, '2026-11-19 10:43:04'),
(1751, 'DONNA ORTEGA', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1752, 'Dory\'s Frozen Goods', NULL, NULL, 'Pasay Market', NULL, 1, '2026-11-19 10:43:04'),
(1753, 'Dykee\'s', NULL, NULL, 'Savano Park,Brgy San Manuel San Jose Del', NULL, 1, '2026-11-19 10:43:04'),
(1754, 'Driane\'s Food store', NULL, NULL, 'Commonwealth Market', NULL, 1, '2026-11-19 10:43:04'),
(1755, 'E & C FOOD HUB', NULL, '274 182 979', '185 Mabini st. Sabang Baliwag', NULL, 1, '2026-11-19 10:43:04'),
(1756, 'Eastworld Sales Philippines Inc.', NULL, '009-246-256-000', '20-A Industry Road 1 Victoneta Avenue', NULL, 1, '2026-11-19 10:43:04'),
(1757, 'Eden Uang', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1758, 'Edwin Chua', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1759, 'Edison Ching Padilla', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1760, 'Edsa Shangri-La Hotel and Resort Inc.', NULL, '000 662 878 000', '1 Garden Way Ortigas Center Mandaluyong C', NULL, 1, '2026-11-19 10:43:04'),
(1761, 'Eduardo Nunag Consumer Goods', NULL, NULL, 'Baluyot Compound, Cariño', NULL, 1, '2026-11-19 10:43:04'),
(1762, 'Edward Dela Cruz', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1763, 'El Bueno Food Inc.', NULL, '626 337 795 000', 'cebu city', NULL, 1, '2026-11-19 10:43:04'),
(1764, 'Elaine Alano', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1765, 'Elena Choa', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1766, 'Ellaine Franco', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1767, 'Elsie Ong', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1768, 'EM Sari-Sari Store', NULL, NULL, 'kadiwa market', NULL, 1, '2026-11-19 10:43:04'),
(1769, 'Embrace Cafe (Unlad)', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1770, 'Emman\'s store', NULL, NULL, 'kadiwa market', NULL, 1, '2026-11-19 10:43:04'),
(1771, 'Emily Frozen Food trading', NULL, NULL, 'San Pablo market', NULL, 1, '2026-11-19 10:43:04'),
(1772, 'EN ROUTE', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1773, 'Ethan and Evans Food Depot', NULL, '947 914 487 000', 'Delos Reyes Bldg. Magsaysay Ave DAD South Gen Santos City 9500', NULL, 1, '2026-11-19 10:43:04'),
(1774, 'Estaidha Frozen', NULL, NULL, 'San Pablo', NULL, 1, '2026-11-19 10:43:04'),
(1775, 'Eastern Blends Food Corp.', NULL, NULL, '35 kalayaan ave. Diliman Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(1776, 'Ericka Psalm E', NULL, NULL, 'Pasay Public Market', NULL, 1, '2026-11-19 10:43:04'),
(1777, 'Eva Gonzales', NULL, NULL, 'Evernew bldg.610 Penarubia st.', NULL, 1, '2026-11-19 10:43:04'),
(1778, 'Everything Gourmet Enterprises Inc', NULL, '637 583 373 00000', '337 Mc Arthur Hi-Way San Nicolas 2317 Bamban Tarlac', NULL, 1, '2026-11-19 10:43:04'),
(1779, 'FARM TO MAYANI INC.', NULL, NULL, 'Unit 2 g/f goldhill tower annapolis st', NULL, 1, '2026-11-19 10:43:04'),
(1780, 'Farmers Table Restaurant (MCH)', NULL, NULL, '2676 Agutaya st.Makati City', NULL, 1, '2026-11-19 10:43:04'),
(1781, 'Fattie Guys Food House', NULL, NULL, 'A.Mabini St. Poblacion I 4002 Nagcarlan Laguna', NULL, 1, '2026-11-19 10:43:04'),
(1782, 'Fifth Budget King Supermarket Philippines', NULL, '010 560 918 000', '0, Norzagaray Sta Maria Road Cay Pombo Santa Maria Bulacan 3022', NULL, 1, '2026-11-19 10:43:04'),
(1783, 'French Baker Inc.', NULL, '000 380 226 000', 'No.108 E. Rodriguez Jr. Ave Bagong Bayan Q.C', NULL, 1, '2026-11-19 10:43:04'),
(1784, 'Filomena Padilla', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1785, 'Filinvest Hospitality Corporation', NULL, '008 102 985 00002', 'Building A Lot 3 Sitio Punta Bunga yapak Boracay Island Malay Aklan 5608 Philippines', NULL, 1, '2026-11-19 10:43:04'),
(1786, 'Flavorlicious inc.', NULL, '009 351 169 000', '126 A Cenacle Drive Sanville Subd.', NULL, 1, '2026-11-19 10:43:04'),
(1787, 'Florence Lazaro', NULL, NULL, 'Zapote Market', NULL, 1, '2026-11-19 10:43:04'),
(1788, 'FOOD DETAILS INC.', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1789, 'Food Patrol Trading', NULL, NULL, '126 Kitma Road,Baguio City', NULL, 1, '2026-11-19 10:43:04'),
(1790, 'Food Politics', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1791, 'FoodParks By Raintree', NULL, NULL, 'Jones AllDay 26th st.Bgc.Taguig City', NULL, 1, '2026-11-19 10:43:04'),
(1792, 'Foodgasm', NULL, NULL, 'Tanigue Caloocan', NULL, 1, '2026-11-19 10:43:04'),
(1793, 'Fourman Ventures Corporation', NULL, '010-550-604-00000', '13 Tandang Sora Avenue', NULL, 1, '2026-11-19 10:43:04'),
(1794, 'FRABELLE MARKET CORPORATIION', NULL, NULL, '1051 NOTHBAY BLVD.SOUTH,NAVOTAS CITY', NULL, 1, '2026-11-19 10:43:04'),
(1795, 'Francis Meatshop', NULL, NULL, 'Carmona Cavite Public Market', NULL, 1, '2026-11-19 10:43:04'),
(1796, 'FRENZ MANALILI', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1797, 'Fuesto', NULL, NULL, '397 Hipodromo st. Sta Mesa', NULL, 1, '2026-11-19 10:43:04'),
(1798, 'Gab Frozen (JNB Makiling Calamba)', NULL, NULL, 'JNB Makiling', NULL, 1, '2026-11-19 10:43:04'),
(1799, 'Gammad Payment Center', NULL, '308-688-856-000', 'Basement 1', NULL, 1, '2026-11-19 10:43:04'),
(1800, 'GI LAO', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1801, 'Gil Esptipona', NULL, NULL, 'Masbate City', NULL, 1, '2026-11-19 10:43:04'),
(1802, 'Gilbert Manila', NULL, NULL, 'Pasay Public Market', NULL, 1, '2026-11-19 10:43:04'),
(1803, 'GLADYS STORE', NULL, NULL, '459 BOCOBO ST.BRGY. VERGARA', NULL, 1, '2026-11-19 10:43:04'),
(1804, 'Global 168 Marketing Corp.', NULL, '414 198 411 00000', 'Columbia Fruit Trader Bldg.', NULL, 1, '2026-11-19 10:43:04'),
(1805, 'Golden Buddha Food Hub', NULL, NULL, 'Brgy. Taytay, Nagcarlan Laguna', NULL, 1, '2026-11-19 10:43:04'),
(1806, 'Golden Camarines', NULL, '271 708 263 000', 'Purok San isidro talisay camarines norte', NULL, 1, '2026-11-19 10:43:04'),
(1807, 'Golden Camarines:GC-Albay', NULL, NULL, 'Purok San isidro talisay camarines norte', NULL, 1, '2026-11-19 10:43:04'),
(1808, 'Golden Camarines:GC-Daet', NULL, NULL, 'Purok San isidro talisay camarines norte', NULL, 1, '2026-11-19 10:43:04'),
(1809, 'Golden Camarines:GC-Naga', NULL, NULL, 'Purok San isidro talisay camarines norte', NULL, 1, '2026-11-19 10:43:04'),
(1810, 'Golden Brew Cavite Coffee Shop', NULL, NULL, '188 P. Burgos St. Sapa 2 Rosario Cavite', NULL, 1, '2026-11-19 10:43:04'),
(1811, 'Goodfare Trading', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1812, 'Gracelyn Sari-Sari Store', NULL, NULL, 'San Benito Alamino\'s Laguna', NULL, 1, '2026-11-19 10:43:04'),
(1813, 'Grace Gabrinao', NULL, NULL, 'Molito Life Style Center', NULL, 1, '2026-11-19 10:43:04'),
(1814, 'GRACE LASANAS', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1815, 'Grocee', NULL, NULL, 'balintawak market', NULL, 1, '2026-11-19 10:43:04'),
(1816, 'Grupo Ramos Enterprise and Trading Corporation', NULL, '670 858 127 00000', 'Tinga Labak 4200 Batangas City Batangas Philippines', NULL, 1, '2026-11-19 10:43:04'),
(1817, 'HAMOR FOOD PRODUCTS STORE', NULL, NULL, 'TAHANAN VILLAGE BRGY.SAN GABRIEL GMA CAVITE BLK 10 LOT 32', NULL, 1, '2026-11-19 10:43:04'),
(1818, 'Happiest Tummy Restaurant Corp.', NULL, '659-073-177-000', NULL, NULL, 1, '2026-11-19 10:43:04'),
(1819, 'HAPPY TEAS ASIA INC.', NULL, NULL, '431 tandang sora Avenue Culiat', NULL, 1, '2026-11-19 10:43:04'),
(1820, 'Hazel Candelario', NULL, '252 779 462 000', 'Shop 7 Clubhouse Bonifacio Heights Lawton', NULL, 1, '2026-11-19 10:43:04'),
(1821, 'Heidi Vidal', NULL, NULL, 'Blk 13 lot 8 Albania st.Adelina Sub.', NULL, 1, '2026-11-19 10:43:04'),
(1822, 'Hilda Sari-Sari Store', NULL, NULL, 'Stall GFU-17 Litex Wet Market Litex Road Commonwealth District 2 QC', NULL, 1, '2026-11-19 10:43:04'),
(1823, 'Hi-Top Supermart Inc.', NULL, NULL, '1650-1652 Quezon Ave.cor', NULL, 1, '2026-11-19 10:43:04'),
(1824, 'Hi-Top Supermart Inc.:HI-Quezon Ave', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1825, 'Hi - Top Supermart Inc.', NULL, NULL, '35 Aurora Blvd.cor F. Castillo Project 4 quezon city', NULL, 1, '2026-11-19 10:43:04'),
(1826, 'Hightower, Inc.', NULL, NULL, 'San Antonio 1 Seacon Road', NULL, 1, '2026-11-19 10:43:04'),
(1827, 'HILAGANG EDSA TOURIST INC.', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1828, 'HG3P Enterprise', NULL, '105 889 378 00002', 'L2 B3 PH1C Greenwoods executive village San andres cainta rizal', NULL, 1, '2026-11-19 10:43:04'),
(1829, 'Hofu Japanese Restaurant', NULL, '727-073-911-000', NULL, NULL, 1, '2026-11-19 10:43:04'),
(1830, 'Home Baking Depot', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1831, 'Home Grocer Grocery Products Trading', NULL, '353-234-694-00000', '3065 Nagtahan St. San Miguel', NULL, 1, '2026-11-19 10:43:04'),
(1832, 'Hungry Treats Food Corp.', NULL, NULL, '195 ILO Bldg G. Araneta Ave', NULL, 1, '2026-11-19 10:43:04'),
(1833, 'Iglesia Ni Cirsto - NEW ERA CANTEEN 2', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1834, 'Iglesia Ni Cirsto - FCC', NULL, NULL, 'FACULTY CONDO CANTEEN', NULL, 1, '2026-11-19 10:43:04'),
(1835, 'Iglesia Ni Cristo (Central Kitchen)', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1836, 'Iglesia Ni Cristo PSB Canteen', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1837, 'Iglesia Ni cristo - School Of Ministry', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1838, 'ILT Food Products', NULL, '248 493 555 001', '196 Corrales Avenue barangay 29 Cagayan De Oro City 9000', NULL, 1, '2026-11-19 10:43:04'),
(1839, 'ILOILO Prime Food Ventures Corp.', NULL, '602 029 637 00000', '96 J. De Leon Kauswagan 5000 IloIlo City ( capital) IloILo', NULL, 1, '2026-11-19 10:43:04'),
(1840, 'Inn Reource Philippines OPC', NULL, NULL, 'Savano Park Quirino Highway  San Manuel', NULL, 1, '2026-11-19 10:43:04'),
(1841, 'IPlay Marketing Inc.', NULL, '009 191 158 0000', 'JP Rizal street Poblacion 5503', NULL, 1, '2026-11-19 10:43:04'),
(1842, 'J3A Food Line Inc.', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1843, 'Jac Meatshop (GSL)', NULL, NULL, 'Cabuyao Banay-Banay', NULL, 1, '2026-11-19 10:43:04'),
(1844, 'Jacob\'s Bar & Grill', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1845, 'Jacob\'s Basic First Ventures', NULL, NULL, 'Jacobs Basic First Ventures', NULL, 1, '2026-11-19 10:43:04'),
(1846, 'Jacqueline Baura', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1847, 'Jaja Durano', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1848, 'James Sapida', NULL, NULL, 'Tagaytay City', NULL, 1, '2026-11-19 10:43:04'),
(1849, 'JAMIE DEVESA', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1850, 'Janewa Mae Sedantes', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1851, 'Janeth Store', NULL, NULL, 'Molino Public Market', NULL, 1, '2026-11-19 10:43:04'),
(1852, 'Jazeel Food Services', NULL, NULL, '17B Villa Theresa Subdivision Marulas Mc', NULL, 1, '2026-11-19 10:43:04'),
(1853, 'JC Store', NULL, NULL, 'Malansing Market', NULL, 1, '2026-11-19 10:43:04'),
(1854, 'JD Frozen Store', NULL, NULL, 'San Pablo Public Market', NULL, 1, '2026-11-19 10:43:04'),
(1855, 'Jenina Sicosana', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1856, 'Jenma Food Corp.', NULL, '010-721-832-000', '144 Gen E. Topacio H. Poblacion', NULL, 1, '2026-11-19 10:43:04'),
(1857, 'Jeruel Grancapal', NULL, NULL, 'Jamaica ii Forest Hills Brgy. Sta. Monica', NULL, 1, '2026-11-19 10:43:04'),
(1858, 'Jester Limbing', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1859, 'Jessica Meatshop & Frozen Foods', NULL, NULL, 'Pick Up to Petron Cabuyao banay banay', NULL, 1, '2026-11-19 10:43:04'),
(1860, 'Jewel Ann Valeriano', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1861, 'Jhoan Bautista', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1862, 'JHOBELLE ARANTE', NULL, NULL, 'KAAGAPAY RD.BRGY 188 PH 12', NULL, 1, '2026-11-19 10:43:04'),
(1863, 'JHQ Frozen', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1864, 'Jians / JMS Food Corp.', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1865, 'JJF Frozen Goods', NULL, '252-941-960-00002', 'Brgy. mabanogkog Road', NULL, 1, '2026-11-19 10:43:04'),
(1866, 'JJP Meat Trading', NULL, NULL, 'MEET UP Food Crafters Fcatory  Outlet Dalagang Bukid St. Malabon', NULL, 1, '2026-11-19 10:43:04'),
(1867, 'JMax', NULL, NULL, 'Alabang Public Market', NULL, 1, '2026-11-19 10:43:04'),
(1868, 'JNB Food Products', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1869, 'JNBYSON Frozen Food Trading', NULL, NULL, 'blk 1 lot 1 phase 10 golden city subd.', NULL, 1, '2026-11-19 10:43:04'),
(1870, 'JNS Food catering services', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1871, 'J.N.J Services Based Specialist And Food Products Retailing', NULL, NULL, '2nd Floor 457 General Yengco St. Bayan Luma III 4103 City of Imus Cabite Philippines', NULL, 1, '2026-11-19 10:43:04'),
(1872, 'Jnj Frozen Goods', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1873, 'Jo Garde', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1874, 'Joaquin Salazar', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1875, 'Joey (NGBL)', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1876, 'JORDAN SUMAMPONG', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1877, 'Jon Ace Sulit', NULL, NULL, 'Toplis', NULL, 1, '2026-11-19 10:43:04'),
(1878, 'Jose Mari 101\'s', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1879, 'JOSEPH ALMONTE', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1880, 'Joy Villaviray', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1881, 'JPCC Food Hub', NULL, NULL, 'Taytay Rizal', NULL, 1, '2026-11-19 10:43:04'),
(1882, 'JRJ wet and dry goods', NULL, NULL, 'Paliparan site Phase 3', NULL, 1, '2026-11-19 10:43:04'),
(1883, 'JRL Endaya inc.', NULL, '007-936-735-000', 'Cabuyao Central Subd.(commercial area)', NULL, 1, '2026-11-19 10:43:04'),
(1884, 'OH MEAL STORE', NULL, NULL, 'Poblacion Sta.maria', NULL, 1, '2026-11-19 10:43:04'),
(1885, 'JU Enterprise', NULL, NULL, 'AU Gold storage Ben Ninoy', NULL, 1, '2026-11-19 10:43:04'),
(1886, 'Julie San Pablo', NULL, NULL, 'Sta.Maria Market', NULL, 1, '2026-11-19 10:43:04'),
(1887, 'JULIE ANN MONTESA', NULL, NULL, '940 M Naval St San Jose Navotas City', NULL, 1, '2026-11-19 10:43:04'),
(1888, 'JW STORE', NULL, NULL, '2845 CABRERA ST PASAY', NULL, 1, '2026-11-19 10:43:04'),
(1889, 'KABSAT LA UNION', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1890, 'Kaizentea', NULL, NULL, 'casa sta ana building', NULL, 1, '2026-11-19 10:43:04'),
(1891, 'Kamille Brouwers', NULL, NULL, 'Pasig City', NULL, 1, '2026-11-19 10:43:04'),
(1892, 'Jonathan Morgado', NULL, NULL, 'Meycauayan Market', NULL, 1, '2026-11-19 10:43:04'),
(1893, 'Kape-Ilokano ( Coffee Shop ) OPC', NULL, NULL, 'District 1 Cauayan City Isabela', NULL, 1, '2026-11-19 10:43:04'),
(1894, 'Kareila Management Corporation', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1895, 'Ronalyn Store', NULL, NULL, 'Meycauayan Market', NULL, 1, '2026-11-19 10:43:04'),
(1896, 'Leony Store', NULL, NULL, 'Meycauayan Market', NULL, 1, '2026-11-19 10:43:04'),
(1897, 'Kathy Magsino', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1898, 'NENENG V STORE', NULL, NULL, 'caypombo Sta.maria', NULL, 1, '2026-11-19 10:43:04'),
(1899, 'Katy Lam', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1900, 'Katrina Bernardo', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1901, 'KAYE BUNAGAN', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1902, 'Kaye Zosimo', NULL, NULL, '68 Rodriguez -II subd.Dampalit Malabon', NULL, 1, '2026-11-19 10:43:04'),
(1903, 'KC Store', NULL, NULL, 'Blumetrit Market', NULL, 1, '2026-11-19 10:43:04'),
(1904, 'KD Munchies Snack Corner', NULL, '225 337 461 00001', NULL, NULL, 1, '2026-11-19 10:43:04'),
(1905, 'KEMP', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1906, 'Chan Rey Kenneth Go - Malolos', NULL, NULL, '3180 Valencia St Malolos Bulacan', NULL, 1, '2026-11-19 10:43:04'),
(1907, 'Chan Rey Kenneth Go - Muntinlupa', NULL, NULL, '45-C Katihan Rd. Brgy. Poblacion 1776 Muntinlupa City', NULL, 1, '2026-11-19 10:43:04'),
(1908, 'Chan, Rey Kenneth Go - Cavite City', NULL, NULL, '(Beside Sto. Niño Parish) P.Burgos San Roque Cavite City', NULL, 1, '2026-11-19 10:43:04'),
(1909, 'Wong Ray Mark Chan - Guagua', NULL, NULL, '71 cardinal santos ave. sto nino guagua pampanga', NULL, 1, '2026-11-19 10:43:04'),
(1910, 'Wong Ray Mark Chan - Parang', NULL, NULL, '100 B.G. Molina St.Parang Marikina City', NULL, 1, '2026-11-19 10:43:04'),
(1911, 'Wong Raymond Chan - Bagong Barrio', NULL, NULL, '188 Gen Tirona st.cor malolos ave brgy 140 caloocan city', NULL, 1, '2026-11-19 10:43:04'),
(1912, 'Wong Raymond Chan - Silang', NULL, NULL, '136 JP Rizal St. Silang Cavite', NULL, 1, '2026-11-19 10:43:04'),
(1913, 'Wong Raymond Chan - Arayat', NULL, NULL, '28 j.m espino st brgy poblacion arayat', NULL, 1, '2026-11-19 10:43:04'),
(1914, 'Wong, Bunsiok Chan - Sampaloc', NULL, NULL, '2179 G. Tuazon St. Zone 053 Sampaloc Manila', NULL, 1, '2026-11-19 10:43:04'),
(1915, 'Wong Ray Mark Chan - Blumentritt', NULL, NULL, '2437 RIZAL AVE. BRGY 209 ZONE 019 DST II TONDO MANILA 1014', NULL, 1, '2026-11-19 10:43:04'),
(1916, 'Wong Raymond Chan - Frisco', NULL, NULL, '990 Del Monte Avenue Damayan,Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(1917, 'Daily Value Marketing Corporation', NULL, NULL, '81 Putol Street San Isidro Cabuyao Laguna', NULL, 1, '2026-11-19 10:43:04'),
(1918, 'Kendrick Go', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1919, 'Kenny Chua', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1920, 'Kenya Mendoza', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1921, 'Khate and Carl', NULL, NULL, '101 Narra st. Marikina Heights', NULL, 1, '2026-11-19 10:43:04'),
(1922, 'KHRISTINE VILLAMIN', NULL, NULL, 'Unit 5315 spazio bernardo condo sauyo', NULL, 1, '2026-11-19 10:43:04'),
(1923, 'KICK STAND CAFE', NULL, NULL, 'L103 WEST GATE CENTER FILINVEST', NULL, 1, '2026-11-19 10:43:04'),
(1924, 'Killion', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1925, 'Killion Merchandising Corp.', NULL, '240 407 750 000', '42 Orosco st.', NULL, 1, '2026-11-19 10:43:04'),
(1926, 'KOR Asian Enterprises Inc.', NULL, '010 839 154 000', 'Plaza 2 cartimar shopping pasay', NULL, 1, '2026-11-19 10:43:04'),
(1927, 'Kristine Dino', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1928, 'KUHN ARTISANALES INC.', NULL, NULL, 'BASEMENT 3 ASCOTH GLORIETTA 4', NULL, 1, '2026-11-19 10:43:04'),
(1929, 'Kyle Frozen Food', NULL, NULL, 'Gentri height p4 blk 39 lot 14', NULL, 1, '2026-11-19 10:43:04'),
(1930, 'KJML Store', NULL, NULL, 'Tagapo Sta Rosa Laguna', NULL, 1, '2026-11-19 10:43:04'),
(1931, 'La Virgina Ristorante Inc.', NULL, '618-299-182-000', '106 sct rallos street sacred heart', NULL, 1, '2026-11-19 10:43:04'),
(1932, 'Landmark', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1933, 'City Super Alabang Inc.', NULL, '009 149 884 00000', 'Landmark-Alabang Bldg. Civic drive Filinvest City Alabang', NULL, 1, '2026-11-19 10:43:04'),
(1934, 'City Super Incorporated', NULL, '205 412 358 00000', 'Edsa cor.Mindanao Ave Ext Bagong Pag asa', NULL, 1, '2026-11-19 10:43:04'),
(1935, 'CitySuper Nuvali Inc.', NULL, '010 179 657 00000', 'Brgy A Solenad 3 Ayala Malls Solenad Nuvali', NULL, 1, '2026-11-19 10:43:04'),
(1936, 'The Landmark Corporation.', NULL, NULL, 'Three Pakkade Building 30th st. cor. Lane A Fort Bonifacio,Bonifacio Global City', NULL, 1, '2026-11-19 10:43:04'),
(1937, 'The Landmark Corporation', NULL, '000 148 285 00000', 'Ayala center makati avenue san lorenzo', NULL, 1, '2026-11-19 10:43:04'),
(1938, 'The Landmark Manila Bay Corporation', NULL, '733-284-869-00000', 'Pres Diosdado Macapagal Blvd.cor Aseana Ave tambo', NULL, 1, '2026-11-19 10:43:04'),
(1939, 'Lazo Odalyn Boneza', NULL, NULL, 'G/F south  WingHotel Savano,', NULL, 1, '2026-11-19 10:43:04'),
(1940, 'LCC', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1941, 'Larry Food Store', NULL, NULL, 'Novaliches Market', NULL, 1, '2026-11-19 10:43:04'),
(1942, 'La Consumidores Corp.', NULL, '007 530 466 000', 'Bonot Legazpi ALB 4500 Phil.', NULL, 1, '2026-11-19 10:43:04'),
(1943, 'La Toca', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1944, 'L.Lauta Cold Cuts Store', NULL, NULL, '249 E.Dela Paz St. Sta Elena,marikina', NULL, 1, '2026-11-19 10:43:04'),
(1945, 'LIBERTAD CONSUMERS CORP.', NULL, '005-716-620', 'Pili LBT Cold Storage, PNRC Sagrada Pili (Capital)', NULL, 1, '2026-11-19 10:43:04'),
(1946, 'LION COMMERCIAL CORPORATION', NULL, '005437231-00000', 'Brgy. Bonot Legaspi City ALB, 4500 PH', NULL, 1, '2026-11-19 10:43:04'),
(1947, 'LION COMMERCIAL CORPORATION - CENTRO POB.', NULL, NULL, 'Centro Pob. Bagumbayan, Mckinley St.', NULL, 1, '2026-11-19 10:43:04'),
(1948, 'Libertad Consumers Corporation', NULL, NULL, 'Legazpi Alb 4500 Phil', NULL, 1, '2026-11-19 10:43:04'),
(1949, 'Shopmore Commercial Corporation', NULL, '005-769-633-014', 'Glacier SPM. Depot, Bonot', NULL, 1, '2026-11-19 10:43:04'),
(1950, 'Le Professional Foodservice Concepts Inc', NULL, '008 936 549 000', '2738 F.B Harrison St. Brgy 075 Pasay City', NULL, 1, '2026-11-19 10:43:04'),
(1951, 'Level Up KTV Billiards', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1952, 'Lg Food Mktg.Inc.', NULL, NULL, 'Rd.44 Lot 11 Blk 25 Congress Village', NULL, 1, '2026-11-19 10:43:04'),
(1953, 'LIBERTAD TOURIST DEVELOPMENT INC.', NULL, NULL, '54 Libertad st.barangay 76 san rafael', NULL, 1, '2026-11-19 10:43:04'),
(1954, 'Liezel and Zaldy', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1955, 'LILJ Marketing', NULL, '272 349 962 000', '363 Purok 3 sta lucia road,san', NULL, 1, '2026-11-19 10:43:04'),
(1956, 'Linda Store', NULL, NULL, 'Imus Market', NULL, 1, '2026-11-19 10:43:04'),
(1957, 'LION COMMERCIAL CORPORATION - PEÑARANDA', NULL, NULL, 'LION COMMERCIAL CORPORATION', NULL, 1, '2026-11-19 10:43:04'),
(1958, 'LION COMMERCIAL CORPORATION - QUEZON AVE', NULL, NULL, 'LION COMMERCIAL CORPORATION', NULL, 1, '2026-11-19 10:43:04'),
(1959, 'LION COMMERCIAL CORPORATION - ZIGA  AVE.', NULL, NULL, 'ZIGA AVE. TABACO CITYT ALBAY', NULL, 1, '2026-11-19 10:43:04'),
(1960, 'Liza Pili Store', NULL, NULL, 'Suki San Pedro Public Market', NULL, 1, '2026-11-19 10:43:04'),
(1961, 'Ling Ling', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1962, 'Little Stariee', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1963, 'Lito-hauler', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1964, 'LM ENT Consumer goods wholesaling', NULL, '233 649 993 000', '574 Edsa Brgy 95 1400 City of Caloocan', NULL, 1, '2026-11-19 10:43:04'),
(1965, 'LMB GROCERY', NULL, NULL, '412 SAN FERNANDO ST.BINONDO', NULL, 1, '2026-11-19 10:43:04'),
(1966, 'Lourdes Store', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1967, 'LS8888', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1968, 'LSP Marketing', NULL, NULL, '#26 daisy cor. aster st. west fairview', NULL, 1, '2026-11-19 10:43:04'),
(1969, 'LYKA SAGUN', NULL, NULL, 'CEU,9 MENDIOLA ST. SAN MIGUEL', NULL, 1, '2026-11-19 10:43:04'),
(1970, 'LZV FOODOPHILE FOOD SERVICES', NULL, '108-004-621', NULL, NULL, 1, '2026-11-19 10:43:04'),
(1971, 'Ma.Charlene Sheryl Ann Directo Batanes', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1972, 'M.C.Y', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1973, 'Marcos,Analie Madrid - Matt-Matt Marketing', NULL, NULL, 'isabela Cauayan Brgy. Labinab', NULL, 1, '2026-11-19 10:43:04'),
(1974, 'Ma\'am Josie', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1975, 'Mac and Wendy Dy', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1976, 'Made Nice Inc.', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1977, 'Mae Cunanan', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1978, 'Mai Mai Frozen Goods', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1979, 'Makati Shangri-la Hotel and Resort Incorporated', NULL, NULL, 'Ayala Avenue corner Makati Ave, San Lorenzo 1223 City of Makati NCR, Fourth District Philippines', NULL, 1, '2026-11-19 10:43:04'),
(1980, 'Makati Shangri-la Hotel and Resort Incorporated.', NULL, NULL, 'Yapak Boracay Island 5608 Malay Aklan Philippines', NULL, 1, '2026-11-19 10:43:04'),
(1981, 'Mack-mack Store', NULL, NULL, 'Bambang Market', NULL, 1, '2026-11-19 10:43:04'),
(1982, 'Malabanan, Ma.Gina Guiruela', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1983, 'Mam Ana Gascon', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1984, 'MAM CAMILLE ENGCO', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1985, 'Mam Cecille Padua', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1986, 'Mam Emma', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1987, 'Mam Gina Lim', NULL, NULL, 'Columbia Fruit Trader Building', NULL, 1, '2026-11-19 10:43:04'),
(1988, 'Mam Irene', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1989, 'Mam Joan', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1990, 'Mam Mar Tan', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1991, 'Mam Michelle Pallarco', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1992, 'Mam Mimi', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1993, 'Mam Loids', NULL, NULL, '42 col S.E Tolentino Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(1994, 'MAM PINKY', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1995, 'Man Yu So', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1996, 'Mang Juan Franchise', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(1997, 'MANILA GRAND OPERA HOTEL', NULL, NULL, 'Doroteo Jose,Rizal Ave Manila', NULL, 1, '2026-11-19 10:43:04'),
(1998, 'Manila Marriott Hotel', NULL, NULL, '#2 Resort Drive Pasay City', NULL, 1, '2026-11-19 10:43:04'),
(1999, 'MANLA WHILGOLD', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2000, 'Manny Guarin (KAP)', NULL, NULL, '#762 St. Rose Subdv. Payatas Road', NULL, 1, '2026-11-19 10:43:04'),
(2001, 'Mannix Dela Peña', NULL, NULL, 'Calamba Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2002, 'Manilyn Malimban', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2003, 'Marvin Store', NULL, NULL, 'Pritil Market', NULL, 1, '2026-11-19 10:43:04'),
(2004, 'Mara Francheska Samarista', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2005, 'Marby', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2006, 'Marby Food Ventures Corp.', NULL, '000-057-562-000', '1002 San Francisco, Bulakan Bulacan', NULL, 1, '2026-11-19 10:43:04'),
(2007, 'MARGA CRUZ', NULL, NULL, 'Metro plaza mall bagong silang', NULL, 1, '2026-11-19 10:43:04'),
(2008, 'Mar Frozen Food', NULL, NULL, 'Bahayang Pag Asa  Talipapa Market Imus Cavite', NULL, 1, '2026-11-19 10:43:04'),
(2009, 'Mar Frozen Food (Bacoor)', NULL, NULL, 'Bacoor Zapote Public Market', NULL, 1, '2026-11-19 10:43:04'),
(2010, 'Mam Maleen', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2011, 'Maribeth Yeung', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2012, 'Maricel - Kadiwa', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2013, 'Maricon Mendoza', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2014, 'Mariel Dizon', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2015, 'MARU PANGASNAN', NULL, NULL, '17 NATIVIDAD CALERO MORONG RIZAL', NULL, 1, '2026-11-19 10:43:04'),
(2016, 'Mary Liza', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2017, 'Mav\'s Burger', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2018, 'Mayie\'s Meatshop', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2019, 'MCS (Michelle Siervo)', NULL, NULL, 'MCS (Michelle Siervo)', NULL, 1, '2026-11-19 10:43:04'),
(2020, 'McWilson Corp.', NULL, '241 495 356 000', '#61 Wilbenson Building cor. Banawe St. Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2021, 'Meathub (J. Bañez)', NULL, NULL, '#141 S. Asistio,East  Grace Park', NULL, 1, '2026-11-19 10:43:04'),
(2022, 'MEET MY MEAT - THE FROZEN CAPITAL', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2023, 'Mega C Food Store', NULL, NULL, 'Cabuyao Banay-Banay (Katapat ng JAC MEATSHOP (GSL)', NULL, 1, '2026-11-19 10:43:04'),
(2024, 'Mel & Fani Store', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2025, 'Melissa Limcaoco', NULL, NULL, 'Bel Air Makati', NULL, 1, '2026-11-19 10:43:04'),
(2026, 'Mercy & Melleth Enterprises', NULL, NULL, 'San pablo Public Market', NULL, 1, '2026-11-19 10:43:04'),
(2027, 'Ayagold Retailers, Inc.', NULL, NULL, 'B106 G/F uptown center,Katipunan', NULL, 1, '2026-11-19 10:43:04'),
(2028, 'MET-Gaspar', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2029, 'MET - Cris', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2030, 'MET food Office', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2031, 'MET Food Q.C Warehouse', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2032, 'Melan Store', NULL, NULL, 'General Trias Public Market', NULL, 1, '2026-11-19 10:43:04'),
(2033, 'Metro Gallery', NULL, NULL, '214 Ortega st.San Juan Manila', NULL, 1, '2026-11-19 10:43:04'),
(2034, 'MFood Ventures Corp.', NULL, '618 651 777 00000', '22 C 4th St, Rolling Hills', NULL, 1, '2026-11-19 10:43:04'),
(2035, 'Myhel Food Distribution', NULL, NULL, 'Blk 30 L 26 Anonas st.Meadowood Executive Village bacoor cavite', NULL, 1, '2026-11-19 10:43:04'),
(2036, 'MFR FOODS CORP.', NULL, NULL, 'PINANGGAAN JAEN NUEVA ECIJA', NULL, 1, '2026-11-19 10:43:04'),
(2037, 'Mia Bella Corporation', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2038, 'MICHELLE DEL ROSARIO', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2039, 'Michael Jaumann ( TGH the Greenhouse )', NULL, NULL, 'Boracay aklan', NULL, 1, '2026-11-19 10:43:04'),
(2040, 'Michelle Tanking', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2041, 'ML FOODSTUFF', NULL, NULL, '29 SAN DIEGO ST.MARULAS', NULL, 1, '2026-11-19 10:43:04'),
(2042, 'MLE Frozen Product Trading', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2043, 'Mon Malonzo', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2044, 'Monster Burger', NULL, NULL, 'Cubao Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2045, 'MOOD', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2046, 'Modern Tradition Restaurant Group Corp.', NULL, '010 141 875 000', '780 Banawe street Brgy Siena Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2047, 'Mommy Loida Food OPC', NULL, '605 948 263 00000', '24-B Freedom St. Village Pasong Tamo 1107 Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2048, 'Mr. Patatas', NULL, NULL, 'Mr. Patatas', NULL, 1, '2026-11-19 10:43:04'),
(2049, 'Mr. Potato', NULL, NULL, 'Cebu City', NULL, 1, '2026-11-19 10:43:04'),
(2050, 'Mr. Potatoes Fries Station', NULL, '388 753 994 000', 'Blk 3 Lot 57 mayor\'s drive Brgy G', NULL, 1, '2026-11-19 10:43:04'),
(2051, 'Mylene Madrigal', NULL, NULL, 'Ph 7 Blk 7 Lot 9, Emerald St. Pacita 1,', NULL, 1, '2026-11-19 10:43:04'),
(2052, 'MYLYN', NULL, NULL, '138 DE GARCIA ST.BRGY MANGGAHAN', NULL, 1, '2026-11-19 10:43:04'),
(2053, 'Myron & Lorraine Food Shop', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2054, 'Napoleon Ong', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2055, 'Naz Acain', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2056, 'Nelia Store - Ms.Ronilia Rosell', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2057, 'Neal Matthew Uy', NULL, NULL, '1227 Gelinos st.cor.Dapitan Sampaloc', NULL, 1, '2026-11-19 10:43:04'),
(2058, 'Neil Jhansen Javier', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2059, 'Nelly Camacho', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2060, 'Nelson Ramillo', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2061, 'NENZO FOOD CORP.', NULL, NULL, 'Meycauyan,Bulacan', NULL, 1, '2026-11-19 10:43:04'),
(2062, 'NEPO MINI MART', NULL, NULL, 'EAST FORBESMANSIONS,FELIX MANALO', NULL, 1, '2026-11-19 10:43:04'),
(2063, 'New Coast Hotel, Inc.', NULL, '220 609 558 000', '1588 M.H Del PIlar  cor. Pedro Gil', NULL, 1, '2026-11-19 10:43:04'),
(2064, 'New Señorito Frozen Food', NULL, '217 053 833 00000', 'blk 20 lot 27 & 31, Dagat dagatan ave.', NULL, 1, '2026-11-19 10:43:04'),
(2065, 'NG Chain Group', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2066, 'Alabang Supermarket Corporation', NULL, '003 840 587 00000', 'commerce ave. cor theater dr. ayala alabang', NULL, 1, '2026-11-19 10:43:04'),
(2067, 'UM Superfoods Corp.', NULL, '009 801 157 00001', 'Capital Commons Shaw Blvd. cor. Meralco ave. pasig city', NULL, 1, '2026-11-19 10:43:04'),
(2068, 'Unimart Incorporated', NULL, '00 062 391 000', 'G/F Mckinley arcade plaza bldg.', NULL, 1, '2026-11-19 10:43:04'),
(2069, 'Nazaire\'s Cold Storage', NULL, NULL, 'cavite city public market', NULL, 1, '2026-11-19 10:43:04'),
(2070, 'Nhel & Yen Store', NULL, NULL, 'Merkado De Calamba', NULL, 1, '2026-11-19 10:43:04'),
(2071, 'Nito\'s Enterprises', NULL, NULL, 'Nueva Ecija', NULL, 1, '2026-11-19 10:43:04'),
(2072, 'New Era Canteen 2', NULL, NULL, 'Iglesia Ni Cristo Central', NULL, 1, '2026-11-19 10:43:04'),
(2073, 'NO BIA, INC.', NULL, '209-413-945-00000', '1215 C. Governor\'s Drive Bansal 4116', NULL, 1, '2026-11-19 10:43:04'),
(2074, 'Northpoint Inc.', NULL, NULL, 'Lot 1&2 rd.Sta.Maria industrial park comp', NULL, 1, '2026-11-19 10:43:04'),
(2075, 'noted', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2076, 'O-Time Milktea & Coffee Snack House', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2077, 'Odeth', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2078, 'One 8 One Cafe & Resto', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2079, 'OUI Meema Cafe OPC', NULL, '601-197-419-00000', NULL, NULL, 1, '2026-11-19 10:43:04'),
(2080, 'Pacific', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2081, 'Pastil King', NULL, NULL, '1630 Maharlika Rd, Taguig', NULL, 1, '2026-11-19 10:43:04'),
(2082, 'Pat Store', NULL, NULL, 'Kalentong Market', NULL, 1, '2026-11-19 10:43:04'),
(2083, 'Perry Jane Viray', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2084, 'Philippine Seven Corporation', NULL, '000 390 189 00000', NULL, NULL, 1, '2026-11-19 10:43:04'),
(2085, 'PHYSICAL DISTRIBUTION NETWORK INC.', NULL, NULL, '126 BANAOANG MANGALDAN PANGASINAN', NULL, 1, '2026-11-19 10:43:04'),
(2086, 'Pia Sagario Vera Cruz', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2087, 'Poleng Cabasag', NULL, NULL, '935 gonzalvo st.panginay balagtas bulaca', NULL, 1, '2026-11-19 10:43:04'),
(2088, 'Popperuu', NULL, NULL, 'Apricot st.', NULL, 1, '2026-11-19 10:43:04'),
(2089, 'Pouf Inc', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2090, 'PPCI Warehouse 1', NULL, NULL, 'Tabacalera Compound #900 Romualdez st.', NULL, 1, '2026-11-19 10:43:04'),
(2091, 'Princess Arnel Store', NULL, NULL, 'Tanza Public Market', NULL, 1, '2026-11-19 10:43:04'),
(2092, 'Prime Budget King Supermarket Corporation', NULL, '627 547 708 00000', '214 T. Santiago Viente Reales 1446 City of Valenzuela  NCR , Third district Philippines', NULL, 1, '2026-11-19 10:43:04'),
(2093, 'Prime Foodlab Innovation Inc.', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04');
INSERT INTO `clients` (`id`, `client_name`, `qb_list_id`, `tin`, `business_address`, `payment_terms`, `active`, `created_at`) VALUES
(2094, 'Prime Asia Consolidators Inc.', NULL, '007 805 292', '23 SEB Commercial', NULL, 1, '2026-11-19 10:43:04'),
(2095, 'Pronto NL Distribution Inc.', NULL, '442-803-995', 'LUCAO DAGUPAN CITY PANGASINAN', NULL, 1, '2026-11-19 10:43:04'),
(2096, 'Psalm E Frozen store', NULL, NULL, 'Pasay Public Market', NULL, 1, '2026-11-19 10:43:04'),
(2097, 'Puregold Duty Free Subic, Inc', NULL, '204-137-024-000', 'Former K.O.G Along Rizal Avenue Argonaut Highway Subic Bay, Freeport Zone Olongapo City Philippines', NULL, 1, '2026-11-19 10:43:04'),
(2098, 'Puregold DutyFree Inc.', NULL, '003-937-673-00000', 'C.M Recto Higway Corner p. Kalaw st.Clarkfield ,Pampanga Philippines', NULL, 1, '2026-11-19 10:43:04'),
(2099, 'Puregold Price Club Inc.', NULL, '201 277 095', 'No. 900 D.Romualdez Street , Tabacalera Bldg., Paco Manila, Philippines 1007', NULL, 1, '2026-11-19 10:43:04'),
(2100, 'Puregold Price Club:PPCI- Paco', NULL, NULL, 'Angel Linao St. malate manila', NULL, 1, '2026-11-19 10:43:04'),
(2101, 'Puregold Price Club Inc. - PPCI - Agora', NULL, NULL, 'Blumentritt st. cor N Domingo st San Juan', NULL, 1, '2026-11-19 10:43:04'),
(2102, 'Puregold Price Club:PPCI - AGUIRRE', NULL, NULL, 'BF Agurre Ave. Cor. Nicanor', NULL, 1, '2026-11-19 10:43:04'),
(2103, 'Puregold Price Club:PPCI - Alabang', NULL, NULL, 'El Molito Commercial Complex', NULL, 1, '2026-11-19 10:43:04'),
(2104, 'Puregold Price Club:PPCI - Ayala Malls', NULL, NULL, 'Liwasang Kalayaan Marikina', NULL, 1, '2026-11-19 10:43:04'),
(2105, 'Puregold Price Club:PPCI - Binan', NULL, NULL, 'Binan Laguna', NULL, 1, '2026-11-19 10:43:04'),
(2106, 'Puregold Price Club:PPCI - Bustos', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2107, 'Puregold Price Club:PPCI - Commonwealth', NULL, NULL, 'commonwealth quezon city', NULL, 1, '2026-11-19 10:43:04'),
(2108, 'Puregold Price Club:PPCI - Don Antonio', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2109, 'Puregold Price Club:PPCI - DV San Miguel Pasig', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2110, 'Puregold Price Club:PPCI - Guiguinto Bulacan', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2111, 'Puregold Price Club:PPCI - Kalayaan Jr', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2112, 'Puregold Price Club:PPCI - Las Pinas', NULL, NULL, 'Alabang Zapote Road Las Pinas', NULL, 1, '2026-11-19 10:43:04'),
(2113, 'Puregold Price Club:PPCI - Libertad', NULL, NULL, '1F & 2F Masagana Citimall 2410 2433 taft', NULL, 1, '2026-11-19 10:43:04'),
(2114, 'Puregold Price Club:PPCI - Makati', NULL, NULL, 'Jp Rizal Makati City', NULL, 1, '2026-11-19 10:43:04'),
(2115, 'Puregold Price Club:PPCI - Malate', NULL, NULL, 'San Andres cor LM guerero st.San Andress', NULL, 1, '2026-11-19 10:43:04'),
(2116, 'Puregold Price Club:PPCI - Marikina Jr', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2117, 'Puregold Price Club:PPCI - Molino Town Center', NULL, NULL, 'Molino Paliparan rd', NULL, 1, '2026-11-19 10:43:04'),
(2118, 'Puregold Price Club:PPCI - North Commonwealth', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2119, 'Puregold Price Club:PPCI - Pasig', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2120, 'Puregold Price Club:PPCI - Paso De Blas', NULL, NULL, 'Paso De Blas Valenzuela City', NULL, 1, '2026-11-19 10:43:04'),
(2121, 'Puregold Price Club:PPCI - Q.I Central', NULL, NULL, 'Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2122, 'Puregold Price Club:PPCI - Quezon Ave', NULL, NULL, '1515 Quezon Ave. West Triangle', NULL, 1, '2026-11-19 10:43:04'),
(2123, 'Puregold Price Club:PPCI - San Francisco Del Monte', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2124, 'Puregold Price Club:PPCI - San Jose Del Monte', NULL, NULL, 'San Jose, DE', NULL, 1, '2026-11-19 10:43:04'),
(2125, 'Puregold Price Club Inc. - PPCI - Shaw', NULL, NULL, 'mandaluyong Shaw Boulevard', NULL, 1, '2026-11-19 10:43:04'),
(2126, 'Puregold Price Club:PPCI - South Park BF Homes', NULL, NULL, 'Aguirre st. Bf homes Paranaque', NULL, 1, '2026-11-19 10:43:04'),
(2127, 'Puregold Price Club Inc. - PPCI - Sta Ana', NULL, NULL, '3191 New Panaderos Street Sta. Ana', NULL, 1, '2026-11-19 10:43:04'),
(2128, 'Puregold Price Club:PPCI - Taguig', NULL, NULL, 'Genmeral Luna st. Brgy Tuktukan', NULL, 1, '2026-11-19 10:43:04'),
(2129, 'Puregold Price Club:PPCI - TAYTAY', NULL, NULL, 'Avenida RG Tanchoco, Brgy San Juan cor', NULL, 1, '2026-11-19 10:43:04'),
(2130, 'Puregold Price Club:PPCI - Tayuman', NULL, NULL, 'Tayuman Manila', NULL, 1, '2026-11-19 10:43:04'),
(2131, 'Puregold Price Club:PPCI - Terraces', NULL, NULL, 'Quirino Highway Pasing Putik proper', NULL, 1, '2026-11-19 10:43:04'),
(2132, 'Puregold Price Club:Puregold Jr - BF Homes', NULL, NULL, 'Agurre St. BF Homes', NULL, 1, '2026-11-19 10:43:04'),
(2133, 'Puregold Price Club:Puregold PPCI - Araneta', NULL, NULL, 'G. Araneta Ave. Cubao, Quezon', NULL, 1, '2026-11-19 10:43:04'),
(2134, 'Proyectos Corp.', NULL, '778 834 038 00000', '9001 bayot street kaybagal north amadeo road tagaytay city', NULL, 1, '2026-11-19 10:43:04'),
(2135, 'Queenie Inocencio', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2136, 'Queenie Mangabat', NULL, NULL, 'Sta.Cruz Manila', NULL, 1, '2026-11-19 10:43:04'),
(2137, 'Quisine Masters Corp.', NULL, '010-783-749-000', '12 Dos Castillas', NULL, 1, '2026-11-19 10:43:04'),
(2138, 'R & Joyce Food Products Mktg', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2139, 'RCLabio Variety store', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2140, 'RACS Group Ventures Co. Inc.', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2141, 'Rafaelo Lim', NULL, NULL, '2486 Laura st.Pandacan Manila', NULL, 1, '2026-11-19 10:43:04'),
(2142, 'Ramon Rubio', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2143, 'Raohe Group Corp.', NULL, NULL, 'KIOSK 04 GYUD FOOD MARKET', NULL, 1, '2026-11-19 10:43:04'),
(2144, 'Rayatech Trading Corporation', NULL, '655-920-711-00000', 'General Trias Cavite', NULL, 1, '2026-11-19 10:43:04'),
(2145, 'RAYMUND LEGASPI', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2146, 'Raymart Tulod', NULL, NULL, 'Malabon City', NULL, 1, '2026-11-19 10:43:04'),
(2147, 'Razelyn Rivera', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2148, 'RBT Seafoods', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2149, 'RCCM CHICKEN TRADING', NULL, NULL, 'Mabolo St., Brgy. Market View Lucena City , Quezon', NULL, 1, '2026-11-19 10:43:04'),
(2150, 'Reat\'s Food Services', NULL, NULL, 'Haro Haro, Puregold Cainta Junction', NULL, 1, '2026-11-19 10:43:04'),
(2151, 'Rebecca Jan Daigle', NULL, NULL, 'Oriental Mindoro', NULL, 1, '2026-11-19 10:43:04'),
(2152, 'Regie Dino', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2153, 'Reina Store', NULL, NULL, 'Blumentritt Market', NULL, 1, '2026-11-19 10:43:04'),
(2154, 'Reison Ang', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2155, 'REL\'s Consumables and Food Supply Trading', NULL, '314-465-929-00000', '9029 Peacock st.Veterans Village', NULL, 1, '2026-11-19 10:43:04'),
(2156, 'REMJR Corporation', NULL, NULL, 'Stall 15 Northwing,Kadiwa Compound', NULL, 1, '2026-11-19 10:43:04'),
(2157, 'REMJR Zapote', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2158, 'Retchel Frozen', NULL, NULL, 'zapote wet market', NULL, 1, '2026-11-19 10:43:04'),
(2159, 'REYNOLD\'S FOOD & BEVERAGES', NULL, NULL, 'CARMONA CAVITE', NULL, 1, '2026-11-19 10:43:04'),
(2160, 'Ria Cruz', NULL, NULL, 'Sampaloc,Manila', NULL, 1, '2026-11-19 10:43:04'),
(2161, 'RDBA Marketing.', NULL, '257-734-674-000', 'Coll Bagumbayan St. Bacood Sta Mesa', NULL, 1, '2026-11-19 10:43:04'),
(2162, 'Richard Arcas', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2163, 'RICHELLE GUTIERREZ', NULL, NULL, 'PRIMAVERA VILLAS,SOUTH', NULL, 1, '2026-11-19 10:43:04'),
(2164, 'Ricky\'s Meat Shop-Caloocan', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2165, 'Ricky\'s Meat Shop - Valenzuela', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2166, 'Rita Robles', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2167, 'Ritzelle Robles Trading', NULL, '427 674 648 00000', 'Calamba laguna', NULL, 1, '2026-11-19 10:43:04'),
(2168, 'Rhea Frozen Meat', NULL, NULL, 'Triplle Seven Altura Market Sta.mesa', NULL, 1, '2026-11-19 10:43:04'),
(2169, 'RJ frozen Goods', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2170, 'RMBT Corporation', NULL, '010 467 132 000', '002 Drive J Salud st. Magdiwang', NULL, 1, '2026-11-19 10:43:04'),
(2171, 'Rob Pengson', NULL, NULL, '2257 Chino roces ext. Makati City', NULL, 1, '2026-11-19 10:43:04'),
(2172, 'Robert Socias', NULL, NULL, 'Rizal Avenue', NULL, 1, '2026-11-19 10:43:04'),
(2173, 'Robinson\'s Antipolo', NULL, NULL, 'Robinson Place Sumulong Highway', NULL, 1, '2026-11-19 10:43:04'),
(2174, 'Robinson\'s Cainta', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2175, 'Robinson\'s Congressional', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2176, 'Robinson\'s Dasmariñas', NULL, NULL, 'Robinsons Place Aguinlado Hi-way Gov.Dr Sitio pala pala sampaloc', NULL, 1, '2026-11-19 10:43:04'),
(2177, 'Robinson\'s Don Antonio', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2178, 'Robinson\'s Doña Carmen Fairview', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2179, 'Robinson\'s Ermita', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2180, 'Robinson\'s Galleria', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2181, 'Robinson\'s Imus', NULL, NULL, 'Robinsons Place Aguinlado Hi-way', NULL, 1, '2026-11-19 10:43:04'),
(2182, 'Robinson\'s Las Piñas', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2183, 'Robinson\'s Los Baños', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2184, 'Robinson\'s Magnolia', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2185, 'Robinson\'s Metroeast', NULL, NULL, 'Robinsons Place Marcos Highway Felix Ave Dela Paz', NULL, 1, '2026-11-19 10:43:04'),
(2186, 'Robinson\'s Novaliches', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2187, 'Robinson\'s Nuvali Sta. Rosa', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2188, 'Robinson\'s Otis', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2189, 'Robinson\'s South Park Alabang', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2190, 'Robinson\'s Sta. Rosa', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2191, 'Robinson\'s Supermarket Corporation', NULL, '000 405 340 00000', '110 E Rodriguez Jr. Avenue Bagumbayan, Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2192, 'Robinson\'s Supermarkets', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2193, 'Robinson\'s Town Mall Malabon', NULL, NULL, '5 Governor Pascual Avenue, Cor. Crispin', NULL, 1, '2026-11-19 10:43:04'),
(2194, 'Robinsons', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2195, 'Robinsons - Angeles', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2196, 'Robinsons - Nepo Mall', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2197, 'Rochelle Bustos', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2198, 'Rodel & Sonia Castillo Store', NULL, NULL, 'San Pedro Public Market', NULL, 1, '2026-11-19 10:43:04'),
(2199, 'Romer Dela Cruz', NULL, NULL, '2040 Santiago St. Fortune Village 2, Gen.', NULL, 1, '2026-11-19 10:43:04'),
(2200, 'Romina store', NULL, NULL, 'San Pablo Public Market', NULL, 1, '2026-11-19 10:43:04'),
(2201, 'Ronaldo Endaya', NULL, NULL, '712 Earnshaw Street', NULL, 1, '2026-11-19 10:43:04'),
(2202, 'Ronalyn Soledad', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2203, 'Rooftop Concepts', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2204, 'Rosanna Seafoods & Frozen Products', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2205, 'Royal Cup Inc.', NULL, '008 760 602 000', '25 Mc Divit Street Doña Faustina Village Culiat 2 Quezon city', NULL, 1, '2026-11-19 10:43:04'),
(2206, 'Ronald Melendez', NULL, NULL, 'Binmaley pangasinan', NULL, 1, '2026-11-19 10:43:04'),
(2207, 'RUENA CHUA', NULL, NULL, 'BULACAN', NULL, 1, '2026-11-19 10:43:04'),
(2208, 'Ruby Store (Ms. Ruby Anglo)', NULL, NULL, 'Town Center San Pedro Public Market', NULL, 1, '2026-11-19 10:43:04'),
(2209, 'Ryan Llanos Dee', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2210, 'Stefan Becker', NULL, NULL, 'malay aklan', NULL, 1, '2026-11-19 10:43:04'),
(2211, 'Sai Bugayong', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2212, 'Sarah Mercado', NULL, NULL, 'BonVille Balayan Batangas', NULL, 1, '2026-11-19 10:43:04'),
(2213, 'Swiss Pizza Hub', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2214, 'Savano Cafe', NULL, '744-562-663-000', NULL, NULL, 1, '2026-11-19 10:43:04'),
(2215, 'Sargo Café-navotas', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2216, 'Scorched Smokehouse Inc.', NULL, NULL, '1687 C. Yakal St. Tondo Manila', NULL, 1, '2026-11-19 10:43:04'),
(2217, 'Sean Jersen Tan', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2218, 'SGDPrime Marketing Inc', NULL, NULL, '1st Lead st.fourth estate sucat paranaque', NULL, 1, '2026-11-19 10:43:04'),
(2219, 'SHAKEY\'S PIZZA ASIA VENTURES INC.', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2220, 'Shang Global City Properties Inc.', NULL, '006 934 849 000', '30th street corner 5th avenue bonifacio', NULL, 1, '2026-11-19 10:43:04'),
(2221, 'Sharlyn Joy Kabunga', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2222, 'Shelo Noval', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2223, 'SHENZI\'S CAFE', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2224, 'Shoprich marketsavers, Inc.', NULL, '007 610 492 00000', 'Bonot Legazpi albay', NULL, 1, '2026-11-19 10:43:04'),
(2225, 'Shin Perez', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2226, 'Mam Dar', NULL, NULL, 'Toplis Logistics Inc', NULL, 1, '2026-11-19 10:43:04'),
(2227, 'Sixth Budget King Supermarket Philppines,', NULL, '010 603 956 000', 'Mac Arthur Highway Tabing Ilog Marilao Bulacan 3019', NULL, 1, '2026-11-19 10:43:04'),
(2228, 'Sir Emman Caedo', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2229, 'Sir Jonathan Baquiran', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2230, 'Sir Vic', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2231, 'SISKO', NULL, NULL, 'RELX VISAYAS AVE.', NULL, 1, '2026-11-19 10:43:04'),
(2232, 'SRA', NULL, NULL, '163 Gladiola St., Zaballero Subdivision Gulang-Gulang Lucena City, Quezon', NULL, 1, '2026-11-19 10:43:04'),
(2233, 'SITC', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2234, 'SM Hypermarket', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2235, 'SM Hypermarket:SM Hypermarket - Antipolo', NULL, NULL, 'Brgy. Dalig Balimbing', NULL, 1, '2026-11-19 10:43:04'),
(2236, 'SM Hypermarket:SM Hypermarket - Baliuag', NULL, NULL, 'SM City Baliuag, Doña Remedios', NULL, 1, '2026-11-19 10:43:04'),
(2237, 'SM Hypermarket:SM Hypermarket - Bicutan', NULL, NULL, 'UGF Bldg. B. SM City Doña Soledad Ave.,', NULL, 1, '2026-11-19 10:43:04'),
(2238, 'SM Hypermarket:SM Hypermarket - Cainta', NULL, NULL, 'F. Felix (Foremerly Imelda)', NULL, 1, '2026-11-19 10:43:04'),
(2239, 'SM Hypermarket:SM Hypermarket - Cherry Congressional', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2240, 'SM Hypermarket:SM Hypermarket - Clark', NULL, NULL, 'SM City Clark MA Roxas Highway,', NULL, 1, '2026-11-19 10:43:04'),
(2241, 'SM Hypermarket:SM Hypermarket - Cubao', NULL, NULL, 'SM Hypermarket Cubao - Main Ave. Cor.', NULL, 1, '2026-11-19 10:43:04'),
(2242, 'SM Hypermarket:SM Hypermarket - Dasma', NULL, NULL, 'SM Maerket Mall dasma, Area Burol 1,', NULL, 1, '2026-11-19 10:43:04'),
(2243, 'SM Hypermarket:SM Hypermarket - Fairview', NULL, NULL, 'Annex Quirino Highway Cor. Regalado Ave.,', NULL, 1, '2026-11-19 10:43:04'),
(2244, 'SM Hypermarket:SM Hypermarket - FTI', NULL, NULL, 'SM Hypermarket FTI - Lot 85 A+B', NULL, 1, '2026-11-19 10:43:04'),
(2245, 'SM Hypermarket:SM Hypermarket - Jazz', NULL, NULL, 'SM HYPERMARKET JAZZ', NULL, 1, '2026-11-19 10:43:04'),
(2246, 'SM Hypermarket:SM Hypermarket - Las Piñas', NULL, NULL, 'SM Center Las Piñas', NULL, 1, '2026-11-19 10:43:04'),
(2247, 'SM Hypermarket:SM Hypermarket - Makati', NULL, NULL, 'South Super Highway', NULL, 1, '2026-11-19 10:43:04'),
(2248, 'SM Hypermarket:SM Hypermarket - Mall of Asia', NULL, NULL, 'GF Mall of Asia, J.W. Diokno Blvd.', NULL, 1, '2026-11-19 10:43:04'),
(2249, 'SM Hypermarket:SM Hypermarket - Mandaluyong', NULL, NULL, 'SM Hypermarket - Mandaluyong', NULL, 1, '2026-11-19 10:43:04'),
(2250, 'SM Hypermarket:SM Hypermarket - Marilao', NULL, NULL, 'SM City Marilao - Mc Arthur', NULL, 1, '2026-11-19 10:43:04'),
(2251, 'SM Hypermarket:SM Hypermarket - Molino', NULL, NULL, 'SM Hypermarket Molino - SM Center', NULL, 1, '2026-11-19 10:43:04'),
(2252, 'SM Hypermarket:SM Hypermarket - Muntinlupa', NULL, NULL, 'SM Center Muntinlupa', NULL, 1, '2026-11-19 10:43:04'),
(2253, 'SM Hypermarket:SM Hypermarket - North Edsa', NULL, NULL, 'SM Hypermarket North Edsa - Cor.', NULL, 1, '2026-11-19 10:43:04'),
(2254, 'SM Hypermarket:SM Hypermarket - Novaliches', NULL, NULL, '402 Quirino High Way', NULL, 1, '2026-11-19 10:43:04'),
(2255, 'SM Hypermarket:SM Hypermarket - Sucat', NULL, NULL, 'SM Hyper Sucat - Dr. A. Santos', NULL, 1, '2026-11-19 10:43:04'),
(2256, 'SM Hypermarket:SM Hypermarket - Sucat Lopez', NULL, NULL, 'Sucat Lopez Dr. Santos', NULL, 1, '2026-11-19 10:43:04'),
(2257, 'SM Hypermarket:SM Hypermarket - Taytay', NULL, NULL, 'SM Hypermarket Taytay', NULL, 1, '2026-11-19 10:43:04'),
(2258, 'SM Hypermarket:SM Hypermarket - The Village Square', NULL, NULL, 'Alabang zapote Road', NULL, 1, '2026-11-19 10:43:04'),
(2259, 'SM Hypermarket:SM Hypermarket - Valenzuela', NULL, NULL, 'SM Center Valenzuela, Mc Arthur', NULL, 1, '2026-11-19 10:43:04'),
(2260, 'SM Hypermarket:SM Hypermarket Mandaluyong', NULL, NULL, 'SM Hypermarket - Mandaluyong', NULL, 1, '2026-11-19 10:43:04'),
(2261, 'SM Hypermarket - Pasig', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2262, 'SMOOSH N\' BREW', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2263, 'Snackets Convenience Shop', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2264, 'SNR food Services', NULL, NULL, 'Paranaque', NULL, 1, '2026-11-19 10:43:04'),
(2265, 'SODEXO Onsites Philippines', NULL, '008-648-866-000', 'Lepanto, Makati City', NULL, 1, '2026-11-19 10:43:04'),
(2266, 'Solid Snow Frozen Foods', NULL, '272-356-906-000', 'District III San Manuel Isabela', NULL, 1, '2026-11-19 10:43:04'),
(2267, 'SOPHIA MADRIAGA', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2268, 'Southbank Capcom Corporation', NULL, '617 280 166 00000', 'Ground flr. Unit GL-16 Estancia mall East wing Capitol Commons Meralco Drve pasig City', NULL, 1, '2026-11-19 10:43:04'),
(2269, 'Southduo Consumer Goods Trading', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2270, 'Sostanza Inc.', NULL, '213 012 551 00000', '2314 Pasong Tamo Extension Makati', NULL, 1, '2026-11-19 10:43:04'),
(2271, 'Shawander Inc.', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2272, 'Special Event', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2273, 'SS Super Rama, Inc', NULL, '455-373-876-000', 'SK Pendatun Avenue Extension Cotabato Cit', NULL, 1, '2026-11-19 10:43:04'),
(2274, 'SSP-Ego Trading', NULL, NULL, '8p De Jova st.cor dona conchita ave', NULL, 1, '2026-11-19 10:43:04'),
(2275, 'Stassen & Co., Inc.', NULL, NULL, 'Casa Camilla Brgy. Manoc', NULL, 1, '2026-11-19 10:43:04'),
(2276, 'Steakation Grill House', NULL, NULL, 'Steakation Grill House', NULL, 1, '2026-11-19 10:43:04'),
(2277, 'Sto.Nino Foodstore', NULL, NULL, 'ylaya market', NULL, 1, '2026-11-19 10:43:04'),
(2278, 'Sun Cafe', NULL, NULL, '586 quintin paredes street', NULL, 1, '2026-11-19 10:43:04'),
(2279, 'Sunshine Escaro', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2280, 'Super Shopping Market Inc.', NULL, '209-609-185-000', 'SM City Dr. 4. Santos Ave.San Dioniso NCR,Fourh District Cityof Parañaque 1700', NULL, 1, '2026-11-19 10:43:04'),
(2281, 'Super Mom\'s Pizza', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2282, 'Susan Bragado', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2283, 'PASIG SUPERMARKET, INC.', NULL, '000 288 003 000', '934 Caruncho Avenue Brgy Malinao Pasig City 1600', NULL, 1, '2026-11-19 10:43:04'),
(2284, 'SANFORD MARKETING CORPORATION', NULL, '207 961 175 000', 'SM Retail Headquarters J.W. Diokno Blvd.cor. Bayshore Ave.Mall of Asia Complex Brgy 76 1300 Pasay City of NCR,Fourth District Philippines', NULL, 1, '2026-11-19 10:43:04'),
(2285, 'SUPERVALUE,INC.', NULL, '000 144 976 000', 'SM Retail Headquarters J.W. Diokno Blvd.cor. Bayshore Ave.Mall of Asia Complex Brgy 76 1300 Pasay City of NCR,Fourth District Philippines', NULL, 1, '2026-11-19 10:43:04'),
(2286, 'Tyler\'s Café', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2287, 'Takoyehey', NULL, '401 179 297', 'Blk 29 lot 52 phase 3,Dahlia St, Sabella Village General Trias Cavite', NULL, 1, '2026-11-19 10:43:04'),
(2288, 'Tata Ong', NULL, NULL, '334 Dayao Street., Balut, Tondo', NULL, 1, '2026-11-19 10:43:04'),
(2289, 'TCS-Crib', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2290, 'Tita Meryll Food Shop 1', NULL, NULL, 'Sta.Maria Market', NULL, 1, '2026-11-19 10:43:04'),
(2291, 'Tita Meryll Food Shop 2 - Mike briones', NULL, NULL, 'Sta.Maria Market', NULL, 1, '2026-11-19 10:43:04'),
(2292, 'THE BEECH', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2293, 'Thea & Noel', NULL, NULL, 'Unload to Ruel Store Near Jeepney Public Terminal of Biñan', NULL, 1, '2026-11-19 10:43:04'),
(2294, 'Thea marie store', NULL, NULL, 'Galas market', NULL, 1, '2026-11-19 10:43:04'),
(2295, 'Tess store', NULL, NULL, 'Galas market', NULL, 1, '2026-11-19 10:43:04'),
(2296, 'The Elevate Group of Restaurant Inc.', NULL, '629 506 017 00001', 'L1 unit 008-009 The Sapphire Block', NULL, 1, '2026-11-19 10:43:04'),
(2297, 'THE FARM AT CARPENTER HILL,INC.', NULL, NULL, 'National Highway Brgy Carpenter hill', NULL, 1, '2026-11-19 10:43:04'),
(2298, 'The Happy Foodie Restaurant Corp.', NULL, '651 027 571 00000', 'Rib sarap Paco Manila 1604 Evekal Townhomes Pedro Gil St. corner Paz St. Paco Manila', NULL, 1, '2026-11-19 10:43:04'),
(2299, 'THIGH JOINT FOOD CORPORATION', NULL, NULL, 'Unit 201 PM  Matalino  Building,', NULL, 1, '2026-11-19 10:43:04'),
(2300, 'TOURIST ACCOMODATION DEVELOPMENT INC.', NULL, NULL, '4403 VALENZUELA  ST.ZONE 058 BRGY 591', NULL, 1, '2026-11-19 10:43:04'),
(2301, 'Triple KC Food Services', NULL, '234-835-254-000', '818 Cafe', NULL, 1, '2026-11-19 10:43:04'),
(2302, 'Tri Jems Legacy Inc.', NULL, '660 916 750 00000', 'Unit 1-4 De Joya St. cor. Doña Conchita St. Maguihan 4209 Lemery Batangas Philippines', NULL, 1, '2026-11-19 10:43:04'),
(2303, 'Toplis Employee', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2304, 'Upland Distribution Inc.', NULL, NULL, 'Amuntay Road Extension Zone III', NULL, 1, '2026-11-19 10:43:04'),
(2305, 'Vanessa Trinidad', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2306, 'VBR General Merchandise', NULL, '305 371 341 001', '#3 Abao st Laloma Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2307, 'Veronica Yalung', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2308, 'Vic Tesalona', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2309, 'Vicente Uy', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2310, 'Victor Manuel', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2311, 'Vien General Merchandise', NULL, NULL, 'Kadiwa market', NULL, 1, '2026-11-19 10:43:04'),
(2312, 'Virginia Dacia', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2313, 'Viz-Ra Enterprises Corporation', NULL, NULL, '023 cf Gonzales St. Cruz na Daan', NULL, 1, '2026-11-19 10:43:04'),
(2314, 'Waltermitty Food Corp.', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2315, 'Wang Chocolate Inc.', NULL, '775-866-414-000', 'olive town center upper general  luna st.', NULL, 1, '2026-11-19 10:43:04'),
(2316, 'Weslee Tan', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2317, 'Wegan Store', NULL, NULL, 'Elcano market', NULL, 1, '2026-11-19 10:43:04'),
(2318, 'WHC Food Corner', NULL, NULL, '#80 Lorraine st.Apolonio Samson Road', NULL, 1, '2026-11-19 10:43:04'),
(2319, 'WHITE DRAGON TAIWAN MILKTEA', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2320, 'Willy Ang', NULL, NULL, 'Malabon Public Market', NULL, 1, '2026-11-19 10:43:04'),
(2321, 'Wilop Food Trader', NULL, NULL, 'Jugno Amlan 6203 Amlan', NULL, 1, '2026-11-19 10:43:04'),
(2322, 'WINTER PASANA', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2323, 'Wokaffe', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2324, 'Yanni\'s Meat Shop', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2325, 'YK Fur Friends', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2326, 'Yvonne Yao', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2327, 'Zhong Xin Food and Beverages Trading', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2328, 'Zirconia,Inc.', NULL, '756 224 812 00000', '116 Jupiter St Bel-Air 1209 city of makati', NULL, 1, '2026-11-19 10:43:04'),
(2329, 'Danilo Dasigao Frozen Store', NULL, NULL, '174 Tandang Sora Avenue Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2330, 'JC Mejia Store', NULL, NULL, 'ALANSING WET&DRY MARKET SANGANDAAN CALOOCAN CITY', NULL, 1, '2026-11-19 10:43:04'),
(2331, 'Zahraj\'s Frozen Foods store/Lenny Store', NULL, NULL, 'STALL CG-46 GATMAYAN TALIPAPA COMMONWEALT DIST 2 QUEZON CITY', NULL, 1, '2026-11-19 10:43:04'),
(2332, 'B. Alvarez', NULL, NULL, 'Calamba Crossing', NULL, 1, '2026-11-19 10:43:04'),
(2333, 'Montero\'s Store', NULL, NULL, 'Biñan Public Market', NULL, 1, '2026-11-19 10:43:04'),
(2334, 'Lucky Mega Hot Pot Inc.', NULL, '007-346-517-00000', 'Atrium SM Megamall Wack-Wack Greenhills, Mandaluyong City', NULL, 1, '2026-11-19 10:43:04'),
(2335, 'GH Family Hot Pot Inc.', NULL, '686-218-006-00000', '11, & R212 Greenhills Mall Annex Greenhills Shopping Center Ortigas Ave.  Greenhills, San Juan City 3', NULL, 1, '2026-11-19 10:43:04'),
(2336, 'West Asia Hot Pot Inc. - Gateway', NULL, NULL, 'Block 031R Upper Ground Floor, Gateway Mall 2 Araneta City, Socorro Cubao, Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2337, 'West Asia Hot Pot Inc.', NULL, '010-271-621-00001', 'Unit 327-329 SM City Grand Central, Rizal Ave. Ext. Zone 8, Grace Park East, Caloocan City', NULL, 1, '2026-11-19 10:43:04'),
(2338, '31 North Asia Hot Pot, Inc. - Venice', NULL, '010-269-216-00003', 'Unit A-107a-A-108a, G/F Venice Grand Canal Mall Mckinley Hill, Fort, Bonifacio, Taguig City', NULL, 1, '2026-11-19 10:43:04'),
(2339, '04 PA Marikina Food Ventures Inc. - Marikina', NULL, '008-150-073-000', '2nd Floor, Units 216-220 SM Marikina Marcos Highway, Marikina City', NULL, 1, '2026-11-19 10:43:04'),
(2340, '04 PA Marikina Food Ventures Inc. - Eastwood', NULL, '008-150-073-00003', '2/F Units A214-A218 Eastwood Mall, Bagumbayan Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2341, '11 PA Venue Food Ventures Inc. / Bldg A', NULL, '009-127-377-000', 'Bldg A By The Bay Seaside Blvd. SM Mall of Asia Complex, Pasay City', NULL, 1, '2026-11-19 10:43:04'),
(2342, '18 PA Vikings - PA South Food Ventures Inc.', NULL, '009-596-011-001', 'PA SOUTH FOOD VENTURES, INC.- VIKINGS BF 2/F SM City BF, Brgy. BF Homes Paranaque City', NULL, 1, '2026-11-19 10:43:04'),
(2343, '18 Vikings - PA South Food Ventures Inc. - MOA', NULL, NULL, 'Building B Seaside Boulevard SM By The Bay Mall Of Asia Complex, Pasay City', NULL, 1, '2026-11-19 10:43:04'),
(2344, '23 East Asia Hot Pot Inc. - Feliz', NULL, '009-629-474-002', 'Unit 362A Level A. Ayala Mall Feliz Marcos Highway cor. JP Rizal, Brgy. Dela Paz Pasig City', NULL, 1, '2026-11-19 10:43:04'),
(2345, '23 East Asia Hot Pot Inc. - Robinsons', NULL, '009-629-474-00005', 'Level 1 Padre Faura Wings Robinsons Place Manila Pedro Gil cor. M. Adriatico Sts. Ermita, Manila', NULL, 1, '2026-11-19 10:43:04'),
(2346, 'PA Niu Food Ventures Inc. - NIU Podium', NULL, '009-629-491-000', 'EX 509-513 The SM KL Podium ADB Avenue Julia Vargas Avenue, Ortigas Commercial Mandaluyong City', NULL, 1, '2026-11-19 10:43:04'),
(2347, '11 PA Venue Food Ventures Inc.', NULL, '009-127-377-00001', 'U-125 G/F Jazz Residences N Garcia cor. Jupiter St. Bel -air Makati City', NULL, 1, '2026-11-19 10:43:04'),
(2348, '03 PA Pampanga Food Ventures Inc.', NULL, '009-293-243-000', 'AX3 127-130 SM City Pampanga Lagundi, Mexico Pampanga', NULL, 1, '2026-11-19 10:43:04'),
(2349, 'PA Uptown Food Ventures Inc. - Ayala Bayside', NULL, '009-311-057-002', 'Unit 3218, 3222, 3/F Ayala Malls Manila Bay, Diosdado Macapagal Blvd. Brgy. Tambo Parañaque City', NULL, 1, '2026-11-19 10:43:04'),
(2350, 'PA Uptown Food Ventures Inc. - Alley BGC', NULL, '009 311 057 003', 'Space Unit No. Swung  201-211 Upper Ground Floor Bonifacio High Street Central Globa City Taguig City', NULL, 1, '2026-11-19 10:43:04'),
(2351, '04 PA Marikina Food Ventures Inc. - Vikings Antipolo', NULL, '008 150 073 00002', 'Lower Ground 103-107 LG 102A-102B Robinsons Place Antipolo Sumulong cor. Circumferntial Road, Dela Paz, Antipolo City', NULL, 1, '2026-11-19 10:43:04'),
(2352, '04 PA Marikina Food Ventures Inc. - Vikings Gateway Mall 2', NULL, '008 150 073 00001', 'Block 014R-015R Upper Ground Floor B Gateway Mall 2,Araneta City Cubao Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2353, '22 PA Nord Food Ventures Inc. - Vikings MegaMall', NULL, '009 629 538 00001', '4/F Mega D SM Megamall, Wack-Wack Greenhills East,Mandaluyong City', NULL, 1, '2026-11-19 10:43:04'),
(2354, '11 PA Venue Food Ventures Inc. - Vikings Greenhills', NULL, '009 127 377 00002', 'Unit R318B,R339A-344A,AF1&AF2, 3/F Greenhills Mall Annex Greenhills Shopping Center,San Juan City', NULL, 1, '2026-11-19 10:43:04'),
(2355, 'PA Highland Food Ventures,Inc. - Vikings Tagaytay', NULL, '624 079 003 00000', 'KM.58 Gen. E Aguinaldo Maharlika West Tagaytay City', NULL, 1, '2026-11-19 10:43:04'),
(2356, '03 PA Pampanga Food Ventures Inc. - Vikings Sta.Rosa', NULL, '009 293 243 00001', 'SM Sta.Rosa 2nd Floor Expansion Bldg. Brgy. Tagapo Laguna Sta.Rosa City', NULL, 1, '2026-11-19 10:43:04'),
(2357, 'PA Uptown Food Ventures Inc. Alley Uptown', NULL, '009 311 057 000', 'C300,C251,C233,C232,C221,C220 U.P Town Center, Katipunan Ave. UP Campus Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2358, 'PA Uptown Food Ventures Inc. - Alley Fairview Terraces', NULL, '009 311 057 00004', 'Upper G/F Ayala Malls Fairview, Quirino Highway maligaya St. Pasong Putik Proper,Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2359, 'Rockstar Greenhills', NULL, '634-461-112-00000', '3rd Level Greenhills Annex Mall, Greenhills Shopping Center Ortigas Ave.', NULL, 1, '2026-11-19 10:43:04'),
(2360, 'PA Uptown Food Ventures Inc. - Cloverleaf', NULL, '009 311 057 001', 'Space No.223 2nd Level Ayala Mall Cloverleaf Balintawak,Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2361, 'Steakroom Concepts Inc.', NULL, '006 534 142 000', '3A Sagittarius Bldg. III H.V Dela Costa Street Salcedo Village Makati', NULL, 1, '2026-11-19 10:43:04'),
(2362, '24 South Asia Hot Pot Inc. - Bacoor', NULL, '009-629-520-000', '2/F SM City Bacoor, Tirona Highway Brgy. Habay II, Bacoor, Cavite', NULL, 1, '2026-11-19 10:43:04'),
(2363, 'Lucky One Hot Pot Inc.', NULL, '637 545 538 00000', 'LUCKY ONE HOT POT, INC. - TONG YANG ONE AYALA Unit 304-305 3/F One Ayala, Ayala Ave. cor. EDSA, Makati City', NULL, 1, '2026-11-19 10:43:04'),
(2364, 'Four Seasons Hot Pot Inc. - MOA', NULL, '008-439-959-000', 'Building E. SM MOA, Seaside Blvd. Pasay City', NULL, 1, '2026-11-19 10:43:04'),
(2365, 'Four Seasons Hot Pot Inc. - Cubao', NULL, '008-439-959-001', 'FOUR SEASON HOT POT, INC. - FOUR SEASON CUBAO G/F Manhattan Parkview, Gen. Roxas Ave. Araneta Center, Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2366, '12 Pan Asia Hot Pot Inc. - Bicutan', NULL, '009-264-088-002', 'U 112-116 SM City Bicutan, Dona Soledad Ave. Paranaque City', NULL, 1, '2026-11-19 10:43:04'),
(2367, '12 Pan Asia Hot Pot Inc.', NULL, '009-264-088-003', 'PAN ASIA HOT POT, INC. - TONG YANG NORTH EDSA 3/F The Block SM North EDSA cor. North Avenue Bagong Pag-asa, Quezon City', NULL, 1, '2026-11-19 10:43:04'),
(2368, '24 South Asia Hot Pot Inc.', NULL, '009-629-520-00004', 'SOUTH ASIA HOT POT, INC. - TONG YANG CALOOCAN 157B-159B SM City Caloocan Brgy. Bagumbong, Caloocan City', NULL, 1, '2026-11-19 10:43:04'),
(2369, 'Ester Store', NULL, NULL, 'San Pablo Public Market', NULL, 1, '2026-11-19 10:43:04'),
(2370, 'Kabayan Store', NULL, NULL, 'Trabajo Market, Sampaloc Manila', NULL, 1, '2026-11-19 10:43:04'),
(2371, 'Charlene Alabanza', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2372, 'Belcris', NULL, NULL, 'Polar 3, no. 48 amang rodriguez ave. Manggahan pasig', NULL, 1, '2026-11-19 10:43:04'),
(2373, 'Aison Gourmet Food Corporation', NULL, NULL, '46F ASPIRE TOWER CALLE INDUSTRIA BGRY BAGUMBAYAN QUEZON CITY', NULL, 1, '2026-11-19 10:43:04'),
(2374, 'Ann Baculpo', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2375, 'MERC Braga Meat Products Trading', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2376, 'Regina\'s Catering', NULL, NULL, NULL, NULL, 1, '2026-11-19 10:43:04'),
(2377, 'Municipality of Sual', NULL, NULL, 'Pangasinan', NULL, 1, '2026-11-19 10:43:04'),
(2378, 'JEFFREY DE LOS SANTOS', NULL, NULL, NULL, NULL, 1, '2026-11-27 09:44:06'),
(2379, 'DURABUILD', NULL, NULL, NULL, NULL, 1, '2026-11-27 12:12:04'),
(2382, 'MAM LESLIE', NULL, NULL, NULL, NULL, 1, '2026-11-27 16:01:26'),
(2383, 'ALVIC STORE', NULL, NULL, NULL, NULL, 1, '2026-11-27 16:09:51'),
(2384, 'ZARA', NULL, NULL, '9th Floor Sky1 Tower', NULL, 1, '2026-12-01 15:07:06'),
(2385, 'Gary Siopao and Siomai Foods Corner', NULL, NULL, NULL, NULL, 1, '2026-12-01 15:46:24'),
(2386, '31 NORTH ASIA HOT POT INC- TONG YANG SOUTHMALL', NULL, NULL, NULL, NULL, 1, '2026-12-01 16:25:01'),
(2387, 'LUXENT HOTEL', NULL, NULL, NULL, NULL, 1, '2026-12-01 16:36:16'),
(2388, 'HRT VENTURES CORPORATION', NULL, '009-839-898-00000', 'L107 GHF GREENHILLS SHOPPING\r\nCENTER ORTIGAS AVENUE GREENHILLS\r\n1502 CITY SAN JUAN NCR', NULL, 1, '2026-12-01 16:54:02'),
(2389, 'SRI Food Delight, Inc.', NULL, '234-496-187-000', '219 Katipunan Ave. Blueride\r\nQuezon City', NULL, 1, '2026-12-01 16:58:55'),
(2390, 'Subic Duty Free Shop, Inc.', NULL, '002-704-274-000', 'Bldg. 65 Sampson Road Subic Bay Freeport\r\nZone Olongapo City', NULL, 1, '2026-12-01 17:31:04'),
(2391, 'Mendoza Store', NULL, NULL, 'Trabajo Market', NULL, 1, '2026-12-01 17:44:19'),
(2392, 'NOBLE HOUSE BUSINESS INC', NULL, NULL, NULL, NULL, 1, '2026-12-02 13:54:12'),
(2393, 'CNE Distributor Pasig', NULL, NULL, NULL, NULL, 1, '2026-12-02 13:56:22'),
(2394, 'SAYSON', NULL, NULL, NULL, NULL, 1, '2026-12-02 14:59:42');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `username` varchar(80) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('Admin','Employee') NOT NULL DEFAULT 'Employee',
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `full_name`, `username`, `password_hash`, `role`, `active`, `created_at`, `updated_at`) VALUES
(1, 'Erich Merilles', 'MFC-tech', '$2y$10$fqSLxQ3TZzZEDWGzachn9OgKt.wpL77ZTzpxITOTIbVcKfWi6Pj62', 'Admin', 1, '2026-10-13 08:49:56', NULL),
(2, 'john', 'john', '$2y$10$aBY1AB/U3MIxoZC3in38x.eBcmpknwPOF/nQoxHlmz28r5.rtwci2', 'Employee', 1, '2026-10-13 10:36:47', NULL),
(4, 'Allen Segura', 'mfc-allen', '$2y$10$0X7DIAYO7fIlo.X3b3SHDuGCGxXoMeuBAKe2STCRHM5eNtcout6dW', 'Admin', 1, '2026-11-27 09:41:39', '2026-12-01 15:06:39');

-- --------------------------------------------------------

--
-- Table structure for table `employee_permissions`
--

CREATE TABLE `employee_permissions` (
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `permission_code` varchar(80) NOT NULL,
  `granted_by` bigint(20) UNSIGNED DEFAULT NULL,
  `granted_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_permissions`
--

INSERT INTO `employee_permissions` (`employee_id`, `permission_code`, `granted_by`, `granted_at`) VALUES
(4, 'manage_products_sites', 1, '2026-12-01 15:06:28');

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `withdrawal_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `customer_name_snapshot` varchar(180) DEFAULT NULL,
  `customer_tin_snapshot` varchar(40) DEFAULT NULL,
  `customer_address_snapshot` text DEFAULT NULL,
  `customer_terms_snapshot` varchar(100) DEFAULT NULL,
  `invoice_number` varchar(100) DEFAULT NULL,
  `invoice_date` date NOT NULL,
  `po_no` varchar(100) DEFAULT NULL,
  `memo` text DEFAULT NULL,
  `print_vat_mode` varchar(20) DEFAULT NULL,
  `print_discount_name` varchar(80) DEFAULT NULL,
  `print_ewt_mode` varchar(20) DEFAULT NULL,
  `print_subtotal` decimal(14,2) DEFAULT NULL,
  `print_discount_amount` decimal(14,2) DEFAULT NULL,
  `print_regular_sales` decimal(14,2) DEFAULT NULL,
  `print_vat_amount` decimal(14,2) DEFAULT NULL,
  `print_zero_rated_sales` decimal(14,2) DEFAULT NULL,
  `print_non_vat_sales` decimal(14,2) DEFAULT NULL,
  `print_withholding_amount` decimal(14,2) DEFAULT NULL,
  `print_total_due` decimal(14,2) DEFAULT NULL,
  `printed_at` datetime DEFAULT NULL,
  `status` enum('Draft','Ready','Queued','Processing','Invoiced','Error','Uncertain Result') NOT NULL DEFAULT 'Draft',
  `qb_invoice_no` varchar(100) DEFAULT NULL,
  `qb_txn_id` varchar(100) DEFAULT NULL,
  `submitted_by` bigint(20) UNSIGNED DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `finalized_at` datetime DEFAULT NULL,
  `finalized_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoices`
--

INSERT INTO `invoices` (`id`, `withdrawal_id`, `customer_id`, `customer_name_snapshot`, `customer_tin_snapshot`, `customer_address_snapshot`, `customer_terms_snapshot`, `invoice_number`, `invoice_date`, `po_no`, `memo`, `print_vat_mode`, `print_discount_name`, `print_ewt_mode`, `print_subtotal`, `print_discount_amount`, `print_regular_sales`, `print_vat_amount`, `print_zero_rated_sales`, `print_non_vat_sales`, `print_withholding_amount`, `print_total_due`, `printed_at`, `status`, `qb_invoice_no`, `qb_txn_id`, `submitted_by`, `submitted_at`, `created_by`, `updated_by`, `created_at`, `updated_at`, `finalized_at`, `finalized_by`) VALUES
(40, 104, 1896, 'Leony Store', NULL, 'Meycauayan Market', NULL, 'LF13030', '2026-12-01', 'SUB-OUT', NULL, 'Regular', NULL, 'NO EWT', 7900.00, 0.00, 0.00, 0.00, 0.00, 7900.00, 0.00, 7900.00, '2026-12-01 14:41:54', 'Draft', NULL, NULL, NULL, NULL, 4, 1, '2026-12-01 13:42:19', '2026-12-01 14:41:54', NULL, NULL),
(41, 105, 1892, 'Jonathan Morgado', NULL, 'Meycauayan Market', NULL, 'LF13029', '2026-12-02', 'SUB-OUT', NULL, 'Regular', NULL, 'NO EWT', 8000.00, 0.00, 7142.86, 857.14, 0.00, 0.00, 0.00, 8000.00, '2026-12-01 14:41:52', 'Draft', NULL, NULL, NULL, NULL, 1, 1, '2026-12-01 14:03:42', '2026-12-01 14:41:52', NULL, NULL),
(42, 106, 1941, 'Larry Food Store', NULL, 'Novaliches Market', NULL, 'LF13028', '2026-12-02', 'SUB-OUT', NULL, 'Regular', NULL, 'NO EWT', 24000.00, 0.00, 21428.57, 2571.43, 0.00, 0.00, 0.00, 24000.00, '2026-12-01 14:41:51', 'Draft', NULL, NULL, NULL, NULL, 1, 1, '2026-12-01 14:03:44', '2026-12-01 14:42:18', NULL, NULL),
(43, 107, 1754, 'Driane\'s Food store', NULL, 'Commonwealth Market', NULL, 'LF13031-32', '2026-12-02', 'SUB-OUT', NULL, 'Regular', NULL, 'NO EWT', 186500.00, 0.00, 146428.57, 17571.43, 0.00, 22500.00, 0.00, 186500.00, '2026-12-01 14:30:43', 'Draft', NULL, NULL, NULL, NULL, 1, 1, '2026-12-01 14:03:46', '2026-12-01 14:31:01', NULL, NULL),
(44, 108, 2095, 'Pronto NL Distribution Inc.', '442-803-995', 'LUCAO DAGUPAN CITY PANGASINAN', NULL, 'LF13020', '2026-12-02', NULL, NULL, 'Regular', NULL, '1% EWT', 138880.00, 0.00, 124000.00, 14880.00, 0.00, 0.00, 1240.00, 137640.00, '2026-12-01 14:41:26', 'Draft', NULL, NULL, NULL, NULL, 1, 1, '2026-12-01 14:03:47', '2026-12-01 14:41:26', NULL, NULL),
(45, 110, 2384, 'ZARA', NULL, NULL, NULL, 'LF13034', '2026-12-01', NULL, NULL, 'Regular', NULL, 'NO EWT', 900.00, 0.00, 803.57, 96.43, 0.00, 0.00, 0.00, 900.00, '2026-12-01 15:11:46', 'Draft', NULL, NULL, NULL, NULL, 1, 1, '2026-12-01 15:10:53', '2026-12-01 15:11:46', NULL, NULL),
(46, 109, 2306, 'VBR General Merchandise', '305 371 341 001', '#3 Abao st Laloma Quezon City', NULL, 'LF13036', '2026-12-02', 'STORE 2 - BLUM', 'SUB-OUT', 'Regular', NULL, 'NO EWT', 46160.00, 0.00, 41214.29, 4945.71, 0.00, 0.00, 0.00, 46160.00, '2026-12-01 15:20:56', 'Draft', NULL, NULL, NULL, NULL, 1, 1, '2026-12-01 15:20:08', '2026-12-01 15:20:56', NULL, NULL),
(47, 118, 1979, 'Makati Shangri-la Hotel and Resort Incorporated', NULL, 'Ayala Avenue corner Makati Ave, San Lorenzo 1223 City of Makati NCR, Fourth District Philippines', NULL, 'LF13044', '2026-12-02', 'SLMO26032493', NULL, 'Regular', NULL, '1% EWT', 1900.00, 0.00, 1696.43, 203.57, 0.00, 0.00, 16.96, 1883.04, '2026-12-01 16:40:22', 'Draft', NULL, NULL, NULL, NULL, 1, 1, '2026-12-01 16:39:46', '2026-12-01 16:43:54', NULL, NULL),
(48, 119, 2350, 'PA Uptown Food Ventures Inc. - Alley BGC', '009 311 057 003', 'Space Unit No. Swung  201-211 Upper Ground Floor Bonifacio High Street Central Globa City Taguig City', NULL, 'LF13045', '2026-12-02', '30708', NULL, 'Regular', NULL, '1% EWT', 7000.00, 0.00, 6250.00, 750.00, 0.00, 0.00, 62.50, 6937.50, '2026-12-01 16:44:29', 'Draft', NULL, NULL, NULL, NULL, 1, 1, '2026-12-01 16:43:31', '2026-12-01 16:44:29', NULL, NULL),
(49, 120, 2366, '12 Pan Asia Hot Pot Inc. - Bicutan', '009-264-088-002', 'U 112-116 SM City Bicutan, Dona Soledad Ave. Paranaque City', NULL, 'LF13046', '2026-12-02', '85147', NULL, 'Regular', NULL, '1% EWT', 1500.00, 0.00, 1339.29, 160.71, 0.00, 0.00, 13.39, 1486.61, '2026-12-01 16:47:02', 'Draft', NULL, NULL, NULL, NULL, 1, 1, '2026-12-01 16:44:48', '2026-12-01 16:47:02', NULL, NULL),
(50, 111, 2331, 'Zahraj\'s Frozen Foods store/Lenny Store', NULL, 'STALL CG-46 GATMAYAN TALIPAPA COMMONWEALT DIST 2 QUEZON CITY', NULL, NULL, '2026-12-02', 'SUB-OUT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Draft', NULL, NULL, NULL, NULL, 1, 1, '2026-12-02 08:06:46', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `invoice_items`
--

CREATE TABLE `invoice_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `invoice_id` bigint(20) UNSIGNED NOT NULL,
  `withdrawal_item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `source_type` enum('WITHDRAWAL','ADDITIONAL') NOT NULL DEFAULT 'WITHDRAWAL',
  `source_unit` varchar(10) DEFAULT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `site_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `quantity` bigint(20) UNSIGNED NOT NULL,
  `lot_number` varchar(100) DEFAULT NULL,
  `item_code` varchar(100) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `u_m` varchar(40) DEFAULT NULL,
  `price_each` decimal(12,2) DEFAULT NULL,
  `amount` decimal(14,2) DEFAULT NULL,
  `price_source` enum('mfc_entered','quickbooks_pending','quickbooks_verified','explicit_zero','unresolved') NOT NULL DEFAULT 'unresolved',
  `expiration_date` date DEFAULT NULL,
  `tax_code` enum('Non','Tax') NOT NULL,
  `print_type` varchar(20) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `invoice_items`
--

INSERT INTO `invoice_items` (`id`, `invoice_id`, `withdrawal_item_id`, `source_type`, `source_unit`, `product_id`, `site_id`, `product_name`, `quantity`, `lot_number`, `item_code`, `description`, `u_m`, `price_each`, `amount`, `price_source`, `expiration_date`, `tax_code`, `print_type`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(196, 40, NULL, 'WITHDRAWAL', 'box', 544, 2, 'MIXED VEGGIES 10X1KG', 100, NULL, 'IQFMIX33401000', 'Mixed Vegetables Corn, carrots & peas 334  1Kg', 'kg', 79.00, 7900.00, 'unresolved', NULL, 'Non', 'Regular', 1, 1, '2026-12-01 14:29:05', NULL),
(197, 41, NULL, 'WITHDRAWAL', 'box', 506, 2, 'SAVEMORE 1KG', 100, NULL, 'SVCHN770110', 'Savemore 7/7 Fries 1 kg', 'kg', 80.00, 8000.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 14:29:39', NULL),
(201, 43, 271, 'WITHDRAWAL', 'box', 533, 2, '7/7 SHOESTRING 1 KILO NEW PACK', 2000, NULL, 'LUTCN77ORG10010', 'Lutosa Red Pack 1 x 10 New packaging', 'kg', 82.00, 164000.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 14:31:01', NULL),
(202, 43, 272, 'WITHDRAWAL', 'box', 544, 2, 'MIXED VEGGIES 10X1KG', 300, NULL, 'IQFMIX33401000', 'Mixed Vegetables Corn, carrots & peas 334  1Kg', 'kg', 75.00, 22500.00, 'unresolved', NULL, 'Non', 'Regular', 1, 1, '2026-12-01 14:31:01', NULL),
(203, 44, 276, 'WITHDRAWAL', 'box', 533, 2, '7/7 SHOESTRING 1 KILO NEW PACK', 550, NULL, 'LUTCN77ORG10010', 'Lutosa Red Pack 1 x 10 New packaging', 'kg', 82.00, 45100.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 14:41:24', NULL),
(204, 44, 277, 'WITHDRAWAL', 'box', 476, 2, '10/10 STRAIGHTCUT SKIN-ON', 500, NULL, 'LUTBE1010SO02504', 'Lutosa Finest 10/10 Straight Cut Skin on 2.5 kg', 'kg', 160.00, 80000.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 14:41:24', NULL),
(205, 44, 278, 'WITHDRAWAL', 'box', 545, 2, '12/12 CRINKLE CUT CHINA 10X1KG', 20, NULL, 'LUTCNCKL10010', 'Lutosa Crinkle Cut 1kg', 'kg', 88.00, 1760.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 14:41:24', NULL),
(206, 44, 279, 'WITHDRAWAL', 'box', 491, 2, 'SPICY WEDGES 750G', 36, NULL, 'RPLUTWDGTEX0750', 'Lutosa Spicy Wedges 750 grams', 'pk', 145.00, 5220.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 14:41:24', NULL),
(207, 44, 280, 'WITHDRAWAL', 'box', 537, 2, 'BATTERED ONION RING', 20, NULL, 'BSQORBAT0500', 'Onion Ring Battered Formed 500 grams', 'pk', 115.00, 2300.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 14:41:24', NULL),
(208, 44, 281, 'WITHDRAWAL', 'box', 548, 2, 'CHICKEN POPPIN\' BITES 200G X 25', 50, NULL, 'BTSPOP0200', 'Best tasting Snacks Chicken Poppers 200 grams', 'pk', 90.00, 4500.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 14:41:24', NULL),
(209, 42, 273, 'WITHDRAWAL', 'box', 506, 2, 'SAVEMORE 1KG', 300, NULL, 'SVCHN770110', 'Savemore 7/7 Fries 1 kg', 'kg', 80.00, 24000.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 14:42:18', NULL),
(212, 45, 287, 'WITHDRAWAL', 'box', 533, 2, '7/7 SHOESTRING 1 KILO NEW PACK', 10, NULL, 'LUTCN77ORG10010', 'Lutosa Red Pack 1 x 10 New packaging', 'kg', 90.00, 900.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 15:12:32', NULL),
(216, 46, 284, 'WITHDRAWAL', 'box', 506, 2, 'SAVEMORE 1KG', 350, NULL, 'SVCHN770110', 'Savemore 7/7 Fries 1 kg', 'kg', 80.00, 28000.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 15:20:54', NULL),
(217, 46, 285, 'WITHDRAWAL', 'box', 533, 2, '7/7 SHOESTRING 1 KILO NEW PACK', 200, NULL, 'LUTCN77ORG10010', 'Lutosa Red Pack 1 x 10 New packaging', 'kg', 82.00, 16400.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 15:20:54', NULL),
(218, 46, 286, 'WITHDRAWAL', 'box', 545, 2, '12/12 CRINKLE CUT CHINA 10X1KG', 20, NULL, 'LUTCNCKL10010', 'Lutosa Crinkle Cut 1kg', 'kg', 88.00, 1760.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 15:20:54', NULL),
(223, 47, 327, 'WITHDRAWAL', 'box', 481, 2, 'MASHED POTATO', 10, NULL, 'LUTBEMASH250', 'Lutosa Mash Potato 2.5 kg', 'kg', 190.00, 1900.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 16:43:54', NULL),
(224, 48, 328, 'WITHDRAWAL', 'box', 543, 2, 'SHREDDED CHICKEN 1KG', 20, NULL, 'BTSSHC01000', 'BTS Shredded Chicken Breast 1 kg', 'kg', 350.00, 7000.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 16:44:28', NULL),
(227, 49, NULL, 'ADDITIONAL', NULL, 541, 2, 'CHICKEN POPPIN\' BITES 500G', 10, NULL, 'BTSPOP0500', 'Best tasting Snacks Chicken Poppers 500 grams', 'pk', 150.00, 1500.00, 'unresolved', NULL, 'Tax', 'Regular', 1, 1, '2026-12-01 16:47:01', NULL),
(228, 50, 290, 'WITHDRAWAL', 'box', 533, 2, '7/7 SHOESTRING 1 KILO NEW PACK', 30, NULL, 'LUTCN77ORG10010', 'Lutosa Red Pack 1 x 10 New packaging', 'kg', 100.00, 3000.00, 'unresolved', NULL, 'Tax', NULL, 1, 1, '2026-12-02 08:06:46', NULL),
(229, 50, 291, 'WITHDRAWAL', 'box', 544, 2, 'MIXED VEGGIES 10X1KG', 10, NULL, 'IQFMIX33401000', 'Mixed Vegetables Corn, carrots & peas 334  1Kg', 'kg', 0.00, 0.00, 'unresolved', NULL, 'Non', NULL, 1, 1, '2026-12-02 08:06:46', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `item_code` varchar(100) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `u_m` varchar(40) DEFAULT NULL,
  `default_site_id` bigint(20) UNSIGNED DEFAULT NULL,
  `default_price` decimal(12,2) DEFAULT NULL,
  `kg_per_box` decimal(12,3) DEFAULT NULL,
  `packs_per_box` int(10) UNSIGNED DEFAULT NULL,
  `qb_list_id` varchar(100) DEFAULT NULL,
  `vat_classification` varchar(20) NOT NULL DEFAULT 'vatable',
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `ht_code` varchar(100) DEFAULT NULL,
  `qb_code` varchar(100) DEFAULT NULL,
  `ht_description` varchar(255) DEFAULT NULL,
  `qb_description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `product_name`, `item_code`, `description`, `u_m`, `default_site_id`, `default_price`, `kg_per_box`, `packs_per_box`, `qb_list_id`, `vat_classification`, `active`, `created_at`, `updated_at`, `ht_code`, `qb_code`, `ht_description`, `qb_description`) VALUES
(471, '7/7 SHOESTRING 1 KILO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 0, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-0001', NULL, '7/7 SHOESTRING 1 KILO', NULL),
(472, 'POTATO NOISETTES', 'LUTBENOIS0254', 'Lutosa Potato Noisettes 2.5kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 09:59:50', 'HSC045-003', 'LUTBENOIS0254', 'POTATO NOISETTES', 'Lutosa Potato Noisettes 2.5kg'),
(473, '10/10 FS CAJUN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 0, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-004', NULL, '10/10 FS CAJUN', NULL),
(474, '10/10 STRAIGHTCUT XTRA CRISPY', 'LUTBEFX1010FX0206', 'Lutosa Finest 10/10 Xtra Xrispy 2kg', 'kg', NULL, NULL, 12.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 09:59:59', 'HSC045-009', 'LUTBEFX1010FX0206', '10/10 STRAIGHTCUT XTRA CRISPY', 'Lutosa Finest 10/10 Xtra Xrispy 2kg'),
(475, '7/7 FINEST SHOESTRING XTRA CRISPY', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-010', NULL, '7/7 FINEST SHOESTRING XTRA CRISPY', NULL),
(476, '10/10 STRAIGHTCUT SKIN-ON', 'LUTBE1010SO02504', 'Lutosa Finest 10/10 Straight Cut Skin on 2.5 kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 09:58:54', 'HSC045-012', 'LUTBE1010SO02504', '10/10 STRAIGHTCUT SKIN-ON', 'Lutosa Finest 10/10 Straight Cut Skin on 2.5 kg'),
(477, '14/14 THICK CUT FRIES', 'LUTBE1414SO02504', 'Lutosa Finest 14/14 Straight Cut Skin On 2.5kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-013', 'LUTBE1414SO02504', '14/14 THICK CUT FRIES', 'Lutosa Finest 14/14 Straight Cut Skin On 2.5kg'),
(478, '5/5 SKINNY SKIN-ON', 'LUTBE0505FS02504', 'Lutosa Skinny Fries Xtra Crispy Food services 2.5kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-015', 'LUTBE0505FS02504', '5/5 SKINNY SKIN-ON', 'Lutosa Skinny Fries Xtra Crispy Food services 2.5kg'),
(479, 'CRUNCHY HASH BROWN', 'LUTBEHBTRI250', 'Lutosa Hashbrown Traingle 2.5kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-018', 'LUTBEHBTRI250', 'CRUNCHY HASH BROWN', 'Lutosa Hashbrown Traingle 2.5kg'),
(480, 'CRUNCHY OVAL HASH BROWN', 'LUTBEHBOV20006', 'Lutosa Hash Brown Oval 2kg', 'kg', NULL, NULL, 12.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-019', 'LUTBEHBOV20006', 'CRUNCHY OVAL HASH BROWN', 'Lutosa Hash Brown Oval 2kg'),
(481, 'MASHED POTATO', 'LUTBEMASH250', 'Lutosa Mash Potato 2.5 kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-020', 'LUTBEMASH250', 'MASHED POTATO', 'Lutosa Mash Potato 2.5 kg'),
(482, 'SPICY WEDGES', 'LUTBEWDGTEX2504', 'Lutosa Tex Mex Wedges 2.5 x 4', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-022', 'LUTBEWDGTEX2504', 'SPICY WEDGES', 'Lutosa Tex Mex Wedges 2.5 x 4'),
(483, 'POTATO WEDGES', 'LUTBEWDGQTR2504', 'Lutosa Quarter Wedges 2.5 x 4', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-023', 'LUTBEWDGQTR2504', 'POTATO WEDGES', 'Lutosa Quarter Wedges 2.5 x 4'),
(484, 'CRINKLE CUT', 'LUTBECRKL2504', 'Lutosa Crinkle Cut 2.5 x 4', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-025', 'LUTBECRKL2504', 'CRINKLE CUT', 'Lutosa Crinkle Cut 2.5 x 4'),
(485, 'FROZEN KERNEL CORN', 'CMDCK100', 'Starmax Frozen  Kernel Corn 1 kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-026', 'CMDCK100', 'FROZEN KERNEL CORN', 'Starmax Frozen  Kernel Corn 1 kg'),
(486, '7/7 THIN CUT SHOESTRING', '', 'Lutosa Shoes Strings 400', NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-027', '', '7/7 THIN CUT SHOESTRING', ''),
(487, '7/7 SHOESTRING 2 KILO CHINA', 'LUTCN77ORG20006', 'Lutosa Orange Pack 2 kg', 'kg', NULL, NULL, 12.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-028', 'LUTCN77ORG20006', '7/7 SHOESTRING 2 KILO CHINA', 'Lutosa Orange Pack 2 kg'),
(488, 'SAMPLE ITEM', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-029', NULL, 'SAMPLE ITEM', NULL),
(489, 'KDHY 7/7 SHOESTRING 2KG', 'KDHY0707200', 'KDHY 7/7 Shoe strings  2 kg', 'kg', NULL, NULL, 12.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-030', 'KDHY0707200', 'KDHY 7/7 SHOESTRING 2KG', 'KDHY 7/7 Shoe strings  2 kg'),
(490, 'POTATO CRUNCHIES', 'RPLUTCRU0750', 'Lutosa Crunchies 750grams', 'pk', NULL, NULL, 9.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-031', 'RPLUTCRU0750', 'POTATO CRUNCHIES', 'Lutosa Crunchies 750grams'),
(491, 'SPICY WEDGES 750G', 'RPLUTWDGTEX0750', 'Lutosa Spicy Wedges 750 grams', 'pk', NULL, NULL, 9.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-032', 'RPLUTWDGTEX0750', 'SPICY WEDGES 750G', 'Lutosa Spicy Wedges 750 grams'),
(492, 'SEA URCHIN 190G X 40', 'CB0010190G', 'CB Sea Urchin Falvored Balls 190 grams', 'pk', NULL, NULL, 7.600, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-034', 'CB0010190G', 'SEA URCHIN 190G X 40', 'CB Sea Urchin Falvored Balls 190 grams'),
(493, 'SALMON FLAVOURED 175G X 40', 'CB0080175G', 'Salmon Ball falvored with Cheese 175 grams', 'pk', NULL, NULL, 7.000, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-035', 'CB0080175G', 'SALMON FLAVOURED 175G X 40', 'Salmon Ball falvored with Cheese 175 grams'),
(494, 'WHITE FISHBALL 500gx24', 'CB0090500G', 'White Fishball 500 grams', 'pk', NULL, NULL, 12.000, 24, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-036', 'CB0090500G', 'WHITE FISHBALL 500gx24', 'White Fishball 500 grams'),
(495, 'LUCKY COMBO 5IN1 500gx24', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-037', NULL, 'LUCKY COMBO 5IN1 500gx24', NULL),
(496, 'FRIED FISH BALL 500gx24', 'CB0100500G', 'Fried Fish Ball 500 grams', 'pk', NULL, NULL, 12.000, 24, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-038', 'CB0100500G', 'FRIED FISH BALL 500gx24', 'Fried Fish Ball 500 grams'),
(497, 'JAPANESE FISH TOFU 160gx40', 'CB0040160G', 'Japanese Fish Tofu 160 grams', 'pk', NULL, NULL, 6.400, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-039', 'CB0040160G', 'JAPANESE FISH TOFU 160gx40', 'Japanese Fish Tofu 160 grams'),
(498, 'CUTTLE FISH BALL W/ SQUID INK 1KGX10', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-040', NULL, 'CUTTLE FISH BALL W/ SQUID INK 1KGX10', NULL),
(499, 'CUTTLE FISH BALL W/ SQUID INK 160GX40', 'CB0050160G', 'Cuttlefish Ball with Squid Ink 160 grams', 'pk', NULL, NULL, 6.400, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-041', 'CB0050160G', 'CUTTLE FISH BALL W/ SQUID INK 160GX40', 'Cuttlefish Ball with Squid Ink 160 grams'),
(500, '7/7 FINEST SHOESTRING 1034137-71', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', '1034137-71', NULL, '7/7 FINEST SHOESTRING 1034137-71', NULL),
(501, '7/7 THINCUT SHOESTRING RUSSET', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-043', NULL, '7/7 THINCUT SHOESTRING RUSSET', NULL),
(502, '10/18 STEAK FRIES 2.5KG', 'LUTBE10182504', 'Lutosa Steak Fries 10-18 2.5 x 4', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-042', 'LUTBE10182504', '10/18 STEAK FRIES 2.5KG', 'Lutosa Steak Fries 10-18 2.5 x 4'),
(503, 'KRISSPY CRINKLE CUT 1KG', 'RPLUTCRK100', 'Lutosa Crinkle Cut 1 x 10RPLUTCRK100', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-044', 'RPLUTCRK100', 'KRISSPY CRINKLE CUT 1KG', 'Lutosa Crinkle Cut 1 x 10RPLUTCRK100'),
(504, '10/10 CLASSIC CUT FRIES 1KG', 'RPLUT1010100', 'RP Lutosa Classic Cut 10/101kg', 'pk', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 09:58:23', 'HSC045-45', 'RPLUT1010100', '10/10 CLASSIC CUT FRIES 1KG', 'RP Lutosa Classic Cut 10/101kg'),
(505, '10/10 CLASSIC CUT FRIES 2.5KG', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-046', NULL, '10/10 CLASSIC CUT FRIES 2.5KG', NULL),
(506, 'SAVEMORE 1KG', 'SVCHN770110', 'Savemore 7/7 Fries 1 kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-047', 'SVCHN770110', 'SAVEMORE 1KG', 'Savemore 7/7 Fries 1 kg'),
(507, 'SAVEMORE 2KG', 'SVCHN770206', 'Savemore 7/7 Fries 2kg', 'kg', NULL, NULL, 12.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-048', 'SVCHN770206', 'SAVEMORE 2KG', 'Savemore 7/7 Fries 2kg'),
(508, 'MIXED VEGGIES 20x500g', 'IQFMIX3340500', 'Mixed Vegetables Corn, carrots & peas 334 500 grams', 'pk', NULL, NULL, 10.000, 20, NULL, 'non_vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:57', 'HSC045-049', 'IQFMIX3340500', 'MIXED VEGGIES 20x500g', 'Mixed Vegetables Corn, carrots & peas 334 500 grams'),
(509, 'CALIFORNIA MIXED', 'IQFCALI050020', 'Yummy California Mix 500 grams', 'pk', NULL, NULL, 10.000, 20, NULL, 'non_vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:29', 'HSC045-050', 'IQFCALI050020', 'CALIFORNIA MIXED', 'Yummy California Mix 500 grams'),
(510, 'MIXED BERRIES', 'IQFMBRS0500', 'Mixed Berries 500 grams', NULL, NULL, NULL, NULL, NULL, NULL, 'non_vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:38', 'HSC045-051', 'IQFMBRS0500', 'MIXED BERRIES', 'Mixed Berries 500 grams'),
(511, 'SWEET POTATO', 'LUTCNSP10102504', 'Lutosa Sweet Potato 2.5 kg', NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-052', 'LUTCNSP10102504', 'SWEET POTATO', 'Lutosa Sweet Potato 2.5 kg'),
(512, '10/10 STRAIGHTCUT 2KG CHINA', 'LUTCN1010ST20006', 'Lutosa CN 10/10 Stright Cut 2 kg', 'kg', NULL, NULL, 12.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 09:58:48', 'HSC045-053', 'LUTCN1010ST20006', '10/10 STRAIGHTCUT 2KG CHINA', 'Lutosa CN 10/10 Stright Cut 2 kg'),
(513, 'POTATO NOISETTES 750G', 'RPLUTNOIS75012', 'Lutosa Noisettes 750 grams Retail Pack', 'pk', NULL, NULL, 9.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-054', 'RPLUTNOIS75012', 'POTATO NOISETTES 750G', 'Lutosa Noisettes 750 grams Retail Pack'),
(514, 'POTATO CROQUETTES 750G', 'RPLUTCROQ75012', 'Lutosa Croquette 750 grams', 'pk', NULL, NULL, 9.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-055', 'RPLUTCROQ75012', 'POTATO CROQUETTES 750G', 'Lutosa Croquette 750 grams'),
(515, 'HASH BROWN MINI 4 X 2.5 KG', 'LUTBEHBMNTRI250', 'Lutosa Mini Triangle HAshbrown 2.5kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-056', 'LUTBEHBMNTRI250', 'HASH BROWN MINI 4 X 2.5 KG', 'Lutosa Mini Triangle HAshbrown 2.5kg'),
(516, '7/7 THINCUT SHOESTRING 24x400g', 'RPSLUT070740024', 'Lutosa Shoes Strings 400', 'pk', NULL, NULL, 9.600, 24, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-058', 'RPSLUT070740024', '7/7 THINCUT SHOESTRING 24x400g', 'Lutosa Shoes Strings 400'),
(517, 'CLASSIC CUT FRENCH FRIES 20x450g', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', NULL, NULL, 'CLASSIC CUT FRENCH FRIES 20x450g', NULL),
(518, 'FROZEN STRAWBERRY', 'IQFSTRW0500', 'Frozen Strawberry 500 grams', 'kg', NULL, NULL, 10.000, 20, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-060', 'IQFSTRW0500', 'FROZEN STRAWBERRY', 'Frozen Strawberry 500 grams'),
(519, 'BEEF BALL W/ MOZZA 300g', 'CB0120300G', 'Beef ball with Cheese 300 grams', 'pk', NULL, NULL, 12.000, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-061', 'CB0120300G', 'BEEF BALL W/ MOZZA 300g', 'Beef ball with Cheese 300 grams'),
(520, 'PRAWN FLAVOURED BALL', 'CB0070190G', 'Prawn Flavor Ball with Fish roe 190 grams', 'pk', NULL, NULL, 7.600, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-062', 'CB0070190G', 'PRAWN FLAVOURED BALL', 'Prawn Flavor Ball with Fish roe 190 grams'),
(521, 'JUMBO FISH BEAN CURD 350g', 'CB010350', 'CB Jumbo Fish Bean Curd 350 grams', 'pk', NULL, NULL, 10.500, 30, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-063', 'CB010350', 'JUMBO FISH BEAN CURD 350g', 'CB Jumbo Fish Bean Curd 350 grams'),
(522, 'REUNION COMBO W/ BROWN SAUCE', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-064', NULL, 'REUNION COMBO W/ BROWN SAUCE', NULL),
(523, 'MINI COMBO W/ GOLDEN SAUCE', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-065', NULL, 'MINI COMBO W/ GOLDEN SAUCE', NULL),
(524, 'CHRISTMAS BUNDLE 066', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-066', NULL, 'CHRISTMAS BUNDLE 066', NULL),
(525, 'BLUEBERRY 20 X 500G', 'IQFBLUE050020', 'Yummy Blueberries 500 grams', 'pk', NULL, NULL, 10.000, 20, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-067', 'IQFBLUE050020', 'BLUEBERRY 20 X 500G', 'Yummy Blueberries 500 grams'),
(526, 'SPINACH BALL 20 X 500G', 'IQFSPIBLL050020', 'Yummy Spinach Balls 500 grams', 'pk', NULL, NULL, 10.000, 20, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-068', 'IQFSPIBLL050020', 'SPINACH BALL 20 X 500G', 'Yummy Spinach Balls 500 grams'),
(527, 'ROSTIS WITH ONION TASTE 1 KG', 'RPLUTROS10010', 'Lutosa ROSTI 1 KG', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-069', 'RPLUTROS10010', 'ROSTIS WITH ONION TASTE 1 KG', 'Lutosa ROSTI 1 KG'),
(528, 'RUSTIC POTATO SLICES 2.5KG', 'LUTBESLRUS25004', 'Lutosa Rustic Slices 2.5 kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-70', 'LUTBESLRUS25004', 'RUSTIC POTATO SLICES 2.5KG', 'Lutosa Rustic Slices 2.5 kg'),
(529, 'KOREAN STYLE FISHCAKE', 'CBFCKR0320', 'CB korean Style Fish Cake 320 grams', 'pk', NULL, NULL, 12.800, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-071', 'CBFCKR0320', 'KOREAN STYLE FISHCAKE', 'CB korean Style Fish Cake 320 grams'),
(530, 'FUZHOU', 'CBFBFUZ0300', 'CB Fishball Fuzhou Style 300 grams', 'pk', NULL, NULL, 12.000, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-072', 'CBFBFUZ0300', 'FUZHOU', 'CB Fishball Fuzhou Style 300 grams'),
(531, 'FISHBALL WITH SALTED EGG', 'CBFBSALT030040', 'CB Fishball with Salted Eggs 300 grams', 'pk', NULL, NULL, 12.000, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-073', 'CBFBSALT030040', 'FISHBALL WITH SALTED EGG', 'CB Fishball with Salted Eggs 300 grams'),
(532, 'PARTY COMBO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-074', NULL, 'PARTY COMBO', NULL),
(533, '7/7 SHOESTRING 1 KILO NEW PACK', 'LUTCN77ORG10010', 'Lutosa Red Pack 1 x 10 New packaging', 'kg', NULL, 100.00, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-075', 'LUTCN77ORG10010', '7/7 SHOESTRING 1 KILO NEW PACK', 'Lutosa Red Pack 1 x 10 New packaging'),
(534, 'POTATO FLAKES 10X1KG', 'LUBETFLK01006', 'Lutosa Potato Flakes 5 mm 1 kg', 'kg', NULL, NULL, 6.000, 6, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-076', 'LUBETFLK01006', 'POTATO FLAKES 10X1KG', 'Lutosa Potato Flakes 5 mm 1 kg'),
(535, 'NATURAL CUT ONION RING', 'BSQORBR0500', 'Onion Ring Natural Cut (Beer flavor)', 'pk', NULL, NULL, 10.000, 20, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-077', 'BSQORBR0500', 'NATURAL CUT ONION RING', 'Onion Ring Natural Cut (Beer flavor)'),
(536, 'BREADED JALAPENO WITH CHEESE', 'BSQJAL0500', 'Baby Star Jalapeno Stick 500 grams', 'pk', NULL, NULL, 10.000, 20, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-078', 'BSQJAL0500', 'BREADED JALAPENO WITH CHEESE', 'Baby Star Jalapeno Stick 500 grams'),
(537, 'BATTERED ONION RING', 'BSQORBAT0500', 'Onion Ring Battered Formed 500 grams', 'pk', NULL, NULL, 10.000, 20, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-079', 'BSQORBAT0500', 'BATTERED ONION RING', 'Onion Ring Battered Formed 500 grams'),
(538, 'BREADER MOZZARELLA CHEESE', 'BSQMOZ0500', 'Baby Star Mozarella Stick 500 grams', 'pk', NULL, NULL, 10.000, 20, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-080', 'BSQMOZ0500', 'BREADER MOZZARELLA CHEESE', 'Baby Star Mozarella Stick 500 grams'),
(539, 'SQUID INK CALAMARI RING', 'BSQCALSI0500', 'Baby Star Squid IIn Calamari Ring 500 grams', 'pk', NULL, NULL, 10.000, 20, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-081', 'BSQCALSI0500', 'SQUID INK CALAMARI RING', 'Baby Star Squid IIn Calamari Ring 500 grams'),
(540, '13/13 STRAIGHTCUT', 'LUTCN13132006', 'Lutosa 13/13 2 kg', 'kg', NULL, NULL, 12.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-082', 'LUTCN13132006', '13/13 STRAIGHTCUT', 'Lutosa 13/13 2 kg'),
(541, 'CHICKEN POPPIN\' BITES 500G', 'BTSPOP0500', 'Best tasting Snacks Chicken Poppers 500 grams', 'pk', NULL, NULL, 10.000, 20, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-083', 'BTSPOP0500', 'CHICKEN POPPIN\' BITES 500G', 'Best tasting Snacks Chicken Poppers 500 grams'),
(542, 'CHICKEN BREAST CHUNKS 1KG', 'BTSCCHK1000', 'BTS Coated Chicken Breast Chunk 1kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-084', 'BTSCCHK1000', 'CHICKEN BREAST CHUNKS 1KG', 'BTS Coated Chicken Breast Chunk 1kg'),
(543, 'SHREDDED CHICKEN 1KG', 'BTSSHC01000', 'BTS Shredded Chicken Breast 1 kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-085', 'BTSSHC01000', 'SHREDDED CHICKEN 1KG', 'BTS Shredded Chicken Breast 1 kg'),
(544, 'MIXED VEGGIES 10X1KG', 'IQFMIX33401000', 'Mixed Vegetables Corn, carrots & peas 334  1Kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'non_vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:46', 'HSC045-086', 'IQFMIX33401000', 'MIXED VEGGIES 10X1KG', 'Mixed Vegetables Corn, carrots & peas 334  1Kg'),
(545, '12/12 CRINKLE CUT CHINA 10X1KG', 'LUTCNCKL10010', 'Lutosa Crinkle Cut 1kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-087', 'LUTCNCKL10010', '12/12 CRINKLE CUT CHINA 10X1KG', 'Lutosa Crinkle Cut 1kg'),
(546, 'CHICKEN SHREDDED 250G X 40', 'BTSSHC00250', 'BTS Shredded Chicken Breast 250 grams', 'pk', NULL, NULL, 10.000, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-088', 'BTSSHC00250', 'CHICKEN SHREDDED 250G X 40', 'BTS Shredded Chicken Breast 250 grams'),
(547, 'CHICKEN CHUNKS 250G X 40', 'BTSCCHK0250', 'BTS Coated Chicken Breast Chunk 250 grams', 'pk', NULL, NULL, 10.000, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-089', 'BTSCCHK0250', 'CHICKEN CHUNKS 250G X 40', 'BTS Coated Chicken Breast Chunk 250 grams'),
(548, 'CHICKEN POPPIN\' BITES 200G X 25', 'BTSPOP0200', 'Best tasting Snacks Chicken Poppers 200 grams', 'pk', NULL, NULL, 5.000, 25, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-090', 'BTSPOP0200', 'CHICKEN POPPIN\' BITES 200G X 25', 'Best tasting Snacks Chicken Poppers 200 grams'),
(549, 'CLASSIC FRIED CHICKEN 600G X 16', 'BTSBIC006', 'BTS Classic Crispy Chicken 6\'s', 'pk', NULL, NULL, 9.600, 16, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-091', 'BTSBIC006', 'CLASSIC FRIED CHICKEN 600G X 16', 'BTS Classic Crispy Chicken 6\'s'),
(550, 'GRILLED TENDER CHUNKS 200GX25', 'BTSGTC0200G', 'BTS Grill Tender Chunks 200 grams', 'pk', NULL, NULL, 5.000, 25, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-092', 'BTSGTC0200G', 'GRILLED TENDER CHUNKS 200GX25', 'BTS Grill Tender Chunks 200 grams'),
(551, '7/7 CRISPY COATED 6X2KG', 'LUTCNCT070720006', 'Lutosa Coated Fries 7/7 Shoestring 2 kg', 'kg', NULL, NULL, 12.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-093', 'LUTCNCT070720006', '7/7 CRISPY COATED 6X2KG', 'Lutosa Coated Fries 7/7 Shoestring 2 kg'),
(552, '10/10 CRISPY COATED 6X2KG', 'LUTCNCT101020006', 'Lutosa  Coated Fries 10/10 straight cut  2 kg', 'kg', NULL, NULL, 12.000, 12, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 09:58:40', 'HSC045-094', 'LUTCNCT101020006', '10/10 CRISPY COATED 6X2KG', 'Lutosa  Coated Fries 10/10 straight cut  2 kg'),
(553, 'GC GARLICKY ADOBO 200GX40', 'GCGAR20040', 'Grill Choice Garlicky Adobo Chicken 200 grams', 'pk', NULL, NULL, 8.000, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-095', 'GCGAR20040', 'GC GARLICKY ADOBO 200GX40', 'Grill Choice Garlicky Adobo Chicken 200 grams'),
(554, 'GC HERB SALAD 100GX50', 'GCHTOM10050', 'Grill Choice Herb Salad (Tom Kha) 100 grams', 'pk', NULL, NULL, 5.000, 50, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-096', 'GCHTOM10050', 'GC HERB SALAD 100GX50', 'Grill Choice Herb Salad (Tom Kha) 100 grams'),
(555, 'GC HERITAGE CHICKEN 200X40', 'GCHERBBQ20040', 'Grill Choice Heritage Barbeque Chicken 200 grams', 'pk', NULL, NULL, 8.000, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-097', 'GCHERBBQ20040', 'GC HERITAGE CHICKEN 200X40', 'Grill Choice Heritage Barbeque Chicken 200 grams'),
(556, 'GC PANDAN CHICKEN 240GX40', 'GCPAN24040', 'Grill Choice Pandan Chicken 240grams', 'pk', NULL, NULL, 9.600, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-098', 'GCPAN24040', 'GC PANDAN CHICKEN 240GX40', 'Grill Choice Pandan Chicken 240grams'),
(557, 'GC PAPER WRAPPED CHICKEN 240GX40', 'GCPAP24040', 'Grill Choice Paper Wrapped Chicken 240grams', 'pk', NULL, NULL, 9.600, 40, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-099', 'GCPAP24040', 'GC PAPER WRAPPED CHICKEN 240GX40', 'Grill Choice Paper Wrapped Chicken 240grams'),
(558, 'GC HAINANESE 190g x48', 'GCHAI19048', 'Grill Choice Singapore Hainanese Chicken 190 grams', 'pk', NULL, NULL, 9.120, 48, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-0100', 'GCHAI19048', 'GC HAINANESE 190g x48', 'Grill Choice Singapore Hainanese Chicken 190 grams'),
(559, 'BTS BUFFALO MIDDLE WINGS 24X300G', 'BTSMIDBUF30024', 'Best Tasting Snacks Buffalo MIddle Wings 300grams', 'pk', NULL, NULL, 7.200, 24, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-0101', 'BTSMIDBUF30024', 'BTS BUFFALO MIDDLE WINGS 24X300G', 'Best Tasting Snacks Buffalo MIddle Wings 300grams'),
(560, 'BTS NEW ORLEANS MIDDLE WING 24X300G', 'BTSMIDNO30024', 'Best Tasting Snack New Orleans MIddle wings 300 grams', 'pk', NULL, NULL, 7.200, 24, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-0102', 'BTSMIDNO30024', 'BTS NEW ORLEANS MIDDLE WING 24X300G', 'Best Tasting Snack New Orleans MIddle wings 300 grams'),
(561, 'GC GRILLED BBQ MD 300GX24', 'GCMIDSBBQ30024', 'Grill Choice Smokey BBQ Middle Wing 300 grams', 'pk', NULL, NULL, 7.200, 24, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-0103', 'GCMIDSBBQ30024', 'GC GRILLED BBQ MD 300GX24', 'Grill Choice Smokey BBQ Middle Wing 300 grams'),
(562, 'GC GARLICKY ADOBO MD 300G X 24', 'GCMIDGA30024', 'Grill Choice Garlicky Adobo Middle Wing 300 grams', 'pk', NULL, NULL, 7.200, 24, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-0104', 'GCMIDGA30024', 'GC GARLICKY ADOBO MD 300G X 24', 'Grill Choice Garlicky Adobo Middle Wing 300 grams'),
(563, 'BTS CRISPY CHICKEN SKIN 24X300G', 'BTSSK30025', 'Best Tasting Snacks Crispy Chicken Skin 300 grams', 'pk', NULL, NULL, 7.200, 24, NULL, 'vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:02:14', 'HSC045-0105', 'BTSSK30025', 'BTS CRISPY CHICKEN SKIN 24X300G', 'Best Tasting Snacks Crispy Chicken Skin 300 grams'),
(564, 'MIXED VEGGIES 2WAY', 'IQFMIX21101000', 'Mixed Vegetables Corn & carrots 1:1 1kg', 'kg', NULL, NULL, 10.000, 10, NULL, 'non_vatable', 1, '2026-10-16 08:19:02', '2026-11-24 10:03:05', 'HSC045-0106', 'IQFMIX21101000', 'MIXED VEGGIES 2WAY', 'Mixed Vegetables Corn & carrots 1:1 1kg'),
(565, 'CHICKEN POPPERS', 'CP-001', 'Chicken Poppers', 'BOX', NULL, 125.00, NULL, NULL, NULL, 'vatable', 0, '2026-11-10 11:59:30', '2026-11-24 10:02:14', NULL, 'CP-001', NULL, 'Chicken Poppers'),
(566, 'GRILLED TENDER CHUNKS', 'GTC-002', 'Grilled Tender Chunks', 'BOX', NULL, 210.00, NULL, NULL, NULL, 'vatable', 0, '2026-11-10 11:59:30', '2026-11-24 10:02:14', NULL, 'GTC-002', NULL, 'Grilled Tender Chunks'),
(567, 'CHICKEN NUGGETS', 'CN-003', 'Chicken Nuggets', 'BOX', NULL, 180.00, NULL, NULL, NULL, 'vatable', 0, '2026-11-10 11:59:30', '2026-11-24 10:02:14', NULL, 'CN-003', NULL, 'Chicken Nuggets'),
(572, 'GC CHICKEN SATAY SKEWERS 150GX40', 'GCSKSAT15040', 'Grill Choice Chicken Satay Skewers 5\'s', 'pk', NULL, NULL, 6.000, 40, NULL, 'vatable', 1, '2026-12-01 11:13:24', '2026-12-01 13:04:09', 'HSC045-0108', 'GCSKSAT15040', 'GC CHICKEN SATAY SKEWERS 150GX40', 'Grill Choice Chicken Satay Skewers 5\'s'),
(573, 'GC JAPANESE TERAYAKI SKEWERS 150GX40', 'GCSKTER15040', 'Grill Choice Jap Teriyaki Chicken Skewers 5\'s', 'pk', NULL, NULL, 6.000, 40, NULL, 'vatable', 1, '2026-12-01 11:17:52', '2026-12-01 13:05:32', 'HSC045-0109', 'GCSKTER15040', 'GC JAPANESE TERAYAKI SKEWERS 150GX40', 'Grill Choice Jap Teriyaki Chicken Skewers 5\'s'),
(574, 'GC JAVA BBQ SKEWERS 150GX40', 'GCSKJAV15040', 'Grill Choice Java BBQ Chicken Skewers 5\'s', 'pk', NULL, NULL, 6.000, 40, NULL, 'vatable', 1, '2026-12-01 11:17:52', '2026-12-01 13:01:49', 'HSC045-0110', 'GCSKJAV15040', 'GC JAVA BBQ SKEWERS 150GX40', 'Grill Choice Java BBQ Chicken Skewers 5\'s'),
(575, 'GC KOREAN BOKKI SKEWERS 150GX40', 'GCSKBOK15040', 'Grill Choice Koreann Bokki Chickenn Skewers 5\'s', 'pk', NULL, NULL, 6.000, 40, NULL, 'vatable', 1, '2026-12-01 11:17:52', '2026-12-01 13:00:55', 'HSC045-0111', 'GCSKBOK15040', 'GC KOREAN BOKKI SKEWERS 150GX40', 'Grill Choice Koreann Bokki Chickenn Skewers 5\'s'),
(576, 'GC MALA CHICKEN SKEWERS 150GX40', 'GCSKMAL15040', 'Grill Choice Mala Chicken Skewers 5\'s', 'pk', NULL, NULL, 6.000, 40, NULL, 'vatable', 1, '2026-12-01 11:17:52', '2026-12-01 13:02:29', 'HSC045-0112', 'GCSKMAL15040', 'GC MALA CHICKEN SKEWERS 150GX40', 'Grill Choice Mala Chicken Skewers 5\'s'),
(577, 'GC MEDITERRANEAN SKEWERS 150GX40', 'GCSKMED15040', 'Grill Choice Mediterranean herbs Chicken Skewers 5\'s', 'pk', NULL, NULL, 6.000, 40, NULL, 'vatable', 1, '2026-12-01 11:17:52', '2026-12-01 13:03:33', 'HSC045-0113', 'GCSKMED15040', 'GC MEDITERRANEAN SKEWERS 150GX40', 'Grill Choice Mediterranean herbs Chicken Skewers 5\'s');

-- --------------------------------------------------------

--
-- Table structure for table `product_mapping_import_stage`
--

CREATE TABLE `product_mapping_import_stage` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `qb_code` varchar(100) NOT NULL,
  `qb_description` varchar(255) NOT NULL,
  `ht_description` varchar(255) DEFAULT NULL,
  `ht_code` varchar(100) DEFAULT NULL,
  `source_line` int(10) UNSIGNED DEFAULT NULL,
  `mapping_verified` tinyint(1) NOT NULL DEFAULT 0,
  `review_note` varchar(255) DEFAULT NULL,
  `imported_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_mapping_import_stage`
--

INSERT INTO `product_mapping_import_stage` (`id`, `qb_code`, `qb_description`, `ht_description`, `ht_code`, `source_line`, `mapping_verified`, `review_note`, `imported_at`) VALUES
(1, 'BSQCALSI0500', 'Baby Star Squid IIn Calamari Ring 500 grams', '7/7 SHOESTRING 1 KILO', 'HSC045-0001', 3, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(2, 'BSQJAL0500', 'Baby Star Jalapeno Stick 500 grams', 'POTATO NOISETTES', 'HSC045-003', 4, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(3, 'BSQMOZ0500', 'Baby Star Mozarella Stick 500 grams', '10/10 FS CAJUN', 'HSC045-004', 5, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(4, 'BSQORBAT0500', 'Onion Ring Battered Formed 500 grams', '10/10 STRAIGHTCUT XTRA CRISPY', 'HSC045-009', 6, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(5, 'BSQORBR0500', 'Onion Ring Natural Cut (Beer flavor)', '7/7 FINEST SHOESTRING XTRA CRISPY', 'HSC045-010', 7, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(6, 'BTSBIC006', 'BTS Classic Crispy Chicken 6\'s', '10/10 STRAIGHTCUT SKIN-ON', 'HSC045-012', 8, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(7, 'BTSBIC012', 'BTS Classic Crispy Chicken 12\'s', '14/14 THICK CUT FRIES', 'HSC045-013', 9, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(8, 'BTSCCHK0250', 'BTS Coated Chicken Breast Chunk 250 grams', '5/5 SKINNY SKIN-ON', 'HSC045-015', 10, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(9, 'BTSCCHK1000', 'BTS Coated Chicken Breast Chunk 1kg', 'CRUNCHY HASH BROWN', 'HSC045-018', 11, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(10, 'BTSGTC0200G', 'BTS Grill Tender Chunks 200 grams', 'CRUNCHY OVAL HASH BROWN', 'HSC045-019', 12, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(11, 'BTSMIDBUF30024', 'Best Tasting Snacks Buffalo MIddle Wings 300grams', 'MASHED POTATO', 'HSC045-020', 13, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(12, 'BTSMIDNO30024', 'Best Tasting Snack New Orleans MIddle wings 300 grams', 'SPICY WEDGES', 'HSC045-022', 14, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(13, 'BTSPOP0200', 'Best tasting Snacks Chicken Poppers 200 grams', 'POTATO WEDGES', 'HSC045-023', 15, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(14, 'BTSPOP0500', 'Best tasting Snacks Chicken Poppers 500 grams', 'CRINKLE CUT', 'HSC045-025', 16, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(15, 'BTSSHC00250', 'BTS Shredded Chicken Breast 250 grams', 'FROZEN KERNEL CORN', 'HSC045-026', 17, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(16, 'BTSSHC01000', 'BTS Shredded Chicken Breast 1 kg', '7/7 THIN CUT SHOESTRING', 'HSC045-027', 18, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(17, 'BTSSK30025', 'Best Tasting Snacks Crispy Chicken Skin 300 grams', '7/7 SHOESTRING 2 KILO CHINA', 'HSC045-028', 19, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(18, 'CB0010190G', 'CB Sea Urchin Falvored Balls 190 grams', 'SAMPLE ITEM', 'HSC045-029', 20, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(19, 'CB0040160G', 'Japanese Fish Tofu 160 grams', 'KDHY 7/7 SHOESTRING 2KG', 'HSC045-030', 21, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(20, 'CB0050160G', 'Cuttlefish Ball with Squid Ink 160 grams', 'POTATO CRUNCHIES', 'HSC045-031', 22, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(21, 'CB0070190G', 'Prawn Flavor Ball with Fish roe 190 grams', 'SPICY WEDGES 750G', 'HSC045-032', 23, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(22, 'CB0080175G', 'Salmon Ball falvored with Cheese 175 grams', 'SEA URCHIN 190G X 40', 'HSC045-034', 24, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(23, 'CB0100500G', 'Fried Fish Ball 500 grams', 'SALMON FLAVOURED 175G X 40', 'HSC045-035', 25, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(24, 'CB010350', 'CB Jumbo Fish Bean Curd 350 grams', 'WHITE FISHBALL 500gx24', 'HSC045-036', 26, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(25, 'CB011COMBO', 'Lucky Combo 5 in 1', 'LUCKY COMBO 5IN1 500gx24', 'HSC045-037', 27, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(26, 'CB0120300G', 'Beef ball with Cheese 300 grams', 'FRIED FISH BALL 500gx24', 'HSC045-038', 28, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(27, 'CBBUDD0350', 'CB Buddha Soup 350 grams', 'JAPANESE FISH TOFU 160gx40', 'HSC045-039', 29, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(28, 'CBFBFUZ0300', 'CB Fishball Fuzhou Style 300 grams', 'CUTTLE FISH BALL W/ SQUID INK 1KGX10', 'HSC045-040', 30, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(29, 'CBFBSALT030040', 'CB Fishball with Salted Eggs 300 grams', 'CUTTLE FISH BALL W/ SQUID INK 160GX40', 'HSC045-041', 31, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(30, 'CBFCKR0320', 'CB korean Style Fish Cake 320 grams', '7/7 FINEST SHOESTRING 1034137-71', '1034137-71', 32, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(31, 'CBPARTY0300', 'CB Party Pack 300 grams', '7/7 THINCUT SHOESTRING RUSSET', 'HSC045-043', 33, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(32, 'CMDCK100', 'Starmax Frozen Kernel Corn 1 kg', '10/18 STEAK FRIES 2.5KG', 'HSC045-042', 34, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(33, 'crates', 'Crates', 'KRISSPY CRINKLE CUT 1KG', 'HSC045-044', 35, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(34, 'GCGAR20040', 'Grill Choice Garlicky Adobo Chicken 200 grams', '10/10 CLASSIC CUT FRIES 1KG', 'HSC045-45', 36, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(35, 'GCHAI19048', 'Grill Choice Singapore Hainanese Chicken 190 grams', '10/10 CLASSIC CUT FRIES 2.5KG', 'HSC045-046', 37, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(36, 'GCHERBBQ20040', 'Grill Choice Heritage Barbeque Chicken 200 grams', 'SAVEMORE 1KG', 'HSC045-047', 38, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(37, 'GCHTOM10050', 'Grill Choice Herb Salad (Tom Kha) 100 grams', 'SAVEMORE 2KG', 'HSC045-048', 39, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(38, 'GCMIDGA30024', 'Grill Choice Garlicky Adobo Middle Wing 300 grams', 'MIXED VEGGIES 20x500g', 'HSC045-049', 40, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(39, 'GCMIDSBBQ30024', 'Grill Choice Smokey BBQ Middle Wing 300 grams', 'CALIFORNIA MIXED', 'HSC045-050', 41, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(40, 'GCPAN24040', 'Grill Choice Pandan Chicken 240grams', 'MIXED BERRIES', 'HSC045-051', 42, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(41, 'GCPAP24040', 'Grill Choice Paper Wrapped Chicken 240grams', 'SWEET POTATO', 'HSC045-052', 43, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(42, 'IQFBLUE050020', 'Yummy Blueberries 500 grams', '10/10 STRAIGHTCUT 2KG CHINA', 'HSC045-053', 44, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(43, 'IQFCALI050020', 'Yummy California Mix 500 grams', 'POTATO NOISETTES 750G', 'HSC045-054', 45, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(44, 'IQFMBRS0500', 'Mixed Berries 500 grams', 'POTATO CROQUETTES 750G', 'HSC045-055', 46, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(45, 'IQFMIX21101000', 'Mixed Vegetables Corn & carrots 1:1 1kg', 'HASH BROWN MINI 4 X 2.5 KG', 'HSC045-056', 47, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(46, 'IQFMIX33401000', 'Mixed Vegetables Corn, carrots & peas 334 1Kg', '7/7 THINCUT SHOESTRING 24x400g', 'HSC045-058', 48, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(47, 'IQFMIX3340500', 'Mixed Vegetables Corn, carrots & peas 334 500 grams', 'CLASSIC CUT FRENCH FRIES 20x450g', NULL, 49, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(48, 'IQFSPIBLL050020', 'Yummy Spinach Balls 500 grams', 'FROZEN STRAWBERRY', 'HSC045-060', 50, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(49, 'IQFSTRW0500', 'Frozen Strawberry 500 grams', 'BEEF BALL W/ MOZZA 300g', 'HSC045-061', 51, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(50, 'ISYUM106040', 'Yummy Fish Cracker Original 60 grams x 40 packs', 'PRAWN FLAVOURED BALL', 'HSC045-062', 52, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(51, 'ISYUM112012', 'Yummy Fish cracker Original 200 grams', 'JUMBO FISH BEAN CURD 350g', 'HSC045-063', 53, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(52, 'KDHY0707200', 'KDHY 7/7 Shoe strings 2 kg', 'REUNION COMBO W/ BROWN SAUCE', 'HSC045-064', 54, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(53, 'LUBETFLK01006', 'Lutosa Potato Flakes 5 mm 1 kg', 'MINI COMBO W/ GOLDEN SAUCE', 'HSC045-065', 55, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(54, 'LUTBE0505FS02504', 'Lutosa Skinny Fries Xtra Crispy Food services 2.5kg', 'CHRISTMAS BUNDLE 066', 'HSC045-066', 56, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(55, 'LUTBE1010SO02504', 'Lutosa Finest 10/10 Straight Cut Skin on 2.5 kg', 'BLUEBERRY 20 X 500G', 'HSC045-067', 57, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(56, 'LUTBE10182504', 'Lutosa Steak Fries 10-18 2.5 x 4', 'SPINACH BALL 20 X 500G', 'HSC045-068', 58, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(57, 'LUTBE1414SO02504', 'Lutosa Finest 14/14 Straight Cut Skin On 2.5kg', 'ROSTIS WITH ONION TASTE 1 KG', 'HSC045-069', 59, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(58, 'LUTBECRKL2504', 'Lutosa Crinkle Cut 2.5 x 4', 'RUSTIC POTATO SLICES 2.5KG', 'HSC045-70', 60, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(59, 'LUTBEFX1010FX0206', 'Lutosa Finest 10/10 Xtra Xrispy 2kg', 'KOREAN STYLE FISHCAKE', 'HSC045-071', 61, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(60, 'LUTBEHBOV20006', 'Lutosa Hash Brown Oval 2kg', 'FUZHOU', 'HSC045-072', 62, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(61, 'LUTBEHBTRI250', 'Lutosa Hashbrown Traingle 2.5kg', 'FISHBALL WITH SALTED EGG', 'HSC045-073', 63, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(62, 'LUTBEMASH250', 'Lutosa Mash Potato 2.5 kg', 'PARTY COMBO', 'HSC045-074', 64, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(63, 'LUTBENOIS0254', 'Lutosa Potato Noisettes 2.5kg', '7/7 SHOESTRING 1 KILO NEW PACK', 'HSC045-075', 65, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(64, 'LUTBESLRUS25004', 'Lutosa Rustic Slices 2.5 kg', 'POTATO FLAKES 10X1KG', 'HSC045-076', 66, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(65, 'LUTBEWDGQTR2504', 'Lutosa Quarter Wedges 2.5 x 4', 'NATURAL CUT ONION RING', 'HSC045-077', 67, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(66, 'LUTBEWDGTEX2504', 'Lutosa Tex Mex Wedges 2.5 x 4', 'BREADED JALAPENO WITH CHEESE', 'HSC045-078', 68, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(67, 'LUTCN1010ST20006', 'Lutosa CN 10/10 Stright Cut 2 kg', 'BATTERED ONION RING', 'HSC045-079', 69, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(68, 'LUTCN13132006', 'Lutosa 13/13 2 kg', 'BREADER MOZZARELLA CHEESE', 'HSC045-080', 70, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(69, 'LUTCN7720006', 'Lutosa Orange Pack 2 kg', 'SQUID INK CALAMARI RING', 'HSC045-081', 71, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(70, 'LUTCN77ORG10010', 'Lutosa Red Pack 1 x 10 New packaging', '13/13 STRAIGHTCUT', 'HSC045-082', 72, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(71, 'LUTCN77ORG100B', 'Lutosa Orange Pack 1 x 10 old crop', 'CHICKEN POPPIN\' BITES 500G', 'HSC045-083', 73, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(72, 'LUTCNCKL10010', 'Lutosa Crinkle Cut 1kg', 'CHICKEN BREAST CHUNKS 1KG', 'HSC045-084', 74, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(73, 'LUTCNCT070720006', 'Lutosa Coated Fries 7/7 Shoestring 2 kg', 'SHREDDED CHICKEN 1KG', 'HSC045-085', 75, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(74, 'LUTCNCT101020006', 'Lutosa Coated Fries 10/10 straight cut 2 kg', 'MIXED VEGGIES 10X1KG', 'HSC045-086', 76, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(75, 'LUTCNSP10102504', 'Lutosa Sweet Potato 2.5 kg', '12/12 CRINKLE CUT CHINA 10X1KG', 'HSC045-087', 77, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(76, 'RPLUT0707100', 'Lutosa Red Pack 1 x 10', 'CHICKEN SHREDDED 250G X 40', 'HSC045-088', 78, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(77, 'RPLUT1010100', 'RP Lutosa Classic Cut 10/101kg', 'CHICKEN CHUNKS 250G X 40', 'HSC045-089', 79, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(78, 'RPLUTCRK100', 'Lutosa Crinkle Cut 1 x 10', 'CHICKEN POPPIN\' BITES 200G X 25', 'HSC045-090', 80, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(79, 'RPLUTCROQ75012', 'Lutosa Croquette 750 grams', 'CLASSIC FRIED CHICKEN 600G X 16', 'HSC045-091', 81, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(80, 'RPLUTCRU0750', 'Lutosa Crunchies 750grams', 'GRILLED TENDER CHUNKS 200GX25', 'HSC045-092', 82, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(81, 'RPLUTNOIS75012', 'Lutosa Noisettes 750 grams Retail Pack', '7/7 CRISPY COATED 6X2KG', 'HSC045-093', 83, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(82, 'RPLUTROS10010', 'Lutosa ROSTI 1 KG', '10/10 CRISPY COATED 6X2KG', 'HSC045-094', 84, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(83, 'RPLUTWDGTEX0750', 'Lutosa Spicy Wedges 750 grams', 'GC GARLICKY ADOBO 200GX40', 'HSC045-095', 85, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(84, 'RPSLUT070740024', 'Lutosa Shoes Strings 400', 'GC HERB SALAD 100GX50', 'HSC045-096', 86, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(85, 'RPSLUT101045020', 'RP Lutosa 10/10 450 grams', 'GC HERITAGE CHICKEN 200X40', 'HSC045-097', 87, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(86, 'SVCHN770110', 'Savemore 7/7 Fries 1 kg', 'GC PANDAN CHICKEN 240GX40', 'HSC045-098', 88, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(87, 'SVCHN770206', 'Savemore 7/7 Fries 2kg', 'GC PAPER WRAPPED CHICKEN 240GX40', 'HSC045-099', 89, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(88, 'TLSVCHN770110', 'Savemore 7/7 Fries 1 kg', 'GC HAINANESE 190g x48', 'HSC045-0100', 90, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(89, 'BTSChunks+Shred', 'BTS Chicken Chunks 1kg + free BTS Shredded Chicken 250 grams', 'BTS BUFFALO MIDDLE WINGS 24X300G', 'HSC045-0101', 91, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(90, 'BTSShred+chunks', 'BTS Shredded Chicken 1 kg + free BTS Chunks 250 grams', 'BTS NEW ORLEANS MIDDLE WING 24X300G', 'HSC045-0102', 92, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(91, 'XMAS300A', 'Christmas Bundle 300A Fries; corn, california mix', 'GC GRILLED BBQ MD 300GX24', 'HSC045-0103', 93, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(92, 'XMAS300B', 'Christmas Bundle 300 fries , corn , mix veggie', 'GC GARLICKY ADOBO MD 300G X 24', 'HSC045-0104', 94, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(93, 'XMAS369A', 'Christmas Bundle 369A Corn, california mix, white fish ball', 'BTS CRISPY CHICKEN SKIN 24X300G', 'HSC045-0105', 95, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(94, 'XMAS369B', 'Christmas Basket 369B corn, california mix, fried fish ball', 'MIXED VEGGIES 2WAY', 'HSC045-0106', 96, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(95, 'XMAS369C', 'Christmas Bundle 369C Corn , California MIx, Japanese Tofu', NULL, NULL, 97, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(96, 'XMAS749', 'Christmas Bundle 749', NULL, NULL, 98, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(97, 'XMAS899', 'Christmas Basket 899', NULL, NULL, 99, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(98, 'XMAS899B', 'Christmas Basket 899 b', NULL, NULL, 100, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24'),
(99, 'XMAS999', 'Christmas Bundle 999', NULL, NULL, 101, 0, 'Verify QB and HT descriptions identify the same product before promoting to live product master.', '2026-10-15 14:43:24');

-- --------------------------------------------------------

--
-- Table structure for table `qbwc_readonly_jobs`
--

CREATE TABLE `qbwc_readonly_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `session_id` bigint(20) UNSIGNED DEFAULT NULL,
  `request_type` enum('CustomerQuery','ItemQuery') NOT NULL,
  `request_id` varchar(64) NOT NULL,
  `request_xml` mediumtext NOT NULL,
  `status` enum('queued','in_flight','retry','completed','failed') NOT NULL DEFAULT 'queued',
  `attempts` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `response_code` varchar(20) NOT NULL DEFAULT '',
  `response_hash` char(64) DEFAULT NULL,
  `diagnostic` varchar(255) NOT NULL DEFAULT '',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `qbwc_requests`
--

CREATE TABLE `qbwc_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `session_id` bigint(20) UNSIGNED NOT NULL,
  `request_type` enum('CustomerQuery','ItemQuery','Other') NOT NULL DEFAULT 'Other',
  `request_xml` mediumtext DEFAULT NULL,
  `response_xml` mediumtext DEFAULT NULL,
  `status` enum('pending','received','failed','stale','expired') NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `qbwc_sessions`
--

CREATE TABLE `qbwc_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ticket` varchar(64) NOT NULL,
  `username` varchar(80) NOT NULL,
  `status` enum('active','closed','failed','expired') NOT NULL DEFAULT 'active',
  `authenticated_at` datetime NOT NULL DEFAULT current_timestamp(),
  `expires_at` datetime NOT NULL,
  `last_error` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `qb_exports`
--

CREATE TABLE `qb_exports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `export_id` char(36) NOT NULL,
  `transaction_type` enum('invoice','sales_order') NOT NULL,
  `source_transaction_id` bigint(20) UNSIGNED NOT NULL,
  `source_revision` char(64) NOT NULL,
  `snapshot_json` mediumtext NOT NULL,
  `status` enum('pending','processing','succeeded','rejected','unknown') NOT NULL DEFAULT 'pending',
  `attempt_count` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `qb_txn_id` varchar(100) DEFAULT NULL,
  `qb_ref_number` varchar(100) DEFAULT NULL,
  `claim_token` char(36) DEFAULT NULL,
  `lease_until` datetime DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `qb_export_attempts`
--

CREATE TABLE `qb_export_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `export_id` char(36) NOT NULL,
  `attempt_number` smallint(5) UNSIGNED NOT NULL,
  `request_id` char(36) NOT NULL,
  `outcome` enum('validation_only','bridge_unavailable','dispatched','succeeded','rejected','unknown') NOT NULL,
  `started_at` datetime NOT NULL,
  `completed_at` datetime DEFAULT NULL,
  `diagnostic_code` varchar(80) DEFAULT NULL,
  `diagnostic_message` varchar(500) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `qb_export_events`
--

CREATE TABLE `qb_export_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `export_id` char(36) NOT NULL,
  `event_type` enum('created','claimed','transitioned') NOT NULL,
  `from_status` enum('pending','processing','succeeded','rejected','unknown') DEFAULT NULL,
  `to_status` enum('pending','processing','succeeded','rejected','unknown') NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `request_id` char(36) DEFAULT NULL,
  `diagnostic_code` varchar(80) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `qb_export_reference_verifications`
--

CREATE TABLE `qb_export_reference_verifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `reference_type` enum('customer','item','tax_code') NOT NULL,
  `local_key` varchar(100) NOT NULL,
  `qb_list_id` varchar(100) NOT NULL,
  `qb_full_name` varchar(255) DEFAULT NULL,
  `verified_at` datetime NOT NULL,
  `verified_by` bigint(20) UNSIGNED DEFAULT NULL,
  `company_file_fingerprint` char(64) DEFAULT NULL,
  `diagnostic_request_id` char(36) DEFAULT NULL,
  `evidence_hmac` char(64) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `qb_jobs`
--

CREATE TABLE `qb_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `invoice_id` bigint(20) UNSIGNED NOT NULL,
  `request_key` char(36) NOT NULL,
  `status` enum('Queued','Processing','Invoiced','Error','Uncertain Result') NOT NULL DEFAULT 'Queued',
  `request_xml` mediumtext DEFAULT NULL,
  `response_xml` mediumtext DEFAULT NULL,
  `error_message` text DEFAULT NULL,
  `qb_invoice_no` varchar(100) DEFAULT NULL,
  `qb_txn_id` varchar(100) DEFAULT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sales_orders`
--

CREATE TABLE `sales_orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `withdrawal_id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `qb_customer_list_id` varchar(100) DEFAULT NULL,
  `so_number` varchar(100) DEFAULT NULL,
  `sales_order_date` date NOT NULL,
  `po_no` varchar(100) DEFAULT NULL,
  `memo` text DEFAULT NULL,
  `status` enum('Draft') NOT NULL DEFAULT 'Draft',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sales_order_items`
--

CREATE TABLE `sales_order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sales_order_id` bigint(20) UNSIGNED NOT NULL,
  `line_no` smallint(5) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `item_name` varchar(255) NOT NULL,
  `item_code` varchar(100) DEFAULT NULL,
  `qb_item_list_id` varchar(100) DEFAULT NULL,
  `site_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` varchar(255) NOT NULL,
  `ordered_quantity` bigint(20) UNSIGNED NOT NULL,
  `lot_number` varchar(100) DEFAULT NULL,
  `u_m` varchar(40) DEFAULT NULL,
  `rate` decimal(12,2) DEFAULT NULL,
  `class_name` varchar(100) DEFAULT NULL,
  `amount` decimal(14,2) NOT NULL,
  `line_status` varchar(40) DEFAULT NULL,
  `fulfilled_quantity` bigint(20) UNSIGNED DEFAULT NULL,
  `expiration_date` date DEFAULT NULL,
  `tax_code` varchar(40) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sites`
--

CREATE TABLE `sites` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `site_name` varchar(120) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sites`
--

INSERT INTO `sites` (`id`, `site_name`, `active`) VALUES
(1, 'Drop Ship', 1),
(2, 'High Tower Cold Storage', 1),
(3, 'Columbia Fruit Traders', 1),
(4, 'MET Food Office', 1),
(5, 'Polar Bear Freezing & Storage C', 1),
(7, 'Toplis Logistics Inc', 0),
(8, 'QC Warehouse', 1),
(9, 'Main Warehouse', 1);

-- --------------------------------------------------------

--
-- Table structure for table `withdrawals`
--

CREATE TABLE `withdrawals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `withdrawal_no` varchar(40) NOT NULL,
  `saved_on` datetime NOT NULL DEFAULT current_timestamp(),
  `time_received` time DEFAULT NULL,
  `pick_up_time` time DEFAULT NULL,
  `client_id` bigint(20) UNSIGNED NOT NULL,
  `form_date` date NOT NULL,
  `po_no` varchar(100) DEFAULT NULL,
  `internal_note` text DEFAULT NULL,
  `status` enum('Draft','Ready for Invoicing','Invoice Preparation','Invoiced','Cancelled') NOT NULL DEFAULT 'Draft',
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `withdrawals`
--

INSERT INTO `withdrawals` (`id`, `withdrawal_no`, `saved_on`, `time_received`, `pick_up_time`, `client_id`, `form_date`, `po_no`, `internal_note`, `status`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES
(104, '2026-102637', '2026-12-01 13:36:29', NULL, NULL, 1896, '2026-12-02', NULL, NULL, 'Invoice Preparation', 4, 4, '2026-12-01 13:36:29', '2026-12-01 15:12:21'),
(105, '2026-102638', '2026-12-01 13:37:08', NULL, NULL, 1892, '2026-12-02', NULL, NULL, 'Invoice Preparation', 4, 4, '2026-12-01 13:37:08', '2026-12-01 15:11:10'),
(106, '2026-102639', '2026-12-01 13:38:56', NULL, NULL, 1941, '2026-12-02', 'SUB-OUT', NULL, 'Invoice Preparation', 4, 1, '2026-12-01 13:38:56', '2026-12-01 14:03:44'),
(107, '2026-102640', '2026-12-01 13:40:52', NULL, NULL, 1754, '2026-12-02', 'SUB-OUT', NULL, 'Invoice Preparation', 4, 1, '2026-12-01 13:40:52', '2026-12-01 14:03:46'),
(108, '2026-102641', '2026-12-01 13:46:40', NULL, NULL, 2095, '2026-12-02', NULL, NULL, 'Invoice Preparation', 4, 1, '2026-12-01 13:46:40', '2026-12-01 14:03:47'),
(109, '2026-102642', '2026-12-01 15:04:36', NULL, NULL, 2306, '2026-12-02', 'SUB-OUT', NULL, 'Invoice Preparation', 4, 1, '2026-12-01 15:04:36', '2026-12-01 15:20:08'),
(110, '2026-102643', '2026-12-01 15:07:36', NULL, NULL, 2384, '2026-12-01', NULL, NULL, 'Invoice Preparation', 4, 1, '2026-12-01 15:07:36', '2026-12-01 15:10:53'),
(111, '2026-102644', '2026-12-01 15:21:19', NULL, NULL, 2331, '2026-12-02', 'SUB-OUT', NULL, 'Invoice Preparation', 4, 1, '2026-12-01 15:21:19', '2026-12-02 08:06:46'),
(112, '2026-102645', '2026-12-01 15:22:03', NULL, NULL, 1822, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 15:22:03', NULL),
(113, '2026-102646', '2026-12-01 15:47:17', NULL, NULL, 2385, '2026-12-02', 'SUB-OUT', NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 15:47:17', NULL),
(114, '2026-102647', '2026-12-01 15:59:27', NULL, NULL, 2099, '2026-12-02', 'DC PO0069041404-00', NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 15:59:27', NULL),
(115, '2026-102648', '2026-12-01 16:09:00', NULL, NULL, 2194, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:09:00', '2026-12-01 17:20:43'),
(116, '2026-102649', '2026-12-01 16:13:34', NULL, NULL, 2194, '2026-12-02', 'DC PO0026215787', NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:13:34', NULL),
(117, '2026-102650', '2026-12-01 16:15:49', NULL, NULL, 2099, '2026-12-02', 'DC PO0069038502-00', NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:15:49', NULL),
(118, '2026-102651', '2026-12-01 16:17:08', NULL, NULL, 1979, '2026-12-02', NULL, NULL, 'Invoice Preparation', 4, 1, '2026-12-01 16:17:08', '2026-12-01 16:39:46'),
(119, '2026-102652', '2026-12-01 16:18:25', NULL, NULL, 2350, '2026-12-02', '30708', NULL, 'Invoice Preparation', 4, 1, '2026-12-01 16:18:25', '2026-12-01 16:43:31'),
(120, '2026-102653', '2026-12-01 16:20:38', NULL, NULL, 2366, '2026-12-02', '85147', NULL, 'Invoice Preparation', 4, 1, '2026-12-01 16:20:38', '2026-12-01 16:44:48'),
(121, '2026-102654', '2026-12-01 16:22:07', NULL, NULL, 2342, '2026-12-02', 'BF HOMES', NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:22:07', NULL),
(122, '2026-102655', '2026-12-01 16:23:44', NULL, NULL, 2368, '2026-12-02', 'TONG YANG SUCAT 46916', NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:23:44', NULL),
(123, '2026-102656', '2026-12-01 16:26:09', NULL, NULL, 2386, '2026-12-02', '49622', NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:26:09', '2026-12-01 17:53:44'),
(124, '2026-102657', '2026-12-01 16:33:55', NULL, NULL, 2168, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:33:55', NULL),
(125, '2026-102658', '2026-12-01 16:35:21', NULL, NULL, 2370, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:35:21', '2026-12-01 17:55:38'),
(126, '2026-102659', '2026-12-01 16:37:53', NULL, NULL, 2387, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:37:53', NULL),
(127, '2026-102660', '2026-12-01 16:39:08', NULL, NULL, 2317, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:39:08', NULL),
(128, '2026-102661', '2026-12-01 16:39:44', NULL, NULL, 2277, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:39:44', NULL),
(129, '2026-102662', '2026-12-01 16:40:04', NULL, NULL, 1981, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:40:04', NULL),
(130, '2026-102663', '2026-12-01 16:40:34', NULL, NULL, 2003, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:40:34', NULL),
(131, '2026-102664', '2026-12-01 16:41:54', NULL, NULL, 1785, '2026-12-02', 'CRIMSON', NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:41:54', NULL),
(132, '2026-102665', '2026-12-01 16:44:17', NULL, NULL, 2030, '2026-12-01', 'ONLINE', NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:44:17', NULL),
(133, '2026-102666', '2026-12-01 16:48:54', NULL, NULL, 2275, '2026-12-02', 'CO-LOAD SRB CARBO', NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:48:54', NULL),
(134, '2026-102667', '2026-12-01 16:50:25', NULL, NULL, 1747, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:50:25', NULL),
(135, '2026-102668', '2026-12-01 16:51:30', NULL, NULL, 1665, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:51:30', NULL),
(136, '2026-102669', '2026-12-01 16:52:04', NULL, NULL, 2161, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:52:04', NULL),
(137, '2026-102670', '2026-12-01 16:52:33', NULL, NULL, 1689, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:52:33', NULL),
(138, '2026-102671', '2026-12-01 16:55:51', NULL, NULL, 2388, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 16:55:51', NULL),
(139, '2026-102672', '2026-12-01 17:00:16', NULL, NULL, 2389, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 17:00:16', NULL),
(140, '2026-102673', '2026-12-01 17:12:45', NULL, NULL, 2306, '2026-12-02', 'vbr gen 1', NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 17:12:45', NULL),
(141, '2026-102674', '2026-12-01 17:32:16', NULL, NULL, 2390, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 17:32:16', NULL),
(142, '2026-102675', '2026-12-01 17:43:44', NULL, NULL, 2043, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 17:43:44', NULL),
(143, '2026-102676', '2026-12-01 17:44:44', NULL, NULL, 2391, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 17:44:44', NULL),
(144, '2026-102677', '2026-12-01 17:57:15', NULL, NULL, 2220, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 17:57:15', NULL),
(145, '2026-102678', '2026-12-01 18:26:15', NULL, NULL, 2210, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-01 18:26:15', NULL),
(147, '2026-102680', '2026-12-02 11:13:12', NULL, NULL, 2321, '2026-12-03', 'FOR PICK UP', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 11:13:12', NULL),
(148, '2026-102681', '2026-12-02 11:15:57', NULL, NULL, 2063, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 11:15:57', NULL),
(149, '2026-102682', '2026-12-02 11:18:04', NULL, NULL, 1760, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 11:18:04', NULL),
(150, '2026-102683', '2026-12-02 11:20:33', NULL, NULL, 1979, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 11:20:33', NULL),
(151, '2026-102684', '2026-12-02 11:21:41', NULL, NULL, 2220, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 11:21:41', NULL),
(152, '2026-102685', '2026-12-02 11:25:38', NULL, NULL, 1907, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 11:25:38', NULL),
(153, '2026-102686', '2026-12-02 11:27:00', NULL, NULL, 1968, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 11:27:00', NULL),
(154, '2026-102687', '2026-12-02 11:31:25', NULL, NULL, 2340, '2026-12-03', '63913', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 11:31:25', NULL),
(155, '2026-102688', '2026-12-02 11:35:07', NULL, NULL, 2352, '2026-12-03', '64021', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 11:35:07', NULL),
(156, '2026-102689', '2026-12-02 11:36:29', NULL, NULL, 2244, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 11:36:29', NULL),
(157, '2026-102690', '2026-12-02 13:02:59', NULL, NULL, 2194, '2026-12-03', 'DC PO 0026154297', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 13:02:59', NULL),
(158, '2026-102691', '2026-12-02 13:14:08', NULL, NULL, 2194, '2026-12-03', 'DC 0026243142', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 13:14:08', NULL),
(159, '2026-102692', '2026-12-02 13:33:23', NULL, NULL, 2344, '2026-12-03', 'TONG YANG FELIZ', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 13:33:23', NULL),
(160, '2026-102693', '2026-12-02 13:39:03', NULL, NULL, 1630, '2026-12-03', 'ATP KIKO CAMARIN', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 13:39:03', NULL),
(161, '2026-102694', '2026-12-02 13:48:40', NULL, NULL, 2286, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 13:48:40', NULL),
(162, '2026-102695', '2026-12-02 13:55:14', NULL, NULL, 2392, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 13:55:14', NULL),
(163, '2026-102696', '2026-12-02 13:57:50', NULL, NULL, 2393, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 13:57:50', NULL),
(164, '2026-102697', '2026-12-02 14:00:19', NULL, NULL, 2339, '2026-12-03', '63747', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 14:00:19', NULL),
(165, '2026-102698', '2026-12-02 14:03:18', NULL, NULL, 1910, '2026-12-03', 'KEMP MARIKINA', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 14:03:18', NULL),
(166, '2026-102699', '2026-12-02 14:06:12', NULL, NULL, 1638, '2026-12-03', 'QUINTA', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 14:06:12', NULL),
(167, '2026-102700', '2026-12-02 14:07:55', NULL, NULL, 2168, '2026-12-02', 'ALTURA', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 14:07:55', NULL),
(168, '2026-102701', '2026-12-02 14:08:31', NULL, NULL, 2317, '2026-12-03', 'EL CANO MARKET', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 14:08:31', NULL),
(169, '2026-102702', '2026-12-02 14:09:16', NULL, NULL, 2003, '2026-12-03', 'PRITIL MARKET', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 14:09:16', NULL),
(170, '2026-102703', '2026-12-02 14:10:16', NULL, NULL, 2306, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 14:10:16', NULL),
(171, '2026-102704', '2026-12-02 14:11:44', NULL, NULL, 1915, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 14:11:44', NULL),
(172, '2026-102705', '2026-12-02 14:13:30', NULL, NULL, 1911, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 14:13:30', NULL),
(173, '2026-102706', '2026-12-02 14:16:18', NULL, NULL, 2161, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 14:16:18', NULL),
(174, '2026-102707', '2026-12-02 14:19:18', NULL, NULL, 2337, '2026-12-03', 'TONG YANG ANTIPOLO', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 14:19:18', NULL),
(175, '2026-102708', '2026-12-02 14:32:04', NULL, NULL, 2391, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 14:32:04', NULL),
(176, '2026-102709', '2026-12-02 15:00:26', NULL, NULL, 2394, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 15:00:26', NULL),
(177, '2026-102710', '2026-12-02 15:31:52', NULL, NULL, 1665, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 15:31:52', NULL),
(178, '2026-102711', '2026-12-02 15:58:13', NULL, NULL, 1968, '2026-12-03', 'ADDITIONAL', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 15:58:13', '2026-12-02 15:58:28'),
(179, '2026-102712', '2026-12-02 16:11:23', NULL, NULL, 2168, '2026-12-03', 'ALTURA', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 16:11:23', NULL),
(180, '2026-102713', '2026-12-02 16:26:51', NULL, NULL, 2220, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 16:26:51', NULL),
(181, '2026-102714', '2026-12-02 16:32:00', NULL, NULL, 2030, '2026-12-02', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 16:32:00', NULL),
(182, '2026-102715', '2026-12-02 18:29:40', NULL, NULL, 2321, '2026-12-02', 'samples', NULL, 'Ready for Invoicing', 4, 4, '2026-12-02 18:29:40', NULL),
(183, '2026-102716', '2026-12-03 08:51:19', NULL, NULL, 2030, '2026-12-03', NULL, NULL, 'Ready for Invoicing', 4, 4, '2026-12-03 08:51:19', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `withdrawal_items`
--

CREATE TABLE `withdrawal_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `withdrawal_id` bigint(20) UNSIGNED NOT NULL,
  `line_no` smallint(5) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED DEFAULT NULL,
  `product_name` varchar(255) NOT NULL,
  `quantity` bigint(20) UNSIGNED NOT NULL,
  `unit` varchar(10) NOT NULL DEFAULT 'box',
  `remarks` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `ht_code` varchar(100) DEFAULT NULL,
  `ht_description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `withdrawal_items`
--

INSERT INTO `withdrawal_items` (`id`, `withdrawal_id`, `line_no`, `product_id`, `product_name`, `quantity`, `unit`, `remarks`, `created_at`, `ht_code`, `ht_description`) VALUES
(271, 107, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 200, 'box', NULL, '2026-12-01 13:41:35', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(272, 107, 2, 544, 'MIXED VEGGIES 10X1KG', 30, 'box', NULL, '2026-12-01 13:41:35', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(273, 106, 1, 506, 'SAVEMORE 1KG', 30, 'box', NULL, '2026-12-01 13:41:56', 'HSC045-047', 'SAVEMORE 1KG'),
(276, 108, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 55, 'box', NULL, '2026-12-01 13:46:40', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(277, 108, 2, 476, '10/10 STRAIGHTCUT SKIN-ON', 50, 'box', NULL, '2026-12-01 13:46:40', 'HSC045-012', '10/10 STRAIGHTCUT SKIN-ON'),
(278, 108, 3, 545, '12/12 CRINKLE CUT CHINA 10X1KG', 2, 'box', NULL, '2026-12-01 13:46:40', 'HSC045-087', '12/12 CRINKLE CUT CHINA 10X1KG'),
(279, 108, 4, 491, 'SPICY WEDGES 750G', 3, 'box', NULL, '2026-12-01 13:46:40', 'HSC045-032', 'SPICY WEDGES 750G'),
(280, 108, 5, 537, 'BATTERED ONION RING', 1, 'box', NULL, '2026-12-01 13:46:40', 'HSC045-079', 'BATTERED ONION RING'),
(281, 108, 6, 548, 'CHICKEN POPPIN\' BITES 200G X 25', 2, 'box', NULL, '2026-12-01 13:46:40', 'HSC045-090', 'CHICKEN POPPIN\' BITES 200G X 25'),
(284, 109, 1, 506, 'SAVEMORE 1KG', 35, 'box', NULL, '2026-12-01 15:04:36', 'HSC045-047', 'SAVEMORE 1KG'),
(285, 109, 2, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 20, 'box', NULL, '2026-12-01 15:04:36', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(286, 109, 3, 545, '12/12 CRINKLE CUT CHINA 10X1KG', 2, 'box', NULL, '2026-12-01 15:04:36', 'HSC045-087', '12/12 CRINKLE CUT CHINA 10X1KG'),
(287, 110, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 1, 'box', NULL, '2026-12-01 15:07:36', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(288, 105, 1, 506, 'SAVEMORE 1KG', 10, 'box', NULL, '2026-12-01 15:11:10', 'HSC045-047', 'SAVEMORE 1KG'),
(289, 104, 1, 544, 'MIXED VEGGIES 10X1KG', 10, 'box', NULL, '2026-12-01 15:12:21', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(290, 111, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 3, 'box', NULL, '2026-12-01 15:21:19', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(291, 111, 2, 544, 'MIXED VEGGIES 10X1KG', 1, 'box', NULL, '2026-12-01 15:21:19', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(292, 112, 1, 506, 'SAVEMORE 1KG', 4, 'box', NULL, '2026-12-01 15:22:03', 'HSC045-047', 'SAVEMORE 1KG'),
(293, 113, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 10, 'box', NULL, '2026-12-01 15:47:17', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(298, 114, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 18, 'box', NULL, '2026-12-01 15:59:34', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(299, 114, 2, 545, '12/12 CRINKLE CUT CHINA 10X1KG', 6, 'box', NULL, '2026-12-01 15:59:34', 'HSC045-087', '12/12 CRINKLE CUT CHINA 10X1KG'),
(300, 114, 3, 508, 'MIXED VEGGIES 20x500g', 5, 'box', NULL, '2026-12-01 15:59:34', 'HSC045-049', 'MIXED VEGGIES 20x500g'),
(301, 114, 4, 509, 'CALIFORNIA MIXED', 1, 'box', NULL, '2026-12-01 15:59:34', 'HSC045-050', 'CALIFORNIA MIXED'),
(314, 116, 1, 575, 'GC KOREAN BOKKI SKEWERS 150GX40', 18, 'box', NULL, '2026-12-01 16:13:34', 'HSC045-0111', 'GC KOREAN BOKKI SKEWERS 150GX40'),
(315, 116, 2, 573, 'GC JAPANESE TERAYAKI SKEWERS 150GX40', 18, 'box', NULL, '2026-12-01 16:13:34', 'HSC045-0109', 'GC JAPANESE TERAYAKI SKEWERS 150GX40'),
(316, 116, 3, 577, 'GC MEDITERRANEAN SKEWERS 150GX40', 18, 'box', NULL, '2026-12-01 16:13:34', 'HSC045-0113', 'GC MEDITERRANEAN SKEWERS 150GX40'),
(317, 116, 4, 574, 'GC JAVA BBQ SKEWERS 150GX40', 18, 'box', NULL, '2026-12-01 16:13:34', 'HSC045-0110', 'GC JAVA BBQ SKEWERS 150GX40'),
(318, 116, 5, 576, 'GC MALA CHICKEN SKEWERS 150GX40', 18, 'box', NULL, '2026-12-01 16:13:34', 'HSC045-0112', 'GC MALA CHICKEN SKEWERS 150GX40'),
(319, 116, 6, 572, 'GC CHICKEN SATAY SKEWERS 150GX40', 18, 'box', NULL, '2026-12-01 16:13:34', 'HSC045-0108', 'GC CHICKEN SATAY SKEWERS 150GX40'),
(320, 117, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 3, 'box', NULL, '2026-12-01 16:15:49', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(321, 117, 2, 545, '12/12 CRINKLE CUT CHINA 10X1KG', 3, 'box', NULL, '2026-12-01 16:15:49', 'HSC045-087', '12/12 CRINKLE CUT CHINA 10X1KG'),
(322, 117, 3, 491, 'SPICY WEDGES 750G', 3, 'box', NULL, '2026-12-01 16:15:49', 'HSC045-032', 'SPICY WEDGES 750G'),
(323, 117, 4, 508, 'MIXED VEGGIES 20x500g', 4, 'box', NULL, '2026-12-01 16:15:49', 'HSC045-049', 'MIXED VEGGIES 20x500g'),
(324, 117, 5, 509, 'CALIFORNIA MIXED', 4, 'box', NULL, '2026-12-01 16:15:49', 'HSC045-050', 'CALIFORNIA MIXED'),
(325, 117, 6, 526, 'SPINACH BALL 20 X 500G', 3, 'box', NULL, '2026-12-01 16:15:49', 'HSC045-068', 'SPINACH BALL 20 X 500G'),
(326, 117, 7, 538, 'BREADER MOZZARELLA CHEESE', 3, 'box', NULL, '2026-12-01 16:15:49', 'HSC045-080', 'BREADER MOZZARELLA CHEESE'),
(327, 118, 1, 481, 'MASHED POTATO', 1, 'box', NULL, '2026-12-01 16:17:08', 'HSC045-020', 'MASHED POTATO'),
(328, 119, 1, 543, 'SHREDDED CHICKEN 1KG', 2, 'box', NULL, '2026-12-01 16:18:25', 'HSC045-085', 'SHREDDED CHICKEN 1KG'),
(329, 120, 1, 488, 'SAMPLE ITEM', 1, 'box', 'CHICKEN POPPERS 500G (10 PACKS ONLY)', '2026-12-01 16:20:38', 'HSC045-029', 'SAMPLE ITEM'),
(330, 120, 2, 542, 'CHICKEN BREAST CHUNKS 1KG', 1, 'box', NULL, '2026-12-01 16:20:38', 'HSC045-084', 'CHICKEN BREAST CHUNKS 1KG'),
(331, 121, 1, 543, 'SHREDDED CHICKEN 1KG', 1, 'box', NULL, '2026-12-01 16:22:08', 'HSC045-085', 'SHREDDED CHICKEN 1KG'),
(332, 121, 2, 488, 'SAMPLE ITEM', 1, 'box', 'CHICKEN POPPERS 500G (10 PACKS ONLY)', '2026-12-01 16:22:08', 'HSC045-029', 'SAMPLE ITEM'),
(333, 122, 1, 542, 'CHICKEN BREAST CHUNKS 1KG', 1, 'box', NULL, '2026-12-01 16:23:44', 'HSC045-084', 'CHICKEN BREAST CHUNKS 1KG'),
(334, 122, 2, 488, 'SAMPLE ITEM', 1, 'box', 'CHICKEN POPPERS 500G (10 PACKS ONLY)', '2026-12-01 16:23:44', 'HSC045-029', 'SAMPLE ITEM'),
(337, 124, 1, 544, 'MIXED VEGGIES 10X1KG', 5, 'box', NULL, '2026-12-01 16:33:55', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(340, 126, 1, 483, 'POTATO WEDGES', 5, 'box', NULL, '2026-12-01 16:37:53', 'HSC045-023', 'POTATO WEDGES'),
(341, 127, 1, 506, 'SAVEMORE 1KG', 25, 'box', NULL, '2026-12-01 16:39:08', 'HSC045-047', 'SAVEMORE 1KG'),
(342, 128, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 20, 'box', NULL, '2026-12-01 16:39:44', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(344, 129, 1, 506, 'SAVEMORE 1KG', 5, 'box', NULL, '2026-12-01 16:40:11', 'HSC045-047', 'SAVEMORE 1KG'),
(346, 130, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 20, 'box', NULL, '2026-12-01 16:40:57', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(347, 131, 1, 479, 'CRUNCHY HASH BROWN', 2, 'box', NULL, '2026-12-01 16:41:54', 'HSC045-018', 'CRUNCHY HASH BROWN'),
(348, 131, 2, 481, 'MASHED POTATO', 1, 'box', NULL, '2026-12-01 16:41:54', 'HSC045-020', 'MASHED POTATO'),
(349, 132, 1, 488, 'SAMPLE ITEM', 1, 'box', 'AB 42 PALLET CHUNKS 1KG 4PACKS SHREDDED IKG  4 PACKS', '2026-12-01 16:44:17', 'HSC045-029', 'SAMPLE ITEM'),
(350, 133, 1, 540, '13/13 STRAIGHTCUT', 5, 'box', NULL, '2026-12-01 16:48:54', 'HSC045-082', '13/13 STRAIGHTCUT'),
(351, 134, 1, 483, 'POTATO WEDGES', 2, 'box', NULL, '2026-12-01 16:50:25', 'HSC045-023', 'POTATO WEDGES'),
(352, 135, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 25, 'box', NULL, '2026-12-01 16:51:31', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(353, 135, 2, 544, 'MIXED VEGGIES 10X1KG', 15, 'box', NULL, '2026-12-01 16:51:31', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(354, 136, 1, 545, '12/12 CRINKLE CUT CHINA 10X1KG', 10, 'box', NULL, '2026-12-01 16:52:04', 'HSC045-087', '12/12 CRINKLE CUT CHINA 10X1KG'),
(355, 136, 2, 544, 'MIXED VEGGIES 10X1KG', 10, 'box', NULL, '2026-12-01 16:52:04', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(356, 137, 1, 545, '12/12 CRINKLE CUT CHINA 10X1KG', 6, 'box', NULL, '2026-12-01 16:52:33', 'HSC045-087', '12/12 CRINKLE CUT CHINA 10X1KG'),
(357, 137, 2, 540, '13/13 STRAIGHTCUT', 20, 'box', NULL, '2026-12-01 16:52:33', 'HSC045-082', '13/13 STRAIGHTCUT'),
(359, 138, 1, 476, '10/10 STRAIGHTCUT SKIN-ON', 4, 'box', NULL, '2026-12-01 16:56:42', 'HSC045-012', '10/10 STRAIGHTCUT SKIN-ON'),
(362, 139, 1, 537, 'BATTERED ONION RING', 3, 'box', NULL, '2026-12-01 17:00:16', 'HSC045-079', 'BATTERED ONION RING'),
(363, 139, 2, 538, 'BREADER MOZZARELLA CHEESE', 4, 'box', NULL, '2026-12-01 17:00:16', 'HSC045-080', 'BREADER MOZZARELLA CHEESE'),
(364, 140, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 25, 'box', NULL, '2026-12-01 17:12:45', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(365, 115, 1, 538, 'BREADER MOZZARELLA CHEESE', 3, 'box', NULL, '2026-12-01 17:20:43', 'HSC045-080', 'BREADER MOZZARELLA CHEESE'),
(366, 115, 2, 536, 'BREADED JALAPENO WITH CHEESE', 3, 'box', NULL, '2026-12-01 17:20:43', 'HSC045-078', 'BREADED JALAPENO WITH CHEESE'),
(367, 115, 3, 537, 'BATTERED ONION RING', 3, 'box', NULL, '2026-12-01 17:20:43', 'HSC045-079', 'BATTERED ONION RING'),
(368, 115, 4, 541, 'CHICKEN POPPIN\' BITES 500G', 3, 'box', 'EXPIRY DATE MARCH 2027', '2026-12-01 17:20:43', 'HSC045-083', 'CHICKEN POPPIN\' BITES 500G'),
(369, 115, 5, 549, 'CLASSIC FRIED CHICKEN 600G X 16', 3, 'box', NULL, '2026-12-01 17:20:43', 'HSC045-091', 'CLASSIC FRIED CHICKEN 600G X 16'),
(370, 115, 6, 550, 'GRILLED TENDER CHUNKS 200GX25', 2, 'box', NULL, '2026-12-01 17:20:43', 'HSC045-092', 'GRILLED TENDER CHUNKS 200GX25'),
(371, 115, 7, 558, 'GC HAINANESE 190g x48', 2, 'box', NULL, '2026-12-01 17:20:43', 'HSC045-0100', 'GC HAINANESE 190g x48'),
(372, 115, 8, 557, 'GC PAPER WRAPPED CHICKEN 240GX40', 2, 'box', NULL, '2026-12-01 17:20:43', 'HSC045-099', 'GC PAPER WRAPPED CHICKEN 240GX40'),
(373, 115, 9, 554, 'GC HERB SALAD 100GX50', 1, 'box', NULL, '2026-12-01 17:20:43', 'HSC045-096', 'GC HERB SALAD 100GX50'),
(374, 115, 10, 553, 'GC GARLICKY ADOBO 200GX40', 2, 'box', NULL, '2026-12-01 17:20:43', 'HSC045-095', 'GC GARLICKY ADOBO 200GX40'),
(375, 115, 11, 556, 'GC PANDAN CHICKEN 240GX40', 2, 'box', NULL, '2026-12-01 17:20:43', 'HSC045-098', 'GC PANDAN CHICKEN 240GX40'),
(376, 115, 12, 555, 'GC HERITAGE CHICKEN 200X40', 2, 'box', NULL, '2026-12-01 17:20:43', 'HSC045-097', 'GC HERITAGE CHICKEN 200X40'),
(377, 141, 1, 564, 'MIXED VEGGIES 2WAY', 24, 'box', NULL, '2026-12-01 17:32:16', 'HSC045-0106', 'MIXED VEGGIES 2WAY'),
(378, 142, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 20, 'box', NULL, '2026-12-01 17:43:44', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(379, 143, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 5, 'box', NULL, '2026-12-01 17:44:44', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(380, 143, 2, 544, 'MIXED VEGGIES 10X1KG', 2, 'box', NULL, '2026-12-01 17:44:44', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(381, 123, 1, 541, 'CHICKEN POPPIN\' BITES 500G', 2, 'box', 'JANUARY 2027 EXPIRY', '2026-12-01 17:53:44', 'HSC045-083', 'CHICKEN POPPIN\' BITES 500G'),
(382, 123, 2, 542, 'CHICKEN BREAST CHUNKS 1KG', 4, 'box', NULL, '2026-12-01 17:53:44', 'HSC045-084', 'CHICKEN BREAST CHUNKS 1KG'),
(383, 125, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 5, 'box', NULL, '2026-12-01 17:55:39', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(384, 125, 2, 544, 'MIXED VEGGIES 10X1KG', 2, 'box', NULL, '2026-12-01 17:55:39', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(385, 144, 1, 481, 'MASHED POTATO', 2, 'box', NULL, '2026-12-01 17:57:15', 'HSC045-020', 'MASHED POTATO'),
(386, 145, 1, 540, '13/13 STRAIGHTCUT', 10, 'box', NULL, '2026-12-01 18:26:15', 'HSC045-082', '13/13 STRAIGHTCUT'),
(389, 147, 1, 483, 'POTATO WEDGES', 50, 'box', NULL, '2026-12-02 11:13:12', 'HSC045-023', 'POTATO WEDGES'),
(390, 147, 2, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 510, 'box', NULL, '2026-12-02 11:13:12', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(391, 147, 3, 544, 'MIXED VEGGIES 10X1KG', 50, 'box', NULL, '2026-12-02 11:13:12', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(392, 147, 4, 508, 'MIXED VEGGIES 20x500g', 200, 'box', NULL, '2026-12-02 11:13:12', 'HSC045-049', 'MIXED VEGGIES 20x500g'),
(393, 147, 5, 548, 'CHICKEN POPPIN\' BITES 200G X 25', 100, 'box', NULL, '2026-12-02 11:13:12', 'HSC045-090', 'CHICKEN POPPIN\' BITES 200G X 25'),
(394, 148, 1, 476, '10/10 STRAIGHTCUT SKIN-ON', 15, 'box', NULL, '2026-12-02 11:15:57', 'HSC045-012', '10/10 STRAIGHTCUT SKIN-ON'),
(395, 149, 1, 476, '10/10 STRAIGHTCUT SKIN-ON', 8, 'box', NULL, '2026-12-02 11:18:04', 'HSC045-012', '10/10 STRAIGHTCUT SKIN-ON'),
(396, 149, 2, 481, 'MASHED POTATO', 13, 'box', NULL, '2026-12-02 11:18:04', 'HSC045-020', 'MASHED POTATO'),
(397, 150, 1, 481, 'MASHED POTATO', 3, 'box', NULL, '2026-12-02 11:20:33', 'HSC045-020', 'MASHED POTATO'),
(398, 151, 1, 476, '10/10 STRAIGHTCUT SKIN-ON', 20, 'box', NULL, '2026-12-02 11:21:41', 'HSC045-012', '10/10 STRAIGHTCUT SKIN-ON'),
(399, 151, 2, 511, 'SWEET POTATO', 10, 'box', NULL, '2026-12-02 11:21:41', 'HSC045-052', 'SWEET POTATO'),
(400, 152, 1, 508, 'MIXED VEGGIES 20x500g', 2, 'box', NULL, '2026-12-02 11:25:38', 'HSC045-049', 'MIXED VEGGIES 20x500g'),
(401, 152, 2, 548, 'CHICKEN POPPIN\' BITES 200G X 25', 1, 'box', NULL, '2026-12-02 11:25:38', 'HSC045-090', 'CHICKEN POPPIN\' BITES 200G X 25'),
(402, 152, 3, 541, 'CHICKEN POPPIN\' BITES 500G', 2, 'box', 'expiry date january 2027', '2026-12-02 11:25:38', 'HSC045-083', 'CHICKEN POPPIN\' BITES 500G'),
(403, 152, 4, 559, 'BTS BUFFALO MIDDLE WINGS 24X300G', 1, 'box', NULL, '2026-12-02 11:25:38', 'HSC045-0101', 'BTS BUFFALO MIDDLE WINGS 24X300G'),
(404, 152, 5, 506, 'SAVEMORE 1KG', 15, 'box', NULL, '2026-12-02 11:25:38', 'HSC045-047', 'SAVEMORE 1KG'),
(405, 152, 6, 491, 'SPICY WEDGES 750G', 1, 'box', NULL, '2026-12-02 11:25:38', 'HSC045-032', 'SPICY WEDGES 750G'),
(407, 153, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 30, 'box', NULL, '2026-12-02 11:30:07', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(411, 154, 1, 543, 'SHREDDED CHICKEN 1KG', 1, 'box', NULL, '2026-12-02 11:32:02', 'HSC045-085', 'SHREDDED CHICKEN 1KG'),
(412, 154, 2, 541, 'CHICKEN POPPIN\' BITES 500G', 1, 'box', 'EXPIRY DATE JANUARY 2027', '2026-12-02 11:32:02', 'HSC045-083', 'CHICKEN POPPIN\' BITES 500G'),
(413, 154, 3, 563, 'BTS CRISPY CHICKEN SKIN 24X300G', 1, 'box', NULL, '2026-12-02 11:32:02', 'HSC045-0105', 'BTS CRISPY CHICKEN SKIN 24X300G'),
(418, 155, 1, 543, 'SHREDDED CHICKEN 1KG', 1, 'box', NULL, '2026-12-02 11:35:34', 'HSC045-085', 'SHREDDED CHICKEN 1KG'),
(419, 155, 2, 542, 'CHICKEN BREAST CHUNKS 1KG', 1, 'box', NULL, '2026-12-02 11:35:34', 'HSC045-084', 'CHICKEN BREAST CHUNKS 1KG'),
(420, 155, 3, 488, 'SAMPLE ITEM', 1, 'box', 'CRISPY CHICKEN SKIN 300G (10 PACKS ONLY)', '2026-12-02 11:35:34', 'HSC045-029', 'SAMPLE ITEM'),
(421, 155, 4, 488, 'SAMPLE ITEM', 1, 'box', 'POPPERS 500G (10PACKS ONLY)EXPIRY DATE JANUARY 2027', '2026-12-02 11:35:34', 'HSC045-029', 'SAMPLE ITEM'),
(423, 156, 1, 548, 'CHICKEN POPPIN\' BITES 200G X 25', 2, 'box', NULL, '2026-12-02 12:53:59', 'HSC045-090', 'CHICKEN POPPIN\' BITES 200G X 25'),
(424, 157, 1, 538, 'BREADER MOZZARELLA CHEESE', 3, 'box', NULL, '2026-12-02 13:02:59', 'HSC045-080', 'BREADER MOZZARELLA CHEESE'),
(425, 157, 2, 537, 'BATTERED ONION RING', 1, 'box', NULL, '2026-12-02 13:02:59', 'HSC045-079', 'BATTERED ONION RING'),
(426, 157, 3, 541, 'CHICKEN POPPIN\' BITES 500G', 3, 'box', 'expiry date MARCH 2027', '2026-12-02 13:02:59', 'HSC045-083', 'CHICKEN POPPIN\' BITES 500G'),
(439, 158, 1, 538, 'BREADER MOZZARELLA CHEESE', 3, 'box', NULL, '2026-12-02 13:24:28', 'HSC045-080', 'BREADER MOZZARELLA CHEESE'),
(440, 158, 2, 536, 'BREADED JALAPENO WITH CHEESE', 3, 'box', NULL, '2026-12-02 13:24:28', 'HSC045-078', 'BREADED JALAPENO WITH CHEESE'),
(441, 158, 3, 537, 'BATTERED ONION RING', 3, 'box', NULL, '2026-12-02 13:24:28', 'HSC045-079', 'BATTERED ONION RING'),
(442, 158, 4, 541, 'CHICKEN POPPIN\' BITES 500G', 3, 'box', 'EXPIRY DATE MARCH 2027', '2026-12-02 13:24:28', 'HSC045-083', 'CHICKEN POPPIN\' BITES 500G'),
(443, 158, 5, 549, 'CLASSIC FRIED CHICKEN 600G X 16', 3, 'box', NULL, '2026-12-02 13:24:28', 'HSC045-091', 'CLASSIC FRIED CHICKEN 600G X 16'),
(444, 158, 6, 550, 'GRILLED TENDER CHUNKS 200GX25', 2, 'box', NULL, '2026-12-02 13:24:28', 'HSC045-092', 'GRILLED TENDER CHUNKS 200GX25'),
(445, 158, 7, 558, 'GC HAINANESE 190g x48', 2, 'box', NULL, '2026-12-02 13:24:28', 'HSC045-0100', 'GC HAINANESE 190g x48'),
(446, 158, 8, 557, 'GC PAPER WRAPPED CHICKEN 240GX40', 2, 'box', NULL, '2026-12-02 13:24:28', 'HSC045-099', 'GC PAPER WRAPPED CHICKEN 240GX40'),
(447, 158, 9, 554, 'GC HERB SALAD 100GX50', 1, 'box', NULL, '2026-12-02 13:24:28', 'HSC045-096', 'GC HERB SALAD 100GX50'),
(448, 158, 10, 553, 'GC GARLICKY ADOBO 200GX40', 2, 'box', NULL, '2026-12-02 13:24:28', 'HSC045-095', 'GC GARLICKY ADOBO 200GX40'),
(449, 158, 11, 556, 'GC PANDAN CHICKEN 240GX40', 2, 'box', NULL, '2026-12-02 13:24:28', 'HSC045-098', 'GC PANDAN CHICKEN 240GX40'),
(450, 158, 12, 555, 'GC HERITAGE CHICKEN 200X40', 2, 'box', NULL, '2026-12-02 13:24:28', 'HSC045-097', 'GC HERITAGE CHICKEN 200X40'),
(451, 159, 1, 542, 'CHICKEN BREAST CHUNKS 1KG', 1, 'box', NULL, '2026-12-02 13:33:23', 'HSC045-084', 'CHICKEN BREAST CHUNKS 1KG'),
(452, 159, 2, 488, 'SAMPLE ITEM', 1, 'box', 'CHICKEN POPPERS 500G (10 PACKS ONLY)', '2026-12-02 13:33:23', 'HSC045-029', 'SAMPLE ITEM'),
(453, 160, 1, 548, 'CHICKEN POPPIN\' BITES 200G X 25', 1, 'box', NULL, '2026-12-02 13:39:03', 'HSC045-090', 'CHICKEN POPPIN\' BITES 200G X 25'),
(454, 160, 2, 488, 'SAMPLE ITEM', 1, 'box', 'SHREDDED CHICKEN 250G (10 PACKS ONLY)', '2026-12-02 13:39:03', 'HSC045-029', 'SAMPLE ITEM'),
(455, 160, 3, 488, 'SAMPLE ITEM', 1, 'box', 'GRILLED TENDER CHUNKS 200G (10 PACKS ONLY)', '2026-12-02 13:39:03', 'HSC045-029', 'SAMPLE ITEM'),
(456, 161, 1, 512, '10/10 STRAIGHTCUT 2KG CHINA', 3, 'box', NULL, '2026-12-02 13:48:40', 'HSC045-053', '10/10 STRAIGHTCUT 2KG CHINA'),
(458, 162, 1, 506, 'SAVEMORE 1KG', 60, 'box', NULL, '2026-12-02 13:55:29', 'HSC045-047', 'SAVEMORE 1KG'),
(463, 163, 1, 483, 'POTATO WEDGES', 3, 'box', NULL, '2026-12-02 13:58:30', 'HSC045-023', 'POTATO WEDGES'),
(464, 163, 2, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 3, 'box', NULL, '2026-12-02 13:58:30', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(465, 163, 3, 544, 'MIXED VEGGIES 10X1KG', 3, 'box', NULL, '2026-12-02 13:58:30', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(466, 163, 4, 549, 'CLASSIC FRIED CHICKEN 600G X 16', 4, 'box', 'BY 7 PCS', '2026-12-02 13:58:30', 'HSC045-091', 'CLASSIC FRIED CHICKEN 600G X 16'),
(467, 164, 1, 543, 'SHREDDED CHICKEN 1KG', 1, 'box', NULL, '2026-12-02 14:00:19', 'HSC045-085', 'SHREDDED CHICKEN 1KG'),
(468, 164, 2, 541, 'CHICKEN POPPIN\' BITES 500G', 1, 'box', 'EXPIRY DATE JANUARY 2027', '2026-12-02 14:00:19', 'HSC045-083', 'CHICKEN POPPIN\' BITES 500G'),
(469, 164, 3, 542, 'CHICKEN BREAST CHUNKS 1KG', 1, 'box', NULL, '2026-12-02 14:00:19', 'HSC045-084', 'CHICKEN BREAST CHUNKS 1KG'),
(470, 164, 4, 563, 'BTS CRISPY CHICKEN SKIN 24X300G', 1, 'box', NULL, '2026-12-02 14:00:19', 'HSC045-0105', 'BTS CRISPY CHICKEN SKIN 24X300G'),
(471, 165, 1, 508, 'MIXED VEGGIES 20x500g', 2, 'box', NULL, '2026-12-02 14:03:18', 'HSC045-049', 'MIXED VEGGIES 20x500g'),
(472, 165, 2, 537, 'BATTERED ONION RING', 1, 'box', NULL, '2026-12-02 14:03:18', 'HSC045-079', 'BATTERED ONION RING'),
(473, 165, 3, 547, 'CHICKEN CHUNKS 250G X 40', 1, 'box', NULL, '2026-12-02 14:03:18', 'HSC045-089', 'CHICKEN CHUNKS 250G X 40'),
(474, 165, 4, 548, 'CHICKEN POPPIN\' BITES 200G X 25', 1, 'box', NULL, '2026-12-02 14:03:18', 'HSC045-090', 'CHICKEN POPPIN\' BITES 200G X 25'),
(475, 165, 5, 560, 'BTS NEW ORLEANS MIDDLE WING 24X300G', 1, 'box', NULL, '2026-12-02 14:03:18', 'HSC045-0102', 'BTS NEW ORLEANS MIDDLE WING 24X300G'),
(476, 165, 6, 506, 'SAVEMORE 1KG', 26, 'box', NULL, '2026-12-02 14:03:18', 'HSC045-047', 'SAVEMORE 1KG'),
(477, 166, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 5, 'box', NULL, '2026-12-02 14:06:12', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(478, 166, 2, 544, 'MIXED VEGGIES 10X1KG', 5, 'box', NULL, '2026-12-02 14:06:12', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(479, 167, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 2, 'box', NULL, '2026-12-02 14:07:55', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(480, 168, 1, 506, 'SAVEMORE 1KG', 20, 'box', NULL, '2026-12-02 14:08:31', 'HSC045-047', 'SAVEMORE 1KG'),
(481, 169, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 40, 'box', NULL, '2026-12-02 14:09:16', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(482, 169, 2, 544, 'MIXED VEGGIES 10X1KG', 2, 'box', NULL, '2026-12-02 14:09:16', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(483, 170, 1, 506, 'SAVEMORE 1KG', 35, 'box', NULL, '2026-12-02 14:10:16', 'HSC045-047', 'SAVEMORE 1KG'),
(484, 170, 2, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 20, 'box', NULL, '2026-12-02 14:10:16', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(485, 170, 3, 545, '12/12 CRINKLE CUT CHINA 10X1KG', 2, 'box', NULL, '2026-12-02 14:10:16', 'HSC045-087', '12/12 CRINKLE CUT CHINA 10X1KG'),
(486, 171, 1, 508, 'MIXED VEGGIES 20x500g', 2, 'box', NULL, '2026-12-02 14:11:44', 'HSC045-049', 'MIXED VEGGIES 20x500g'),
(487, 171, 2, 549, 'CLASSIC FRIED CHICKEN 600G X 16', 1, 'box', NULL, '2026-12-02 14:11:44', 'HSC045-091', 'CLASSIC FRIED CHICKEN 600G X 16'),
(488, 171, 3, 506, 'SAVEMORE 1KG', 2, 'box', NULL, '2026-12-02 14:11:44', 'HSC045-047', 'SAVEMORE 1KG'),
(489, 171, 4, 491, 'SPICY WEDGES 750G', 1, 'box', NULL, '2026-12-02 14:11:44', 'HSC045-032', 'SPICY WEDGES 750G'),
(494, 172, 1, 508, 'MIXED VEGGIES 20x500g', 3, 'box', NULL, '2026-12-02 14:14:49', 'HSC045-049', 'MIXED VEGGIES 20x500g'),
(495, 172, 2, 541, 'CHICKEN POPPIN\' BITES 500G', 2, 'box', 'EXPIRY DATE JANUARY 2027', '2026-12-02 14:14:49', 'HSC045-083', 'CHICKEN POPPIN\' BITES 500G'),
(496, 172, 3, 506, 'SAVEMORE 1KG', 16, 'box', NULL, '2026-12-02 14:14:49', 'HSC045-047', 'SAVEMORE 1KG'),
(497, 172, 4, 491, 'SPICY WEDGES 750G', 1, 'box', NULL, '2026-12-02 14:14:49', 'HSC045-032', 'SPICY WEDGES 750G'),
(502, 173, 1, 506, 'SAVEMORE 1KG', 30, 'box', NULL, '2026-12-02 14:18:36', 'HSC045-047', 'SAVEMORE 1KG'),
(503, 173, 2, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 10, 'box', NULL, '2026-12-02 14:18:36', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(504, 173, 3, 544, 'MIXED VEGGIES 10X1KG', 10, 'box', NULL, '2026-12-02 14:18:36', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(505, 173, 4, 545, '12/12 CRINKLE CUT CHINA 10X1KG', 10, 'box', NULL, '2026-12-02 14:18:36', 'HSC045-087', '12/12 CRINKLE CUT CHINA 10X1KG'),
(508, 174, 1, 542, 'CHICKEN BREAST CHUNKS 1KG', 1, 'box', NULL, '2026-12-02 14:31:41', 'HSC045-084', 'CHICKEN BREAST CHUNKS 1KG'),
(509, 174, 2, 541, 'CHICKEN POPPIN\' BITES 500G', 1, 'box', 'EXPIRY DATE JANUARY 2027', '2026-12-02 14:31:41', 'HSC045-083', 'CHICKEN POPPIN\' BITES 500G'),
(510, 175, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 10, 'box', NULL, '2026-12-02 14:32:04', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(511, 176, 1, 488, 'SAMPLE ITEM', 1, 'box', 'CHICKEN POPPERS 500G (17 PACKS ONLY)', '2026-12-02 15:00:26', 'HSC045-029', 'SAMPLE ITEM'),
(512, 176, 2, 488, 'SAMPLE ITEM', 1, 'box', 'CHICKEN CHUNKS 1KG (3 PACKS ONLY)', '2026-12-02 15:00:26', 'HSC045-029', 'SAMPLE ITEM'),
(513, 177, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 30, 'box', NULL, '2026-12-02 15:31:52', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(514, 177, 2, 544, 'MIXED VEGGIES 10X1KG', 10, 'box', NULL, '2026-12-02 15:31:52', 'HSC045-086', 'MIXED VEGGIES 10X1KG'),
(516, 178, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 10, 'box', NULL, '2026-12-02 15:58:28', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(517, 179, 1, 533, '7/7 SHOESTRING 1 KILO NEW PACK', 2, 'box', NULL, '2026-12-02 16:11:23', 'HSC045-075', '7/7 SHOESTRING 1 KILO NEW PACK'),
(518, 180, 1, 481, 'MASHED POTATO', 8, 'box', NULL, '2026-12-02 16:26:51', 'HSC045-020', 'MASHED POTATO'),
(519, 181, 1, 572, 'GC CHICKEN SATAY SKEWERS 150GX40', 1, 'box', NULL, '2026-12-02 16:32:00', 'HSC045-0108', 'GC CHICKEN SATAY SKEWERS 150GX40'),
(520, 181, 2, 573, 'GC JAPANESE TERAYAKI SKEWERS 150GX40', 1, 'box', NULL, '2026-12-02 16:32:00', 'HSC045-0109', 'GC JAPANESE TERAYAKI SKEWERS 150GX40'),
(521, 181, 3, 574, 'GC JAVA BBQ SKEWERS 150GX40', 1, 'box', NULL, '2026-12-02 16:32:00', 'HSC045-0110', 'GC JAVA BBQ SKEWERS 150GX40'),
(522, 181, 4, 575, 'GC KOREAN BOKKI SKEWERS 150GX40', 1, 'box', NULL, '2026-12-02 16:32:00', 'HSC045-0111', 'GC KOREAN BOKKI SKEWERS 150GX40'),
(523, 181, 5, 576, 'GC MALA CHICKEN SKEWERS 150GX40', 1, 'box', NULL, '2026-12-02 16:32:00', 'HSC045-0112', 'GC MALA CHICKEN SKEWERS 150GX40'),
(524, 181, 6, 577, 'GC MEDITERRANEAN SKEWERS 150GX40', 1, 'box', NULL, '2026-12-02 16:32:00', 'HSC045-0113', 'GC MEDITERRANEAN SKEWERS 150GX40'),
(525, 182, 1, 488, 'SAMPLE ITEM', 1, 'box', 'CHICKEN POPPERS 200G (7 PACKS ONLY)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(526, 182, 2, 488, 'SAMPLE ITEM', 1, 'box', 'CHICKEN POPPERS 500G (1 PACKS ONLY)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(527, 182, 3, 488, 'SAMPLE ITEM', 1, 'box', 'chicken chunks 250g (7 packs only)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(528, 182, 4, 488, 'SAMPLE ITEM', 1, 'box', 'grilled tender chunks 200g (4 packs only)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(529, 182, 5, 488, 'SAMPLE ITEM', 1, 'box', 'BIC 600G (2 PACKS ONLY)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(530, 182, 6, 488, 'SAMPLE ITEM', 1, 'box', 'BREADED MOZARELLA 500G (2 PACKS ONLY)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(531, 182, 7, 488, 'SAMPLE ITEM', 1, 'box', 'MIXED VEGGIES 500G (2PACKS ONLY)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(532, 182, 8, 488, 'SAMPLE ITEM', 1, 'box', 'LUTOSA FRIES 1KG (4 PACKS ONLY)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(533, 182, 9, 534, 'POTATO FLAKES 10X1KG', 2, 'box', NULL, '2026-12-02 18:29:40', 'HSC045-076', 'POTATO FLAKES 10X1KG'),
(534, 182, 10, 488, 'SAMPLE ITEM', 1, 'box', 'TWO WAY MIXED VEGGIES 1KG (2 PACKS ONLY)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(535, 182, 11, 488, 'SAMPLE ITEM', 1, 'box', 'EXTRA CRISPY 7X7 MM CHINA (2 PACKS ONLY)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(536, 182, 12, 488, 'SAMPLE ITEM', 1, 'box', 'SKIN OFF 13X13 CHINA (2 PACKS ONLY)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(537, 182, 13, 488, 'SAMPLE ITEM', 1, 'box', 'CRINKLE CUT CHINA (2 PACKS ONLY)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(538, 182, 14, 488, 'SAMPLE ITEM', 1, 'box', '10X10 MM SKIN OFF CHINA (2 PACKS ONLY)', '2026-12-02 18:29:40', 'HSC045-029', 'SAMPLE ITEM'),
(539, 183, 1, 563, 'BTS CRISPY CHICKEN SKIN 24X300G', 1, 'box', NULL, '2026-12-03 08:51:19', 'HSC045-0105', 'BTS CRISPY CHICKEN SKIN 24X300G'),
(540, 183, 2, 577, 'GC MEDITERRANEAN SKEWERS 150GX40', 1, 'box', 'MEDITERRANEAN SKEWRS 150G (25 PACKS ONLY)', '2026-12-03 08:51:19', 'HSC045-0113', 'GC MEDITERRANEAN SKEWERS 150GX40');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_activity_created` (`created_at`),
  ADD KEY `fk_activity_employee` (`employee_id`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `client_name` (`client_name`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `employee_permissions`
--
ALTER TABLE `employee_permissions`
  ADD PRIMARY KEY (`employee_id`,`permission_code`),
  ADD KEY `fk_ep_granted_by` (`granted_by`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `withdrawal_id` (`withdrawal_id`),
  ADD UNIQUE KEY `uq_invoices_invoice_number` (`invoice_number`),
  ADD KEY `fk_invoice_customer` (`customer_id`),
  ADD KEY `fk_invoice_submitted` (`submitted_by`),
  ADD KEY `fk_invoice_created` (`created_by`),
  ADD KEY `fk_invoice_updated` (`updated_by`),
  ADD KEY `fk_invoices_finalized_by` (`finalized_by`);

--
-- Indexes for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_invoice_items_invoice` (`invoice_id`),
  ADD KEY `fk_ii_wi` (`withdrawal_item_id`),
  ADD KEY `fk_ii_created` (`created_by`),
  ADD KEY `fk_ii_updated` (`updated_by`),
  ADD KEY `fk_ii_product_restrict` (`product_id`),
  ADD KEY `fk_ii_site_restrict` (`site_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_name` (`product_name`),
  ADD UNIQUE KEY `uq_products_ht_code` (`ht_code`),
  ADD UNIQUE KEY `uq_products_qb_code` (`qb_code`),
  ADD KEY `fk_products_site` (`default_site_id`);

--
-- Indexes for table `product_mapping_import_stage`
--
ALTER TABLE `product_mapping_import_stage`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_product_mapping_stage_qb_code` (`qb_code`),
  ADD KEY `idx_product_mapping_stage_ht_code` (`ht_code`),
  ADD KEY `idx_product_mapping_stage_verified` (`mapping_verified`);

--
-- Indexes for table `qbwc_readonly_jobs`
--
ALTER TABLE `qbwc_readonly_jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_qbwc_readonly_jobs_claim` (`session_id`,`status`,`id`),
  ADD KEY `idx_qbwc_readonly_jobs_queue` (`status`,`session_id`,`id`),
  ADD KEY `idx_qbwc_readonly_jobs_response` (`session_id`,`response_hash`);

--
-- Indexes for table `qbwc_requests`
--
ALTER TABLE `qbwc_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_qbwc_requests_session` (`session_id`);

--
-- Indexes for table `qbwc_sessions`
--
ALTER TABLE `qbwc_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ticket` (`ticket`),
  ADD KEY `idx_qbwc_sessions_username` (`username`),
  ADD KEY `idx_qbwc_sessions_status` (`status`);

--
-- Indexes for table `qb_exports`
--
ALTER TABLE `qb_exports`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_qb_exports_export_id` (`export_id`),
  ADD UNIQUE KEY `uq_qb_exports_source` (`transaction_type`,`source_transaction_id`),
  ADD KEY `idx_qb_exports_status_created` (`status`,`created_at`),
  ADD KEY `fk_qb_exports_employee` (`created_by`);

--
-- Indexes for table `qb_export_attempts`
--
ALTER TABLE `qb_export_attempts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_qb_export_attempt_number` (`export_id`,`attempt_number`),
  ADD UNIQUE KEY `uq_qb_export_attempt_request` (`request_id`),
  ADD KEY `idx_qb_export_attempt_time` (`export_id`,`started_at`);

--
-- Indexes for table `qb_export_events`
--
ALTER TABLE `qb_export_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_qb_export_event_time` (`export_id`,`created_at`),
  ADD KEY `fk_qb_export_event_employee` (`actor_id`);

--
-- Indexes for table `qb_export_reference_verifications`
--
ALTER TABLE `qb_export_reference_verifications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_qb_reference_verification` (`reference_type`,`local_key`),
  ADD UNIQUE KEY `uq_qb_reference_target` (`reference_type`,`qb_list_id`),
  ADD KEY `idx_qb_reference_list_id` (`reference_type`,`qb_list_id`),
  ADD KEY `fk_qb_ref_verification_employee` (`verified_by`);

--
-- Indexes for table `qb_jobs`
--
ALTER TABLE `qb_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `request_key` (`request_key`),
  ADD UNIQUE KEY `uq_qb_job_invoice` (`invoice_id`),
  ADD KEY `fk_job_employee` (`created_by`);

--
-- Indexes for table `sales_orders`
--
ALTER TABLE `sales_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `withdrawal_id` (`withdrawal_id`),
  ADD UNIQUE KEY `uq_sales_orders_so_number` (`so_number`),
  ADD KEY `fk_sales_orders_customer` (`customer_id`),
  ADD KEY `fk_sales_orders_created` (`created_by`),
  ADD KEY `fk_sales_orders_updated` (`updated_by`);

--
-- Indexes for table `sales_order_items`
--
ALTER TABLE `sales_order_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_sales_order_line` (`sales_order_id`,`line_no`),
  ADD KEY `fk_soi_product_restrict` (`product_id`),
  ADD KEY `fk_soi_site_restrict` (`site_id`);

--
-- Indexes for table `sites`
--
ALTER TABLE `sites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `site_name` (`site_name`);

--
-- Indexes for table `withdrawals`
--
ALTER TABLE `withdrawals`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `withdrawal_no` (`withdrawal_no`),
  ADD KEY `idx_withdrawals_date` (`form_date`),
  ADD KEY `idx_withdrawals_status` (`status`),
  ADD KEY `fk_withdrawals_client` (`client_id`),
  ADD KEY `fk_withdrawals_created` (`created_by`),
  ADD KEY `fk_withdrawals_updated` (`updated_by`);

--
-- Indexes for table `withdrawal_items`
--
ALTER TABLE `withdrawal_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_withdrawal_line` (`withdrawal_id`,`line_no`),
  ADD KEY `idx_wi_product` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=890;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2395;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `invoice_items`
--
ALTER TABLE `invoice_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=230;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=578;

--
-- AUTO_INCREMENT for table `product_mapping_import_stage`
--
ALTER TABLE `product_mapping_import_stage`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=100;

--
-- AUTO_INCREMENT for table `qbwc_readonly_jobs`
--
ALTER TABLE `qbwc_readonly_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `qbwc_requests`
--
ALTER TABLE `qbwc_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `qbwc_sessions`
--
ALTER TABLE `qbwc_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `qb_exports`
--
ALTER TABLE `qb_exports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `qb_export_attempts`
--
ALTER TABLE `qb_export_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `qb_export_events`
--
ALTER TABLE `qb_export_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `qb_export_reference_verifications`
--
ALTER TABLE `qb_export_reference_verifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `qb_jobs`
--
ALTER TABLE `qb_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sales_orders`
--
ALTER TABLE `sales_orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `sales_order_items`
--
ALTER TABLE `sales_order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `sites`
--
ALTER TABLE `sites`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `withdrawals`
--
ALTER TABLE `withdrawals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=184;

--
-- AUTO_INCREMENT for table `withdrawal_items`
--
ALTER TABLE `withdrawal_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=541;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `fk_activity_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `employee_permissions`
--
ALTER TABLE `employee_permissions`
  ADD CONSTRAINT `fk_ep_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ep_granted_by` FOREIGN KEY (`granted_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `fk_invoice_created` FOREIGN KEY (`created_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_invoice_customer` FOREIGN KEY (`customer_id`) REFERENCES `clients` (`id`),
  ADD CONSTRAINT `fk_invoice_submitted` FOREIGN KEY (`submitted_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_invoice_updated` FOREIGN KEY (`updated_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_invoice_withdrawal` FOREIGN KEY (`withdrawal_id`) REFERENCES `withdrawals` (`id`),
  ADD CONSTRAINT `fk_invoices_finalized_by` FOREIGN KEY (`finalized_by`) REFERENCES `employees` (`id`);

--
-- Constraints for table `invoice_items`
--
ALTER TABLE `invoice_items`
  ADD CONSTRAINT `fk_ii_created` FOREIGN KEY (`created_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_ii_invoice` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ii_product_restrict` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `fk_ii_site_restrict` FOREIGN KEY (`site_id`) REFERENCES `sites` (`id`),
  ADD CONSTRAINT `fk_ii_updated` FOREIGN KEY (`updated_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_ii_wi` FOREIGN KEY (`withdrawal_item_id`) REFERENCES `withdrawal_items` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_site` FOREIGN KEY (`default_site_id`) REFERENCES `sites` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `qbwc_readonly_jobs`
--
ALTER TABLE `qbwc_readonly_jobs`
  ADD CONSTRAINT `fk_qbwc_readonly_jobs_session` FOREIGN KEY (`session_id`) REFERENCES `qbwc_sessions` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `qbwc_requests`
--
ALTER TABLE `qbwc_requests`
  ADD CONSTRAINT `fk_qbwc_requests_session` FOREIGN KEY (`session_id`) REFERENCES `qbwc_sessions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `qb_exports`
--
ALTER TABLE `qb_exports`
  ADD CONSTRAINT `fk_qb_exports_employee` FOREIGN KEY (`created_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `qb_export_attempts`
--
ALTER TABLE `qb_export_attempts`
  ADD CONSTRAINT `fk_qb_export_attempt_export` FOREIGN KEY (`export_id`) REFERENCES `qb_exports` (`export_id`) ON DELETE CASCADE;

--
-- Constraints for table `qb_export_events`
--
ALTER TABLE `qb_export_events`
  ADD CONSTRAINT `fk_qb_export_event_employee` FOREIGN KEY (`actor_id`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_qb_export_event_export` FOREIGN KEY (`export_id`) REFERENCES `qb_exports` (`export_id`) ON DELETE CASCADE;

--
-- Constraints for table `qb_export_reference_verifications`
--
ALTER TABLE `qb_export_reference_verifications`
  ADD CONSTRAINT `fk_qb_ref_verification_employee` FOREIGN KEY (`verified_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `qb_jobs`
--
ALTER TABLE `qb_jobs`
  ADD CONSTRAINT `fk_job_employee` FOREIGN KEY (`created_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_job_invoice` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`);

--
-- Constraints for table `sales_orders`
--
ALTER TABLE `sales_orders`
  ADD CONSTRAINT `fk_sales_orders_created` FOREIGN KEY (`created_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sales_orders_customer` FOREIGN KEY (`customer_id`) REFERENCES `clients` (`id`),
  ADD CONSTRAINT `fk_sales_orders_updated` FOREIGN KEY (`updated_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_sales_orders_withdrawal` FOREIGN KEY (`withdrawal_id`) REFERENCES `withdrawals` (`id`);

--
-- Constraints for table `sales_order_items`
--
ALTER TABLE `sales_order_items`
  ADD CONSTRAINT `fk_soi_product_restrict` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `fk_soi_sales_order` FOREIGN KEY (`sales_order_id`) REFERENCES `sales_orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_soi_site_restrict` FOREIGN KEY (`site_id`) REFERENCES `sites` (`id`);

--
-- Constraints for table `withdrawals`
--
ALTER TABLE `withdrawals`
  ADD CONSTRAINT `fk_withdrawals_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`),
  ADD CONSTRAINT `fk_withdrawals_created` FOREIGN KEY (`created_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_withdrawals_updated` FOREIGN KEY (`updated_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `withdrawal_items`
--
ALTER TABLE `withdrawal_items`
  ADD CONSTRAINT `fk_wi_product_restrict` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `fk_wi_withdrawal` FOREIGN KEY (`withdrawal_id`) REFERENCES `withdrawals` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
