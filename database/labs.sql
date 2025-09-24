-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Sep 24, 2025 at 06:37 PM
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
-- Database: `labs`
--

-- --------------------------------------------------------

--
-- Table structure for table `abouts`
--

CREATE TABLE `abouts` (
  `id` int(11) NOT NULL,
  `heading` varchar(255) DEFAULT NULL,
  `sub_heading` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `main_image` varchar(255) DEFAULT NULL,
  `cards` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`cards`)),
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `abouts`
--

INSERT INTO `abouts` (`id`, `heading`, `sub_heading`, `description`, `main_image`, `cards`, `created_at`, `updated_at`) VALUES
(1, 'About', 'Empowering Ambitions. Delivering Outcomes.', 'XPLabs is a results-driven, global ed-tech platform focused on transforming ambitions into real outcomes through practical learning and innovation.', 'uploads/about_us/about-22.svg', '[\n    {\n        \"icon_text\": \"Real Skills, Real Careers\",\n        \"icon_description\": \"Learn through live projects, industry-relevant content, and get access to global placement opportunities\"\n    },\n    {\n        \"icon_text\": \"Certified & Career-Ready\",\n        \"icon_description\": \"Earn XPLabs certificates that showcase your expertise and are trusted by recruiters worldwide.\"\n    }\n]\n', '2025-08-07 06:43:35', '2025-08-07 14:43:04');

-- --------------------------------------------------------

--
-- Table structure for table `annoucements`
--

CREATE TABLE `annoucements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `classroom_id` bigint(20) UNSIGNED NOT NULL,
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `recipient` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Bit flags: 1 = students, 2 = teachers, 4 = staff',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `annoucements`
--

INSERT INTO `annoucements` (`id`, `classroom_id`, `created_by`, `title`, `message`, `recipient`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 'test', 'testing', 0, '2025-08-14 04:41:35', '2025-08-14 04:41:35'),
(2, 1, 2, 'test', 'gxa,kjx.A', 0, '2025-08-14 04:59:44', '2025-08-14 04:59:44'),
(3, 1, 2, 'test', 'gxa,kjx.A', 1, '2025-08-14 04:59:44', '2025-08-14 05:03:22'),
(4, 1, 2, 'chsabxnlkax', 'hbsdklsj', 2, '2025-08-14 05:01:17', '2025-08-14 05:01:17'),
(5, 2, 2, 'dhglk', 'hjfkg', 2, '2025-08-14 05:22:37', '2025-08-14 05:22:37'),
(6, 2, 2, 'bfdhgj', 'hgfjh', 1, '2025-08-14 05:30:53', '2025-08-14 05:30:53'),
(7, 2, 2, 'gfjhk', 'vkhl', 1, '2025-08-14 05:34:02', '2025-08-14 05:34:02'),
(8, 2, 2, 'gfjhk', 'vkhl', 1, '2025-08-14 05:34:49', '2025-08-14 05:34:49'),
(9, 2, 2, 'gfjhk', 'vkhl', 1, '2025-08-14 05:43:37', '2025-08-14 05:43:37'),
(10, 2, 2, 'gfjhk', 'vkhl', 1, '2025-08-14 05:46:15', '2025-08-14 05:46:15'),
(11, 2, 2, 'gfjhk', 'vkhl', 1, '2025-08-14 05:55:31', '2025-08-14 05:55:31'),
(12, 2, 2, 'gfjhk', 'vkhl', 1, '2025-08-14 05:57:24', '2025-08-14 05:57:24'),
(13, 2, 2, 'gfjhk', 'vkhl', 1, '2025-08-14 05:59:21', '2025-08-14 05:59:21'),
(14, 2, 2, 'gfjhk', 'vkhl', 1, '2025-08-14 06:01:10', '2025-08-14 06:01:10'),
(15, 2, 2, 'safafsafafg', 'sfsafa', 1, '2025-08-14 06:01:37', '2025-08-14 06:01:37'),
(16, 2, 2, 'safafsafafg', 'sfsafa', 1, '2025-08-14 06:03:40', '2025-08-14 06:03:40'),
(17, 2, 2, 'safafsafafg', 'sfsafa', 1, '2025-08-14 06:06:01', '2025-08-14 06:06:01'),
(18, 2, 2, 'safafsafafg', 'sfsafa', 1, '2025-08-14 06:09:03', '2025-08-14 06:09:03');

-- --------------------------------------------------------

--
-- Table structure for table `assignments`
--

CREATE TABLE `assignments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` int(11) NOT NULL,
  `batch_id` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `publish_date` datetime DEFAULT NULL,
  `due_date` datetime DEFAULT NULL,
  `status` enum('draft','published','archived') NOT NULL DEFAULT 'draft',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assignments`
--

INSERT INTO `assignments` (`id`, `course_id`, `batch_id`, `created_by`, `title`, `description`, `attachment`, `publish_date`, `due_date`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 2, 'test', 'test', '1755057510_689c0d6656aae.png', NULL, NULL, 'draft', '2025-08-12 22:28:30', '2025-08-12 22:28:30'),
(2, 2, 1, 2, 'test', 'test', '1755057526_689c0d762cc23.png', NULL, NULL, 'draft', '2025-08-12 22:28:46', '2025-08-12 22:28:46'),
(3, 1, 1, 2, 'Create a crud module for testimonials', 'create crud operation for it', '1755500287_68a2ceffcbae2.pdf', NULL, NULL, 'draft', '2025-08-18 01:28:07', '2025-08-18 01:28:07'),
(4, 1, 2, 2, 'test', 'test', '1755501873_68a2d53159e91.pdf', NULL, NULL, 'draft', '2025-08-18 01:54:33', '2025-08-18 01:54:33');

-- --------------------------------------------------------

--
-- Table structure for table `assignment_submissions`
--

CREATE TABLE `assignment_submissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `assignment_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `comments` text DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `assignment_submissions`
--

INSERT INTO `assignment_submissions` (`id`, `assignment_id`, `user_id`, `file_path`, `comments`, `status`, `created_at`, `updated_at`) VALUES
(1, 4, 5, '1755505021_certificate (48).pdf', NULL, 0, '2025-08-18 02:47:01', '2025-08-18 02:47:01');

-- --------------------------------------------------------

--
-- Table structure for table `attendances`
--

CREATE TABLE `attendances` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` varchar(255) NOT NULL,
  `date` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `attendances`
--

INSERT INTO `attendances` (`id`, `student_id`, `date`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, '2', '2025-08-09', 0, '2025-08-10 04:33:48', '2025-08-10 04:33:48', NULL),
(2, '1', '2025-08-10', 0, '2025-08-12 21:42:36', '2025-08-12 21:42:36', NULL),
(3, '5', '2025-08-19', 0, '2025-08-19 11:23:10', '2025-08-19 11:23:10', NULL),
(4, '1', '2025-08-20', 0, '2025-08-19 11:39:07', '2025-08-19 11:39:07', NULL),
(5, '1', '2025-08-19', 1, '2025-08-19 11:39:17', '2025-08-19 23:33:36', NULL),
(6, '5', '2025-08-21', 0, '2025-08-19 23:32:01', '2025-08-19 23:32:01', NULL),
(7, '5', '2025-08-20', 1, '2025-08-19 23:32:37', '2025-08-19 23:32:37', NULL),
(8, '1', '2025-08-21', 0, '2025-08-19 23:33:07', '2025-08-19 23:33:07', NULL),
(9, '1', '2025-08-22', 0, '2025-08-19 23:33:21', '2025-08-19 23:33:21', NULL),
(10, '1', '2025-08-15', 3, '2025-08-19 23:33:51', '2025-08-19 23:33:51', NULL),
(11, '11', '2025-09-15', 0, '2025-09-14 23:59:30', '2025-09-14 23:59:30', NULL),
(12, '12', '2025-09-15', 1, '2025-09-14 23:59:38', '2025-09-14 23:59:38', NULL),
(13, '12', '2025-09-16', 0, '2025-09-15 00:00:01', '2025-09-15 00:00:12', NULL),
(14, '13', '2025-09-16', 1, '2025-09-15 00:00:19', '2025-09-15 00:00:19', NULL),
(15, '13', '2025-09-01', 0, '2025-09-16 04:43:27', '2025-09-16 04:43:27', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bank_details`
--

CREATE TABLE `bank_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `account_holder_name` varchar(255) NOT NULL,
  `account_number` varchar(255) NOT NULL,
  `ifsc_code` varchar(255) NOT NULL,
  `bank_name` varchar(255) NOT NULL,
  `active` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bank_details`
--

INSERT INTO `bank_details` (`id`, `user_id`, `account_holder_name`, `account_number`, `ifsc_code`, `bank_name`, `active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Prasant sir', '346463658769', '53dsfz', 'sbi', 1, '2025-08-14 00:45:51', '2025-08-14 01:38:32');

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` tinyint(1) NOT NULL DEFAULT 0,
  `heading` varchar(255) NOT NULL,
  `subheading` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `review_title` varchar(255) DEFAULT NULL,
  `rating` varchar(255) DEFAULT NULL,
  `review_text` varchar(255) DEFAULT NULL,
  `button_text` varchar(255) DEFAULT NULL,
  `button_url` varchar(255) DEFAULT NULL,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`images`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `type`, `heading`, `subheading`, `description`, `review_title`, `rating`, `review_text`, `button_text`, `button_url`, `images`, `created_at`, `updated_at`) VALUES
(3, 1, 'Built-In Gen-AI Modules for the Next Tech Era', 'Accelerate Your Career with Project-First Learning', 'Our specializedonline courses are designed to bring the classroom experience to you, no matter where you are.', '5', '4.9', 'Trusted by over 15K Users worldwide since 2024', 'Search', 'https://play.google.com/store/games', '\"{\\\"0\\\":\\\"uploads\\\\/banner\\\\/home-1.png\\\",\\\"1\\\":\\\"uploads\\\\/banner\\\\/home-2.png\\\",\\\"2\\\":\\\"uploads\\\\/banner\\\\/home-3.png\\\",\\\"3\\\":\\\"uploads\\\\/banner\\\\/home-4.png\\\"}\"', '2025-08-05 04:37:05', '2025-08-05 04:37:05'),
(4, 2, 'THE IMPACT OF HANDS-ON LEARNING', 'Success Stories That Inspire Growth', 'Real learners. Real outcomes. Discover how XPLabs helped them achieve global roles and career breakthroughs.', '5', '4.9', 'Rated by learners placed at companies like Google, Accenture, TCS, and more.', NULL, NULL, '\"{\\\"0\\\":\\\"uploads\\\\/banner\\\\/home-5.png\\\",\\\"1\\\":\\\"uploads\\\\/banner\\\\/home-6.png\\\"}\"', '2025-08-05 04:37:38', '2025-08-05 04:37:38');

-- --------------------------------------------------------

--
-- Table structure for table `batches`
--

CREATE TABLE `batches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `course_id` varchar(255) NOT NULL,
  `instructor_id` varchar(255) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `schedule` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1 for upcoming',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `batches`
--

INSERT INTO `batches` (`id`, `name`, `course_id`, `instructor_id`, `start_date`, `end_date`, `schedule`, `status`, `created_at`, `updated_at`) VALUES
(1, 'DS-01', '2', '1', '2025-08-07', '2025-12-07', 'Monday,Tuesday,Wednesday,Thursday', 1, '2025-08-06 23:59:59', '2025-08-06 23:59:59'),
(2, 'DS-02', '1', '3', '2025-08-18', '2025-08-18', 'Monday,Tuesday,Wednesday,Thursday,Friday,Saturday', 1, '2025-08-18 00:15:22', '2025-08-19 10:52:40'),
(3, 'GE-01', '1', '3', '2025-09-02', '2025-09-30', 'Monday,Tuesday,Wednesday,Thursday,Friday', 1, '2025-09-02 02:01:04', '2025-09-02 02:01:04');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `photo`, `active`, `created_at`, `updated_at`) VALUES
(1, 'Machine Learning', '1754025233_688c4d1187db5.jpeg', 1, '2025-07-18 01:56:59', '2025-07-31 23:43:53'),
(4, 'Data Anayltics', '1754025174_688c4cd66a7c5.jpeg', 1, '2025-07-24 04:03:35', '2025-07-31 23:42:54'),
(5, 'Artificial Intelligence', '1754025090_688c4c82f2d30.jpeg', 1, '2025-07-24 04:04:29', '2025-07-31 23:41:30'),
(6, 'Gen-AI', '1754025000_688c4c2864be0.jpeg', 1, '2025-07-24 04:05:31', '2025-07-31 23:40:00'),
(7, 'Devops', '1754025255_688c4d27a9962.jpeg', 1, '2025-07-31 23:44:15', '2025-07-31 23:44:15'),
(8, 'Cyber Security', '1754025255_688c4d27a9962.jpeg', 1, '2025-08-06 12:05:49', '2025-08-06 12:05:49');

-- --------------------------------------------------------

--
-- Table structure for table `centers`
--

CREATE TABLE `centers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `country` varchar(255) NOT NULL,
  `state` varchar(255) NOT NULL,
  `city` varchar(255) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `postal_code` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `code` varchar(255) NOT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `website` varchar(255) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1 = active, 0 = inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `centers`
--

INSERT INTO `centers` (`id`, `name`, `email`, `phone_number`, `country`, `state`, `city`, `address`, `postal_code`, `description`, `code`, `created_by`, `longitude`, `latitude`, `website`, `active`, `created_at`, `updated_at`) VALUES
(1, 'Noida Learning Center', 'contact@noidalearning.com', '+919812345678', 'India', 'Uttar Pradesh', 'Noida', '789, Sector 62, Noida', '201301', 'Trusted center in Noida region.', 'NOI001', 1, 77.3910000, 28.5355000, 'https://noidalearning.com', 1, '2025-08-12 05:30:04', '2025-08-12 05:30:04'),
(2, 'Lucknow Learning center', 'contact@lucknowlearning.com', '01122334455', 'India', 'Uttar Pradesh\n', 'lucknow', '123 Hazratganj Street', '226001', 'hkjasdasd', 'DS-01', 1, 80.9462000, 26.8467000, 'http:sdsdfsd', 1, '2025-08-12 06:31:56', '2025-08-12 06:31:56'),
(3, 'Kanpur Learning center', 'contact@kanpurlearning.com', '67656787678', 'India', 'Uttar Pradesh\n', 'kanpur', '456 Civil Lines Street', '208001', 'sjdhkasdh', 'php-02', 1, 80.3319000, 26.4499000, 'http://localhost:8000/role', 1, '2025-08-12 10:45:50', '2025-08-12 10:45:50');

-- --------------------------------------------------------

--
-- Table structure for table `center_course`
--

CREATE TABLE `center_course` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `center_id` int(10) UNSIGNED NOT NULL,
  `course_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `center_course`
--

INSERT INTO `center_course` (`id`, `center_id`, `course_id`, `created_at`, `updated_at`) VALUES
(3, 1, 2, NULL, NULL),
(4, 1, 1, NULL, NULL),
(5, 2, 12, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `center_user`
--

CREATE TABLE `center_user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `center_id` varchar(255) NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `center_user`
--

INSERT INTO `center_user` (`id`, `center_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, '1', '2', NULL, NULL),
(2, '2', '4', NULL, NULL),
(3, '3', '2', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `certificates`
--

CREATE TABLE `certificates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `about` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `certificates`
--

INSERT INTO `certificates` (`id`, `title`, `about`, `description`, `image`, `created_at`, `updated_at`) VALUES
(1, 'Be a Leader on Campus with XPLabs', 'Become an XPLabs Campus Ambassador to gain recognition, earn rewards, build leadership skills, and enhance your career with real-world experience and certification.', '<ol><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>XPLabs Certificate of Appreciation</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Performance-based LoR</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Monthly Stipend</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Leadership Experience</li><li data-list=\"bullet\"><span class=\"ql-ui\" contenteditable=\"false\"></span>Professional Networking</li></ol>', '1753860537_certificate.png', '2025-07-30 01:58:57', '2025-07-30 03:26:27'),
(21, 'Certificate of Completion - Generative AI', 'Generative AI', '<ol>\n        <li>XPLabs Certificate of Appreciation</li>\n        <li>Performance-based LoR</li>\n        <li>Monthly Stipend</li>\n        <li>Leadership Experience</li>\n        <li>Professional Networking</li>\n    </ol>', '1757328359_certificate.png', '2025-09-08 05:15:59', '2025-09-08 05:15:59'),
(22, 'Certificate of Completion - Generative AI', 'Generative AI', '<ol>\n        <li>XPLabs Certificate of Appreciation</li>\n        <li>Performance-based LoR</li>\n        <li>Monthly Stipend</li>\n        <li>Leadership Experience</li>\n        <li>Professional Networking</li>\n    </ol>', '1757335338_certificate.png', '2025-09-08 07:12:18', '2025-09-08 07:12:18'),
(23, 'Certificate of Completion - Generative AI', 'Generative AI', '<ol>\n        <li>XPLabs Certificate of Appreciation</li>\n        <li>Performance-based LoR</li>\n        <li>Monthly Stipend</li>\n        <li>Leadership Experience</li>\n        <li>Professional Networking</li>\n    </ol>', '1757411702_certificate.png', '2025-09-09 04:25:02', '2025-09-09 04:25:02'),
(35, 'Certificate of Completion - Generative AI', 'Generative AI', '<ol>\n        <li>XPLabs Certificate of Appreciation</li>\n        <li>Performance-based LoR</li>\n        <li>Monthly Stipend</li>\n        <li>Leadership Experience</li>\n        <li>Professional Networking</li>\n    </ol>', '1757596786_certificate.png', '2025-09-11 07:49:46', '2025-09-11 07:49:46');

-- --------------------------------------------------------

--
-- Table structure for table `classrooms`
--

CREATE TABLE `classrooms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `batch_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) DEFAULT NULL,
  `type` enum('online','offline','hybrid') NOT NULL DEFAULT 'offline',
  `no_of_seats` int(11) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `meeting_link` varchar(255) DEFAULT NULL,
  `meeting_password` varchar(255) DEFAULT NULL,
  `active` tinyint(4) NOT NULL DEFAULT 1,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `classrooms`
--

INSERT INTO `classrooms` (`id`, `batch_id`, `name`, `code`, `type`, `no_of_seats`, `description`, `meeting_link`, `meeting_password`, `active`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'Data Science 101', 'DS101', 'online', 50, 'Introductory Data Science classroom.', 'https://meet.google.com/ds101', '123456', 1, 1, '2025-08-14 05:29:20', '2025-08-14 05:29:20'),
(2, 1, 'Data Science Lab', 'DSLAB', 'offline', 30, 'Hands-on practical session for Data Science.', NULL, NULL, 1, 1, '2025-08-14 05:29:20', '2025-08-14 05:29:20'),
(3, 1, 'Python Programming', 'PY201', 'hybrid', 40, 'Python basics and advanced concepts.', 'https://meet.google.com/py201', 'python123', 1, 1, '2025-08-14 05:29:20', '2025-08-14 00:00:05'),
(4, 1, 'Machine Learning Advanced', 'ML301', 'online', 35, 'Deep dive into machine learning algorithms.', 'https://meet.google.com/ml301', 'mlpass', 1, 1, '2025-08-14 05:29:20', '2025-08-13 23:59:42'),
(5, 1, 'Web Development', 'WD101', 'offline', 45, 'Frontend and backend web development classroom.', NULL, NULL, 1, 1, '2025-08-14 05:29:20', '2025-08-13 23:59:53'),
(6, 2, 'test', NULL, 'offline', 55, 'bgj', NULL, NULL, 1, NULL, '2025-08-19 12:50:58', '2025-08-19 12:50:58');

-- --------------------------------------------------------

--
-- Table structure for table `companies`
--

CREATE TABLE `companies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `company_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `page` varchar(255) NOT NULL DEFAULT 'home',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `companies`
--

INSERT INTO `companies` (`id`, `title`, `company_images`, `page`, `created_at`, `updated_at`) VALUES
(1, '500+ Leading universities and Companies', '[\"1754034676_16.svg\",\"1754034676_17.svg\",\"1754034676_18.svg\",\"1754034676_19.svg\",\"1754034676_20.svg\",\"1754034676_21.svg\"]', 'home', '2025-08-01 02:10:14', '2025-08-01 02:21:16'),
(2, 'Our hiring Partners', '[\"1754034738_16.svg\",\"1754034738_17.svg\",\"1754034738_18.svg\",\"1754034738_19.svg\",\"1754034738_20.svg\",\"1754034738_21.svg\"]', 'course', '2025-08-01 02:22:18', '2025-08-01 02:22:18');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `heading` varchar(255) NOT NULL,
  `decription` text NOT NULL,
  `address` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `email_address` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `title`, `heading`, `decription`, `address`, `phone`, `email_address`, `created_at`, `updated_at`) VALUES
