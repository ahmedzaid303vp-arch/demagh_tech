-- phpMyAdmin SQL Dump
-- Host: 127.0.0.1
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `demagh_tech`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `category` varchar(50) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `is_new` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `category`, `price`, `description`, `image`, `is_new`) VALUES
(4, 'iPhone 13', 'smartphone', 38000.00, 'مساحة 128 جيجا | رام 4 جيجا | حالة جديد', 'img/iphone13.png', 1),
(5, 'iPhone 15', 'used', 48000.00, 'مساحة 256 جيجا | رام 4 جيجا | حالة استعمال', 'img/iphone15maxused.png', 0),
(6, 'Soundcore R50i NC', 'accessory', 1800.00, 'Soundcore R50i NC سمّاعات أذن لاسلكيّة إلغاء الضوضاء سماعة بلوتوث مع ميكروفون أبيض', 'img/soundcoreR50iNC.png', 1),
(9, 'Samsung S24 Ultra', 'smartphone', 47000.00, 'مساحة 256 جيجا | رام 12 جيجا | حالة جديد', NULL, 1),
(10, 'Samsung S25 Ultra', 'smartphone', 56000.00, 'مساحة 256 جيجا | رام 12 جيجا | حالة جديد', NULL, 1),
(11, 'Oppo Find X6 Pro', 'smartphone', 36000.00, 'مساحة 512 جيجا | رام 16 جيجا | حالة جديد', NULL, 1);

ALTER TABLE `products` AUTO_INCREMENT=12;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;