(1, 'Contact Us', 'Get in touch with us today', 'Get in touch with us to explore how our LMS solution can enhance your e-learning experience. We\'re here to help you build a seamless and engaging learning platform!', '01 & 02, K NO 189/1, ROOPEN AGRAHARA BOMANAHALLI\nBanglore, 560068, India', '+91-6360223990', 'info@xplabs.in', '2025-07-31 11:37:48', '2025-07-31 11:37:48');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `duration` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1= active , 2 = inactive',
  `image` varchar(255) DEFAULT NULL,
  `curriculum` longtext DEFAULT NULL,
  `total_fee` decimal(10,2) NOT NULL,
  `token_amount` decimal(10,2) DEFAULT NULL,
  `seats_available` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `center_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `category_id`, `name`, `code`, `duration`, `description`, `status`, `image`, `curriculum`, `total_fee`, `token_amount`, `seats_available`, `created_at`, `updated_at`, `center_id`) VALUES
(1, 6, 'Generative AI & Machine Learning Program', 'L-01', '13', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754026886_Rectangle 232 (3).png', '<h4><strong>Module 1: Introduction to Laravel</str...', 2500.00, 500.00, 50, '2025-07-18 02:47:05', '2025-08-01 00:12:50', NULL),
(2, 6, 'Executive program in Data Science & AI', 'AD-01', '13', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754026844_Rectangle 232 (2).png', '<ol><li data-list=\"ordered\"><span class=\"ql-ui\" co...', 2500.00, 1000.00, 50, '2025-07-21 00:04:59', '2025-08-01 00:10:44', NULL),
(3, 6, 'Data Science and Generative AI Master Certificatio...', 'php-01', '13', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754026844_Rectangle 232 (2).png', '<p>dgsdfgdfh</p>', 2500.00, 600.00, 30, '2025-07-21 01:53:00', '2025-08-01 00:08:52', NULL),
(7, 6, 'Executive Program in Data Science & Generative AI ...', 'DS-04', '13', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754026844_Rectangle 232 (2).png', '<p>Executive Program in Data Science &amp; Generat...', 2500.00, 1000.00, 50, '2025-08-01 00:12:31', '2025-08-01 00:12:31', NULL),
(8, 6, 'Cloud Computing & DevOps Certification Program', 'DS-05', '13', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754027480_688c55d8e20af.png', '<p>Cloud Computing &amp; DevOps Certification Prog...</p>', 2500.00, 500.00, 50, '2025-08-01 00:21:20', '2025-08-01 00:21:20', NULL),
(9, 6, 'Cloud Computing & DevOps Certification Program', 'DS-06', '13', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754027601_688c56511d346.png', '<p>Cloud Computing &amp; DevOps Certification Prog...</p>', 2500.00, 1000.00, 50, '2025-08-01 00:23:21', '2025-08-01 00:23:21', NULL),
(10, 6, 'GenAI Certification for Managers & Tech Leaders', 'DS-07', '13', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754027649_688c56816ca86.png', '<p>GenAI Certification for Managers &amp; Tech Lea...</p>', 2500.00, 1000.00, 50, '2025-08-01 00:24:09', '2025-08-01 00:24:09', NULL),
(11, 6, 'Data Science & Generative AI for BFSI Professional...', 'DS-08', '13', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754027690_688c56aa6c5ed.png', '<p>Data Science &amp; Generative AI for BFSI Profe...</p>', 2500.00, 1000.00, 50, '2025-08-01 00:24:50', '2025-08-01 00:24:50', NULL),
(12, 1, 'Deep Learning with TensorFlow', 'ML-02', '12', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754027649_688c56816ca86.png', '<p>asdfjkahdksafhdg</p>', 3000.00, 800.00, 40, '2025-08-11 04:48:57', '2025-09-16 00:51:24', NULL),
(13, 4, 'Data Analytics with Power BI', 'DA-02', '10', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754026844_Rectangle 232 (2).png', '<p>Course curriculum content...</p>', 2500.00, 700.00, 35, '2025-08-11 04:48:57', '2025-08-11 04:48:57', NULL),
(14, 5, 'AI in Healthcare', 'AI-02', '14', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754027480_688c55d8e20af.png', '<p>Course curriculum content...</p>', 3500.00, 1000.00, 25, '2025-08-11 04:48:57', '2025-08-11 04:48:57', NULL),
(15, 6, 'Generative AI for Content Creation', 'GAI-02', '8', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754026951_688c53c7829bc.png', '<p>Course curriculum content...</p>', 2000.00, 500.00, 50, '2025-08-11 04:48:57', '2025-08-11 04:48:57', NULL),
(16, 7, 'Kubernetes & Docker Masterclass', 'DO-02', '10', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754026844_Rectangle 232 (2).png', '<p>Course curriculum content...</p>', 2800.00, 900.00, 40, '2025-08-11 04:48:57', '2025-08-11 04:48:57', NULL),
(17, 8, 'Ethical Hacking & Penetration Testing', 'CS-02', '12', '<h6>Course Description</h6><p>In this course you will learn from stratch to advanaced features</p><h6>What you\'ll learn</h6><ul><li>Become a UX designer</li><li>You will be able to add UX designer to your CV</li><li>Become a UI designer</li><li>Build &amp; test a full website design.</li><li>Build &amp; test a full mobile app.</li></ul><h6>Requirements</h6><ul><li>You will need a copy of Adobe XD 2019 or above. A free trial can be downloaded from Adobe.</li><li>No previous design experience is needed.</li><li>No previous Adobe XD skills are needed.</li></ul><p><br></p>', 1, '1754026844_Rectangle 232 (2).png', '<p>Course curriculum content...</p>', 3200.00, 1200.00, 30, '2025-08-11 04:48:57', '2025-08-11 04:48:57', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `course_quizzes`
--

CREATE TABLE `course_quizzes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_quizzes`
--

INSERT INTO `course_quizzes` (`id`, `course_id`, `quiz_id`, `created_at`, `updated_at`) VALUES
(4, 1, 4, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `enrollment`
--

CREATE TABLE `enrollment` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `center_id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `enrollment_id` varchar(12) NOT NULL,
  `student_icard` varchar(50) DEFAULT NULL,
  `token_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT 'Enrollment Status: 1 = pending, 2 = enrolled, 3 = completed, 4 = dropped, 5 = cancelled, 6 = hold',
  `payment_status` tinyint(4) NOT NULL DEFAULT 0,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enrollment`
--

INSERT INTO `enrollment` (`id`, `center_id`, `student_id`, `course_id`, `enrollment_id`, `student_icard`, `token_amount`, `status`, `payment_status`, `remarks`, `created_at`, `updated_at`) VALUES
(2, 1, 1, 3, '202508174701', 'ICARD-68A033E405B91', 600.00, 3, 0, NULL, '2025-08-17 07:44:35', '2025-09-15 01:44:56'),
(3, 1, 1, 1, '202508176260', 'ICARD-68A033E405B91', 500.00, 2, 0, NULL, '2025-08-17 07:55:32', '2025-08-17 07:55:32'),
(4, 2, 9, 3, '202508226091', NULL, 600.00, 2, 0, NULL, '2025-08-22 12:30:01', '2025-08-22 12:30:01'),
(5, 3, 9, 7, '202508266216', NULL, 1000.00, 2, 0, NULL, '2025-08-25 23:55:31', '2025-08-25 23:55:31'),
(6, 3, 9, 9, '202508262487', NULL, 1000.00, 2, 0, NULL, '2025-08-25 23:55:31', '2025-08-25 23:55:31'),
(7, 2, 9, 10, '202508265201', NULL, 1000.00, 2, 0, NULL, '2025-08-25 23:59:41', '2025-08-25 23:59:41'),
(8, 3, 9, 13, '202508263291', NULL, 700.00, 2, 0, NULL, '2025-08-25 23:59:55', '2025-08-25 23:59:55'),
(9, 2, 9, 12, '202508261174', NULL, 800.00, 3, 0, NULL, '2025-08-26 00:00:16', '2025-08-26 00:12:41'),
(10, 2, 9, 14, '202508266499', NULL, 1000.00, 2, 0, NULL, '2025-08-26 00:00:16', '2025-08-26 00:00:16'),
(11, 2, 9, 16, '202508269655', NULL, 900.00, 3, 0, NULL, '2025-08-26 00:00:16', '2025-08-26 00:12:31'),
(12, 2, 9, 12, '202508265171', NULL, 800.00, 3, 0, NULL, '2025-08-26 09:37:57', '2025-09-15 01:44:47'),
(13, 1, 9, 2, '202508263729', NULL, 1000.00, 2, 0, NULL, '2025-08-26 09:38:08', '2025-09-15 01:38:00'),
(14, 1, 9, 2, '202508264273', NULL, 1000.00, 2, 0, NULL, '2025-08-26 10:13:53', '2025-08-26 10:13:53'),
(15, 1, 9, 2, '202508266231', NULL, 1000.00, 2, 0, NULL, '2025-08-26 11:17:07', '2025-08-26 11:17:07'),
(16, 1, 12, 1, '202508285303', NULL, 500.00, 1, 1, 'Token paid via Razorpay', '2025-08-28 05:10:28', '2025-08-28 05:10:28'),
(17, 1, 12, 2, '202508283474', NULL, 1000.00, 2, 1, 'Token paid via Razorpay', '2025-08-28 05:33:40', '2025-08-28 05:33:40'),
(18, 1, 13, 2, '202508293256', NULL, 1000.00, 2, 1, 'Token paid via Razorpay', '2025-08-28 23:30:43', '2025-08-28 23:30:43'),
(19, 1, 15, 1, '202509018179', NULL, 500.00, 2, 1, 'Token paid via Razorpay', '2025-09-01 08:27:33', '2025-09-01 08:27:33'),
(20, 1, 16, 1, '202509026471', NULL, 500.00, 2, 1, 'Token paid via Razorpay', '2025-09-02 00:09:57', '2025-09-02 00:09:57'),
(21, 1, 17, 1, '202509084598', NULL, 500.00, 2, 1, 'Token paid via Razorpay', '2025-09-08 07:11:41', '2025-09-08 07:11:41');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_status_logs`
--

CREATE TABLE `enrollment_status_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `enrollment_id` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(4) NOT NULL,
  `changed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `enrollment_status_logs`
--

INSERT INTO `enrollment_status_logs` (`id`, `enrollment_id`, `status`, `changed_at`, `created_at`, `updated_at`) VALUES
(1, 2, 3, '2025-08-19 10:29:39', '2025-08-19 10:29:39', '2025-08-19 10:29:39'),
(2, 11, 3, '2025-08-26 00:12:31', '2025-08-26 00:12:31', '2025-08-26 00:12:31'),
(3, 9, 3, '2025-08-26 00:12:41', '2025-08-26 00:12:41', '2025-08-26 00:12:41'),
(4, 2, 3, '2025-09-15 01:37:49', '2025-09-15 01:37:49', '2025-09-15 01:37:49'),
(5, 13, 3, '2025-09-15 01:37:55', '2025-09-15 01:37:55', '2025-09-15 01:37:55'),
(6, 13, 2, '2025-09-15 01:38:00', '2025-09-15 01:38:00', '2025-09-15 01:38:00'),
(7, 12, 3, '2025-09-15 01:38:04', '2025-09-15 01:38:04', '2025-09-15 01:38:04'),
(8, 2, 2, '2025-09-15 01:44:35', '2025-09-15 01:44:35', '2025-09-15 01:44:35'),
(9, 12, 2, '2025-09-15 01:44:42', '2025-09-15 01:44:42', '2025-09-15 01:44:42'),
(10, 12, 3, '2025-09-15 01:44:47', '2025-09-15 01:44:47', '2025-09-15 01:44:47'),
(11, 2, 3, '2025-09-15 01:44:56', '2025-09-15 01:44:56', '2025-09-15 01:44:56');

-- --------------------------------------------------------

--
-- Table structure for table `exams`
--

CREATE TABLE `exams` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `exam_date` date NOT NULL,
  `duration` int(11) NOT NULL,
  `mode` enum('online','offline') NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `online_link` varchar(255) DEFAULT NULL,
  `batch_id` varchar(255) DEFAULT NULL,
  `passing_marks` int(11) NOT NULL DEFAULT 40,
  `correct_answer_mark` varchar(255) DEFAULT NULL,
  `incorrect_answer_mark` varchar(255) DEFAULT NULL,
  `instructions` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `exams`
--

INSERT INTO `exams` (`id`, `title`, `description`, `exam_date`, `duration`, `mode`, `location`, `online_link`, `batch_id`, `passing_marks`, `correct_answer_mark`, `incorrect_answer_mark`, `instructions`, `created_at`, `updated_at`) VALUES
(1, 'tesst', NULL, '2025-08-13', 30, 'online', NULL, NULL, '1', 40, NULL, NULL, 'testing...', '2025-08-13 12:51:12', '2025-08-13 12:54:46'),
(2, 'dgsdgsdg', NULL, '2025-08-14', 35, 'offline', 'cxbxgbxfgsdgf', NULL, '1', 40, NULL, NULL, 'gdgdzgz', '2025-08-13 13:04:02', '2025-08-13 13:04:17');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question` varchar(255) NOT NULL,
  `answer` text NOT NULL,
  `page` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `question`, `answer`, `page`, `created_at`, `updated_at`) VALUES
(1, 'How do i enroll in a course?', 'Many websites offer a certificate for completion for paid courses. Free courses may or may not include certification, depending on platform policies', NULL, '2025-08-01 01:22:00', '2025-08-01 01:32:29');

-- --------------------------------------------------------

--
-- Table structure for table `frontend_elements`
--

CREATE TABLE `frontend_elements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `section_key` varchar(255) NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`)),
  `order` int(100) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `frontend_elements`
--

INSERT INTO `frontend_elements` (`id`, `section_key`, `data`, `order`, `created_at`, `updated_at`) VALUES
(1, 'banner', NULL, 0, '2025-07-30 11:21:41', '2025-07-30 11:21:41'),
(2, 'vision', NULL, 1, '2025-07-30 11:21:41', '2025-07-30 11:21:41'),
(3, 'about-us', NULL, 2, '2025-07-30 11:21:41', '2025-07-30 11:21:41'),
(4, 'professional ', NULL, 3, '2025-07-30 11:21:41', '2025-07-30 11:21:41'),
(5, 'why-choose-us ', NULL, 4, '2025-07-30 11:21:41', '2025-07-30 11:21:41'),
(6, 'instructor', NULL, 6, '2025-07-30 11:21:41', '2025-07-30 11:21:41'),
(7, 'companies', NULL, 7, '2025-07-30 11:21:41', '2025-07-30 11:21:41'),
(8, 'certificate', NULL, 8, '2025-07-30 11:21:41', '2025-07-30 11:21:41'),
(9, 'testimonial', NULL, 9, '2025-07-30 11:21:41', '2025-07-30 11:21:41'),
(10, 'join', NULL, 10, '2025-07-30 11:21:41', '2025-07-30 11:21:41'),
(11, 'contact-us', NULL, 11, '2025-07-31 17:04:17', '2025-07-31 17:04:17'),
(12, 'faq', NULL, 12, '2025-08-01 06:34:34', '2025-08-01 06:34:34');

-- --------------------------------------------------------

--
-- Table structure for table `instructors`
--

CREATE TABLE `instructors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `button` varchar(255) NOT NULL,
  `button_url` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `instructors`
--

INSERT INTO `instructors` (`id`, `title`, `description`, `button`, `button_url`, `created_at`, `updated_at`) VALUES
(1, 'Become an instructor', 'Top instructor from around teach world  teach millions of student on DreamLMS', 'Join Our Community', 'https://community', '2025-07-30 00:09:46', '2025-07-30 00:39:17');

-- --------------------------------------------------------

--
-- Table structure for table `joincommunities`
--

CREATE TABLE `joincommunities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `background_image` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `card` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`card`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `joincommunities`
--

INSERT INTO `joincommunities` (`id`, `background_image`, `title`, `description`, `card`, `created_at`, `updated_at`) VALUES
(1, 'uploads/community/unClI8dITQl6NXiqDLKC.png', 'Join Over 5 million students', 'Get certified ,  master modern tech skills , and level up you career', '[{\"title\":\"Students Enrolled\",\"count\":\"80987\"},{\"title\":\"Total Courses\",\"count\":\"373\"},{\"title\":\"Students Worldwide\",\"count\":\"78456\"}]', '2025-07-30 23:54:19', '2025-07-31 00:21:39');

-- --------------------------------------------------------

--
-- Table structure for table `lectures`
--

CREATE TABLE `lectures` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `students_instructor_id` bigint(20) UNSIGNED NOT NULL,
  `batch_id` bigint(20) UNSIGNED NOT NULL,
  `classroom_id` bigint(20) UNSIGNED DEFAULT NULL,
  `center_id` bigint(20) UNSIGNED DEFAULT NULL,
  `date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `link` varchar(500) DEFAULT NULL,
  `recording_link` varchar(500) DEFAULT NULL,
  `attachment_link` varchar(500) DEFAULT NULL,
  `status` enum('Scheduled','Completed','Cancelled','Postponed') NOT NULL DEFAULT 'Scheduled',
  `visibility` enum('Public','Private','Restricted') NOT NULL DEFAULT 'Public',
  `max_participants` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `attendance_required` tinyint(1) NOT NULL DEFAULT 0,
  `feedback_link` varchar(500) DEFAULT NULL,
  `duration_minutes` int(11) DEFAULT NULL,
  `timezone` varchar(50) NOT NULL,
  `is_recorded` tinyint(1) NOT NULL DEFAULT 0,
  `platform` enum('Google Meet','Zoom','Teams','Webex','Other') DEFAULT NULL,
  `recurrence_rule` varchar(255) DEFAULT NULL,
  `mode` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lectures`
--

INSERT INTO `lectures` (`id`, `title`, `description`, `course_id`, `students_instructor_id`, `batch_id`, `classroom_id`, `center_id`, `date`, `start_time`, `end_time`, `location`, `link`, `recording_link`, `attachment_link`, `status`, `visibility`, `max_participants`, `notes`, `attendance_required`, `feedback_link`, `duration_minutes`, `timezone`, `is_recorded`, `platform`, `recurrence_rule`, `mode`, `created_at`, `updated_at`) VALUES
(1, 'ghjk', 'fdgjhjhg', 1, 1, 1, NULL, NULL, '2025-09-19', '15:06:00', '16:06:00', NULL, 'https://chatgpt.com/c/68ceb879-07c8-8321-8ded-15c66b64de33', NULL, NULL, 'Scheduled', 'Public', NULL, NULL, 0, NULL, NULL, 'Asia/Kolkata', 0, NULL, NULL, 1, '2025-09-19 02:06:31', '2025-09-20 10:34:46'),
(2, 'fdghdfg', 'asfdgfng', 1, 1, 1, NULL, NULL, '2025-09-19', '15:26:00', '16:26:00', NULL, 'https://chatgpt.com/c/68ceb879-07c8-8321-8ded-15c66b64de33', NULL, NULL, 'Scheduled', 'Public', NULL, NULL, 0, NULL, NULL, 'Asia/Kolkata', 0, NULL, NULL, 1, '2025-09-19 03:26:30', '2025-09-20 10:34:41'),
(3, 'fdghdfg', 'asfdgfng', 1, 1, 1, NULL, NULL, '2025-09-19', '15:26:00', '16:26:00', NULL, 'https://chatgpt.com/c/68ceb879-07c8-8321-8ded-15c66b64de33', NULL, NULL, 'Scheduled', 'Public', NULL, NULL, 0, NULL, NULL, 'Asia/Kolkata', 0, NULL, NULL, 1, '2025-09-19 03:28:43', '2025-09-20 10:32:42'),
(4, 'gen ai 222', 'asfdgfng', 1, 1, 1, NULL, NULL, '2025-09-19', '15:26:00', '16:26:00', NULL, 'https://chatgpt.com/c/68ceb879-07c8-8321-8ded-15c66b64de33', NULL, NULL, 'Scheduled', 'Public', NULL, NULL, 0, NULL, NULL, 'Asia/Kolkata', 0, NULL, NULL, 1, '2025-09-19 03:29:03', '2025-09-20 10:32:53'),
(5, 'fdghdfg', 'asfdgfng', 1, 1, 1, NULL, NULL, '2025-09-19', '15:26:00', '16:26:00', NULL, 'https://chatgpt.com/c/68ceb879-07c8-8321-8ded-15c66b64de33', NULL, NULL, 'Scheduled', 'Public', NULL, NULL, 0, NULL, NULL, 'Asia/Kolkata', 0, NULL, NULL, 1, '2025-09-19 03:30:32', '2025-09-20 10:33:01'),
(6, 'gfdxz', 'asdfghjkl', 1, 1, 1, NULL, NULL, '2025-09-19', '15:42:00', '17:42:00', NULL, 'https://chatgpt.com/c/68ceb879-07c8-8321-8ded-15c66b64de33', NULL, NULL, 'Scheduled', 'Public', NULL, NULL, 0, NULL, NULL, 'Asia/Kolkata', 0, NULL, NULL, 1, '2025-09-19 03:42:49', '2025-09-20 10:33:08'),
(13, 'gen aIGFHJK', 'gfhjkl', 3, 1, 2, NULL, NULL, '2025-09-21', '20:59:00', '20:59:00', NULL, 'https://chatgpt.com/c/68ceb879-07c8-8321-8ded-15c66b64de33', NULL, NULL, 'Scheduled', 'Public', NULL, NULL, 0, NULL, NULL, 'Asia/Kolkata', 0, NULL, NULL, 1, '2025-09-19 08:59:22', '2025-09-20 10:32:15'),
(15, 'generative ai', 'SDFGHJKLL', 10, 1, 3, NULL, NULL, '2025-09-14', '22:20:00', '12:20:00', NULL, 'https://chatgpt.com/c/68ceb879-07c8-8321-8ded-15c66b64de33', NULL, NULL, 'Scheduled', 'Public', NULL, NULL, 0, NULL, NULL, 'Asia/Kolkata', 0, NULL, NULL, 1, '2025-09-19 09:20:55', '2025-09-20 10:33:17'),
(16, 'sdgfhjk', 'sdfghjk', 8, 1, 2, NULL, NULL, '2025-09-25', '22:05:00', '23:05:00', NULL, 'https://chatgpt.com/c/68ceb879-07c8-8321-8ded-15c66b64de33', NULL, NULL, 'Scheduled', 'Public', NULL, NULL, 0, NULL, NULL, 'Asia/Kolkata', 0, NULL, NULL, 1, '2025-09-20 10:05:59', '2025-09-20 10:33:30'),
(17, 'fghjkl', 'sdafghjk', 8, 1, 2, NULL, NULL, '2025-09-20', '22:19:00', '23:19:00', NULL, 'https://chatgpt.com/c/68ceb879-07c8-8321-8ded-15c66b64de33', NULL, NULL, 'Scheduled', 'Public', NULL, NULL, 0, NULL, NULL, 'Asia/Kolkata', 0, NULL, NULL, 1, '2025-09-20 10:19:37', '2025-09-20 10:33:36'),
(18, 'sdfghjkl;', 'fdghjkl;', 7, 1, 1, NULL, NULL, '2025-09-20', '22:25:00', '12:25:00', NULL, 'https://chatgpt.com/c/68ceb879-07c8-8321-8ded-15c66b64de33', NULL, NULL, 'Scheduled', 'Public', NULL, NULL, 0, NULL, NULL, 'Asia/Kolkata', 0, NULL, NULL, 1, '2025-09-20 10:25:48', '2025-09-20 10:25:48'),
(19, 'dfghjkl', 'gdsfdasa', 8, 1, 2, NULL, NULL, '2025-09-25', '22:31:00', '23:31:00', NULL, 'https://chatgpt.com/c/68ceb879-07c8-8321-8ded-15c66b64de33', NULL, NULL, 'Scheduled', 'Public', NULL, NULL, 0, NULL, NULL, 'Asia/Kolkata', 0, NULL, NULL, 1, '2025-09-20 10:31:42', '2025-09-20 10:31:42');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2025_07_16_092711_create_programs_table', 1),
(7, '2025_07_16_102615_create_categories_table', 1),
(8, '2025_07_18_051949_create_courses_table', 1),
(9, '2025_07_18_054710_create_subscription_table', 1),
(10, '2025_07_18_060040_create_transaction_table', 1),
(12, '2025_07_21_075223_add_token_amount_to_courses_table', 3),
(13, '2025_07_21_114619_create_trasaction_table', 4),
(14, '2025_07_21_114727_create_payment_table', 5),
(15, '2025_07_21_115143_create_transaction_table', 6),
(17, '2025_07_23_063727_add_role_id_to_users_table', 8),
(19, '2025_07_23_075019_create_enrollment_status_logs_table', 9),
(21, '2025_07_24_122139_create_payment_methods_table', 11),
(22, '2025_07_24_122316_create_transactions_table', 12),
(23, '2025_07_24_115203_create_payments_table', 13),
(25, '2025_07_25_112023_create_frontend_elements_table', 14),
(26, '2025_07_28_171026_create_webpages_table', 15),
(28, '2025_07_29_114756_create_visions_table', 17),
(30, '2025_07_29_161457_create_why_choose_uses_table', 19),
(31, '2025_07_30_045840_create_professionals_table', 20),
(32, '2025_07_30_052410_create_instructors_table', 21),
(34, '2025_07_30_065737_create_certificates_table', 23),
(35, '2025_07_31_044334_create_joincommunities_table', 24),
(38, '2025_07_31_060941_create_testimonial_sections_table', 27),
(39, '2025_07_31_061248_create_testimonial_contents_table', 28),
(40, '2025_07_31_094225_add_testimonial_section_to_testimonial_contents', 29),
(41, '2025_07_31_165057_create_contacts_table', 30),
(42, '2025_08_01_061340_create_faqs_table', 31),
(43, '2025_07_30_062052_create_companies_table', 32),
(44, '2025_08_01_114532_create_questions_table', 33),
(45, '2025_08_01_114723_create_options_table', 34),
(49, '2025_08_04_044410_create_quizzes_table', 36),
(50, '2025_08_04_045545_create_course_quizzes_table', 37),
(51, '2025_08_04_045612_create_question_quizzes_table', 38),
(52, '2025_08_03_151625_create_banners_table', 39),
(53, '2025_08_05_110718_create_quiz_results_table', 40),
(54, '2025_08_05_111148_create_quiz_answers_table', 41),
(57, '2025_08_07_044021_create_batches_table', 44),
(58, '2025_07_29_120454_create_about_us_table', 45),
(66, '2025_08_08_053335_create_modules_table', 46),
(67, '2025_08_07_092724_create_attendances_table', 47),
(69, '2025_08_08_045747_create_permission_tables', 48),
(71, '2025_08_10_102208_add_status_to_users_table', 50),
(75, '2025_08_11_100526_add_profile_image_to_users_table', 54),
(77, '2025_08_11_121207_add_center_id_to_courses_table', 56),
(79, '2025_08_11_112434_create_centers_table', 57),
(80, '2025_08_12_060955_create_center_user_table', 58),
(83, '2025_08_13_032016_create_assignments_table', 61),
(84, '2025_08_06_161308_create_students_instructors_table', 62),
(85, '2025_08_13_090521_create_center_course_table', 63),
(86, '2025_08_13_052447_create_exams_table', 64),
(87, '2025_08_14_051402_create_classrooms_table', 65),
(88, '2025_08_14_053555_create_bank_details_table', 66),
(89, '2025_08_14_075655_create_annoucements_table', 67),
(90, '2025_07_16_074607_create_students_table', 68),
(91, '2025_07_24_120747_create_enrollment_table', 69),
(92, '2025_08_18_063851_create_assignment_submissions_table', 70),
(94, '2025_08_18_170413_create_studymaterials_table', 71),
(98, '2025_08_21_073758_create_send_messages_table', 72),
(99, '2025_08_27_050645_create_razorpay_payments_table', 73),
(100, '2025_08_27_054440_create_razorpay_transactions_table', 74),
(101, '2025_09_03_103440_create_student_certificates_table', 75),
(102, '2025_09_03_193919_create_wishlists_table', 76),
(105, '2025_09_16_105116_create_lectures_table', 77);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(2, 'App\\Models\\User', 4),
(2, 'App\\Models\\User', 8),
(3, 'App\\Models\\User', 3),
(4, 'App\\Models\\User', 5),
(4, 'App\\Models\\User', 6),
(4, 'App\\Models\\User', 7);

-- --------------------------------------------------------

--
-- Table structure for table `modules`
--

CREATE TABLE `modules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '1 = active, 0 = inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `modules`
--

INSERT INTO `modules` (`id`, `name`, `slug`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Dashboard', 'dashboard', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(2, 'Website Frontend', 'website_frontend', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(3, 'Categories', 'categories', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(4, 'Student', 'student', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(5, 'Course', 'course', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(6, 'Classes', 'classes', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(7, 'Faculty', 'faculty', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(8, 'Enrollment', 'enrollment', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(9, 'Payment', 'payment', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(10, 'Master', 'master', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(11, 'Quiz', 'quiz', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(12, 'Question', 'question', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(13, 'Batch', 'batch', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(14, 'Attendance', 'attendance', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(15, 'Users', 'users', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(16, 'Assignment', 'assignment', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(17, 'Permission', 'permission', 1, '2025-08-10 01:42:50', '2025-08-10 01:42:50'),
(18, 'Exam', 'exam', 1, '2025-08-18 10:19:49', '2025-08-18 10:19:49'),
(19, 'Classroom', 'classroom', 1, '2025-08-18 10:20:45', '2025-08-18 10:20:45'),
(20, 'Announcement', 'announcement', 1, '2025-08-18 10:21:31', '2025-08-18 10:21:31'),
(21, 'Study_material', 'study_material', 1, '2025-08-18 10:22:12', '2025-08-18 10:22:12');

-- --------------------------------------------------------

--
-- Table structure for table `options`
--

CREATE TABLE `options` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `text` varchar(255) NOT NULL,
  `correct` tinyint(1) NOT NULL DEFAULT 0,
  `question_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `options`
--

INSERT INTO `options` (`id`, `text`, `correct`, `question_id`, `created_at`, `updated_at`, `deleted_at`) VALUES
(111, 'Correlation', 1, 169, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(112, 'Regression', 0, 169, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(113, 'Classification', 0, 169, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(114, 'Clustering', 0, 169, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(115, 'Data partitioning', 1, 170, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(116, 'Data normalization', 0, 170, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(117, 'Feature selection', 0, 170, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(118, 'Data augmentation', 0, 170, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(119, 'Pandas', 1, 171, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(120, 'NumPy', 0, 171, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(121, 'Matplotlib', 0, 171, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(122, 'Scikit-learn', 0, 171, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(123, 'Encoding', 1, 172, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(124, 'Normalization', 0, 172, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(125, 'Standardization', 0, 172, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(126, 'Binning', 0, 172, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(127, 'Regularization', 1, 173, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(128, 'Cross-validation', 0, 173, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(129, 'Bootstrapping', 0, 173, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(130, 'Ensemble learning', 0, 173, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(131, 'Bar', 1, 174, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(132, 'Scatter', 0, 174, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(133, 'Line', 0, 174, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(134, 'Heatmap', 0, 174, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(135, 'Supervised', 1, 175, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(136, 'Unsupervised', 0, 175, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(137, 'Reinforcement', 0, 175, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(138, 'Semi-supervised', 0, 175, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(139, 'Accuracy', 1, 176, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(140, 'Precision', 0, 176, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(141, 'Recall', 0, 176, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(142, 'F1-score', 0, 176, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(143, 'Data cleaning', 1, 177, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(144, 'Data mining', 0, 177, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(145, 'Data warehousing', 0, 177, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(146, 'Data modeling', 0, 177, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(147, 'Median', 1, 178, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(148, 'Mean', 0, 178, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(149, 'Mode', 0, 178, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(150, 'Range', 0, 178, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(151, 'True', 1, 179, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(152, 'False', 0, 179, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(153, 'True', 0, 180, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(154, 'False', 1, 180, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(155, 'True', 1, 181, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(156, 'False', 0, 181, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(157, 'True', 0, 182, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(158, 'False', 1, 182, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(159, 'True', 1, 183, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(160, 'False', 0, 183, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `enrollment_id` bigint(20) UNSIGNED NOT NULL,
  `total_fee` decimal(10,2) NOT NULL,
  `amount_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `amount_due` decimal(10,2) NOT NULL,
  `last_payment_date` date DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 2 COMMENT '1=Fully Paid, 2=Partial, 3=Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `enrollment_id`, `total_fee`, `amount_paid`, `amount_due`, `last_payment_date`, `status`, `created_at`, `updated_at`) VALUES
(2, 202508174701, 2500.00, 1500.00, 1000.00, '2025-08-20', 2, '2025-08-17 07:44:35', '2025-08-19 23:17:27'),
(3, 202508176260, 2500.00, 2000.00, 500.00, '2025-08-19', 2, '2025-08-17 07:55:32', '2025-08-19 10:43:34'),
(4, 202508226091, 2500.00, 600.00, 1900.00, '2025-08-22', 2, '2025-08-22 12:30:01', '2025-08-22 12:30:01'),
(5, 202508266216, 2500.00, 1000.00, 1500.00, '2025-08-26', 2, '2025-08-25 23:55:31', '2025-08-25 23:55:31'),
(6, 202508262487, 2500.00, 1000.00, 1500.00, '2025-08-26', 2, '2025-08-25 23:55:31', '2025-08-25 23:55:31'),
(7, 202508265201, 2500.00, 1000.00, 1500.00, '2025-08-26', 2, '2025-08-25 23:59:41', '2025-08-25 23:59:41'),
(8, 202508263291, 2500.00, 700.00, 1800.00, '2025-08-26', 2, '2025-08-25 23:59:55', '2025-08-25 23:59:55'),
(9, 202508261174, 3000.00, 800.00, 2200.00, '2025-08-26', 2, '2025-08-26 00:00:16', '2025-08-26 00:00:16'),
(10, 202508266499, 3500.00, 1000.00, 2500.00, '2025-08-26', 2, '2025-08-26 00:00:16', '2025-08-26 00:00:16'),
(11, 202508269655, 2800.00, 900.00, 1900.00, '2025-08-26', 2, '2025-08-26 00:00:16', '2025-08-26 00:00:16'),
(12, 202508265171, 3000.00, 800.00, 2200.00, '2025-08-26', 2, '2025-08-26 09:37:57', '2025-08-26 09:37:57'),
(13, 202508263729, 2500.00, 1000.00, 1500.00, '2025-08-26', 2, '2025-08-26 09:38:08', '2025-08-26 09:38:08'),
(14, 202508264273, 2500.00, 1000.00, 1500.00, '2025-08-26', 2, '2025-08-26 10:13:53', '2025-08-26 10:13:53'),
(15, 202508266231, 2500.00, 1000.00, 1500.00, '2025-08-26', 2, '2025-08-26 11:17:07', '2025-08-26 11:17:07');

-- --------------------------------------------------------

--
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1 for active 0 for inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'upi', 1, '2025-07-24 12:27:58', '2025-07-24 12:27:58');

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `module_id` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `module_id`, `created_at`, `updated_at`) VALUES
(1, 'view_dashboard', 'web', '1', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(2, 'create_dashboard', 'web', '1', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(3, 'edit_dashboard', 'web', '1', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(4, 'delete_dashboard', 'web', '1', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(5, 'view_website_frontend', 'web', '2', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(6, 'create_website_frontend', 'web', '2', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(7, 'edit_website_frontend', 'web', '2', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(8, 'delete_website_frontend', 'web', '2', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(9, 'view_categories', 'web', '3', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(10, 'create_categories', 'web', '3', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(11, 'edit_categories', 'web', '3', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(12, 'delete_categories', 'web', '3', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(13, 'view_student', 'web', '4', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(14, 'create_student', 'web', '4', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(15, 'edit_student', 'web', '4', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(16, 'delete_student', 'web', '4', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(17, 'view_course', 'web', '5', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(18, 'create_course', 'web', '5', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(19, 'edit_course', 'web', '5', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(20, 'delete_course', 'web', '5', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(21, 'view_classes', 'web', '6', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(22, 'create_classes', 'web', '6', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(23, 'edit_classes', 'web', '6', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(24, 'delete_classes', 'web', '6', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(25, 'view_faculty', 'web', '7', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(26, 'create_faculty', 'web', '7', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(27, 'edit_faculty', 'web', '7', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(28, 'delete_faculty', 'web', '7', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(29, 'view_enrollment', 'web', '8', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(30, 'create_enrollment', 'web', '8', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(31, 'edit_enrollment', 'web', '8', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(32, 'delete_enrollment', 'web', '8', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(33, 'view_payment', 'web', '9', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(34, 'create_payment', 'web', '9', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(35, 'edit_payment', 'web', '9', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(36, 'delete_payment', 'web', '9', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(37, 'view_master', 'web', '10', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(38, 'create_master', 'web', '10', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(39, 'edit_master', 'web', '10', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(40, 'delete_master', 'web', '10', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(41, 'view_quiz', 'web', '11', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(42, 'create_quiz', 'web', '11', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(43, 'edit_quiz', 'web', '11', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(44, 'delete_quiz', 'web', '11', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(45, 'view_question', 'web', '12', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(46, 'create_question', 'web', '12', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(47, 'edit_question', 'web', '12', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(48, 'delete_question', 'web', '12', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(49, 'view_batch', 'web', '13', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(50, 'create_batch', 'web', '13', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(51, 'edit_batch', 'web', '13', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(52, 'delete_batch', 'web', '13', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(53, 'view_attendance', 'web', '14', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(54, 'create_attendance', 'web', '14', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(55, 'edit_attendance', 'web', '14', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(56, 'delete_attendance', 'web', '14', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(57, 'view_users', 'web', '15', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(58, 'create_users', 'web', '15', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(59, 'edit_modules', 'web', '15', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(60, 'delete_users', 'web', '15', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(61, 'view_assignment', 'web', '16', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(62, 'create_assignment', 'web', '16', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(63, 'edit_assignment', 'web', '16', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(64, 'delete_assignment', 'web', '16', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(65, 'view_permission', 'web', '17', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(66, 'create_permission', 'web', '17', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(67, 'edit_permission', 'web', '17', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(68, 'delete_permission', 'web', '17', '2025-08-10 01:48:00', '2025-08-10 01:48:00'),
(69, 'view_exam', 'web', '18', '2025-08-18 10:19:28', '2025-08-18 10:19:28'),
(70, 'create_exam', 'web', '18', '2025-08-18 10:19:28', '2025-08-18 10:19:28'),
(71, 'edit_exam', 'web', '18', '2025-08-18 10:19:28', '2025-08-18 10:19:28'),
(72, 'delete_exam', 'web', '18', '2025-08-18 10:19:28', '2025-08-18 10:19:28'),
(73, 'view_classroom', 'web', '19', '2025-08-18 10:20:25', '2025-08-18 10:20:25'),
(74, 'create_classroom', 'web', '19', '2025-08-18 10:20:25', '2025-08-18 10:20:25'),
(75, 'edit_classroom', 'web', '19', '2025-08-18 10:20:25', '2025-08-18 10:20:25'),
(76, 'delete_classroom', 'web', '19', '2025-08-18 10:20:25', '2025-08-18 10:20:25'),
(77, 'view_announcement', 'web', '20', '2025-08-18 10:21:11', '2025-08-18 10:21:11'),
(78, 'create_announcement', 'web', '20', '2025-08-18 10:21:11', '2025-08-18 10:21:11'),
(79, 'edit_announcement', 'web', '20', '2025-08-18 10:21:11', '2025-08-18 10:21:11'),
(80, 'delete_announcement', 'web', '20', '2025-08-18 10:21:11', '2025-08-18 10:21:11'),
(81, 'view_study_material', 'web', '21', '2025-08-18 10:21:53', '2025-08-18 10:21:53'),
(82, 'create_study_material', 'web', '21', '2025-08-18 10:21:53', '2025-08-18 10:21:53'),
(83, 'edit_study_material', 'web', '21', '2025-08-18 10:21:53', '2025-08-18 10:21:53'),
(84, 'delete_study_material', 'web', '21', '2025-08-18 10:21:53', '2025-08-19 11:18:27');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `professionals`
--

CREATE TABLE `professionals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL,
  `button` varchar(255) NOT NULL,
  `button_url` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `professionals`
--

INSERT INTO `professionals` (`id`, `title`, `description`, `button`, `button_url`, `created_at`, `updated_at`) VALUES
(3, 'Stay on Top of your professional game', 'Start your skill development journey today', 'Explore Programs', 'https://play.google.com', '2025-07-30 03:43:21', '2025-07-30 05:29:11');

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'multiple_choice',
  `text` text NOT NULL,
  `code_snippet` text DEFAULT NULL,
  `answer_explanation` text DEFAULT NULL,
  `more_info_link` varchar(255) DEFAULT NULL,
  `multiple_answers` tinyint(1) NOT NULL DEFAULT 0,
  `points` int(11) NOT NULL DEFAULT 1,
  `time_limit` int(11) DEFAULT NULL,
  `difficulty` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `type`, `text`, `code_snippet`, `answer_explanation`, `more_info_link`, `multiple_answers`, `points`, `time_limit`, `difficulty`, `created_at`, `updated_at`, `deleted_at`) VALUES
(169, 'fill_in_blanks', '___ is a statistical method used to examine the relationship between two continuous variables.', NULL, 'Correlation measures the strength and direction of the relationship between two continuous variables.', NULL, 0, 1, NULL, NULL, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(170, 'fill_in_blanks', 'In machine learning, ___ refers to the process of splitting data into training and testing sets.', NULL, 'Data partitioning involves dividing the dataset into separate training and testing subsets.', NULL, 0, 1, NULL, NULL, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(171, 'fill_in_blanks', '___ is a Python library commonly used for data manipulation and analysis.', NULL, 'Pandas is specifically designed for data manipulation and analysis in Python.', NULL, 0, 1, NULL, NULL, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(172, 'fill_in_blanks', 'The process of converting categorical data into numerical format is called ___.', NULL, 'Encoding transforms categorical variables into numerical representations for machine learning algorithms.', NULL, 0, 1, NULL, NULL, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(173, 'fill_in_blanks', '___ is a technique used to prevent overfitting by adding a penalty term to the loss function.', NULL, 'Regularization adds penalty terms to control model complexity and prevent overfitting.', NULL, 0, 1, NULL, NULL, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(174, 'fill_in_blanks', 'In data visualization, a ___ plot displays the distribution of data points across different categories.', NULL, 'Bar plots are used to show the distribution or frequency of data across categorical variables.', NULL, 0, 1, NULL, NULL, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(175, 'fill_in_blanks', '___ learning involves training models on labeled datasets to make predictions.', NULL, 'Supervised learning uses labeled training data to teach models how to make predictions.', NULL, 0, 1, NULL, NULL, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(176, 'fill_in_blanks', 'The ___ metric measures the proportion of correctly predicted instances out of the total instances.', NULL, 'Accuracy is the ratio of correct predictions to the total number of predictions made.', NULL, 0, 1, NULL, NULL, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(177, 'fill_in_blanks', '___ is the process of identifying and correcting errors and inconsistencies in datasets.', NULL, 'Data cleaning involves detecting and fixing errors, missing values, and inconsistencies in datasets.', NULL, 0, 1, NULL, NULL, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(178, 'fill_in_blanks', 'In statistics, ___ represents the middle value in a sorted dataset.', NULL, 'The median is the middle value when a dataset is arranged in ascending or descending order.', NULL, 0, 1, NULL, NULL, '2025-08-05 00:51:07', '2025-08-05 00:51:07', NULL),
(179, 'true_false', 'Data science involves using statistical methods to extract insights from data.', NULL, 'Data science fundamentally relies on statistical techniques to analyze data and derive meaningful insights.', NULL, 0, 1, NULL, NULL, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(180, 'true_false', 'Python is the only programming language used in data science.', NULL, 'While Python is widely used in data science, other languages like R, SQL, and Julia are also commonly used.', NULL, 0, 1, NULL, NULL, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(181, 'true_false', 'Machine learning is a subset of artificial intelligence that focuses on building systems that can learn from data.', NULL, 'Machine learning is indeed a core component of AI that enables systems to improve their performance through experience with data.', NULL, 0, 1, NULL, NULL, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(182, 'true_false', 'Data visualization is not an important part of the data science process.', NULL, 'Data visualization is crucial for understanding data patterns, communicating findings, and making data-driven decisions.', NULL, 0, 1, NULL, NULL, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL),
(183, 'true_false', 'Overfitting occurs when a machine learning model performs well on training data but poorly on new, unseen data.', NULL, 'Overfitting is a common problem where models become too specialized to training data and fail to generalize to new data.', NULL, 0, 1, NULL, NULL, '2025-08-06 00:03:16', '2025-08-06 00:03:16', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `question_quizzes`
--

CREATE TABLE `question_quizzes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `question_quizzes`
--

INSERT INTO `question_quizzes` (`id`, `question_id`, `quiz_id`, `created_at`, `updated_at`) VALUES
(32, 169, 3, NULL, NULL),
(33, 170, 3, NULL, NULL),
(34, 171, 3, NULL, NULL),
(35, 178, 3, NULL, NULL),
(36, 179, 3, NULL, NULL),
(37, 180, 3, NULL, NULL),
(38, 169, 4, NULL, NULL),
(39, 170, 4, NULL, NULL),
(40, 171, 4, NULL, NULL),
(41, 172, 4, NULL, NULL),
(42, 173, 4, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `quizzes`
--

CREATE TABLE `quizzes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `published` tinyint(1) NOT NULL DEFAULT 0,
  `public` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quizzes`
--

INSERT INTO `quizzes` (`id`, `title`, `slug`, `description`, `published`, `public`, `created_at`, `updated_at`, `deleted_at`) VALUES
(3, 'data-science', 'data-science-4409', NULL, 1, 1, '2025-08-18 07:06:22', '2025-08-18 07:06:22', NULL),
(4, 'Generative AI', 'generative-ai-4686', NULL, 1, 1, '2025-09-02 03:12:33', '2025-09-02 03:12:33', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `quiz_answers`
--

CREATE TABLE `quiz_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_result_id` bigint(20) UNSIGNED DEFAULT NULL,
  `question_id` bigint(20) UNSIGNED DEFAULT NULL,
  `option_id` bigint(20) UNSIGNED DEFAULT NULL,
  `correct` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quiz_answers`
--

INSERT INTO `quiz_answers` (`id`, `quiz_result_id`, `question_id`, `option_id`, `correct`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 169, 112, 0, '2025-08-05 05:54:58', '2025-08-05 05:54:58', NULL),
(2, 1, 170, 117, 0, '2025-08-05 05:54:58', '2025-08-05 05:54:58', NULL),
(3, 1, 171, 120, 0, '2025-08-05 05:54:58', '2025-08-05 05:54:58', NULL),
(4, 1, 172, 125, 0, '2025-08-05 05:54:58', '2025-08-05 05:54:58', NULL),
(5, 1, 173, 128, 0, '2025-08-05 05:54:58', '2025-08-05 05:54:58', NULL),
(6, 1, 174, 133, 0, '2025-08-05 05:54:58', '2025-08-05 05:54:58', NULL),
(7, 1, 175, 138, 0, '2025-08-05 05:54:58', '2025-08-05 05:54:58', NULL),
(8, 1, 176, 140, 0, '2025-08-05 05:54:58', '2025-08-05 05:54:58', NULL),
(9, 2, 169, 111, 0, '2025-08-05 06:01:09', '2025-08-05 06:01:09', NULL),
(10, 2, 170, 115, 0, '2025-08-05 06:01:09', '2025-08-05 06:01:09', NULL),
(11, 2, 171, NULL, 0, '2025-08-05 06:01:09', '2025-08-05 06:01:09', NULL),
(12, 2, 172, NULL, 0, '2025-08-05 06:01:09', '2025-08-05 06:01:09', NULL),
(13, 2, 173, NULL, 0, '2025-08-05 06:01:09', '2025-08-05 06:01:09', NULL),
(14, 2, 174, NULL, 0, '2025-08-05 06:01:10', '2025-08-05 06:01:10', NULL),
(15, 2, 175, NULL, 0, '2025-08-05 06:01:10', '2025-08-05 06:01:10', NULL),
(16, 2, 176, NULL, 0, '2025-08-05 06:01:10', '2025-08-05 06:01:10', NULL),
(17, 3, 169, 111, 0, '2025-08-05 06:05:33', '2025-08-05 06:05:33', NULL),
(18, 3, 170, NULL, 0, '2025-08-05 06:05:33', '2025-08-05 06:05:33', NULL),
(19, 3, 171, NULL, 0, '2025-08-05 06:05:33', '2025-08-05 06:05:33', NULL),
(20, 3, 172, NULL, 0, '2025-08-05 06:05:33', '2025-08-05 06:05:33', NULL),
(21, 3, 173, NULL, 0, '2025-08-05 06:05:33', '2025-08-05 06:05:33', NULL),
(22, 3, 174, NULL, 0, '2025-08-05 06:05:33', '2025-08-05 06:05:33', NULL),
(23, 3, 175, NULL, 0, '2025-08-05 06:05:33', '2025-08-05 06:05:33', NULL),
(24, 3, 176, NULL, 0, '2025-08-05 06:05:33', '2025-08-05 06:05:33', NULL),
(25, 4, 169, NULL, 0, '2025-08-05 06:11:01', '2025-08-05 06:11:01', NULL),
(26, 4, 170, NULL, 0, '2025-08-05 06:11:01', '2025-08-05 06:11:01', NULL),
(27, 4, 171, NULL, 0, '2025-08-05 06:11:01', '2025-08-05 06:11:01', NULL),
(28, 4, 172, NULL, 0, '2025-08-05 06:11:01', '2025-08-05 06:11:01', NULL),
(29, 4, 173, NULL, 0, '2025-08-05 06:11:01', '2025-08-05 06:11:01', NULL),
(30, 4, 174, NULL, 0, '2025-08-05 06:11:01', '2025-08-05 06:11:01', NULL),
(31, 4, 175, NULL, 0, '2025-08-05 06:11:01', '2025-08-05 06:11:01', NULL),
(32, 4, 176, NULL, 0, '2025-08-05 06:11:01', '2025-08-05 06:11:01', NULL),
(33, 5, 169, 111, 0, '2025-08-05 06:28:06', '2025-08-05 06:28:06', NULL),
(34, 5, 170, NULL, 0, '2025-08-05 06:28:06', '2025-08-05 06:28:06', NULL),
(35, 5, 171, 120, 0, '2025-08-05 06:28:06', '2025-08-05 06:28:06', NULL),
(36, 5, 172, NULL, 0, '2025-08-05 06:28:06', '2025-08-05 06:28:06', NULL),
(37, 5, 173, NULL, 0, '2025-08-05 06:28:06', '2025-08-05 06:28:06', NULL),
(38, 5, 174, NULL, 0, '2025-08-05 06:28:06', '2025-08-05 06:28:06', NULL),
(39, 5, 175, NULL, 0, '2025-08-05 06:28:06', '2025-08-05 06:28:06', NULL),
(40, 5, 176, NULL, 0, '2025-08-05 06:28:06', '2025-08-05 06:28:06', NULL),
(41, 6, 169, 111, 0, '2025-08-05 06:28:48', '2025-08-05 06:28:48', NULL),
(42, 6, 170, 115, 0, '2025-08-05 06:28:48', '2025-08-05 06:28:48', NULL),
(43, 6, 171, 119, 0, '2025-08-05 06:28:48', '2025-08-05 06:28:48', NULL),
(44, 6, 172, 123, 0, '2025-08-05 06:28:48', '2025-08-05 06:28:48', NULL),
(45, 6, 173, 127, 0, '2025-08-05 06:28:48', '2025-08-05 06:28:48', NULL),
(46, 6, 174, 131, 0, '2025-08-05 06:28:48', '2025-08-05 06:28:48', NULL),
(47, 6, 175, 135, 0, '2025-08-05 06:28:48', '2025-08-05 06:28:48', NULL),
(48, 6, 176, 139, 0, '2025-08-05 06:28:48', '2025-08-05 06:28:48', NULL),
(49, 9, 169, 111, 1, '2025-08-05 06:48:27', '2025-08-05 06:48:27', NULL),
(50, 9, 170, 115, 1, '2025-08-05 06:48:27', '2025-08-05 06:48:27', NULL),
(51, 9, 171, 119, 1, '2025-08-05 06:48:27', '2025-08-05 06:48:27', NULL),
(52, 9, 172, 123, 1, '2025-08-05 06:48:27', '2025-08-05 06:48:27', NULL),
(53, 9, 173, 127, 1, '2025-08-05 06:48:27', '2025-08-05 06:48:27', NULL),
(54, 9, 174, 131, 1, '2025-08-05 06:48:27', '2025-08-05 06:48:27', NULL),
(55, 9, 175, 135, 1, '2025-08-05 06:48:27', '2025-08-05 06:48:27', NULL),
(56, 9, 176, 139, 1, '2025-08-05 06:48:27', '2025-08-05 06:48:27', NULL),
(57, 10, 169, 111, 1, '2025-08-05 06:52:41', '2025-08-05 06:52:41', NULL),
(58, 10, 170, 115, 1, '2025-08-05 06:52:41', '2025-08-05 06:52:41', NULL),
(59, 10, 171, 119, 1, '2025-08-05 06:52:41', '2025-08-05 06:52:41', NULL),
(60, 10, 172, 123, 1, '2025-08-05 06:52:41', '2025-08-05 06:52:41', NULL),
(61, 10, 173, 127, 1, '2025-08-05 06:52:41', '2025-08-05 06:52:41', NULL),
(62, 10, 174, 131, 1, '2025-08-05 06:52:41', '2025-08-05 06:52:41', NULL),
(63, 10, 175, 135, 1, '2025-08-05 06:52:41', '2025-08-05 06:52:41', NULL),
(64, 10, 176, 139, 1, '2025-08-05 06:52:41', '2025-08-05 06:52:41', NULL),
(65, 11, 169, 114, 0, '2025-08-05 06:54:52', '2025-08-05 06:54:52', NULL),
(66, 11, 170, NULL, 0, '2025-08-05 06:54:52', '2025-08-05 06:54:52', NULL),
(67, 11, 171, 119, 1, '2025-08-05 06:54:52', '2025-08-05 06:54:52', NULL),
(68, 11, 172, 123, 1, '2025-08-05 06:54:52', '2025-08-05 06:54:52', NULL),
(69, 11, 173, 127, 1, '2025-08-05 06:54:52', '2025-08-05 06:54:52', NULL),
(70, 11, 174, 131, 1, '2025-08-05 06:54:52', '2025-08-05 06:54:52', NULL),
(71, 11, 175, 138, 0, '2025-08-05 06:54:52', '2025-08-05 06:54:52', NULL),
(72, 11, 176, 141, 0, '2025-08-05 06:54:52', '2025-08-05 06:54:52', NULL),
(73, 12, 169, 111, 1, '2025-08-05 07:01:23', '2025-08-05 07:01:23', NULL),
(74, 12, 170, 116, 0, '2025-08-05 07:01:23', '2025-08-05 07:01:23', NULL),
(75, 12, 171, 119, 1, '2025-08-05 07:01:23', '2025-08-05 07:01:23', NULL),
(76, 12, 172, NULL, 0, '2025-08-05 07:01:23', '2025-08-05 07:01:23', NULL),
(77, 12, 173, 128, 0, '2025-08-05 07:01:23', '2025-08-05 07:01:23', NULL),
(78, 12, 174, 131, 1, '2025-08-05 07:01:23', '2025-08-05 07:01:23', NULL),
(79, 12, 175, 135, 1, '2025-08-05 07:01:23', '2025-08-05 07:01:23', NULL),
(80, 12, 176, 141, 0, '2025-08-05 07:01:23', '2025-08-05 07:01:23', NULL),
(81, 13, 169, NULL, 0, '2025-08-05 07:06:02', '2025-08-05 07:06:02', NULL),
(82, 13, 170, NULL, 0, '2025-08-05 07:06:02', '2025-08-05 07:06:02', NULL),
(83, 13, 171, 119, 1, '2025-08-05 07:06:02', '2025-08-05 07:06:02', NULL),
(84, 13, 172, NULL, 0, '2025-08-05 07:06:02', '2025-08-05 07:06:02', NULL),
(85, 13, 173, NULL, 0, '2025-08-05 07:06:02', '2025-08-05 07:06:02', NULL),
(86, 13, 174, NULL, 0, '2025-08-05 07:06:02', '2025-08-05 07:06:02', NULL),
(87, 13, 175, NULL, 0, '2025-08-05 07:06:02', '2025-08-05 07:06:02', NULL),
(88, 13, 176, NULL, 0, '2025-08-05 07:06:02', '2025-08-05 07:06:02', NULL),
(89, 14, 169, 111, 1, '2025-08-05 23:28:00', '2025-08-05 23:28:00', NULL),
(90, 14, 170, 116, 0, '2025-08-05 23:28:00', '2025-08-05 23:28:00', NULL),
(91, 14, 171, 121, 0, '2025-08-05 23:28:00', '2025-08-05 23:28:00', NULL),
(92, 14, 172, 124, 0, '2025-08-05 23:28:00', '2025-08-05 23:28:00', NULL),
(93, 14, 173, 127, 1, '2025-08-05 23:28:00', '2025-08-05 23:28:00', NULL),
(94, 14, 174, 132, 0, '2025-08-05 23:28:00', '2025-08-05 23:28:00', NULL),
(95, 14, 175, 138, 0, '2025-08-05 23:28:00', '2025-08-05 23:28:00', NULL),
(96, 14, 176, 141, 0, '2025-08-05 23:28:00', '2025-08-05 23:28:00', NULL),
(97, 15, 169, 113, 0, '2025-08-05 23:28:48', '2025-08-05 23:28:48', NULL),
(98, 15, 170, 117, 0, '2025-08-05 23:28:48', '2025-08-05 23:28:48', NULL),
(99, 15, 171, 122, 0, '2025-08-05 23:28:48', '2025-08-05 23:28:48', NULL),
(100, 15, 172, 126, 0, '2025-08-05 23:28:48', '2025-08-05 23:28:48', NULL),
(101, 15, 173, 130, 0, '2025-08-05 23:28:48', '2025-08-05 23:28:48', NULL),
(102, 15, 174, 132, 0, '2025-08-05 23:28:48', '2025-08-05 23:28:48', NULL),
(103, 15, 175, 138, 0, '2025-08-05 23:28:48', '2025-08-05 23:28:48', NULL),
(104, 15, 176, 141, 0, '2025-08-05 23:28:48', '2025-08-05 23:28:48', NULL),
(105, 16, 169, 112, 0, '2025-08-05 23:29:33', '2025-08-05 23:29:33', NULL),
(106, 16, 170, 115, 1, '2025-08-05 23:29:33', '2025-08-05 23:29:33', NULL),
(107, 16, 171, 119, 1, '2025-08-05 23:29:33', '2025-08-05 23:29:33', NULL),
(108, 16, 172, 125, 0, '2025-08-05 23:29:33', '2025-08-05 23:29:33', NULL),
(109, 16, 173, 128, 0, '2025-08-05 23:29:33', '2025-08-05 23:29:33', NULL),
(110, 16, 174, 133, 0, '2025-08-05 23:29:33', '2025-08-05 23:29:33', NULL),
(111, 16, 175, 136, 0, '2025-08-05 23:29:33', '2025-08-05 23:29:33', NULL),
(112, 16, 176, 140, 0, '2025-08-05 23:29:33', '2025-08-05 23:29:33', NULL),
(113, 17, 169, 112, 0, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(114, 17, 170, 117, 0, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(115, 17, 171, 119, 1, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(116, 17, 172, 124, 0, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(117, 17, 173, 130, 0, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(118, 17, 174, 132, 0, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(119, 17, 175, 135, 1, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(120, 17, 176, 140, 0, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(121, 17, 179, 152, 0, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(122, 17, 180, 153, 0, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(123, 17, 181, 155, 1, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(124, 17, 182, 157, 0, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(125, 17, 183, 160, 0, '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(126, 18, 169, 112, 0, '2025-08-06 02:00:31', '2025-08-06 02:00:31', NULL),
(127, 18, 170, 117, 0, '2025-08-06 02:00:31', '2025-08-06 02:00:31', NULL),
(128, 18, 171, 119, 1, '2025-08-06 02:00:31', '2025-08-06 02:00:31', NULL),
(129, 18, 172, 126, 0, '2025-08-06 02:00:31', '2025-08-06 02:00:31', NULL),
(130, 18, 173, 128, 0, '2025-08-06 02:00:31', '2025-08-06 02:00:31', NULL),
(131, 18, 174, 131, 1, '2025-08-06 02:00:31', '2025-08-06 02:00:31', NULL),
(132, 18, 175, 135, 1, '2025-08-06 02:00:31', '2025-08-06 02:00:31', NULL),
(133, 18, 176, 139, 1, '2025-08-06 02:00:31', '2025-08-06 02:00:31', NULL),
(134, 18, 179, 152, 0, '2025-08-06 02:00:31', '2025-08-06 02:00:31', NULL),
(135, 18, 180, 154, 1, '2025-08-06 02:00:31', '2025-08-06 02:00:31', NULL),
(136, 18, 181, 156, 0, '2025-08-06 02:00:31', '2025-08-06 02:00:31', NULL),
(137, 18, 182, 158, 1, '2025-08-06 02:00:31', '2025-08-06 02:00:31', NULL),
(138, 18, 183, 160, 0, '2025-08-06 02:00:32', '2025-08-06 02:00:32', NULL),
(139, 19, 169, 111, 1, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(140, 19, 170, 116, 0, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(141, 19, 171, 119, 1, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(142, 19, 172, 126, 0, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(143, 19, 173, 130, 0, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(144, 19, 174, NULL, 0, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(145, 19, 175, 137, 0, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(146, 19, 176, 140, 0, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(147, 19, 179, 151, 1, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(148, 19, 180, NULL, 0, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(149, 19, 181, 156, 0, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(150, 19, 182, 157, 0, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(151, 19, 183, 160, 0, '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(152, 20, 169, 112, 0, '2025-08-18 07:13:47', '2025-08-18 07:13:47', NULL),
(153, 20, 170, 117, 0, '2025-08-18 07:13:48', '2025-08-18 07:13:48', NULL),
(154, 20, 171, 119, 1, '2025-08-18 07:13:48', '2025-08-18 07:13:48', NULL),
(155, 20, 178, 148, 0, '2025-08-18 07:13:48', '2025-08-18 07:13:48', NULL),
(156, 20, 179, 152, 0, '2025-08-18 07:13:48', '2025-08-18 07:13:48', NULL),
(157, 20, 180, 153, 0, '2025-08-18 07:13:48', '2025-08-18 07:13:48', NULL),
(158, 21, 169, 113, 0, '2025-08-19 23:19:32', '2025-08-19 23:19:32', NULL),
(159, 21, 170, 115, 1, '2025-08-19 23:19:32', '2025-08-19 23:19:32', NULL),
(160, 21, 171, 119, 1, '2025-08-19 23:19:32', '2025-08-19 23:19:32', NULL),
(161, 21, 178, 149, 0, '2025-08-19 23:19:32', '2025-08-19 23:19:32', NULL),
(162, 21, 179, 151, 1, '2025-08-19 23:19:32', '2025-08-19 23:19:32', NULL),
(163, 21, 180, 153, 0, '2025-08-19 23:19:32', '2025-08-19 23:19:32', NULL),
(164, 22, 169, 113, 0, '2025-08-19 23:22:22', '2025-08-19 23:22:22', NULL),
(165, 22, 170, 115, 1, '2025-08-19 23:22:22', '2025-08-19 23:22:22', NULL),
(166, 22, 171, 122, 0, '2025-08-19 23:22:22', '2025-08-19 23:22:22', NULL),
(167, 22, 178, 148, 0, '2025-08-19 23:22:22', '2025-08-19 23:22:22', NULL),
(168, 22, 179, 151, 1, '2025-08-19 23:22:22', '2025-08-19 23:22:22', NULL),
(169, 22, 180, 154, 1, '2025-08-19 23:22:22', '2025-08-19 23:22:22', NULL),
(170, 23, 169, NULL, 0, '2025-09-02 04:15:50', '2025-09-02 04:15:50', NULL),
(171, 23, 170, NULL, 0, '2025-09-02 04:15:50', '2025-09-02 04:15:50', NULL),
(172, 23, 171, NULL, 0, '2025-09-02 04:15:50', '2025-09-02 04:15:50', NULL),
(173, 23, 172, NULL, 0, '2025-09-02 04:15:50', '2025-09-02 04:15:50', NULL),
(174, 23, 173, NULL, 0, '2025-09-02 04:15:50', '2025-09-02 04:15:50', NULL),
(175, 24, 169, 114, 0, '2025-09-02 04:18:45', '2025-09-02 04:18:45', NULL),
(176, 24, 170, 116, 0, '2025-09-02 04:18:45', '2025-09-02 04:18:45', NULL),
(177, 24, 171, 120, 0, '2025-09-02 04:18:45', '2025-09-02 04:18:45', NULL),
(178, 24, 172, 125, 0, '2025-09-02 04:18:45', '2025-09-02 04:18:45', NULL),
(179, 24, 173, 130, 0, '2025-09-02 04:18:45', '2025-09-02 04:18:45', NULL),
(180, 25, 169, 114, 0, '2025-09-02 04:23:14', '2025-09-02 04:23:14', NULL),
(181, 25, 170, 116, 0, '2025-09-02 04:23:14', '2025-09-02 04:23:14', NULL),
(182, 25, 171, 120, 0, '2025-09-02 04:23:14', '2025-09-02 04:23:14', NULL),
(183, 25, 172, 125, 0, '2025-09-02 04:23:14', '2025-09-02 04:23:14', NULL),
(184, 25, 173, 130, 0, '2025-09-02 04:23:14', '2025-09-02 04:23:14', NULL),
(185, 26, 169, 114, 0, '2025-09-02 04:29:14', '2025-09-02 04:29:14', NULL),
(186, 26, 170, 116, 0, '2025-09-02 04:29:14', '2025-09-02 04:29:14', NULL),
(187, 26, 171, 120, 0, '2025-09-02 04:29:14', '2025-09-02 04:29:14', NULL),
(188, 26, 172, 125, 0, '2025-09-02 04:29:14', '2025-09-02 04:29:14', NULL),
(189, 26, 173, 130, 0, '2025-09-02 04:29:14', '2025-09-02 04:29:14', NULL),
(190, 27, 169, 114, 0, '2025-09-02 04:38:01', '2025-09-02 04:38:01', NULL),
(191, 27, 170, 116, 0, '2025-09-02 04:38:01', '2025-09-02 04:38:01', NULL),
(192, 27, 171, 120, 0, '2025-09-02 04:38:01', '2025-09-02 04:38:01', NULL),
(193, 27, 172, 125, 0, '2025-09-02 04:38:01', '2025-09-02 04:38:01', NULL),
(194, 27, 173, 130, 0, '2025-09-02 04:38:01', '2025-09-02 04:38:01', NULL),
(195, 28, 169, 111, 1, '2025-09-02 04:41:31', '2025-09-02 04:41:31', NULL),
(196, 28, 170, 115, 1, '2025-09-02 04:41:31', '2025-09-02 04:41:31', NULL),
(197, 28, 171, 119, 1, '2025-09-02 04:41:31', '2025-09-02 04:41:31', NULL),
(198, 28, 172, 124, 0, '2025-09-02 04:41:31', '2025-09-02 04:41:31', NULL),
(199, 28, 173, 128, 0, '2025-09-02 04:41:31', '2025-09-02 04:41:31', NULL),
(200, 29, 169, NULL, 0, '2025-09-02 05:12:50', '2025-09-02 05:12:50', NULL),
(201, 29, 170, NULL, 0, '2025-09-02 05:12:50', '2025-09-02 05:12:50', NULL),
(202, 29, 171, NULL, 0, '2025-09-02 05:12:50', '2025-09-02 05:12:50', NULL),
(203, 29, 172, NULL, 0, '2025-09-02 05:12:50', '2025-09-02 05:12:50', NULL),
(204, 29, 173, NULL, 0, '2025-09-02 05:12:50', '2025-09-02 05:12:50', NULL),
(205, 30, 169, NULL, 0, '2025-09-02 05:16:49', '2025-09-02 05:16:49', NULL),
(206, 30, 170, NULL, 0, '2025-09-02 05:16:49', '2025-09-02 05:16:49', NULL),
(207, 30, 171, NULL, 0, '2025-09-02 05:16:49', '2025-09-02 05:16:49', NULL),
(208, 30, 172, NULL, 0, '2025-09-02 05:16:49', '2025-09-02 05:16:49', NULL),
(209, 30, 173, NULL, 0, '2025-09-02 05:16:49', '2025-09-02 05:16:49', NULL),
(210, 31, 169, NULL, 0, '2025-09-02 05:20:05', '2025-09-02 05:20:05', NULL),
(211, 31, 170, NULL, 0, '2025-09-02 05:20:05', '2025-09-02 05:20:05', NULL),
(212, 31, 171, NULL, 0, '2025-09-02 05:20:05', '2025-09-02 05:20:05', NULL),
(213, 31, 172, NULL, 0, '2025-09-02 05:20:05', '2025-09-02 05:20:05', NULL),
(214, 31, 173, NULL, 0, '2025-09-02 05:20:05', '2025-09-02 05:20:05', NULL),
(215, 32, 169, NULL, 0, '2025-09-02 05:21:13', '2025-09-02 05:21:13', NULL),
(216, 32, 170, NULL, 0, '2025-09-02 05:21:13', '2025-09-02 05:21:13', NULL),
(217, 32, 171, NULL, 0, '2025-09-02 05:21:13', '2025-09-02 05:21:13', NULL),
(218, 32, 172, NULL, 0, '2025-09-02 05:21:13', '2025-09-02 05:21:13', NULL),
(219, 32, 173, NULL, 0, '2025-09-02 05:21:13', '2025-09-02 05:21:13', NULL),
(220, 43, 169, 112, 0, '2025-09-03 04:36:27', '2025-09-03 04:36:27', NULL),
(221, 43, 170, 117, 0, '2025-09-03 04:36:27', '2025-09-03 04:36:27', NULL),
(222, 43, 171, 119, 1, '2025-09-03 04:36:27', '2025-09-03 04:36:27', NULL),
(223, 43, 172, 124, 0, '2025-09-03 04:36:27', '2025-09-03 04:36:27', NULL),
(224, 43, 173, 130, 0, '2025-09-03 04:36:27', '2025-09-03 04:36:27', NULL),
(225, 44, 169, 111, 1, '2025-09-03 04:48:25', '2025-09-03 04:48:25', NULL),
(226, 44, 170, 115, 1, '2025-09-03 04:48:25', '2025-09-03 04:48:25', NULL),
(227, 44, 171, 119, 1, '2025-09-03 04:48:25', '2025-09-03 04:48:25', NULL),
(228, 44, 172, 125, 0, '2025-09-03 04:48:25', '2025-09-03 04:48:25', NULL),
(229, 44, 173, 129, 0, '2025-09-03 04:48:25', '2025-09-03 04:48:25', NULL),
(230, 63, 169, 114, 0, '2025-09-03 08:47:17', '2025-09-03 08:47:17', NULL),
(231, 63, 170, 116, 0, '2025-09-03 08:47:17', '2025-09-03 08:47:17', NULL),
(232, 63, 171, NULL, 0, '2025-09-03 08:47:17', '2025-09-03 08:47:17', NULL),
(233, 63, 172, 125, 0, '2025-09-03 08:47:17', '2025-09-03 08:47:17', NULL),
(234, 63, 173, 130, 0, '2025-09-03 08:47:17', '2025-09-03 08:47:17', NULL),
(235, 73, 169, 113, 0, '2025-09-08 04:21:00', '2025-09-08 04:21:00', NULL),
(236, 73, 170, 118, 0, '2025-09-08 04:21:00', '2025-09-08 04:21:00', NULL),
(237, 73, 171, 120, 0, '2025-09-08 04:21:00', '2025-09-08 04:21:00', NULL),
(238, 73, 172, 125, 0, '2025-09-08 04:21:00', '2025-09-08 04:21:00', NULL),
(239, 73, 173, 128, 0, '2025-09-08 04:21:00', '2025-09-08 04:21:00', NULL),
(240, 74, 169, 112, 0, '2025-09-08 04:53:01', '2025-09-08 04:53:01', NULL),
(241, 74, 170, 115, 0, '2025-09-08 04:53:01', '2025-09-08 04:53:01', NULL),
(242, 74, 171, 122, 0, '2025-09-08 04:53:01', '2025-09-08 04:53:01', NULL),
(243, 74, 172, 126, 0, '2025-09-08 04:53:01', '2025-09-08 04:53:01', NULL),
(244, 74, 173, 129, 0, '2025-09-08 04:53:01', '2025-09-08 04:53:01', NULL),
(245, 75, 169, 111, 0, '2025-09-08 04:57:48', '2025-09-08 04:57:48', NULL),
(246, 75, 170, 118, 0, '2025-09-08 04:57:48', '2025-09-08 04:57:48', NULL),
(247, 75, 171, 120, 0, '2025-09-08 04:57:48', '2025-09-08 04:57:48', NULL),
(248, 75, 172, 126, 0, '2025-09-08 04:57:48', '2025-09-08 04:57:48', NULL),
(249, 75, 173, 129, 0, '2025-09-08 04:57:48', '2025-09-08 04:57:48', NULL),
(250, 76, 169, 111, 0, '2025-09-08 04:59:27', '2025-09-08 04:59:27', NULL),
(251, 76, 170, 115, 0, '2025-09-08 04:59:27', '2025-09-08 04:59:27', NULL),
(252, 76, 171, 120, 0, '2025-09-08 04:59:27', '2025-09-08 04:59:27', NULL),
(253, 76, 172, 125, 0, '2025-09-08 04:59:27', '2025-09-08 04:59:27', NULL),
(254, 76, 173, 128, 0, '2025-09-08 04:59:27', '2025-09-08 04:59:27', NULL),
(255, 77, 169, 114, 0, '2025-09-08 05:15:59', '2025-09-08 05:15:59', NULL),
(256, 77, 170, 118, 0, '2025-09-08 05:15:59', '2025-09-08 05:15:59', NULL),
(257, 77, 171, 122, 0, '2025-09-08 05:15:59', '2025-09-08 05:15:59', NULL),
(258, 77, 172, 126, 0, '2025-09-08 05:15:59', '2025-09-08 05:15:59', NULL),
(259, 77, 173, 129, 0, '2025-09-08 05:15:59', '2025-09-08 05:15:59', NULL),
(260, 78, 169, 112, 0, '2025-09-08 07:12:18', '2025-09-08 07:12:18', NULL),
(261, 78, 170, 115, 0, '2025-09-08 07:12:18', '2025-09-08 07:12:18', NULL),
(262, 78, 171, 122, 0, '2025-09-08 07:12:18', '2025-09-08 07:12:18', NULL),
(263, 78, 172, 125, 0, '2025-09-08 07:12:18', '2025-09-08 07:12:18', NULL),
(264, 78, 173, 130, 0, '2025-09-08 07:12:18', '2025-09-08 07:12:18', NULL),
(265, 79, 169, 113, 0, '2025-09-09 04:25:02', '2025-09-09 04:25:02', NULL),
(266, 79, 170, 118, 0, '2025-09-09 04:25:02', '2025-09-09 04:25:02', NULL),
(267, 79, 171, 122, 0, '2025-09-09 04:25:02', '2025-09-09 04:25:02', NULL),
(268, 79, 172, 126, 0, '2025-09-09 04:25:02', '2025-09-09 04:25:02', NULL),
(269, 79, 173, 130, 0, '2025-09-09 04:25:02', '2025-09-09 04:25:02', NULL),
(270, 80, 169, 113, 0, '2025-09-11 07:49:46', '2025-09-11 07:49:46', NULL),
(271, 80, 170, 117, 0, '2025-09-11 07:49:46', '2025-09-11 07:49:46', NULL),
(272, 80, 171, 119, 0, '2025-09-11 07:49:46', '2025-09-11 07:49:46', NULL),
(273, 80, 172, 123, 0, '2025-09-11 07:49:46', '2025-09-11 07:49:46', NULL),
(274, 80, 173, 130, 0, '2025-09-11 07:49:46', '2025-09-11 07:49:46', NULL),
(275, 81, 169, 112, 0, '2025-09-15 00:25:51', '2025-09-15 00:25:51', NULL),
(276, 81, 170, 118, 0, '2025-09-15 00:25:51', '2025-09-15 00:25:51', NULL),
(277, 81, 171, 121, 0, '2025-09-15 00:25:51', '2025-09-15 00:25:51', NULL),
(278, 81, 172, 124, 0, '2025-09-15 00:25:52', '2025-09-15 00:25:52', NULL),
(279, 81, 173, 128, 0, '2025-09-15 00:25:52', '2025-09-15 00:25:52', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `quiz_results`
--

CREATE TABLE `quiz_results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quiz_id` bigint(20) UNSIGNED DEFAULT NULL,
  `score` int(11) DEFAULT NULL,
  `time_spent` int(11) DEFAULT NULL COMMENT 'time in seconds',
  `ip_address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quiz_results`
--

INSERT INTO `quiz_results` (`id`, `user_id`, `quiz_id`, `score`, `time_spent`, `ip_address`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, NULL, 2, 0, 0, '127.0.0.1', '2025-08-05 05:54:58', '2025-08-05 05:54:58', NULL),
(2, NULL, 2, 0, 0, '127.0.0.1', '2025-08-05 06:01:09', '2025-08-05 06:01:09', NULL),
(3, NULL, 2, 0, 0, '127.0.0.1', '2025-08-05 06:05:33', '2025-08-05 06:05:33', NULL),
(4, NULL, 2, 0, 0, '127.0.0.1', '2025-08-05 06:11:01', '2025-08-05 06:11:01', NULL),
(5, 1, 2, 0, 0, '127.0.0.1', '2025-08-05 06:28:06', '2025-08-05 06:28:06', NULL),
(6, 1, 2, 0, 0, '127.0.0.1', '2025-08-05 06:28:48', '2025-08-05 06:28:48', NULL),
(7, 1, 2, 0, 0, '127.0.0.1', '2025-08-05 06:47:01', '2025-08-05 06:47:01', NULL),
(8, 1, 2, 0, 0, '127.0.0.1', '2025-08-05 06:48:09', '2025-08-05 06:48:09', NULL),
(9, 1, 2, 8, 0, '127.0.0.1', '2025-08-05 06:48:27', '2025-08-05 06:48:27', NULL),
(10, 1, 2, 8, 0, '127.0.0.1', '2025-08-05 06:52:41', '2025-08-05 06:52:41', NULL),
(11, 1, 2, 4, 0, '127.0.0.1', '2025-08-05 06:54:52', '2025-08-05 06:54:52', NULL),
(12, 1, 2, 4, 0, '127.0.0.1', '2025-08-05 07:01:23', '2025-08-05 07:01:23', NULL),
(13, 1, 2, 1, 36, '127.0.0.1', '2025-08-05 07:06:02', '2025-08-05 07:06:02', NULL),
(14, 1, 2, 2, 29, '127.0.0.1', '2025-08-05 23:28:00', '2025-08-05 23:28:00', NULL),
(15, 1, 2, 0, 24, '127.0.0.1', '2025-08-05 23:28:48', '2025-08-05 23:28:48', NULL),
(16, 1, 2, 2, 16, '127.0.0.1', '2025-08-05 23:29:33', '2025-08-05 23:29:33', NULL),
(17, 1, 2, 3, 33, '127.0.0.1', '2025-08-06 00:11:50', '2025-08-06 00:11:50', NULL),
(18, 1, 2, 6, 31, '127.0.0.1', '2025-08-06 02:00:31', '2025-08-06 02:00:32', NULL),
(19, 1, 2, 3, 31, '127.0.0.1', '2025-08-06 03:34:49', '2025-08-06 03:34:49', NULL),
(20, 5, 3, 1, 16, '127.0.0.1', '2025-08-18 07:13:47', '2025-08-18 07:13:48', NULL),
(21, 1, 3, 3, 29, '127.0.0.1', '2025-08-19 23:19:32', '2025-08-19 23:19:32', NULL),
(22, 1, 3, 3, 23, '127.0.0.1', '2025-08-19 23:22:22', '2025-08-19 23:22:22', NULL),
(23, 11, 4, 0, 9, '127.0.0.1', '2025-09-02 04:15:50', '2025-09-02 04:15:50', NULL),
(24, 11, 4, 0, 91, '127.0.0.1', '2025-09-02 04:18:45', '2025-09-02 04:18:45', NULL),
(25, 11, 4, 0, 296, '127.0.0.1', '2025-09-02 04:23:14', '2025-09-02 04:23:14', NULL),
(26, 11, 4, 0, 547, '127.0.0.1', '2025-09-02 04:29:14', '2025-09-02 04:29:14', NULL),
(27, 11, 4, 0, 552, '127.0.0.1', '2025-09-02 04:38:01', '2025-09-02 04:38:01', NULL),
(28, 11, 4, 3, 28, '127.0.0.1', '2025-09-02 04:41:31', '2025-09-02 04:41:31', NULL),
(29, 16, 4, 0, 4, '127.0.0.1', '2025-09-02 05:12:50', '2025-09-02 05:12:50', NULL),
(30, 16, 4, 0, 4, '127.0.0.1', '2025-09-02 05:16:49', '2025-09-02 05:16:49', NULL),
(31, 16, 4, 0, 5, '127.0.0.1', '2025-09-02 05:20:05', '2025-09-02 05:20:05', NULL),
(32, 16, 4, 0, 2, '127.0.0.1', '2025-09-02 05:21:13', '2025-09-02 05:21:13', NULL),
(33, 11, 4, 0, 15, NULL, '2025-09-03 00:32:07', '2025-09-03 00:32:07', NULL),
(34, 11, 4, 0, 59, NULL, '2025-09-03 00:34:05', '2025-09-03 00:34:05', NULL),
(35, 11, 4, 0, 98, NULL, '2025-09-03 01:21:34', '2025-09-03 01:21:34', NULL),
(36, 11, 4, 0, 17, NULL, '2025-09-03 01:26:55', '2025-09-03 01:26:55', NULL),
(37, 11, 4, 0, 20, NULL, '2025-09-03 01:30:10', '2025-09-03 01:30:10', NULL),
(38, 11, 4, 0, 24, NULL, '2025-09-03 01:34:29', '2025-09-03 01:34:29', NULL),
(39, 11, 4, 0, 18, NULL, '2025-09-03 01:40:39', '2025-09-03 01:40:39', NULL),
(40, 11, 4, 0, 20, NULL, '2025-09-03 01:44:54', '2025-09-03 01:44:54', NULL),
(41, 11, 4, 0, 27, NULL, '2025-09-03 04:05:19', '2025-09-03 04:05:19', NULL),
(42, 11, 4, 0, 49, NULL, '2025-09-03 04:15:46', '2025-09-03 04:15:46', NULL),
(43, 1, 4, 1, 25, '127.0.0.1', '2025-09-03 04:36:27', '2025-09-03 04:36:27', NULL),
(44, 1, 4, 3, 17, '127.0.0.1', '2025-09-03 04:48:25', '2025-09-03 04:48:25', NULL),
(45, 11, 4, 0, 16, NULL, '2025-09-03 06:11:19', '2025-09-03 06:11:19', NULL),
(46, 11, 4, 0, 23, NULL, '2025-09-03 06:19:06', '2025-09-03 06:19:06', NULL),
(47, 11, 4, 0, 14, NULL, '2025-09-03 07:08:10', '2025-09-03 07:08:10', NULL),
(48, 11, 4, 0, 13, NULL, '2025-09-03 07:08:53', '2025-09-03 07:08:53', NULL),
(49, 11, 4, 0, 13, NULL, '2025-09-03 07:10:17', '2025-09-03 07:10:17', NULL),
(50, 11, 4, 0, 16, NULL, '2025-09-03 07:12:10', '2025-09-03 07:12:10', NULL),
(51, 11, 4, 0, 28, NULL, '2025-09-03 07:17:35', '2025-09-03 07:17:35', NULL),
(52, 11, 4, 0, 19, NULL, '2025-09-03 07:22:00', '2025-09-03 07:22:00', NULL),
(53, 11, 4, 0, 19, NULL, '2025-09-03 07:23:40', '2025-09-03 07:23:40', NULL),
(54, 11, 4, 0, 60, NULL, '2025-09-03 07:26:20', '2025-09-03 07:26:20', NULL),
(55, 11, 4, 0, 17, NULL, '2025-09-03 07:27:33', '2025-09-03 07:27:33', NULL),
(56, 11, 4, 0, 29, NULL, '2025-09-03 07:36:11', '2025-09-03 07:36:11', NULL),
(57, 11, 4, 0, 14, NULL, '2025-09-03 07:49:23', '2025-09-03 07:49:23', NULL),
(58, 11, 4, 0, 26, NULL, '2025-09-03 07:59:10', '2025-09-03 07:59:10', NULL),
(59, 11, 4, 0, 34, NULL, '2025-09-03 08:07:23', '2025-09-03 08:07:23', NULL),
(60, 11, 4, 0, 23, NULL, '2025-09-03 08:08:14', '2025-09-03 08:08:14', NULL),
(61, 11, 4, 0, 28, NULL, '2025-09-03 08:15:35', '2025-09-03 08:15:35', NULL),
(62, 11, 4, 0, 22, NULL, '2025-09-03 08:30:50', '2025-09-03 08:30:50', NULL),
(63, 1, 4, 0, 19, '127.0.0.1', '2025-09-03 08:47:17', '2025-09-03 08:47:17', NULL),
(64, 11, 4, 0, 18, NULL, '2025-09-03 09:00:55', '2025-09-03 09:00:55', NULL),
(65, 11, 4, 0, 14, NULL, '2025-09-03 09:02:21', '2025-09-03 09:02:21', NULL),
(66, 11, 4, 0, 16, NULL, '2025-09-03 09:26:46', '2025-09-03 09:26:46', NULL),
(67, 11, 4, 0, 28, NULL, '2025-09-03 09:26:58', '2025-09-03 09:26:58', NULL),
(68, 11, 4, 0, 90, NULL, '2025-09-03 09:28:00', '2025-09-03 09:28:00', NULL),
(69, 11, 4, 0, 14, NULL, '2025-09-03 23:27:55', '2025-09-03 23:27:55', NULL),
(70, 11, 4, 0, 31, NULL, '2025-09-05 04:02:36', '2025-09-05 04:02:36', NULL),
(71, 11, 4, 0, 14, NULL, '2025-09-07 23:38:36', '2025-09-07 23:38:36', NULL),
(72, 11, 4, 0, 20, NULL, '2025-09-07 23:39:54', '2025-09-07 23:39:54', NULL),
(73, 11, 4, 0, 95, NULL, '2025-09-08 04:21:00', '2025-09-08 04:21:00', NULL),
(74, 11, 4, 0, 14, NULL, '2025-09-08 04:53:01', '2025-09-08 04:53:01', NULL),
(75, 11, 4, 0, 17, NULL, '2025-09-08 04:57:48', '2025-09-08 04:57:48', NULL),
(76, 11, 4, 0, 22, NULL, '2025-09-08 04:59:27', '2025-09-08 04:59:27', NULL),
(77, 11, 4, 0, 16, NULL, '2025-09-08 05:15:59', '2025-09-08 05:15:59', NULL),
(78, 13, 4, 0, 14, NULL, '2025-09-08 07:12:18', '2025-09-08 07:12:18', NULL),
(79, 11, 4, 0, 14, NULL, '2025-09-09 04:25:02', '2025-09-09 04:25:02', NULL),
(80, 11, 4, 0, 20, NULL, '2025-09-11 07:49:46', '2025-09-11 07:49:46', NULL),
(81, 1, 4, 0, 15, '127.0.0.1', '2025-09-15 00:25:51', '2025-09-15 00:25:51', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `razorpay_payments`
--

CREATE TABLE `razorpay_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `center_id` bigint(20) UNSIGNED DEFAULT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` varchar(255) NOT NULL,
  `payment_id` varchar(255) DEFAULT NULL,
  `signature` varchar(255) DEFAULT NULL,
  `token_amount` int(11) NOT NULL COMMENT 'in paise',
  `currency` varchar(10) NOT NULL DEFAULT 'INR',
  `status` enum('created','paid','failed') NOT NULL DEFAULT 'created',
  `method` varchar(255) DEFAULT NULL,
  `raw` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`raw`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `razorpay_payments`
--

INSERT INTO `razorpay_payments` (`id`, `student_id`, `center_id`, `course_id`, `order_id`, `payment_id`, `signature`, `token_amount`, `currency`, `status`, `method`, `raw`, `created_at`, `updated_at`) VALUES
(1, 12, 1, 2, 'order_RBDfRcjIgzlGPT', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 11:10:13', '2025-08-29 11:10:13'),
(2, 12, 1, 2, 'order_RBDfU04wS3cPLj', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 11:10:15', '2025-08-29 11:10:15'),
(3, 12, 1, 2, 'order_RBDkHZEp1M0hv3', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 11:14:47', '2025-08-29 11:14:47'),
(4, 12, 1, 2, 'order_RBDkIEunSwNXO6', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 11:14:48', '2025-08-29 11:14:48'),
(5, 12, 1, 2, 'order_RBDmwqJ5EIdK89', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 11:17:19', '2025-08-29 11:17:19'),
(6, 12, 1, 2, 'order_RBDmyhvJFg0EN8', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 11:17:22', '2025-08-29 11:17:22'),
(7, 12, 1, 2, 'order_RBE5FFIvKIbCwZ', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 11:34:38', '2025-08-29 11:34:38'),
(8, 12, 1, 2, 'order_RBE5LbOe0RmLbZ', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 11:34:44', '2025-08-29 11:34:44'),
(9, 12, 1, 2, 'order_RBE8pzvcpqG9VI', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 11:38:02', '2025-08-29 11:38:02'),
(10, 12, 1, 2, 'order_RBEAB3QHg2ME6C', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 11:39:18', '2025-08-29 11:39:18'),
(11, 12, 1, 2, 'order_RBEO8d77DrcBQc', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 11:52:31', '2025-08-29 11:52:31'),
(12, 12, 1, 2, 'order_RBEO9DR95TfiLX', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 11:52:32', '2025-08-29 11:52:32'),
(13, 12, 1, 2, 'order_RBEYPAF94xeVtT', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:02:15', '2025-08-29 12:02:15'),
(14, 12, 1, 2, 'order_RBEYQ5qQ6AVm9t', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:02:15', '2025-08-29 12:02:15'),
(15, 12, 1, 2, 'order_RBEccYkUMvi6vF', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:06:14', '2025-08-29 12:06:14'),
(16, 12, 1, 2, 'order_RBEcdIQTIoHWwX', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:06:15', '2025-08-29 12:06:15'),
(17, 12, 1, 2, 'order_RBEkjYVrXxr0Q6', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:13:55', '2025-08-29 12:13:55'),
(18, 12, 1, 2, 'order_RBEklTWPiORODc', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:13:56', '2025-08-29 12:13:56'),
(19, 12, 1, 2, 'order_RBEluwIcXAcssv', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:15:02', '2025-08-29 12:15:02'),
(20, 12, 1, 2, 'order_RBElvgeXvLb02Y', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:15:03', '2025-08-29 12:15:03'),
(21, 12, 1, 2, 'order_RBF4ojcSr9k9T2', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:32:55', '2025-08-29 12:32:55'),
(22, 12, 1, 2, 'order_RBF4pSnqX1tcrU', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:32:56', '2025-08-29 12:32:56'),
(23, 12, 1, 2, 'order_RBF85MSetShRFH', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:36:01', '2025-08-29 12:36:01'),
(24, 12, 1, 2, 'order_RBF86pOpZSU237', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:36:02', '2025-08-29 12:36:02'),
(25, 12, 1, 2, 'order_RBF8OBgLFejKe8', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:36:18', '2025-08-29 12:36:18'),
(26, 12, 1, 2, 'order_RBF8Okdw3BKYrz', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:36:19', '2025-08-29 12:36:19'),
(27, 12, 1, 2, 'order_RBF9OaXGqyuM2L', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:37:15', '2025-08-29 12:37:15'),
(28, 12, 1, 2, 'order_RBF9PksxC2wmh9', NULL, NULL, 100000, 'INR', 'created', NULL, '\"{}\"', '2025-08-29 12:37:16', '2025-08-29 12:37:16'),
(29, 12, 1, 1, 'order_RBVXu4gpGmjX38', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-08-30 04:39:33', '2025-08-30 04:39:33'),
(30, 12, 1, 1, 'order_RBVXuTb8NTXn9O', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-08-30 04:39:34', '2025-08-30 04:39:34'),
(31, 12, 1, 1, 'order_RBVgOZWtYVjtrM', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-08-30 04:47:36', '2025-08-30 04:47:36'),
(32, 12, 1, 1, 'order_RBVgPOx9V486xX', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-08-30 04:47:37', '2025-08-30 04:47:37'),
(33, 12, 1, 1, 'order_RBViV7d8NGJ2KA', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-08-30 04:49:35', '2025-08-30 04:49:35'),
(34, 12, 1, 1, 'order_RBViWFXckoULBH', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-08-30 04:49:36', '2025-08-30 04:49:36'),
(35, 12, 1, 1, 'order_RCFDOu0umsrnA5', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 01:20:03', '2025-09-01 01:20:03'),
(36, 12, 1, 1, 'order_RCFDQOEtpPlFn1', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 01:20:04', '2025-09-01 01:20:04'),
(37, 12, 1, 1, 'order_RCFEOOZRzznu5X', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 01:20:59', '2025-09-01 01:20:59'),
(38, 12, 1, 1, 'order_RCFEOrLgvQV4t5', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 01:21:00', '2025-09-01 01:21:00'),
(39, 12, 1, 1, 'order_RCFKbjUjUOrUrJ', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 01:26:52', '2025-09-01 01:26:52'),
(40, 12, 1, 1, 'order_RCFKcElPIhtmww', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 01:26:53', '2025-09-01 01:26:53'),
(41, 12, 1, 1, 'order_RCFOTFAWrikXsi', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 01:30:32', '2025-09-01 01:30:32'),
(42, 12, 1, 1, 'order_RCFOUg9TalOuhU', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 01:30:33', '2025-09-01 01:30:33'),
(43, 12, 1, 1, 'order_RCFUwyS2Qfvf1X', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 01:36:40', '2025-09-01 01:36:40'),
(44, 12, 1, 1, 'order_RCFUxe3pwDmmPW', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 01:36:40', '2025-09-01 01:36:40'),
(45, 12, 1, 1, 'order_RCFdVGb1OlK3r1', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 01:44:46', '2025-09-01 01:44:46'),
(46, 12, 1, 1, 'order_RCFdW4PmIsCg8U', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 01:44:47', '2025-09-01 01:44:47'),
(47, 12, 1, 1, 'order_RCH2LjwQsFqmFK', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 03:06:59', '2025-09-01 03:06:59'),
(48, 12, 1, 1, 'order_RCH2MUbZDRJ2AG', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 03:06:59', '2025-09-01 03:06:59'),
(49, 12, 1, 1, 'order_RCH7R3yieT0ybU', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 03:11:48', '2025-09-01 03:11:48'),
(50, 12, 1, 1, 'order_RCH7RvrK6OSG9U', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 03:11:48', '2025-09-01 03:11:48'),
(51, 12, 1, 1, 'order_RCIDvT0DP1zEb4', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 04:16:38', '2025-09-01 04:16:38'),
(52, 12, 1, 1, 'order_RCIDxFeZJjFi3e', 'pay_RCIFQgp87vD0zv', 'c715be63efeb7e952b59a020fb1e66aadc1c35fe52824be895b7abfaaba34ad1', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-01 04:16:39', '2025-09-01 04:18:17'),
(53, 12, 1, 1, 'order_RCIT5JayTviBzh', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 04:30:59', '2025-09-01 04:30:59'),
(54, 12, 1, 1, 'order_RCIT61LV1Ljg7B', 'pay_RCITWU1dydX1gG', '41cc46944151caf162c5a2a676634186b5bcb3d0d93f12bd6d6ae970856780c4', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-01 04:30:59', '2025-09-01 04:31:37'),
(55, 12, 1, 1, 'order_RCIVp3BRM4mCzH', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 04:33:34', '2025-09-01 04:33:34'),
(56, 12, 1, 1, 'order_RCIVpcC6BEB9cH', 'pay_RCIVv2DiRwX9Ld', '50414122e8261702fd964d54d14c9d90425655d9b3817067b748f23de0677ec7', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-01 04:33:35', '2025-09-01 04:33:57'),
(57, 12, 1, 1, 'order_RCIaRCL7MsM87r', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 04:37:56', '2025-09-01 04:37:56'),
(58, 12, 1, 1, 'order_RCIaRtnQnRYdfM', 'pay_RCIaWfTWfj4v2E', '4d2357f9a74e2104c30dfee954cec241c9071df9d02e9eb1b8d7e210771297d2', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-01 04:37:57', '2025-09-01 04:38:15'),
(59, 12, 1, 1, 'order_RCIdCg7SwDw975', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 04:40:34', '2025-09-01 04:40:34'),
(60, 12, 1, 1, 'order_RCIdDJcyD0kuMw', 'pay_RCIdIoZfYK9Xsi', '65857ede9efdedcbba6fe6c26ca7a770e924b9ff9531d3c373122cf8d443c3c0', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-01 04:40:34', '2025-09-01 04:40:56'),
(61, 15, 1, 1, 'order_RCMUGTC82x0Z7N', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-01 08:26:52', '2025-09-01 08:26:52'),
(62, 15, 1, 1, 'order_RCMUIu7yFyOTzf', 'pay_RCMUiwaxICvwYw', '1aca5261edcbc3b666a1b768c2e8a83ca7f84e1e5e8acd749ea3ad01258078d2', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-01 08:26:55', '2025-09-01 08:27:33'),
(63, 16, 1, 1, 'order_RCcY23TuUdsW0D', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-02 00:09:35', '2025-09-02 00:09:35'),
(64, 16, 1, 1, 'order_RCcY5PdtaZZjli', 'pay_RCcYDlePNo0PIw', '312aaa43071e1af4de99bec7ede450785dc82793eada17bd947f5d290489d5a1', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-02 00:09:35', '2025-09-02 00:09:57'),
(65, 12, 1, 1, 'order_RDOowOTFaklmK1', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-03 23:22:50', '2025-09-03 23:22:50'),
(66, 12, 1, 1, 'order_RDOoxMcDTidDDl', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-03 23:22:51', '2025-09-03 23:22:51'),
(67, 12, 1, 1, 'order_RDOsJ9JM7JipCW', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-03 23:26:01', '2025-09-03 23:26:01'),
(68, 12, 1, 1, 'order_RDOsJXYfrQd1Lq', 'pay_RDOsOb3pwJy3k4', '57ae1ff607feda3d31468f8ecdc67e25cc617161d14eacd5c60182b243da64c3', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-03 23:26:01', '2025-09-03 23:26:21'),
(69, 12, 1, 1, 'order_RDUFxkskWjeIqx', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 04:41:53', '2025-09-04 04:41:53'),
(70, 12, 1, 1, 'order_RDUG0YRgCOKHH4', 'pay_RDUG5KR9nSiJwO', 'ea4e4cb30e1b973766c45b7076fef5459119a23b266e4b8623c7dc5d17df63bd', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 04:41:56', '2025-09-04 04:42:17'),
(71, 12, 1, 1, 'order_RDUI6EVYRU72xw', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 04:43:54', '2025-09-04 04:43:54'),
(72, 12, 1, 1, 'order_RDUI7SffaoqvFP', 'pay_RDUIGV5ksRvun1', '8e2937e2f60cfa44d5bbf102c3f1c1b70381207aa88df7e5a4b5c9a7a7e33273', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 04:43:55', '2025-09-04 04:44:32'),
(73, 12, 1, 1, 'order_RDUVZ0UwBA2a20', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 04:56:39', '2025-09-04 04:56:39'),
(74, 12, 1, 1, 'order_RDUVZVACdvhlWA', 'pay_RDUVhUYJVS4p1X', '7894990cfe5f286969d447b41f703998d6f326aa8c052b28af120e0722bb3d02', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 04:56:39', '2025-09-04 04:57:02'),
(75, 12, 1, 1, 'order_RDUaiIPYy7VEfr', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 05:01:32', '2025-09-04 05:01:32'),
(76, 12, 1, 1, 'order_RDUaik0mlo8W84', 'pay_RDUapC7RpJFN2w', 'e304046debf0c86457942df7df6bf039b1bec904521794cec2d17eb0a7901c50', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 05:01:32', '2025-09-04 05:01:52'),
(77, 12, 1, 1, 'order_RDUg4aVbu5vMOp', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 05:06:36', '2025-09-04 05:06:36'),
(78, 12, 1, 1, 'order_RDUg67pU0JHzuy', 'pay_RDUgEoswFmorBF', '2e2750d16d1158f32b1129234ce615ae4c3060007726defae3f3e744f6b3cf50', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 05:06:37', '2025-09-04 05:07:00'),
(79, 12, 1, 1, 'order_RDUpkJ5hldXz6m', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 05:15:45', '2025-09-04 05:15:45'),
(80, 12, 1, 1, 'order_RDUpkvsvU7tu6r', 'pay_RDUpraMgIG6S4v', 'd65811a9d4719f3898dbef869316dd8c1385a3d16d011e70abe88262c42da575', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 05:15:46', '2025-09-04 05:16:06'),
(81, 12, 1, 1, 'order_RDUsSzUoetO6eN', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 05:18:20', '2025-09-04 05:18:20'),
(82, 12, 1, 1, 'order_RDUsUhFvpptV0L', 'pay_RDUsihABX9yG3s', 'dbf2103c724e7d9d84c34dacb68f04e852f1f8d478391057fe0759fbee83c1d4', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 05:18:21', '2025-09-04 05:18:58'),
(83, 12, 1, 1, 'order_RDV2og16rWX5gB', 'pay_RDV2uqfjsrsCKj', 'a12c00745262f6aa5182d03ca49dccc035a18184ebd07454630144ddc6eaa7cf', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 05:28:08', '2025-09-04 05:28:33'),
(84, 12, 1, 1, 'order_RDV8kmfYq0PTbT', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 05:33:45', '2025-09-04 05:33:45'),
(85, 12, 1, 1, 'order_RDV8ljL5mBBnny', 'pay_RDVAklvniGi4tt', 'f05683c0070b18c99dcb90b66fa055b505f0855c9969daf3f1955a5f68ae165f', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 05:33:46', '2025-09-04 05:35:53'),
(86, 12, 1, 1, 'order_RDVESDfTWxNLo0', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 05:39:09', '2025-09-04 05:39:09'),
(87, 12, 1, 1, 'order_RDVET3nNUEpQRD', 'pay_RDVEZPTFJ7jRWt', 'dde90389368353cce017d3f70095b0042fb5297c8cd66a6001494f3c609f5bfe', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 05:39:10', '2025-09-04 05:39:29'),
(88, 12, 1, 1, 'order_RDVIkHuPSOC1o5', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 05:43:13', '2025-09-04 05:43:13'),
(89, 12, 1, 1, 'order_RDVIltgCNVjSa7', 'pay_RDVIsQ0XCfxSEW', '3eb3fd3da003944155f2af76178d9f411a84113961013bb6b0b38ab5bb3498a4', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 05:43:14', '2025-09-04 05:43:36'),
(90, 12, 1, 1, 'order_RDVKGtKXVpyrvH', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 05:44:39', '2025-09-04 05:44:39'),
(91, 12, 1, 1, 'order_RDVKHHUeAJwZzn', 'pay_RDVKNV2HrQdcIn', '409ba965600c75d92dc291508f4b639929ceb048e69ee03759fe266df7168c54', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 05:44:40', '2025-09-04 05:45:01'),
(92, 12, 1, 1, 'order_RDVNoIS9vJDbz9', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 05:48:01', '2025-09-04 05:48:01'),
(93, 12, 1, 1, 'order_RDVNqDLbmrymY7', 'pay_RDVOBx6BG6KqpL', '6466f8b0426c60ea25bd6149d048b05f62fc9b5f34fbd7efb1e76c70936458d1', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 05:48:02', '2025-09-04 05:48:39'),
(94, 12, 1, 1, 'order_RDVQ3KaDfFQwQu', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-04 05:50:08', '2025-09-04 05:50:08'),
(95, 12, 1, 1, 'order_RDVQ445evzNqvu', 'pay_RDVQAakZxKmmNP', '332c3f548cd91f19901e4f0a12f111b7ecf15ce4d80cbd10290fac8c33b02a06', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-04 05:50:08', '2025-09-04 05:50:28'),
(96, 12, 1, 1, 'order_RDrzmG7u0rwe5i', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-05 03:55:12', '2025-09-05 03:55:12'),
(97, 12, 1, 1, 'order_RDrzmkYQWl22N2', 'pay_RDrzuQZGTQxx2n', 'e16de0ef1785a67c7c527b2fbd4d794ea46016dbcc57dd69b314049cc00fd069', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-05 03:55:13', '2025-09-05 03:55:33'),
(98, 12, 1, 1, 'order_RDs0ev71t6VDkm', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-05 03:56:02', '2025-09-05 03:56:02'),
(99, 12, 1, 1, 'order_RDs0iNYU4ApYcg', 'pay_RDs1EJSvj9H9xc', 'a7c7fa6b795cd6ddfa2e143995702c4f60a8abc5127ddf4a8cbeaa5b84320608', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-05 03:56:06', '2025-09-05 03:56:49'),
(100, 17, 1, 1, 'order_RF6vvqySqpF8tE', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-08 07:10:58', '2025-09-08 07:10:58'),
(101, 17, 1, 1, 'order_RF6vwkuiKFUjvp', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-08 07:10:59', '2025-09-08 07:10:59'),
(102, 17, 1, 1, 'order_RF6wKrPIgaIJGd', NULL, NULL, 50000, 'INR', 'created', NULL, '\"{}\"', '2025-09-08 07:11:21', '2025-09-08 07:11:21'),
(103, 17, 1, 1, 'order_RF6wLe2Ea9KFSB', 'pay_RF6wQlAJlvnkvM', '9c0900f8a380144ebd19c101b81d797c41926d1cb7bbf81d9cec9e1ac44c0766', 50000, 'INR', 'paid', NULL, '\"{}\"', '2025-09-08 07:11:22', '2025-09-08 07:11:41');

-- --------------------------------------------------------

--
-- Table structure for table `razorpay_transactions`
--

CREATE TABLE `razorpay_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payment_id` bigint(20) UNSIGNED NOT NULL,
  `type` varchar(255) NOT NULL COMMENT 'created, payment_captured, refund, failed etc.',
  `payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `razorpay_transactions`
--

INSERT INTO `razorpay_transactions` (`id`, `payment_id`, `type`, `payload`, `created_at`, `updated_at`) VALUES
(1, 1, 'order_created', '{\"amount\":80000,\"amount_due\":80000,\"amount_paid\":0,\"attempts\":0,\"created_at\":1756358922,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_RAdgzjiZh233hC\",\"notes\":[],\"offer_id\":null,\"receipt\":\"stud_11_crs_12_1756358922\",\"status\":\"created\"}', '2025-08-27 23:58:43', '2025-08-27 23:58:43'),
(2, 2, 'order_created', '{\"amount\":100000,\"amount_due\":100000,\"amount_paid\":0,\"attempts\":0,\"created_at\":1756359059,\"currency\":\"INR\",\"entity\":\"order\",\"id\":\"order_RAdjOueYGF0JVN\",\"notes\":[],\"offer_id\":null,\"receipt\":\"stud_11_crs_2_1756359059\",\"status\":\"created\"}', '2025-08-28 00:00:59', '2025-08-28 00:00:59'),
(3, 4, 'order_created', '\"[{\\\"payment_id\\\":4,\\\"type\\\":\\\"order_created\\\",\\\"payload\\\":{}}]\"', '2025-08-28 02:19:21', '2025-08-28 02:19:21'),
(4, 5, 'order_created', '\"[{\\\"payment_id\\\":5,\\\"type\\\":\\\"order_created\\\",\\\"payload\\\":{}}]\"', '2025-08-28 02:28:19', '2025-08-28 02:28:19'),
(5, 6, 'order_created', '\"[{\\\"payment_id\\\":6,\\\"type\\\":\\\"order_created\\\",\\\"payload\\\":{}}]\"', '2025-08-28 02:29:24', '2025-08-28 02:29:24'),
(6, 7, 'order_created', '\"[{\\\"payment_id\\\":7,\\\"type\\\":\\\"order_created\\\",\\\"payload\\\":{}}]\"', '2025-08-28 02:31:57', '2025-08-28 02:31:57'),
(7, 9, 'order_created', '\"[{\\\"payment_id\\\":9,\\\"type\\\":\\\"order_created\\\",\\\"payload\\\":{}}]\"', '2025-08-28 02:34:46', '2025-08-28 02:34:46'),
(8, 11, 'order_created', '\"{\\\"payment_id\\\":11,\\\"type\\\":\\\"order_created\\\",\\\"payload\\\":{}}\"', '2025-08-28 02:52:53', '2025-08-28 02:52:53'),
(9, 12, 'order_created', '\"{\\\"payment_id\\\":12,\\\"type\\\":\\\"order_created\\\",\\\"payload\\\":{}}\"', '2025-08-28 03:36:48', '2025-08-28 03:36:48'),
(10, 13, 'order_created', '\"{\\\"payment_id\\\":13,\\\"type\\\":\\\"order_created\\\",\\\"payload\\\":{}}\"', '2025-08-28 03:53:26', '2025-08-28 03:53:26'),
(11, 14, 'order_created', '\"{\\\"course_id\\\":12,\\\"amount\\\":80000}\"', '2025-08-28 04:07:16', '2025-08-28 04:07:16'),
(12, 15, 'order_created', '\"{\\\"course_id\\\":1,\\\"amount\\\":50000}\"', '2025-08-28 04:07:59', '2025-08-28 04:07:59'),
(13, 17, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 04:16:05', '2025-08-28 04:16:05'),
(14, 19, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 04:19:44', '2025-08-28 04:19:44'),
(15, 20, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-28 04:19:44', '2025-08-28 04:19:44'),
(16, 21, 'order_created', '{\"course_id\":12,\"amount\":80000}', '2025-08-28 04:20:25', '2025-08-28 04:20:25'),
(17, 22, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 04:21:23', '2025-08-28 04:21:23'),
(18, 23, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 04:32:45', '2025-08-28 04:32:45'),
(19, 24, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-28 04:32:45', '2025-08-28 04:32:45'),
(21, 25, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 04:41:37', '2025-08-28 04:41:37'),
(22, 26, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-28 04:41:37', '2025-08-28 04:41:37'),
(24, 27, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 04:49:53', '2025-08-28 04:49:53'),
(26, 28, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 04:51:56', '2025-08-28 04:51:56'),
(27, 29, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 04:58:57', '2025-08-28 04:58:57'),
(28, 29, 'callback_received', '\"{\\\"razorpay_payment_id\\\":\\\"pay_RAioIZmkoVFUJ3\\\",\\\"razorpay_order_id\\\":\\\"order_RAio9AzAlMA5Ce\\\",\\\"razorpay_signature\\\":\\\"4ffb4619f9ac75a800c831a9c6eb29ac815e385826cb0a4ad8df1a67fad928da\\\",\\\"course_ids\\\":[\\\"1\\\"]}\"', '2025-08-28 04:59:18', '2025-08-28 04:59:18'),
(30, 30, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 05:02:37', '2025-08-28 05:02:37'),
(31, 31, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 05:03:37', '2025-08-28 05:03:37'),
(32, 32, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 05:05:53', '2025-08-28 05:05:53'),
(33, 33, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 05:07:05', '2025-08-28 05:07:05'),
(34, 34, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 05:10:00', '2025-08-28 05:10:00'),
(35, 35, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 05:16:03', '2025-08-28 05:16:03'),
(36, 36, 'order_created', '{\"course_id\":1,\"amount\":50000}', '2025-08-28 05:33:13', '2025-08-28 05:33:13'),
(37, 37, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-28 05:33:13', '2025-08-28 05:33:13'),
(38, 38, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-28 23:30:19', '2025-08-28 23:30:19'),
(39, 39, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 01:50:02', '2025-08-29 01:50:02'),
(40, 40, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 01:50:02', '2025-08-29 01:50:02'),
(41, 41, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 01:50:03', '2025-08-29 01:50:03'),
(42, 42, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 01:50:04', '2025-08-29 01:50:04'),
(43, 43, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 01:59:43', '2025-08-29 01:59:43'),
(44, 44, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 01:59:44', '2025-08-29 01:59:44'),
(45, 45, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 02:01:48', '2025-08-29 02:01:48'),
(46, 46, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 02:05:25', '2025-08-29 02:05:25'),
(47, 47, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 02:05:25', '2025-08-29 02:05:25'),
(48, 48, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 02:12:29', '2025-08-29 02:12:29'),
(49, 49, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 02:12:30', '2025-08-29 02:12:30'),
(50, 50, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 02:16:41', '2025-08-29 02:16:41'),
(51, 51, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 02:16:42', '2025-08-29 02:16:42'),
(52, 1, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 04:01:36', '2025-08-29 04:01:36'),
(53, 2, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 04:01:37', '2025-08-29 04:01:37'),
(54, 3, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 04:08:11', '2025-08-29 04:08:11'),
(55, 4, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 04:08:11', '2025-08-29 04:08:11'),
(56, 5, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 04:11:32', '2025-08-29 04:11:32'),
(57, 6, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 04:11:32', '2025-08-29 04:11:32'),
(58, 7, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 04:12:36', '2025-08-29 04:12:36'),
(59, 8, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 04:12:36', '2025-08-29 04:12:36'),
(60, 9, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 04:27:39', '2025-08-29 04:27:39'),
(61, 10, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 04:27:39', '2025-08-29 04:27:39'),
(62, 11, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 06:45:47', '2025-08-29 06:45:47'),
(63, 12, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 06:45:47', '2025-08-29 06:45:47'),
(64, 13, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 06:46:35', '2025-08-29 06:46:35'),
(65, 14, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 06:46:35', '2025-08-29 06:46:35'),
(66, 15, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 06:49:58', '2025-08-29 06:49:58'),
(67, 16, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 06:49:59', '2025-08-29 06:49:59'),
(68, 17, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 06:51:44', '2025-08-29 06:51:44'),
(69, 18, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 06:51:45', '2025-08-29 06:51:45'),
(70, 19, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 06:55:31', '2025-08-29 06:55:31'),
(71, 20, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 06:55:31', '2025-08-29 06:55:31'),
(72, 21, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:05:47', '2025-08-29 11:05:47'),
(73, 22, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:05:48', '2025-08-29 11:05:48'),
(74, 1, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:10:13', '2025-08-29 11:10:13'),
(75, 2, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:10:15', '2025-08-29 11:10:15'),
(76, 3, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:14:47', '2025-08-29 11:14:47'),
(77, 4, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:14:48', '2025-08-29 11:14:48'),
(78, 5, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:17:19', '2025-08-29 11:17:19'),
(79, 6, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:17:22', '2025-08-29 11:17:22'),
(80, 7, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:34:38', '2025-08-29 11:34:38'),
(81, 8, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:34:44', '2025-08-29 11:34:44'),
(82, 9, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:38:02', '2025-08-29 11:38:02'),
(83, 10, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:39:18', '2025-08-29 11:39:18'),
(84, 11, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:52:31', '2025-08-29 11:52:31'),
(85, 12, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 11:52:32', '2025-08-29 11:52:32'),
(86, 13, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 12:02:15', '2025-08-29 12:02:15'),
(87, 14, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 12:02:15', '2025-08-29 12:02:15'),
(88, 15, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 12:06:14', '2025-08-29 12:06:14'),
(89, 16, 'order_created', '{\"course_id\":2,\"amount\":100000}', '2025-08-29 12:06:15', '2025-08-29 12:06:15'),
(90, 17, 'order_created', '{\"amount\":100000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_2\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Executive program in Data Science & AI\"}}', '2025-08-29 12:13:55', '2025-08-29 12:13:55'),
(91, 18, 'order_created', '{\"amount\":100000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_2\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Executive program in Data Science & AI\"}}', '2025-08-29 12:13:56', '2025-08-29 12:13:56'),
(92, 19, 'order_created', '{\"amount\":100000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_2\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Executive program in Data Science & AI\"}}', '2025-08-29 12:15:02', '2025-08-29 12:15:02'),
(93, 20, 'order_created', '{\"amount\":100000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_2\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Executive program in Data Science & AI\"}}', '2025-08-29 12:15:03', '2025-08-29 12:15:03'),
(94, 21, 'order_created', '{\"amount\":100000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_2\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Executive program in Data Science & AI\"}}', '2025-08-29 12:32:55', '2025-08-29 12:32:55'),
(95, 22, 'order_created', '{\"amount\":100000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_2\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Executive program in Data Science & AI\"}}', '2025-08-29 12:32:56', '2025-08-29 12:32:56'),
(96, 23, 'order_created', '{\"amount\":100000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_2\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Executive program in Data Science & AI\"}}', '2025-08-29 12:36:01', '2025-08-29 12:36:01'),
(97, 24, 'order_created', '{\"amount\":100000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_2\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Executive program in Data Science & AI\"}}', '2025-08-29 12:36:02', '2025-08-29 12:36:02'),
(98, 25, 'order_created', '{\"amount\":100000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_2\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Executive program in Data Science & AI\"}}', '2025-08-29 12:36:18', '2025-08-29 12:36:18'),
(99, 26, 'order_created', '{\"amount\":100000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_2\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Executive program in Data Science & AI\"}}', '2025-08-29 12:36:19', '2025-08-29 12:36:19'),
(100, 27, 'order_created', '{\"amount\":100000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_2\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Executive program in Data Science & AI\"}}', '2025-08-29 12:37:15', '2025-08-29 12:37:15'),
(101, 28, 'order_created', '{\"amount\":100000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_2\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Executive program in Data Science & AI\"}}', '2025-08-29 12:37:16', '2025-08-29 12:37:16'),
(102, 29, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-08-30 04:39:33', '2025-08-30 04:39:33'),
(103, 30, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-08-30 04:39:34', '2025-08-30 04:39:34'),
(104, 31, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-08-30 04:47:36', '2025-08-30 04:47:36'),
(105, 32, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-08-30 04:47:37', '2025-08-30 04:47:37'),
(106, 33, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-08-30 04:49:35', '2025-08-30 04:49:35'),
(107, 34, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-08-30 04:49:36', '2025-08-30 04:49:36'),
(108, 35, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 01:20:03', '2025-09-01 01:20:03'),
(109, 36, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 01:20:04', '2025-09-01 01:20:04'),
(110, 37, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 01:20:59', '2025-09-01 01:20:59'),
(111, 38, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 01:21:00', '2025-09-01 01:21:00'),
(112, 39, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 01:26:52', '2025-09-01 01:26:52'),
(113, 40, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 01:26:53', '2025-09-01 01:26:53'),
(114, 41, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 01:30:32', '2025-09-01 01:30:32'),
(115, 42, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 01:30:33', '2025-09-01 01:30:33'),
(116, 43, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 01:36:40', '2025-09-01 01:36:40'),
(117, 44, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 01:36:40', '2025-09-01 01:36:40'),
(118, 45, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 01:44:46', '2025-09-01 01:44:46'),
(119, 46, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 01:44:47', '2025-09-01 01:44:47'),
(120, 47, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 03:06:59', '2025-09-01 03:06:59'),
(121, 48, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 03:06:59', '2025-09-01 03:06:59'),
(122, 49, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 03:11:48', '2025-09-01 03:11:48'),
(123, 50, 'order_created', '{\"amount\":50000,\"currency\":\"INR\",\"receipt\":\"order_rcptid_1\",\"payment_capture\":1,\"notes\":{\"student_id\":11,\"course\":\"Generative AI & Machine Learning Program\"}}', '2025-09-01 03:11:48', '2025-09-01 03:11:48'),
(124, 51, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-01 04:16:38', '2025-09-01 04:16:38'),
(125, 52, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-01 04:16:39', '2025-09-01 04:16:39'),
(126, 53, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-01 04:30:59', '2025-09-01 04:30:59'),
(127, 54, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-01 04:30:59', '2025-09-01 04:30:59'),
(128, 55, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-01 04:33:34', '2025-09-01 04:33:34'),
(129, 56, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-01 04:33:35', '2025-09-01 04:33:35'),
(130, 57, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-01 04:37:56', '2025-09-01 04:37:56'),
(131, 58, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-01 04:37:57', '2025-09-01 04:37:57'),
(132, 59, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-01 04:40:34', '2025-09-01 04:40:34'),
(133, 60, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-01 04:40:34', '2025-09-01 04:40:34'),
(134, 61, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":15,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-01 08:26:52', '2025-09-01 08:26:52'),
(135, 62, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":15,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-01 08:26:55', '2025-09-01 08:26:55'),
(136, 63, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":16,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-02 00:09:35', '2025-09-02 00:09:35'),
(137, 64, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":16,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-02 00:09:35', '2025-09-02 00:09:35'),
(138, 65, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-03 23:22:50', '2025-09-03 23:22:50'),
(139, 66, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-03 23:22:51', '2025-09-03 23:22:51'),
(140, 67, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-03 23:26:01', '2025-09-03 23:26:01'),
(141, 68, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-03 23:26:01', '2025-09-03 23:26:01'),
(142, 69, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 04:41:53', '2025-09-04 04:41:53'),
(143, 70, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 04:41:56', '2025-09-04 04:41:56'),
(144, 71, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 04:43:54', '2025-09-04 04:43:54'),
(145, 72, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 04:43:55', '2025-09-04 04:43:55'),
(146, 73, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 04:56:39', '2025-09-04 04:56:39'),
(147, 74, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 04:56:39', '2025-09-04 04:56:39'),
(148, 75, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:01:32', '2025-09-04 05:01:32'),
(149, 76, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:01:32', '2025-09-04 05:01:32'),
(150, 77, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:06:36', '2025-09-04 05:06:36'),
(151, 78, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:06:37', '2025-09-04 05:06:37'),
(152, 79, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:15:45', '2025-09-04 05:15:45'),
(153, 80, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:15:46', '2025-09-04 05:15:46'),
(154, 81, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:18:20', '2025-09-04 05:18:20'),
(155, 82, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:18:21', '2025-09-04 05:18:21'),
(156, 83, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:28:08', '2025-09-04 05:28:08'),
(157, 84, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:33:45', '2025-09-04 05:33:45'),
(158, 85, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:33:46', '2025-09-04 05:33:46'),
(159, 86, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:39:09', '2025-09-04 05:39:09'),
(160, 87, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:39:10', '2025-09-04 05:39:10'),
(161, 88, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:43:13', '2025-09-04 05:43:13'),
(162, 89, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:43:14', '2025-09-04 05:43:14'),
(163, 90, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:44:39', '2025-09-04 05:44:39'),
(164, 91, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:44:40', '2025-09-04 05:44:40'),
(165, 92, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:48:01', '2025-09-04 05:48:01'),
(166, 93, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:48:02', '2025-09-04 05:48:02'),
(167, 94, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:50:08', '2025-09-04 05:50:08'),
(168, 95, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-04 05:50:08', '2025-09-04 05:50:08'),
(169, 96, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-05 03:55:12', '2025-09-05 03:55:12'),
(170, 97, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-05 03:55:13', '2025-09-05 03:55:13'),
(171, 98, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-05 03:56:02', '2025-09-05 03:56:02'),
(172, 99, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":12,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-05 03:56:06', '2025-09-05 03:56:06'),
(173, 100, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":17,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-08 07:10:58', '2025-09-08 07:10:58'),
(174, 101, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":17,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-08 07:10:59', '2025-09-08 07:10:59'),
(175, 102, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":17,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-08 07:11:21', '2025-09-08 07:11:21'),
(176, 103, 'order_created', '\"{\\\"amount\\\":50000,\\\"currency\\\":\\\"INR\\\",\\\"receipt\\\":\\\"order_rcptid_1\\\",\\\"payment_capture\\\":1,\\\"notes\\\":{\\\"student_id\\\":17,\\\"course\\\":\\\"Generative AI & Machine Learning Program\\\"}}\"', '2025-09-08 07:11:22', '2025-09-08 07:11:22');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', '2025-08-10 01:50:25', '2025-08-10 01:50:25'),
(2, 'Center Staff', 'web', '2025-08-10 01:51:43', '2025-08-10 01:51:43'),
(3, 'Instructor', 'web', '2025-08-11 00:57:37', '2025-08-11 00:57:37'),
(4, 'Student', 'web', '2025-08-12 10:34:15', '2025-08-12 10:34:15');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(3, 1),
(4, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(13, 2),
(14, 1),
(14, 2),
(15, 1),
(15, 2),
(16, 1),
(16, 2),
(17, 1),
(17, 2),
(18, 1),
(18, 2),
(19, 1),
(19, 2),
(20, 1),
(20, 2),
(21, 1),
(21, 2),
(22, 1),
(22, 2),
(23, 1),
(23, 2),
(24, 1),
(24, 2),
(25, 1),
(25, 2),
(26, 1),
(26, 2),
(27, 1),
(27, 2),
(28, 1),
(28, 2),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(33, 2),
(34, 1),
(34, 2),
(35, 1),
(35, 2),
(36, 1),
(36, 2),
(37, 1),
(38, 1),
(39, 1),
(40, 1),
(41, 1),
(41, 2),
(41, 4),
(42, 1),
(42, 2),
(43, 1),
(43, 2),
(44, 1),
(44, 2),
(45, 1),
(45, 2),
(46, 1),
(46, 2),
(47, 1),
(47, 2),
(48, 1),
(48, 2),
(49, 1),
(49, 2),
(50, 1),
(50, 2),
(51, 1),
(51, 2),
(52, 1),
(52, 2),
(53, 1),
(53, 2),
(53, 3),
(54, 1),
(54, 2),
(54, 3),
(55, 1),
(55, 2),
(55, 3),
(56, 1),
(56, 2),
(56, 3),
(57, 1),
(58, 1),
(59, 1),
(60, 1),
(61, 1),
(61, 2),
(61, 3),
(61, 4),
(62, 1),
(62, 2),
(62, 3),
(63, 1),
(63, 2),
(63, 3),
(64, 1),
(64, 2),
(64, 3),
(65, 1),
(66, 1),
(67, 1),
(68, 1),
(69, 1),
(69, 2),
(69, 4),
(70, 1),
(70, 2),
(71, 1),
(71, 2),
(72, 1),
(72, 2),
(73, 1),
(73, 2),
(73, 3),
(73, 4),
(74, 1),
(74, 2),
(74, 3),
(75, 1),
(75, 3),
(76, 1),
(76, 2),
(76, 3),
(77, 1),
(77, 2),
(77, 3),
(77, 4),
(78, 1),
(78, 2),
(78, 3),
(79, 1),
(79, 2),
(79, 3),
(80, 1),
(80, 2),
(80, 3),
(81, 1),
(81, 2),
(81, 3),
(81, 4),
(82, 1),
(82, 2),
(82, 3),
(83, 1),
(83, 2),
(83, 3),
(84, 1),
(84, 2),
(84, 3);

-- --------------------------------------------------------

--
-- Table structure for table `send_messages`
--

CREATE TABLE `send_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` text NOT NULL,
  `phone` text NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `send_messages`
--

INSERT INTO `send_messages` (`id`, `name`, `email`, `subject`, `phone`, `message`, `created_at`, `updated_at`) VALUES
(1, 'Shailavi Srivastava', 'shailavisrivastava977@gmail.com', 'fasgfdghfhbsfdfasdgdsf', '08299630439', 'fdghjk', '2025-09-02 09:47:24', '2025-09-02 09:47:24');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `center_id` varchar(255) NOT NULL,
  `icard` varchar(255) DEFAULT NULL,
  `user_id` varchar(255) NOT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `postal_code` varchar(255) DEFAULT NULL,
  `parent_name` varchar(255) DEFAULT NULL,
  `parent_contact_number` varchar(255) DEFAULT NULL,
  `alternate_contact_number` varchar(255) DEFAULT NULL,
  `nationality` varchar(255) DEFAULT NULL,
  `education_level` varchar(255) DEFAULT NULL,
  `blood_group` varchar(255) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1 = active, 0 = inactive',
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `center_id`, `icard`, `user_id`, `gender`, `dob`, `city`, `state`, `country`, `postal_code`, `parent_name`, `parent_contact_number`, `alternate_contact_number`, `nationality`, `education_level`, `blood_group`, `bio`, `status`, `image`, `created_at`, `updated_at`) VALUES
(1, '1', 'ICARD-68A033E405B91', '5', 'female', '2000-07-16', 'Lucknow', 'Uttar Pradesh', 'India', '226024', 'Pratap', '6787678767', '7876787678', 'Indian', 'post_graduate', 'B+', 'testing', 1, '1755329508_68a033e405105.png', '2025-08-16 02:01:48', '2025-08-16 02:01:48'),
(11, '1', NULL, '10', 'Female', '2025-08-06', NULL, NULL, NULL, NULL, NULL, NULL, '8299630439', NULL, NULL, NULL, 'xjjkhgfdsghjkhgchhjkknbvcxvbhjkl;', 1, NULL, '2025-08-27 13:50:17', '2025-08-27 13:50:17'),
(12, '1', NULL, '11', 'Female', '2025-08-27', NULL, NULL, NULL, NULL, NULL, NULL, '8209630439', NULL, NULL, NULL, 'fdgfhjghfgdfs', 1, NULL, '2025-08-28 02:34:22', '2025-08-28 02:34:22'),
(13, '1', NULL, '12', NULL, '2025-08-08', NULL, NULL, NULL, NULL, NULL, NULL, '8298630439', NULL, NULL, NULL, 'hi', 1, 'profile_images/a5WGO6cZqD6YXD2qiqRbpLOEG7rjeMRCHNNrHPuL.png', '2025-08-28 23:22:30', '2025-08-28 23:22:30'),
(16, '1', NULL, '15', 'Male', '2025-09-30', NULL, NULL, NULL, NULL, NULL, NULL, '8290630439', NULL, NULL, NULL, 'ghjgfdsa', 1, NULL, '2025-09-02 00:09:11', '2025-09-02 00:09:11'),
(17, '1', NULL, '13', 'Female', '2025-09-23', NULL, NULL, NULL, NULL, NULL, NULL, '8299630455', NULL, NULL, NULL, 'gsgfsfdhfgh', 1, NULL, '2025-09-08 07:10:39', '2025-09-08 07:10:39');

-- --------------------------------------------------------

--
-- Table structure for table `students_instructors`
--

CREATE TABLE `students_instructors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` varchar(255) NOT NULL,
  `center_id` varchar(255) NOT NULL,
  `emergency_contact` varchar(255) DEFAULT NULL,
  `qualification` tinyint(1) DEFAULT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `experience_years` int(11) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1 = active, 0 = inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students_instructors`
--

INSERT INTO `students_instructors` (`id`, `user_id`, `center_id`, `emergency_contact`, `qualification`, `designation`, `profile_image`, `experience_years`, `joining_date`, `bio`, `active`, `created_at`, `updated_at`) VALUES
(1, '3', '1', NULL, 4, 'Laravel Developer', '1755066539_689c30ab452a6.jpg', 6, '2025-08-13', 'An enthusiastic Data Science instructor with extensive experience in machine learning, data analysis, and predictive modeling. Passionate about turning raw data into actionable insights and empowering students to build practical data-driven solutions. Committed to creating an engaging and interactive learning environment...', 1, '2025-08-13 00:58:59', '2025-08-19 00:57:13');

-- --------------------------------------------------------

--
-- Table structure for table `student_certificates`
--

CREATE TABLE `student_certificates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `about` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `quiz_id` int(11) DEFAULT NULL,
  `result_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `student_certificates`
--

INSERT INTO `student_certificates` (`id`, `about`, `description`, `image`, `user_id`, `created_at`, `updated_at`, `quiz_id`, `result_id`) VALUES
(5, 'This certificate verifies successful completion of the Generative AI course.', 'This certificate declares that the student is trained on this technology', 'null', 11, '2025-09-03 07:49:23', '2025-09-03 07:49:23', 4, 57),
(21, 'Generative AI', '<ol>\n        <li>XPLabs Certificate of Appreciation</li>\n        <li>Performance-based LoR</li>\n        <li>Monthly Stipend</li>\n        <li>Leadership Experience</li>\n        <li>Professional Networking</li>\n    </ol>', '1757328359_certificate.png', 11, '2025-09-08 05:15:59', '2025-09-08 05:15:59', 4, 77),
(22, 'Generative AI', '<ol>\n        <li>XPLabs Certificate of Appreciation</li>\n        <li>Performance-based LoR</li>\n        <li>Monthly Stipend</li>\n        <li>Leadership Experience</li>\n        <li>Professional Networking</li>\n    </ol>', '1757335338_certificate.png', 13, '2025-09-08 07:12:18', '2025-09-08 07:12:18', 4, 78),
(23, 'Generative AI', '<ol>\n        <li>XPLabs Certificate of Appreciation</li>\n        <li>Performance-based LoR</li>\n        <li>Monthly Stipend</li>\n        <li>Leadership Experience</li>\n        <li>Professional Networking</li>\n    </ol>', '1757411702_certificate.png', 11, '2025-09-09 04:25:02', '2025-09-09 04:25:02', 4, 79),
(24, 'Generative AI', '<ol>\n        <li>XPLabs Certificate of Appreciation</li>\n        <li>Performance-based LoR</li>\n        <li>Monthly Stipend</li>\n        <li>Leadership Experience</li>\n        <li>Professional Networking</li>\n    </ol>', '1757596786_certificate.png', 11, '2025-09-11 07:49:46', '2025-09-11 07:49:46', 4, 80);

-- --------------------------------------------------------

--
-- Table structure for table `studymaterials`
--

CREATE TABLE `studymaterials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `batch_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` enum('pdf','video','link','other') NOT NULL DEFAULT 'pdf',
  `description` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `value` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `studymaterials`
--

INSERT INTO `studymaterials` (`id`, `title`, `course_id`, `batch_id`, `type`, `description`, `status`, `created_by`, `value`, `created_at`, `updated_at`) VALUES
(1, 'dfhgjhk.l', 1, 2, 'pdf', 'cngmgfgk', 1, 2, 'uploads/study_materials/1755541844_certificate (50).pdf', '2025-08-18 12:32:36', '2025-08-18 13:00:44');

-- --------------------------------------------------------

--
-- Table structure for table `subscription`
--

CREATE TABLE `subscription` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `student_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `token_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `is_confirmed` tinyint(1) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 = pending, 1 = enrolled, 2 = completed, 3 = dropped',
  `total_installments` int(11) DEFAULT NULL,
  `installments_paid` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription`
--

INSERT INTO `subscription` (`id`, `student_id`, `course_id`, `token_amount`, `is_confirmed`, `status`, `total_installments`, `installments_paid`, `created_at`, `updated_at`) VALUES
(3, 1, 2, 600.00, 0, 0, 0, 0, '2025-07-21 00:21:22', '2025-07-21 00:21:22');

-- --------------------------------------------------------

--
-- Table structure for table `testimonial_contents`
--

CREATE TABLE `testimonial_contents` (
  `id` int(11) NOT NULL,
  `about` text DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL,
  `rating_text` varchar(100) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `designation` varchar(100) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL,
  `testimonial_section_id` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `review` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `testimonial_contents`
--

INSERT INTO `testimonial_contents` (`id`, `about`, `title`, `rating`, `rating_text`, `name`, `designation`, `profile_image`, `testimonial_section_id`, `created_at`, `updated_at`, `review`) VALUES
(1, 'loved it', NULL, 5, '5 rating', 'Noah', 'Entrepreneur', '688f77ad8c487.png', 1, '2025-08-03 14:52:29', '2025-08-03 14:52:29', NULL),
(2, 'loved it', NULL, 5, '5 rating', 'Jas', 'Entrepreneur', '688f77ad8d708.jpg', 2, '2025-08-03 14:52:29', '2025-08-03 14:52:29', 'The advice was useful, but I wish my mentor had been more available for follow-up discussions.'),
(3, 'The platform helped me a lot!', 'Excellent Guidance', 5, '5 rating', 'Aarav', 'Student', '688f77ad8c487.png', 1, '2025-08-06 16:59:23', '2025-08-06 16:59:23', 'I got clarity on my goals.'),
(4, 'Very helpful sessions.', 'Supportive Mentors', 5, '5 rating', 'Diya', 'Software Developer', '688f77ad8c487.png', 1, '2025-08-06 17:00:03', '2025-08-06 17:00:03', 'Mentors were really supportive.'),
(5, 'Professional experience.', 'Well Structured', 5, '5 rating', 'Meera', 'UX Designer', '688f77ad8d708.jpg', 2, '2025-08-06 17:00:26', '2025-08-06 17:00:26', 'Sessions were professional and insightful.'),
(6, 'Professional experience.', 'Well Structured', 5, '5 rating', 'Meera', 'UX Designer', '688f77ad8d708.jpg', 2, '2025-08-06 17:00:50', '2025-08-06 17:00:50', 'Sessions were professional and insightful.');

-- --------------------------------------------------------

--
-- Table structure for table `testimonial_sections`
--

CREATE TABLE `testimonial_sections` (
  `id` int(11) NOT NULL,
  `label` varchar(255) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `type` varchar(100) DEFAULT NULL,
  `button_text` varchar(255) DEFAULT NULL,
  `button_url` varchar(255) DEFAULT NULL,
  `background_image` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `testimonial_sections`
--

INSERT INTO `testimonial_sections` (`id`, `label`, `title`, `subtitle`, `type`, `button_text`, `button_url`, `background_image`, `created_at`, `updated_at`) VALUES
(1, 'They Trusted Us', 'We are happy because we have a happy customer', NULL, 'trust', 'Join Our Community', 'https://play.google.com', '688b4efab72a3.png', '2025-07-31 11:06:06', '2025-07-31 11:09:46'),
(2, 'Sucess stories', 'Here from those who turned skills into carrers', 'Reak Journey ,real sucess', 'success', NULL, NULL, '688b5687eace1.png', '2025-07-31 11:24:49', '2025-07-31 11:04:00');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payment_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `transaction_id` varchar(255) DEFAULT NULL,
  `payment_method_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0=Pending, 1=Success, 2=Failed, 3=Refunded',
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `payment_id`, `amount`, `transaction_id`, `payment_method_id`, `payment_date`, `status`, `remarks`, `created_at`, `updated_at`) VALUES
(1, 1, 1000.00, 'TRX20250817131435360', 1, '2025-08-17', 1, 'Initial token payment', '2025-08-17 07:44:35', '2025-08-17 07:44:35'),
(3, 3, 500.00, 'TRX20250817132532723', 1, '2025-08-17', 1, 'Updated token payment', '2025-08-17 07:55:32', '2025-08-17 07:55:32'),
(4, 3, 1000.00, 'TRX20250818061107928', 1, '2025-08-18', 1, NULL, '2025-08-18 00:41:07', '2025-08-18 00:41:07'),
(5, 3, 500.00, 'TRX20250819161334173', 1, '2025-08-19', 1, NULL, '2025-08-19 10:43:34', '2025-08-19 10:43:34'),
(6, 2, 1400.00, 'TRX20250819161528498', 1, '2025-08-19', 1, NULL, '2025-08-19 10:45:28', '2025-08-19 10:45:28'),
(7, 2, 100.00, 'TRX20250820044727683', 1, '2025-08-20', 1, NULL, '2025-08-19 23:17:27', '2025-08-19 23:17:27'),
(8, 4, 600.00, 'TRX20250822180001938', 1, '2025-08-22', 1, 'Initial token payment', '2025-08-22 12:30:01', '2025-08-22 12:30:01'),
(9, 5, 1000.00, 'TRX20250826052531375', 1, '2025-08-26', 1, 'Initial token payment', '2025-08-25 23:55:31', '2025-08-25 23:55:31'),
(10, 6, 1000.00, 'TRX20250826052531263', 1, '2025-08-26', 1, 'Initial token payment', '2025-08-25 23:55:31', '2025-08-25 23:55:31'),
(11, 7, 1000.00, 'TRX20250826052941395', 1, '2025-08-26', 1, 'Initial token payment', '2025-08-25 23:59:41', '2025-08-25 23:59:41'),
(12, 8, 700.00, 'TRX20250826052955687', 1, '2025-08-26', 1, 'Initial token payment', '2025-08-25 23:59:55', '2025-08-25 23:59:55'),
(13, 9, 800.00, 'TRX20250826053016868', 1, '2025-08-26', 1, 'Initial token payment', '2025-08-26 00:00:16', '2025-08-26 00:00:16'),
(14, 10, 1000.00, 'TRX20250826053016519', 1, '2025-08-26', 1, 'Initial token payment', '2025-08-26 00:00:16', '2025-08-26 00:00:16'),
(15, 11, 900.00, 'TRX20250826053016754', 1, '2025-08-26', 1, 'Initial token payment', '2025-08-26 00:00:16', '2025-08-26 00:00:16'),
(16, 12, 800.00, 'TRX20250826150757827', 1, '2025-08-26', 1, 'Initial token payment', '2025-08-26 09:37:57', '2025-08-26 09:37:57'),
(17, 13, 1000.00, 'TRX20250826150808121', 1, '2025-08-26', 1, 'Initial token payment', '2025-08-26 09:38:08', '2025-08-26 09:38:08'),
(18, 14, 1000.00, 'TRX20250826154353813', 1, '2025-08-26', 1, 'Initial token payment', '2025-08-26 10:13:53', '2025-08-26 10:13:53'),
(19, 15, 1000.00, 'TRX20250826164707179', 1, '2025-08-26', 1, 'Initial token payment', '2025-08-26 11:17:07', '2025-08-26 11:17:07');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `profile_image` varchar(255) DEFAULT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `role_id` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `status`, `profile_image`, `phone_number`, `remember_token`, `role_id`, `created_at`, `updated_at`) VALUES
(1, 'praveen', 'praveen@simpel.ai', '2025-08-11 05:59:08', '$2y$10$5VtcSJdSaeyjZ4.5CTwQFu7UuKcjRXeIV4vm9yJuiWvtXgenJVE6S', 1, '1755598381_68a44e2d2e892.png', '7676567656', 'Pgt6DBjIfGT1j01evd0ZY5vHsttAznsqKF3Lck7GOQ5ATw9NEZJtPUijP4bE', 1, NULL, '2025-08-19 04:43:01'),
(2, 'Ravi sharma', 'ravi@simpel.ai', NULL, '$2y$10$QnuWKzii/yQCJaJG0i2tVei3PJarwlAdK167UYX1vrz5aR1pQVhf.', 1, '1755584441_staff_profile.png', '7876787678', NULL, 2, '2025-08-11 00:35:26', '2025-08-19 00:50:41'),
(3, 'Prashant sir', 'prashant@simpel.ai', NULL, '$2y$10$5VtcSJdSaeyjZ4.5CTwQFu7UuKcjRXeIV4vm9yJuiWvtXgenJVE6S', 1, '1755602661_68a45ee552db0.jpg', '6765676567', NULL, 3, '2025-08-11 00:58:18', '2025-08-19 05:54:21'),
(4, 'Rahul', 'rahul@simpel.ai', NULL, '$2y$10$EG8TIu.fFK83v0GmWoopKunmMX0dRaoZUEwfwU1P2BcXawjqvKuaO', 1, NULL, '6787678767', NULL, 2, '2025-08-12 00:37:05', '2025-08-12 00:37:05'),
(5, 'anushree', 'anushree@gmail.com', NULL, '$2y$10$r44IgEgzNowb92ApRrF9Se0yY6cqHrs7RPEYsughJMY8v2fBFFoaK', 1, '1755598583_68a44ef7c33f6.jpg', '6765678767', NULL, 4, '2025-08-12 10:34:56', '2025-08-19 04:46:23'),
(6, 'Khushboo', 'khushboo@gmail.com', NULL, '$2y$10$.YTyG3KfH572WKxwBpsef.wdH5DJ/gogtnlwVG8VTnMiR8tW1rUv.', 1, '1755584361_student_profile_img.jpg', '7876788767', NULL, 4, '2025-08-13 01:38:26', '2025-08-19 00:49:21'),
(7, 'sweekriti', 'sweekriti@simpel.ai', NULL, '$2y$10$zGOK0pcG7ZoA3LKD04M7zOONQRSZSpouXjTGLEoYPisC/NcspgioK', 1, '1755584346_student_profile_img.jpg', '7876788767', NULL, 4, '2025-08-18 23:36:32', '2025-08-19 00:49:06'),
(9, 'Shikhar Srivastava', 'shikharsrivastava024@gmail.com', NULL, '$2y$10$eYsn0fyFviMmtwNkZ14vCusSiT8ebXaHZR0GUhN3ekFp2GGLWRi9i', 1, NULL, NULL, NULL, 4, '2025-08-26 00:46:28', '2025-08-26 00:46:28'),
(10, 'Shailavi Srivastava', 'shailavisrivastava977@gmail.com', NULL, '$2y$10$m2aa44MVRcHpWu73eYJudeApfqUIj6Kl7I6ZXtR8/0VLWiw1t.BDO', 1, NULL, NULL, NULL, 4, '2025-08-27 13:32:54', '2025-08-27 13:32:54'),
(11, 'Mehandi Jaiswal', 'mehandi05@gmail.com', NULL, '$2y$10$v9JwJKQKut0SOoZRmpvoFe4pbWN6oAZQ23ISBZD2gS09QyxQbnrLm', 1, NULL, NULL, NULL, 4, '2025-08-28 02:33:44', '2025-08-28 02:33:44'),
(12, 'Puneet sir', 'puneet@simpel.ai', NULL, '$2y$10$yf9pJTHgFJr1gVZfkU2zUO2doGfTpLcMKpa6qBh2tC3x90oUbku0a', 1, NULL, NULL, NULL, 4, '2025-08-28 23:12:48', '2025-08-28 23:12:48'),
(13, 'Rupanshi Tiwari', 'rupanshi18@gmail.com', NULL, '$2y$10$cfU1WE0Il5mPimAuIbQm2e05QqpIYaOpOUSYvjKnvzDPRoGpecn5K', 1, NULL, NULL, NULL, 4, '2025-09-01 06:35:00', '2025-09-01 07:05:49'),
(15, 'John Doe', 'john.doe@test.com', NULL, '$2y$10$dUtsgcakv3m5xyUY9PFJ5.NkSBqo5RWrtFe02CZ6asNDAX5GPtzBa', 1, NULL, NULL, NULL, 4, '2025-09-02 00:08:22', '2025-09-02 00:08:22'),
(16, 'Tanishk', 'tanishk@gmail.com', NULL, '$2y$10$kgzqFyAQyfa4TFhNeuShi.fbK/PkC39MRpmSNgd9DUJTZy9xPULNe', 1, NULL, NULL, NULL, 4, '2025-09-02 04:53:03', '2025-09-02 04:53:03');

-- --------------------------------------------------------

--
-- Table structure for table `visions`
--

CREATE TABLE `visions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `heading` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `visions`
--

INSERT INTO `visions` (`id`, `icon`, `heading`, `description`, `created_at`, `updated_at`) VALUES
(1, 'uploads/vision_icons/1753869666_course-01_1.png', '3.1L+', 'Students have been placed', '2025-07-29 06:20:39', '2025-08-19 04:05:51'),
(3, 'uploads/vision_icons/1753869729_course-02_1.png', '3.1L+', 'Expert Tutors', '2025-07-30 04:32:09', '2025-07-30 04:32:09'),
(4, 'uploads/vision_icons/1753869817_course-03_1.png', '100+', 'Ceritified Courses.', '2025-07-30 04:33:37', '2025-08-05 01:12:19'),
(5, 'uploads/vision_icons/1753869955_course-04_1_(2).png', '3.5L+', 'Students have been placed', '2025-07-30 04:35:55', '2025-07-30 04:35:55');

-- --------------------------------------------------------

--
-- Table structure for table `webpages`
--

CREATE TABLE `webpages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `key` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `webpages`
--

INSERT INTO `webpages` (`id`, `title`, `key`, `created_at`, `updated_at`) VALUES
(1, 'banner', 'banner', '2025-07-28 17:11:36', '2025-07-28 17:11:36');

-- --------------------------------------------------------

--
-- Table structure for table `why_choose_uses`
--

CREATE TABLE `why_choose_uses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `main_image` varchar(255) DEFAULT NULL,
  `icon` varchar(255) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `list_items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`list_items`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `why_choose_uses`
--

INSERT INTO `why_choose_uses` (`id`, `main_image`, `icon`, `title`, `description`, `list_items`, `created_at`, `updated_at`) VALUES
(2, 'uploads/why_choose_us/1753850988_main_Screenshot 2025-07-30 101658.png', 'uploads/why_choose_us/1753851393_icon_Screenshot 2025-07-30 102605.png', 'Award Winning Course Management', 'An award-winning course management system (CMS) or program is typically recognized for its exceptional quality, innovation, and effectiveness in helping both instructors and students succeed.', '\"<ol><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Interactive Tools for Engagement<\\/span><\\/li><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Customizable Course Creation<\\/span><\\/li><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Robust Analytics and Reporting<\\/span><\\/li><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Collaborative and Peer to Peer Learning<\\/span><\\/li><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">The Most World Class Instructors<\\/span><\\/li><\\/ol>\"', '2025-07-29 11:34:13', '2025-07-29 23:26:33'),
(3, 'uploads/why_choose_us/1753850878_main_Screenshot 2025-07-30 101727.png', 'uploads/why_choose_us/1753850878_icon_Screenshot 2025-07-30 101625.png', 'Learn anything from anywhere anytime', 'In today’s fast-paced, digital world, the ability to learn anything, from anywhere, and at any time is more accessible than ever. Whether you are looking to expand your knowledge, gain new skills.', '\"<ol><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Access to a World of Knowledge<\\/span><\\/li><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Diverse Learning Formats<\\/span><\\/li><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Learn at Your Own Pace<\\/span><\\/li><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Affordable and Flexible Pricing<\\/span><\\/li><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">The Most World Class Instructors<\\/span><\\/li><\\/ol>\"', '2025-07-29 23:17:58', '2025-07-29 23:17:58'),
(4, 'uploads/why_choose_us/1753851324_main_Screenshot 2025-07-30 102255.png', 'uploads/why_choose_us/1753851324_icon_Screenshot 2025-07-30 102344.png', 'Certification for solid development of your Career', 'Certifications are a powerful way to enhance your skills, build credibility, and boost your career growth. In today’s competitive job market, a professional certification', '\"<ol><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Demonstrates Expertise<\\/span><\\/li><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Boosts Your Credibility<\\/span><\\/li><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Improves Job Security<\\/span><\\/li><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Facilitates Career Advancement<\\/span><\\/li><li data-list=\\\"bullet\\\"><span class=\\\"ql-ui\\\" contenteditable=\\\"false\\\"><\\/span><span style=\\\"background-color: rgb(244, 246, 249); color: rgb(25, 25, 25);\\\">Fosters Personal Growth<\\/span><\\/li><\\/ol>\"', '2025-07-29 23:25:24', '2025-07-29 23:25:24');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wishlists`
--

INSERT INTO `wishlists` (`id`, `user_id`, `course_id`, `created_at`, `updated_at`) VALUES
(12, 11, 3, '2025-09-11 06:54:51', '2025-09-11 06:54:51');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `abouts`
--
ALTER TABLE `abouts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `annoucements`
--
ALTER TABLE `annoucements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assignments`
--
ALTER TABLE `assignments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assignment_submissions`
--
ALTER TABLE `assignment_submissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attendances`
--
ALTER TABLE `attendances`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bank_details`
--
ALTER TABLE `bank_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `batches`
--
ALTER TABLE `batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `centers`
--
ALTER TABLE `centers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `centers_code_unique` (`code`);

--
-- Indexes for table `center_course`
--
ALTER TABLE `center_course`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `center_user`
--
ALTER TABLE `center_user`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `certificates`
--
ALTER TABLE `certificates`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `classrooms`
--
ALTER TABLE `classrooms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `companies`
--
ALTER TABLE `companies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `courses_code_unique` (`code`);

--
-- Indexes for table `course_quizzes`
--
ALTER TABLE `course_quizzes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_quizzes_course_id_foreign` (`course_id`),
  ADD KEY `course_quizzes_quiz_id_foreign` (`quiz_id`);

--
-- Indexes for table `enrollment`
--
ALTER TABLE `enrollment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `enrollment_status_logs`
--
ALTER TABLE `enrollment_status_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `exams`
--
ALTER TABLE `exams`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `frontend_elements`
--
ALTER TABLE `frontend_elements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `instructors`
--
ALTER TABLE `instructors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `joincommunities`
--
ALTER TABLE `joincommunities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `lectures`
--
ALTER TABLE `lectures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lectures_course_id_foreign` (`course_id`),
  ADD KEY `lectures_students_instructor_id_foreign` (`students_instructor_id`),
  ADD KEY `lectures_batch_id_foreign` (`batch_id`),
  ADD KEY `lectures_classroom_id_foreign` (`classroom_id`),
  ADD KEY `lectures_center_id_foreign` (`center_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `options`
--
ALTER TABLE `options`
  ADD PRIMARY KEY (`id`),
  ADD KEY `options_question_id_foreign` (`question_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_methods_name_unique` (`name`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `professionals`
--
ALTER TABLE `professionals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `question_quizzes`
--
ALTER TABLE `question_quizzes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_quizzes_question_id_foreign` (`question_id`),
  ADD KEY `question_quizzes_quiz_id_foreign` (`quiz_id`);

--
-- Indexes for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `quizzes_slug_unique` (`slug`);

--
-- Indexes for table `quiz_answers`
--
ALTER TABLE `quiz_answers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quiz_results`
--
ALTER TABLE `quiz_results`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `razorpay_payments`
--
ALTER TABLE `razorpay_payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_id` (`order_id`),
  ADD KEY `razorpay_payments_student_id_course_id_index` (`student_id`,`course_id`);

--
-- Indexes for table `razorpay_transactions`
--
ALTER TABLE `razorpay_transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `send_messages`
--
ALTER TABLE `send_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `students_instructors`
--
ALTER TABLE `students_instructors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student_certificates`
--
ALTER TABLE `student_certificates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_certificates_user_id_foreign` (`user_id`);

--
-- Indexes for table `studymaterials`
--
ALTER TABLE `studymaterials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscription`
--
ALTER TABLE `subscription`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonial_contents`
--
ALTER TABLE `testimonial_contents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonial_sections`
--
ALTER TABLE `testimonial_sections`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `visions`
--
ALTER TABLE `visions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `webpages`
--
ALTER TABLE `webpages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `webpages_key_unique` (`key`);

--
-- Indexes for table `why_choose_uses`
--
ALTER TABLE `why_choose_uses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `wishlists_user_id_course_id_unique` (`user_id`,`course_id`),
  ADD KEY `wishlists_course_id_foreign` (`course_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `abouts`
--
ALTER TABLE `abouts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `annoucements`
--
ALTER TABLE `annoucements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `assignments`
--
ALTER TABLE `assignments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `assignment_submissions`
--
ALTER TABLE `assignment_submissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `attendances`
--
ALTER TABLE `attendances`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `bank_details`
--
ALTER TABLE `bank_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `batches`
--
ALTER TABLE `batches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `centers`
--
ALTER TABLE `centers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `center_course`
--
ALTER TABLE `center_course`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `center_user`
--
ALTER TABLE `center_user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `certificates`
--
ALTER TABLE `certificates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `classrooms`
--
ALTER TABLE `classrooms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `companies`
--
ALTER TABLE `companies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `course_quizzes`
--
ALTER TABLE `course_quizzes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `enrollment`
--
ALTER TABLE `enrollment`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `enrollment_status_logs`
--
ALTER TABLE `enrollment_status_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `exams`
--
ALTER TABLE `exams`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `frontend_elements`
--
ALTER TABLE `frontend_elements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `instructors`
--
ALTER TABLE `instructors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `joincommunities`
--
ALTER TABLE `joincommunities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `lectures`
--
ALTER TABLE `lectures`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;

--
-- AUTO_INCREMENT for table `modules`
--
ALTER TABLE `modules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `options`
--
ALTER TABLE `options`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=161;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `professionals`
--
ALTER TABLE `professionals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=184;

--
-- AUTO_INCREMENT for table `question_quizzes`
--
ALTER TABLE `question_quizzes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `quizzes`
--
ALTER TABLE `quizzes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `quiz_answers`
--
ALTER TABLE `quiz_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=280;

--
-- AUTO_INCREMENT for table `quiz_results`
--
ALTER TABLE `quiz_results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=82;

--
-- AUTO_INCREMENT for table `razorpay_payments`
--
ALTER TABLE `razorpay_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=104;

--
-- AUTO_INCREMENT for table `razorpay_transactions`
--
ALTER TABLE `razorpay_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=177;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `send_messages`
--
ALTER TABLE `send_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `students_instructors`
--
ALTER TABLE `students_instructors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `student_certificates`
--
ALTER TABLE `student_certificates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `studymaterials`
--
ALTER TABLE `studymaterials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subscription`
--
ALTER TABLE `subscription`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `testimonial_contents`
--
ALTER TABLE `testimonial_contents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `testimonial_sections`
--
ALTER TABLE `testimonial_sections`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `visions`
--
ALTER TABLE `visions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `webpages`
--
ALTER TABLE `webpages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `why_choose_uses`
--
ALTER TABLE `why_choose_uses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `course_quizzes`
--
ALTER TABLE `course_quizzes`
  ADD CONSTRAINT `course_quizzes_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `course_quizzes_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `lectures`
--
ALTER TABLE `lectures`
  ADD CONSTRAINT `lectures_batch_id_foreign` FOREIGN KEY (`batch_id`) REFERENCES `batches` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `lectures_center_id_foreign` FOREIGN KEY (`center_id`) REFERENCES `centers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `lectures_classroom_id_foreign` FOREIGN KEY (`classroom_id`) REFERENCES `classrooms` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `lectures_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `lectures_students_instructor_id_foreign` FOREIGN KEY (`students_instructor_id`) REFERENCES `students_instructors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `options`
--
ALTER TABLE `options`
  ADD CONSTRAINT `options_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `question_quizzes`
--
ALTER TABLE `question_quizzes`
  ADD CONSTRAINT `question_quizzes_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `question_quizzes_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `student_certificates`
--
ALTER TABLE `student_certificates`
  ADD CONSTRAINT `student_certificates_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_course_id_foreign` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
