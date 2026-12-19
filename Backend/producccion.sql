-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 14-12-2026 a las 18:53:34
-- Versión del servidor: 12.3.4-MariaDB-log
-- Versión de PHP: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `u252014210_api_soporte_v2`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `brands`
--

CREATE TABLE `brands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `device_type_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `brands`
--

INSERT INTO `brands` (`id`, `name`, `device_type_id`, `created_at`, `updated_at`) VALUES
(1, 'Dell', 1, '2026-03-14 20:16:24', '2026-03-14 20:16:24'),
(2, 'HP', 1, '2026-03-14 20:16:34', '2026-03-14 20:16:34'),
(3, 'Lenovo', 1, '2026-03-14 20:16:47', '2026-03-14 20:16:47'),
(4, 'Asus', 1, '2026-03-14 20:16:56', '2026-03-14 20:16:56'),
(5, 'Acer', 1, '2026-03-14 20:17:06', '2026-03-14 20:17:06'),
(6, 'MSI', 1, '2026-03-14 20:17:19', '2026-03-14 20:17:19'),
(7, 'Dell', 2, '2026-03-14 20:17:48', '2026-03-14 20:17:48'),
(8, 'HP', 2, '2026-03-14 20:17:59', '2026-03-14 20:17:59'),
(9, 'Lenovo', 2, '2026-03-14 20:18:11', '2026-03-14 20:18:11'),
(10, 'Asus', 2, '2026-03-14 20:18:26', '2026-03-14 20:18:26'),
(11, 'Acer', 2, '2026-03-14 20:18:38', '2026-03-14 20:18:38'),
(12, 'Samsung', 5, '2026-03-14 20:18:54', '2026-03-14 20:18:54'),
(13, 'Xiaomi', 5, '2026-03-14 20:19:10', '2026-03-14 20:19:10'),
(14, 'Motorola', 5, '2026-03-14 20:19:21', '2026-03-14 20:19:21'),
(15, 'Huawei', 5, '2026-03-14 20:19:33', '2026-03-14 20:19:33'),
(16, 'Samsung', 6, '2026-03-14 20:19:47', '2026-03-14 20:19:47'),
(17, 'Huawei', 6, '2026-03-14 20:19:58', '2026-03-14 20:19:58'),
(18, 'Lenovo', 6, '2026-03-14 20:20:14', '2026-03-14 20:20:14'),
(19, 'Xiaomi', 6, '2026-03-14 20:20:26', '2026-03-14 20:20:26'),
(20, 'Amazon', 6, '2026-03-14 20:20:34', '2026-03-14 20:20:34'),
(21, 'HP', 7, '2026-03-14 20:27:07', '2026-03-14 20:27:07'),
(22, 'Brother', 7, '2026-03-14 20:27:19', '2026-03-14 20:27:19'),
(23, 'Canon', 7, '2026-03-14 20:27:27', '2026-03-14 20:27:27'),
(24, 'Xerox', 7, '2026-03-14 20:27:48', '2026-03-14 20:27:48'),
(25, 'Samsung', 7, '2026-03-14 20:27:58', '2026-03-14 20:27:58'),
(26, 'HP', 8, '2026-03-14 20:28:10', '2026-03-14 20:28:10'),
(27, 'Canon', 8, '2026-03-14 20:28:26', '2026-03-14 20:28:26'),
(28, 'Epson', 8, '2026-03-14 20:28:38', '2026-03-14 20:28:38'),
(29, 'Brother', 8, '2026-03-14 20:28:49', '2026-03-14 20:28:49'),
(30, 'HP', 9, '2026-03-14 20:29:13', '2026-03-14 20:29:13'),
(31, 'Canon', 9, '2026-03-14 20:29:35', '2026-03-14 20:29:35'),
(32, 'Epson', 9, '2026-03-14 20:29:44', '2026-03-14 20:29:44'),
(33, 'Brother', 9, '2026-03-14 20:29:52', '2026-03-14 20:29:52'),
(34, 'Xerox', 9, '2026-03-14 20:30:00', '2026-03-14 20:30:00'),
(35, 'Epson', 10, '2026-03-14 20:30:09', '2026-03-14 20:30:09'),
(36, 'Xprinter', 10, '2026-03-14 20:30:20', '2026-03-14 20:30:20'),
(37, 'Nextep', 10, '2026-03-14 20:30:39', '2026-03-14 20:30:39'),
(38, 'Rongta', 10, '2026-03-14 20:30:54', '2026-03-14 20:30:54'),
(39, 'Generica', 2, '2026-03-15 00:37:01', '2026-03-15 00:37:01'),
(40, 'SAMSUNG', 1, '2026-04-04 23:01:45', '2026-04-04 23:01:45'),
(41, 'Chuwi', 1, '2026-04-09 19:48:18', '2026-04-09 19:48:18'),
(42, 'SICAR', 13, '2026-05-15 18:28:00', '2026-05-15 18:28:00'),
(43, 'Ultra', 14, '2026-05-15 18:31:04', '2026-05-15 18:31:04'),
(44, 'Apple', 1, '2026-05-18 23:27:50', '2026-05-18 23:27:50'),
(45, 'Microsoft Surface Go 2', 6, '2026-06-06 17:06:21', '2026-06-06 17:06:21'),
(46, 'SONY', 15, '2026-07-21 19:02:28', '2026-07-21 19:02:28'),
(47, 'HP', 4, '2026-07-23 23:57:25', '2026-07-23 23:57:25'),
(48, 'APPLE', 16, '2026-08-13 20:13:06', '2026-08-13 20:13:06'),
(49, 'APPLE', 5, '2026-08-13 20:15:49', '2026-08-13 20:15:49'),
(50, 'AIO', 1, '2026-10-17 19:58:45', '2026-10-17 19:58:45'),
(51, 'Huawei', 1, '2026-10-22 00:00:52', '2026-10-22 00:00:52'),
(52, 'Balam Rush', 11, '2026-10-26 22:40:46', '2026-10-26 22:40:46'),
(53, 'Acer', 17, '2026-11-08 00:34:25', '2026-11-08 00:34:25'),
(54, 'JBL', 18, '2026-11-13 23:23:48', '2026-11-13 23:23:48'),
(55, 'Hisense', 19, '2026-12-03 18:31:03', '2026-12-03 18:31:03'),
(56, 'OPPO', 5, '2026-12-11 23:38:41', '2026-12-11 23:38:41');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `alternative_phone` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `customers`
--

INSERT INTO `customers` (`id`, `first_name`, `last_name`, `phone`, `alternative_phone`, `email`, `address`, `notes`, `created_at`, `updated_at`) VALUES
(1, 'Arturo', 'Tapia', '2331017514', NULL, 'example@gmai.com', 'sin registro', NULL, '2026-03-14 20:23:00', '2026-03-14 20:23:00'),
(2, 'Abraham', 'Navarro Cancino', '2223498981', NULL, 'maldiny_029@hotmail.com', '5 de mayo sur colonia xalacapan', NULL, '2026-03-14 23:00:21', '2026-03-14 23:00:21'),
(3, 'Nicolas', 'Huerta Hernandez', '5645027821', NULL, 'example@gmail.com', 'el tuti', NULL, '2026-03-14 23:12:36', '2026-03-14 23:12:36'),
(4, 'Itzel Abigail', 'Martinez Cruz', '2331446898', NULL, 'example1@gmail.com', 'Priv de Reforma 3, Contla Tlatlauquitepec Puebla', NULL, '2026-03-14 23:19:13', '2026-03-14 23:19:13'),
(5, 'Eva', 'Balogh', '5560982363', NULL, 'example2@gmail.com', 'Xalticpac', NULL, '2026-03-15 00:04:51', '2026-03-15 00:04:51'),
(6, 'Estrella', 'Garatachia Mora', '7227960801', NULL, 'exampl@gmail.com', 'C TALICAN LOC CRISTALES', NULL, '2026-03-15 00:30:37', '2026-03-15 00:30:37'),
(7, 'Alicia', 'Torres Mora', '2331267496', NULL, 'example3@gmail.com', 'privadero zacapoaxtla #20', NULL, '2026-03-15 00:34:02', '2026-03-15 00:34:02'),
(8, 'Chelsea', 'Bravo', '221 598 2447', NULL, 'example4@gmail.com', '16 de septiembre #9', NULL, '2026-03-15 00:36:34', '2026-03-15 00:36:34'),
(9, 'Juan Carlos', 'Contreras', '2331474962', NULL, NULL, NULL, NULL, '2026-03-15 00:39:50', '2026-03-15 00:39:50'),
(10, 'Jesus', 'Hernandez', '2222076238', NULL, NULL, NULL, NULL, '2026-03-15 00:42:20', '2026-03-15 00:42:20'),
(11, 'Lorena', 'Herrera', '2331295313', NULL, NULL, NULL, NULL, '2026-03-15 00:45:23', '2026-03-15 00:45:23'),
(12, 'Araceli', 'Morales Castilo', '2331233415', NULL, 'aracelimcas@gmail.com', NULL, NULL, '2026-03-18 18:46:40', '2026-03-18 18:46:40'),
(13, 'Isabel', 'Salazar Salazar', '2331314155', NULL, NULL, NULL, NULL, '2026-04-07 17:59:02', '2026-04-07 17:59:02'),
(14, 'lINDA ARELI', 'CABRERA GALBAN', '2331447456', NULL, NULL, NULL, NULL, '2026-04-09 19:47:52', '2026-04-09 19:47:52'),
(15, 'ESMERALDA', 'ROJAS BACILIO', '2331146639', NULL, NULL, NULL, NULL, '2026-04-21 21:09:37', '2026-04-21 21:09:37'),
(16, 'celerino', 'Robles', '2331156165', NULL, NULL, 'calle juan de dios cortez cuetzalan del progreso', NULL, '2026-04-22 20:51:05', '2026-04-22 20:51:05'),
(17, 'Rebeca', 'Vazquez', '2331021696', NULL, NULL, NULL, NULL, '2026-04-22 23:27:08', '2026-04-22 23:27:08'),
(18, 'Gloria', 'Cantor Lera', '2212597552', NULL, NULL, NULL, NULL, '2026-05-06 22:22:37', '2026-05-06 22:22:37'),
(19, 'Alberto', 'Perez Torrez', '2331240071', NULL, NULL, NULL, NULL, '2026-05-11 22:49:36', '2026-05-11 22:49:36'),
(20, 'Lourdes', 'López Lillo', '2331136666', NULL, NULL, NULL, NULL, '2026-05-12 20:50:47', '2026-05-12 20:50:47'),
(21, 'Janeth', 'Contreras', '2331038704', NULL, NULL, NULL, NULL, '2026-05-15 18:28:36', '2026-05-15 18:28:36'),
(22, 'Jenifer', 'Marquez', '2331110487', NULL, NULL, NULL, NULL, '2026-05-16 19:16:34', '2026-05-16 19:16:34'),
(23, 'Teresa', 'Suarez', '2228114642', NULL, NULL, NULL, NULL, '2026-05-16 20:26:28', '2026-05-16 20:26:28'),
(24, 'Irais', 'Fidel Bonilla', '2223837216', NULL, NULL, NULL, NULL, '2026-05-16 22:38:49', '2026-05-16 22:38:49'),
(25, 'Erika', 'Miron Ordoñez', '2331225988', NULL, NULL, NULL, NULL, '2026-05-18 19:02:18', '2026-05-18 19:02:18'),
(26, 'Maria Teresa', 'Alonso Juarez', '2331244156', NULL, NULL, NULL, NULL, '2026-05-25 17:08:58', '2026-05-25 17:08:58'),
(27, 'Jorge', 'Lobato', '2331464760', NULL, NULL, NULL, NULL, '2026-05-25 19:02:00', '2026-05-25 19:02:00'),
(28, 'Emilia', 'Rodriguez', '2216678608', NULL, NULL, NULL, NULL, '2026-05-25 23:13:59', '2026-05-25 23:13:59'),
(29, 'Marisol', 'n', '2331175364', NULL, NULL, NULL, NULL, '2026-05-26 18:10:27', '2026-05-26 18:10:27'),
(30, 'Alfredo', 'Guzman', '2331039191', NULL, NULL, NULL, NULL, '2026-05-27 21:30:49', '2026-05-27 21:30:49'),
(31, 'Maria de la luz', 'Cantor', '2331061346', NULL, NULL, 'ayoco, zacapoaxtla', NULL, '2026-06-05 22:59:35', '2026-06-05 22:59:35'),
(32, 'Anselmo betto', 'Rodriguez', '2331202514', NULL, NULL, NULL, NULL, '2026-06-10 00:10:25', '2026-06-10 00:10:25'),
(33, 'Jacobo', 'n', '2337593816', NULL, NULL, NULL, NULL, '2026-06-10 22:41:43', '2026-06-10 22:41:43'),
(34, 'Marcial', 'Zepeda', '2223747573', NULL, NULL, NULL, NULL, '2026-06-17 17:38:01', '2026-06-17 17:38:01'),
(35, 'Amalia', 'Lobato', '2331040334', NULL, NULL, NULL, NULL, '2026-06-22 16:53:33', '2026-06-22 16:53:33'),
(36, 'yahir', 'loaiza', '2221853918', NULL, 'yahirloaiza89@gmail.com', NULL, NULL, '2026-06-22 19:57:29', '2026-06-22 19:57:29'),
(37, 'GUADALUPE', 'LUIS CORTEZ', '2227617996', NULL, NULL, NULL, NULL, '2026-06-25 22:35:14', '2026-06-25 22:35:14'),
(38, 'Edith', 'Peralta', '5523237140', NULL, NULL, NULL, NULL, '2026-07-04 17:28:18', '2026-07-04 17:28:18'),
(39, 'Emeden', 'Cantero', '5568990053', NULL, NULL, NULL, NULL, '2026-07-04 17:42:54', '2026-07-04 17:42:54'),
(40, 'MAYRA', 'GONZALEZ APARICIO', '2331091332', NULL, NULL, NULL, NULL, '2026-07-06 19:19:03', '2026-07-06 19:19:03'),
(41, 'Jesus', 'Ortiz', '2491769345', NULL, NULL, NULL, NULL, '2026-07-10 19:54:08', '2026-07-10 19:54:08'),
(42, 'Araceli', 'Salvador Ramiro', '2331023649', NULL, 'correo@gmail.com', 'sin referencia', NULL, '2026-07-18 20:23:17', '2026-07-18 20:26:17'),
(43, 'Alicia Yanet', 'Varela Tirado', '2331183071', NULL, NULL, NULL, NULL, '2026-07-20 20:02:05', '2026-07-20 20:02:05'),
(44, 'Jose', 'Mateo Perez', '6442257725', NULL, NULL, NULL, NULL, '2026-07-23 20:41:38', '2026-07-23 20:41:38'),
(45, 'Lizbeth', 'Lara de la Calleja', '2331071972', NULL, NULL, NULL, NULL, '2026-07-23 23:56:57', '2026-07-23 23:56:57'),
(46, 'Yazmin', 'Francisco Perez', '2331264955', NULL, NULL, '5 de mayo, xalacapan', NULL, '2026-07-25 00:12:46', '2026-07-25 00:12:46'),
(47, 'Sebastian', 'Inez Lopez', '2331061620', NULL, NULL, NULL, NULL, '2026-07-28 23:29:40', '2026-07-28 23:29:40'),
(48, 'Olivia', 'Salazar Rodriguez', '2331079071', NULL, NULL, NULL, NULL, '2026-07-30 20:30:39', '2026-07-30 22:39:41'),
(49, 'Ismael', 'Flores de los santos', '2331236031', NULL, NULL, NULL, NULL, '2026-08-03 19:21:24', '2026-08-03 19:21:24'),
(50, 'Reyna', 'Arriaga Reyez', '2331016625', NULL, NULL, NULL, NULL, '2026-08-07 21:46:59', '2026-08-07 21:46:59'),
(51, 'Maria Elena', 'Vazquez Manzano', '2331232589', NULL, NULL, NULL, NULL, '2026-08-08 16:53:26', '2026-08-08 16:53:26'),
(52, 'Yuridia', 'Miranda Angeles', '2331518559', NULL, NULL, NULL, NULL, '2026-08-10 19:58:23', '2026-08-10 19:58:23'),
(53, 'Raul', 'Munguia', '2331049998', NULL, NULL, NULL, NULL, '2026-08-13 20:13:44', '2026-08-13 20:13:44'),
(54, 'Oralia', 'Cantor', '2331136204', NULL, NULL, NULL, NULL, '2026-08-18 19:30:37', '2026-08-18 19:30:37'),
(55, 'Jesus', 'Reyes Rodriguez', '2331190212', NULL, NULL, NULL, NULL, '2026-08-18 21:40:49', '2026-08-18 21:40:49'),
(56, 'Esau', 'Flores Contreras', '2311164788', NULL, NULL, NULL, NULL, '2026-08-24 20:52:44', '2026-08-24 20:52:44'),
(57, 'FREDDY', 'LUNA', '2331019531', NULL, NULL, NULL, NULL, '2026-08-28 00:46:53', '2026-08-28 00:46:53'),
(58, 'Ernesto', 'Luciano Ange', '2331067242', NULL, NULL, NULL, NULL, '2026-08-29 18:34:51', '2026-09-01 17:47:25'),
(59, 'JUANA MARIA', 'MOLINA GUZMAN', '2331269146', NULL, NULL, NULL, NULL, '2026-09-01 00:17:56', '2026-09-01 00:17:56'),
(60, 'Silvia Catalina', 'Salazar Sanchez', '2331286952', NULL, NULL, NULL, NULL, '2026-09-05 21:38:04', '2026-09-05 21:38:04'),
(61, 'IRAIS', 'CANTOR LERA', '2331097377', NULL, NULL, NULL, NULL, '2026-09-08 00:52:38', '2026-09-08 00:52:38'),
(62, 'Javier', 'Damian', '2331211211', NULL, NULL, NULL, NULL, '2026-09-11 23:49:45', '2026-09-11 23:49:45'),
(63, 'Angelica', 'Cardenas Reyes', '2331108317', NULL, NULL, NULL, NULL, '2026-09-24 00:42:00', '2026-09-24 00:42:00'),
(64, 'Giovani', 'Inez Manzano', '5616895301', NULL, NULL, NULL, NULL, '2026-09-24 16:48:56', '2026-09-24 16:48:56'),
(65, 'Ariadna', 'Galicia Cruz', '2224226389', NULL, NULL, NULL, NULL, '2026-10-06 23:42:47', '2026-10-06 23:42:47'),
(66, 'Jose Guadalupe', 'Rivera Mora', '6221384711', NULL, NULL, NULL, NULL, '2026-10-09 17:21:35', '2026-10-09 17:21:35'),
(67, 'Julia', 'Raymundo Valerio', '5539905683', NULL, NULL, NULL, NULL, '2026-10-12 18:56:04', '2026-10-12 18:56:04'),
(68, 'Rene', 'Rodriguez', '0', NULL, NULL, NULL, NULL, '2026-10-17 19:58:08', '2026-10-17 19:58:08'),
(69, 'BlasArmando', 'Xilot Hernandez', '2331311263', NULL, NULL, NULL, NULL, '2026-10-21 00:08:43', '2026-10-21 00:08:43'),
(70, 'Leticia', 'Ramiro Ramiro', '2331012442', NULL, NULL, NULL, NULL, '2026-10-21 17:44:25', '2026-10-21 17:44:25'),
(71, 'Jessica', 'hernandez guzman', '2331359646', NULL, NULL, NULL, NULL, '2026-10-21 21:23:41', '2026-10-21 21:23:41'),
(72, 'Andervan', 'a', '5511931460', NULL, NULL, NULL, NULL, '2026-10-22 00:00:32', '2026-10-22 00:00:32'),
(73, 'David', 'Diego Negrete', '2337592077', NULL, NULL, NULL, NULL, '2026-10-26 22:40:21', '2026-10-26 22:40:21'),
(74, 'Joshua', 'Bonilla', '2331516985', NULL, NULL, NULL, NULL, '2026-11-05 21:12:20', '2026-11-05 21:12:20'),
(75, 'Monica', 'Lobato Rodriguez', '2331183201', NULL, NULL, NULL, NULL, '2026-11-08 00:33:30', '2026-11-08 00:33:30'),
(76, 'Arturo', 'Ortuño Perez', '2331063673', NULL, NULL, NULL, NULL, '2026-11-13 23:24:21', '2026-11-13 23:24:21'),
(77, 'Dania', 'Salazar lillo', '2331151591', NULL, NULL, NULL, NULL, '2026-11-15 19:13:19', '2026-11-15 19:13:19'),
(78, 'Carlos', 'Rivera Deaquino', '2331177826', NULL, NULL, NULL, NULL, '2026-11-21 18:26:06', '2026-11-21 18:26:06'),
(79, 'Jesus', 'Aguilar Hernandez', '2331077490', NULL, NULL, NULL, NULL, '2026-11-23 23:58:32', '2026-11-23 23:58:32'),
(80, 'Oralia', 'Ramiro Valerio', '2331313866', NULL, NULL, NULL, NULL, '2026-11-29 00:14:06', '2026-11-29 00:14:06'),
(81, 'Honorio', 'Rodriguez Gabana', '2331363065', NULL, NULL, NULL, NULL, '2026-12-01 20:31:05', '2026-12-01 20:31:05'),
(82, 'Lorena', 'Bautista', '7841440324', NULL, NULL, NULL, NULL, '2026-12-02 22:06:40', '2026-12-02 22:06:40'),
(83, 'Melisa', 'Solanda Ortuño', '2331244679', NULL, NULL, NULL, NULL, '2026-12-03 18:30:26', '2026-12-03 18:30:26'),
(84, 'Sonia', 'Campos Ramiro', '2212553695', NULL, NULL, NULL, NULL, '2026-12-11 23:38:23', '2026-12-11 23:38:23');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `deliveries`
--

CREATE TABLE `deliveries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `received_by` varchar(255) NOT NULL,
  `relationship` varchar(255) DEFAULT NULL,
  `identification` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `delivered_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `deliveries`
--

INSERT INTO `deliveries` (`id`, `order_id`, `received_by`, `relationship`, `identification`, `notes`, `delivered_at`, `created_at`, `updated_at`) VALUES
(1, 2, 'Abraham Navarro Cancino', NULL, NULL, 'Equipo entregado', '2026-03-14 23:10:04', '2026-03-14 23:10:04', '2026-03-14 23:10:04'),
(2, 3, 'Nicolas Huerta Hernandez', NULL, NULL, 'Equipo entregado', '2026-03-14 23:17:10', '2026-03-14 23:17:10', '2026-03-14 23:17:10'),
(3, 4, 'Itzel Abigail Martinez Cruz', NULL, NULL, 'Equipo entregado', '2026-03-14 23:27:23', '2026-03-14 23:27:23', '2026-03-14 23:27:23'),
(4, 5, 'Eva Balogh', NULL, NULL, 'Equipo entregado', '2026-03-15 00:18:50', '2026-03-15 00:18:50', '2026-03-15 00:18:50'),
(5, 6, 'Estrella Garatachia Mora', NULL, NULL, 'Equipo entregado', '2026-03-15 00:33:07', '2026-03-15 00:33:07', '2026-03-15 00:33:07'),
(6, 8, 'Chelsea Bravo', NULL, NULL, 'Equipo entregado', '2026-03-15 00:39:07', '2026-03-15 00:39:07', '2026-03-15 00:39:07'),
(7, 11, 'Lorena Herrera', NULL, NULL, 'Equipo entregado', '2026-03-15 00:48:19', '2026-03-15 00:48:19', '2026-03-15 00:48:19'),
(8, 11, 'Lorena Herrera', NULL, NULL, 'Equipo entregado', '2026-03-15 00:48:19', '2026-03-15 00:48:19', '2026-03-15 00:48:19'),
(9, 12, 'ARACELI MORALES CASTILLO', NULL, NULL, 'Equipo entregado', '2026-03-18 19:13:56', '2026-03-18 19:13:56', '2026-03-18 19:13:56'),
(10, 13, 'Jesus Hernandez', NULL, NULL, 'Equipo entregado', '2026-04-04 23:32:37', '2026-04-04 23:32:37', '2026-04-04 23:32:37'),
(11, 18, 'linda arely', NULL, NULL, 'Equipo entregado', '2026-04-10 19:52:21', '2026-04-10 19:52:21', '2026-04-10 19:52:21'),
(12, 10, 'jesus', NULL, NULL, 'Equipo entregado', '2026-04-10 20:12:08', '2026-04-10 20:12:08', '2026-04-10 20:12:08'),
(13, 14, 'Jesus Hernandez', NULL, NULL, 'Equipo entregado', '2026-04-11 21:19:25', '2026-04-11 21:19:25', '2026-04-11 21:19:25'),
(14, 19, 'linda cabrera', NULL, NULL, 'Equipo entregado', '2026-04-13 17:32:56', '2026-04-13 17:32:56', '2026-04-13 17:32:56'),
(15, 19, 'linda cabrera', NULL, NULL, 'Equipo entregado', '2026-04-13 17:32:56', '2026-04-13 17:32:56', '2026-04-13 17:32:56'),
(16, 20, 'Esmeralda', NULL, NULL, 'Equipo entregado', '2026-04-22 23:12:45', '2026-04-22 23:12:45', '2026-04-22 23:12:45'),
(17, 22, 'Rebeca Vazquez', NULL, NULL, 'Equipo entregado', '2026-04-22 23:30:04', '2026-04-22 23:30:04', '2026-04-22 23:30:04'),
(18, 15, 'jesus', NULL, NULL, 'Equipo entregado', '2026-04-28 21:36:35', '2026-04-28 21:36:35', '2026-04-28 21:36:35'),
(19, 15, 'jesus', NULL, NULL, 'Equipo entregado', '2026-04-28 21:36:38', '2026-04-28 21:36:38', '2026-04-28 21:36:38'),
(20, 15, 'jesus', NULL, NULL, 'Equipo entregado', '2026-04-28 21:36:38', '2026-04-28 21:36:38', '2026-04-28 21:36:38'),
(21, 21, 'CELERINO', NULL, NULL, 'Equipo entregado', '2026-04-28 22:08:05', '2026-04-28 22:08:05', '2026-04-28 22:08:05'),
(22, 7, 'Alicia Torres Mora', NULL, NULL, 'Equipo entregado', '2026-05-02 21:19:55', '2026-05-02 21:19:55', '2026-05-02 21:19:55'),
(23, 23, 'juan', NULL, NULL, 'Equipo entregado', '2026-05-05 20:21:16', '2026-05-05 20:21:16', '2026-05-05 20:21:16'),
(24, 24, 'GLORIA', NULL, NULL, 'Equipo entregado', '2026-05-07 00:39:44', '2026-05-07 00:39:44', '2026-05-07 00:39:44'),
(25, 26, 'Lourdes López Lillo', NULL, NULL, 'Equipo entregado', '2026-05-12 21:19:17', '2026-05-12 21:19:17', '2026-05-12 21:19:17'),
(26, 30, 'Jenifer', NULL, NULL, 'Equipo entregado', '2026-05-16 20:54:55', '2026-05-16 20:54:55', '2026-05-16 20:54:55'),
(27, 29, 'JENIFER MARQUEZ', NULL, NULL, 'Equipo entregado', '2026-05-16 21:06:55', '2026-05-16 21:06:55', '2026-05-16 21:06:55'),
(28, 31, 'Irais Fidel Bonilla', NULL, NULL, 'Equipo entregado', '2026-05-17 00:28:22', '2026-05-17 00:28:22', '2026-05-17 00:28:22'),
(29, 32, 'Erika Miron Ordoñez', NULL, NULL, 'Equipo entregado', '2026-05-18 19:08:54', '2026-05-18 19:08:54', '2026-05-18 19:08:54'),
(30, 27, 'Janeth', NULL, NULL, 'Equipo entregado', '2026-05-19 00:11:09', '2026-05-19 00:11:09', '2026-05-19 00:11:09'),
(31, 28, 'Janeth', NULL, NULL, 'Equipo entregado', '2026-05-19 00:12:36', '2026-05-19 00:12:36', '2026-05-19 00:12:36'),
(32, 33, 'Irais Fidel Bonilla', NULL, NULL, 'Equipo entregado', '2026-05-19 18:51:32', '2026-05-19 18:51:32', '2026-05-19 18:51:32'),
(33, 30, 'Teresa Suarez', NULL, NULL, 'Equipo entregado', '2026-05-19 23:45:22', '2026-05-19 23:45:22', '2026-05-19 23:45:22'),
(34, 25, 'Alberto Perez Torrez', NULL, NULL, 'Equipo entregado', '2026-05-19 23:47:12', '2026-05-19 23:47:12', '2026-05-19 23:47:12'),
(35, 34, 'TERESA', NULL, NULL, 'Equipo entregado', '2026-05-20 17:33:35', '2026-05-20 17:33:35', '2026-05-20 17:33:35'),
(36, 35, 'Maria Teresa Alonso Juarez', NULL, NULL, 'Equipo entregado', '2026-05-25 20:56:28', '2026-05-25 20:56:28', '2026-05-25 20:56:28'),
(37, 37, 'Emilia Rodriguez', NULL, NULL, 'Equipo entregado', '2026-05-27 18:46:33', '2026-05-27 18:46:33', '2026-05-27 18:46:33'),
(38, 40, 'Alfredo Guzman', NULL, NULL, 'Equipo entregado', '2026-05-29 21:26:33', '2026-05-29 21:26:33', '2026-05-29 21:26:33'),
(39, 39, 'Emilia Rodriguez', NULL, NULL, 'Equipo entregado', '2026-06-02 22:52:32', '2026-06-02 22:52:32', '2026-06-02 22:52:32'),
(40, 41, 'Eva Balogh', NULL, NULL, 'Equipo entregado', '2026-06-06 17:04:48', '2026-06-06 17:04:48', '2026-06-06 17:04:48'),
(41, 42, 'María de la luz cantor', NULL, NULL, 'Equipo entregado', '2026-06-06 17:34:50', '2026-06-06 17:34:50', '2026-06-06 17:34:50'),
(42, 44, 'Eva Balogh', NULL, NULL, 'Equipo entregado', '2026-06-06 23:28:33', '2026-06-06 23:28:33', '2026-06-06 23:28:33'),
(44, 46, 'Anselmo betto rogriguez', NULL, NULL, 'Equipo entregado', '2026-06-10 00:14:41', '2026-06-10 00:14:41', '2026-06-10 00:14:41'),
(45, 46, 'Anselmo betto rogriguez', NULL, NULL, 'Equipo entregado', '2026-06-10 00:17:15', '2026-06-10 00:17:15', '2026-06-10 00:17:15'),
(46, 46, 'Anselmo betto rogriguez', NULL, NULL, 'Equipo entregado', '2026-06-10 00:18:36', '2026-06-10 00:18:36', '2026-06-10 00:18:36'),
(47, 46, 'Anselmo betto rogriguez', NULL, NULL, 'Equipo entregado', '2026-06-10 00:21:26', '2026-06-10 00:21:26', '2026-06-10 00:21:26'),
(48, 47, 'Marcial Zepeda', NULL, NULL, 'Equipo entregado', '2026-06-17 20:00:13', '2026-06-17 20:00:13', '2026-06-17 20:00:13'),
(49, 45, 'Alfredo Guzman', NULL, NULL, 'Equipo entregado', '2026-06-19 16:31:07', '2026-06-19 16:31:07', '2026-06-19 16:31:07'),
(50, 38, 'Marisol', NULL, NULL, 'Equipo entregado', '2026-06-19 16:34:47', '2026-06-19 16:34:47', '2026-06-19 16:34:47'),
(51, 9, 'Juan Carlos Contreras', NULL, NULL, 'Equipo entregado', '2026-06-19 16:39:02', '2026-06-19 16:39:02', '2026-06-19 16:39:02'),
(52, 48, 'AMALIA LOBATO', NULL, NULL, 'Equipo entregado', '2026-06-23 21:23:15', '2026-06-23 21:23:15', '2026-06-23 21:23:15'),
(53, 50, 'Yahir Loaiza', NULL, NULL, 'Equipo entregado', '2026-06-25 18:25:25', '2026-06-25 18:25:25', '2026-06-25 18:25:25'),
(54, 52, 'Marcial Zepeda', NULL, NULL, 'Equipo entregado', '2026-07-01 21:12:11', '2026-07-01 21:12:11', '2026-07-01 21:12:11'),
(55, 53, 'Edith Peralta', NULL, NULL, 'Equipo entregado', '2026-07-04 22:11:22', '2026-07-04 22:11:22', '2026-07-04 22:11:22'),
(56, 54, 'Emeden Cantero', NULL, NULL, 'Equipo entregado', '2026-07-07 00:43:42', '2026-07-07 00:43:42', '2026-07-07 00:43:42'),
(57, 57, 'Araceli Salvador Ramiro', NULL, NULL, 'Equipo entregado', '2026-07-18 21:22:58', '2026-07-18 21:22:58', '2026-07-18 21:22:58'),
(58, 59, 'Jose Mateo Perez', NULL, NULL, 'Equipo entregado', '2026-07-23 23:42:06', '2026-07-23 23:42:06', '2026-07-23 23:42:06'),
(59, 61, 'Yazmin Francisco Perez', NULL, NULL, 'Equipo entregado', '2026-07-27 16:42:32', '2026-07-27 16:42:32', '2026-07-27 16:42:32'),
(60, 62, 'Sebastián Inés López', NULL, NULL, 'Equipo entregado', '2026-07-30 20:26:46', '2026-07-30 20:26:46', '2026-07-30 20:26:46'),
(61, 58, 'Alicia Yanet Varela Tirado', NULL, NULL, 'Equipo entregado', '2026-07-30 20:47:07', '2026-07-30 20:47:07', '2026-07-30 20:47:07'),
(62, 63, 'Olivia Salazar Rodriguez', NULL, NULL, 'Equipo entregado', '2026-07-30 22:40:00', '2026-07-30 22:40:00', '2026-07-30 22:40:00'),
(63, 65, 'Anselmo betto Rodriguez', NULL, NULL, 'Equipo entregado', '2026-08-04 20:20:43', '2026-08-04 20:20:43', '2026-08-04 20:20:43'),
(64, 66, 'Reyna Arriaga Reyez', NULL, NULL, 'Equipo entregado', '2026-08-08 00:36:04', '2026-08-08 00:36:04', '2026-08-08 00:36:04'),
(65, 64, 'Ismael Flores de los santos', NULL, NULL, 'Equipo entregado', '2026-08-08 22:03:38', '2026-08-08 22:03:38', '2026-08-08 22:03:38'),
(66, 64, 'Ismael Flores de los santos', NULL, NULL, 'Equipo entregado', '2026-08-08 22:03:38', '2026-08-08 22:03:38', '2026-08-08 22:03:38'),
(67, 69, 'Yuridia Miranda Angeles', NULL, NULL, 'Equipo entregado', '2026-08-10 21:21:04', '2026-08-10 21:21:04', '2026-08-10 21:21:04'),
(68, 67, 'MARIA ELENA VAZQUEZ MANZANO', NULL, NULL, 'Equipo entregado', '2026-08-11 23:38:42', '2026-08-11 23:38:42', '2026-08-11 23:38:42'),
(69, 60, 'Lizbeth Lara de la Calleja', NULL, NULL, 'Equipo entregado', '2026-08-12 21:03:13', '2026-08-12 21:03:13', '2026-08-12 21:03:13'),
(70, 72, 'Oralia Cantor', NULL, NULL, 'Equipo entregado', '2026-08-20 18:46:06', '2026-08-20 18:46:06', '2026-08-20 18:46:06'),
(71, 73, 'Jesus Reyes Rodriguez', NULL, NULL, 'Equipo entregado', '2026-08-25 23:42:00', '2026-08-25 23:42:00', '2026-08-25 23:42:00'),
(72, 51, 'GUADALUPE LUIS CORTEZ', NULL, NULL, 'Equipo entregado', '2026-08-25 23:50:16', '2026-08-25 23:50:16', '2026-08-25 23:50:16'),
(73, 74, 'Esau Flores Contreras', NULL, NULL, 'Equipo entregado', '2026-09-01 17:40:22', '2026-09-01 17:40:22', '2026-09-01 17:40:22'),
(74, 76, 'Ernesto Luciano Ange', NULL, NULL, 'Equipo entregado', '2026-09-01 18:29:37', '2026-09-01 18:29:37', '2026-09-01 18:29:37'),
(75, 76, 'Ernesto Luciano Ange', NULL, NULL, 'Equipo entregado', '2026-09-01 18:29:37', '2026-09-01 18:29:37', '2026-09-01 18:29:37'),
(76, 77, 'JUANA MARIA MOLINA GUZMAN', NULL, NULL, 'Equipo entregado', '2026-09-03 18:07:47', '2026-09-03 18:07:47', '2026-09-03 18:07:47'),
(77, 78, 'Silvia Catalina Salazar Sanchez', NULL, NULL, 'Equipo entregado', '2026-09-06 00:43:01', '2026-09-06 00:43:01', '2026-09-06 00:43:01'),
(78, 79, 'IRAIS CANTOR LERA', NULL, NULL, 'Equipo entregado', '2026-09-09 17:08:49', '2026-09-09 17:08:49', '2026-09-09 17:08:49'),
(79, 80, 'Javier Damian', NULL, NULL, 'Equipo entregado', '2026-09-29 22:34:50', '2026-09-29 22:34:50', '2026-09-29 22:34:50'),
(80, 36, 'Jorge Lobato', NULL, NULL, 'Equipo entregado', '2026-09-29 22:54:36', '2026-09-29 22:54:36', '2026-09-29 22:54:36'),
(81, 83, 'Ariadna Galicia Cruz', NULL, NULL, 'Equipo entregado', '2026-10-07 21:57:07', '2026-10-07 21:57:07', '2026-10-07 21:57:07'),
(82, 86, 'Rene Rodriguez', NULL, NULL, 'Equipo entregado', '2026-10-19 17:01:14', '2026-10-19 17:01:14', '2026-10-19 17:01:14'),
(83, 84, 'Jose Guadalupe Rivera Mora', NULL, NULL, 'Equipo entregado', '2026-10-19 19:29:33', '2026-10-19 19:29:33', '2026-10-19 19:29:33'),
(84, 81, 'Angelica Cardenas Reyes', NULL, NULL, 'Equipo entregado', '2026-10-19 19:41:37', '2026-10-19 19:41:37', '2026-10-19 19:41:37'),
(85, 68, 'Olivia Salazar Rodriguez', NULL, NULL, 'Equipo entregado', '2026-10-19 19:47:04', '2026-10-19 19:47:04', '2026-10-19 19:47:04'),
(86, 87, 'BlasArmando Xilot Hernandez', NULL, NULL, 'Equipo entregado', '2026-10-22 00:21:38', '2026-10-22 00:21:38', '2026-10-22 00:21:38'),
(87, 89, 'Jessica hernandez guzman', NULL, NULL, 'Equipo entregado', '2026-10-22 00:28:38', '2026-10-22 00:28:38', '2026-10-22 00:28:38'),
(88, 88, 'Leticia Ramiro Ramiro', NULL, NULL, 'Equipo entregado', '2026-10-22 00:39:03', '2026-10-22 00:39:03', '2026-10-22 00:39:03'),
(89, 88, 'Leticia Ramiro Ramiro', NULL, NULL, 'Equipo entregado', '2026-10-22 00:39:04', '2026-10-22 00:39:04', '2026-10-22 00:39:04'),
(90, 90, 'Andervan a', NULL, NULL, 'Equipo entregado', '2026-10-23 19:07:20', '2026-10-23 19:07:20', '2026-10-23 19:07:20'),
(91, 85, 'Julia Raymundo Valerio', NULL, NULL, 'Equipo entregado', '2026-10-28 20:35:38', '2026-10-28 20:35:38', '2026-10-28 20:35:38'),
(92, 91, 'David Diego Negrete', NULL, NULL, 'Equipo entregado', '2026-10-31 17:20:10', '2026-10-31 17:20:10', '2026-10-31 17:20:10'),
(93, 92, 'Joshua Bonilla', NULL, NULL, 'Equipo entregado', '2026-11-09 20:36:03', '2026-11-09 20:36:03', '2026-11-09 20:36:03'),
(94, 92, 'Joshua Bonilla', NULL, NULL, 'Equipo entregado', '2026-11-09 20:36:15', '2026-11-09 20:36:15', '2026-11-09 20:36:15'),
(95, 94, 'Arturo Ortuño Perez', NULL, NULL, 'Equipo entregado', '2026-11-24 17:20:37', '2026-11-24 17:20:37', '2026-11-24 17:20:37'),
(96, 96, 'Alfredo Guzman', NULL, NULL, 'Equipo entregado', '2026-11-24 19:09:30', '2026-11-24 19:09:30', '2026-11-24 19:09:30'),
(97, 56, 'Jesus Ortiz', NULL, NULL, 'Equipo entregado', '2026-11-24 19:15:06', '2026-11-24 19:15:06', '2026-11-24 19:15:06'),
(98, 98, 'Jesus Aguilar Hernandez', NULL, NULL, 'Equipo entregado', '2026-11-25 18:32:25', '2026-11-25 18:32:25', '2026-11-25 18:32:25'),
(99, 101, 'Honorio Rodriguez Gabana', NULL, NULL, 'Equipo entregado', '2026-12-02 17:33:45', '2026-12-02 17:33:45', '2026-12-02 17:33:45'),
(100, 101, 'Honorio Rodriguez Gabana', NULL, NULL, 'Equipo entregado', '2026-12-02 17:33:45', '2026-12-02 17:33:45', '2026-12-02 17:33:45'),
(101, 101, 'Honorio Rodriguez Gabana', NULL, NULL, 'Equipo entregado', '2026-12-02 17:33:45', '2026-12-02 17:33:45', '2026-12-02 17:33:45'),
(102, 99, 'Alfredo Guzman', NULL, NULL, 'Equipo entregado', '2026-12-03 18:03:00', '2026-12-03 18:03:00', '2026-12-03 18:03:00'),
(103, 99, 'Alfredo Guzman', NULL, NULL, 'Equipo entregado', '2026-12-03 18:03:00', '2026-12-03 18:03:00', '2026-12-03 18:03:00'),
(104, 95, 'Dania Salazar lillo', NULL, NULL, 'Equipo entregado', '2026-12-07 18:53:41', '2026-12-07 18:53:41', '2026-12-07 18:53:41'),
(105, 103, 'Alicia Yanet Varela Tirado', NULL, NULL, 'Equipo entregado', '2026-12-09 18:57:56', '2026-12-09 18:57:56', '2026-12-09 18:57:56'),
(106, 97, 'Carlos Rivera Deaquino', NULL, NULL, 'Equipo entregado', '2026-12-09 19:09:07', '2026-12-09 19:09:07', '2026-12-09 19:09:07'),
(107, 97, 'Carlos Rivera Deaquino', NULL, NULL, 'Equipo entregado', '2026-12-09 19:09:07', '2026-12-09 19:09:07', '2026-12-09 19:09:07'),
(108, 105, 'Arturo Ortuño Perez', NULL, NULL, 'Equipo entregado', '2026-12-12 17:56:05', '2026-12-12 17:56:05', '2026-12-12 17:56:05');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `devices`
--

CREATE TABLE `devices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_type_id` bigint(20) UNSIGNED NOT NULL,
  `brand_id` bigint(20) UNSIGNED NOT NULL,
  `model` varchar(255) NOT NULL,
  `serial_number` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `accessories` text DEFAULT NULL,
  `physical_condition` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `devices`
--

INSERT INTO `devices` (`id`, `device_type_id`, `brand_id`, `model`, `serial_number`, `password`, `accessories`, `physical_condition`, `notes`, `created_at`, `updated_at`) VALUES
(1, 7, 25, 'XPRESS C460W', '06YGB8KG4E003EL', NULL, 'IMPRESORA', 'SE RECIBE IMPRESORA SAMSUNG COLOR GRIS CON NEGRO, SIN CABLE DE FUENTE, TAPA DE PAPEL DESMONTADA.', NULL, '2026-03-14 20:33:06', '2026-03-14 20:33:06'),
(2, 1, 5, 'Aspire One', 'LUSBT0800102804F382500', '0', 'laptop, disco duro mecánico externo de 250GB', 'color cafe, de 7 pulgadas la pantalla, un disco externo donde arranca el SO.', 'El equipo no le funciona la batería, tiene una falla en la entrada de voltaje, no sirve el flexor del HDD', '2026-03-14 23:03:21', '2026-03-14 23:03:21'),
(3, 1, 4, 'ASUS VIVOBOOK', 'S8N0CX135617357', '1991', 'LAPTOP, CARGADOR.', 'EL EQUIPO ES DE 16 PULGADAS EL COLOR ES NEGRO, EL EQUIPO ESTA EN BUENAS CONDICIONES', 'EL USUARIO DEJA EL NUMERO DE SU ESPOSA 2331518559', '2026-03-14 23:14:20', '2026-03-14 23:14:20'),
(4, 1, 5, 'SPIN', 'NXA9VAL00110301E186600', 'chiquir9810', 'Cargador, Laptop', 'ligeros rayones en toda el área, golpe ligero en equina / sin cargador original /lapiz touch', 'Revisión general y mantenimiento preventivo y correctivo', '2026-03-14 23:23:35', '2026-03-14 23:23:35'),
(5, 6, 20, 'windows tablet', 'sn', '2017', 'tablet y cargador', 'No manifiesta falla pero comenta que tarda aproximadamente 10 min en abrir whats app / no sabe si tiene antivirus', NULL, '2026-03-15 00:06:18', '2026-03-15 00:06:18'),
(6, 1, 1, 'VOSTRO 14 3000', '00', 'sn', NULL, 'COLOR NEGRO, DE 15.6 PULGADAS, ESTA EN BUENAS CONDICIONES.', NULL, '2026-03-15 00:31:43', '2026-03-15 00:31:43'),
(7, 5, 14, 'G50 NEO', '000', 'SN', NULL, 'EQUIPO COLOR CAFE, DE 6.2 PULGADAS EN BUENAS CONDICIONES', NULL, '2026-03-15 00:34:47', '2026-03-15 00:34:47'),
(8, 2, 39, 'sn', 'snn', 'sn', NULL, 'buena', NULL, '2026-03-15 00:38:11', '2026-03-15 00:38:11'),
(9, 9, 33, 'MPC-J285PW', NULL, NULL, 'DEJA IMPRESORA COLOR NEGRA, CARTUCHOS, SEGURO', NULL, NULL, '2026-03-15 00:40:36', '2026-03-15 00:40:36'),
(10, 1, 5, 'eee pc 900', NULL, NULL, 'laptop, cable de carga sin regulador', 'equipo de 9 pulgadas, no enciende con calcomania cat, cable de cargador sin regulador', NULL, '2026-03-15 00:43:15', '2026-03-15 00:43:15'),
(11, 1, 5, 'N19Q7', '13418830776', 'tiburon', NULL, 'Equipo de 15.6 pulgadas color negro en buenas condiciones.', NULL, '2026-03-15 00:46:13', '2026-03-15 00:46:13'),
(12, 1, 2, '15-FC0000LA', '5CD316CD3Q', NULL, NULL, 'EQUIPO EN BUENAS CONDICIONES', NULL, '2026-03-18 18:56:01', '2026-03-18 18:56:01'),
(13, 1, 2, 'PAVILON X360 CONVERTIBLE', '8CG230DWS', 'PAVILION', NULL, 'BUENA', NULL, '2026-04-04 22:59:47', '2026-04-04 22:59:47'),
(14, 1, 40, 'NOTBOOK LP 535U3C', 'HXE691DC900144E', NULL, 'CARGADOR', 'GOLPES EN LAS BISAGRAS IZQUIERDA Y DERECHA, TECLADO CON INTERMITENCIA, LA BATERIA NO RETIENE CARGA, ENCIENDE CON CARGADOR', 'ESTA BASTANTE GOLPEADA, DAÑO FISICO NO RETIENE CARGA,', '2026-04-04 23:05:25', '2026-04-06 18:59:57'),
(15, 5, 15, 'FRL-L23', NULL, NULL, 'FUNDA', 'PANTALLA ROTA', NULL, '2026-04-04 23:07:00', '2026-04-04 23:07:00'),
(16, 5, 12, 'Galaxi Grand Prime', NULL, NULL, NULL, 'Sucio, batería inflada', 'El equipo no esta en buenas condiciones', '2026-04-07 18:00:31', '2026-04-07 18:00:31'),
(17, 5, 13, 'Redmi Note 10S', NULL, NULL, NULL, 'Equipo sucio, con rasguños', NULL, '2026-04-07 18:01:35', '2026-04-07 18:01:35'),
(18, 1, 41, 'CORE BOOK X', 'CVOOKXK512G21062153', NULL, 'CARGADOR', 'NO TIENE LAS GOMAS ANTIBARRIDO', NULL, '2026-04-09 19:53:16', '2026-04-09 19:53:16'),
(19, 1, 41, 'core book x', NULL, NULL, NULL, NULL, NULL, '2026-04-09 23:18:06', '2026-04-09 23:18:06'),
(20, 1, 2, '240G7', 'SCG012F1KM', '3012', 'CARGADOR', 'ROTURA EN LA PARTE IZQUIERDA DE LA BISAGRA', 'SE REVISARA LA BISAGRA.', '2026-04-21 21:11:36', '2026-04-21 21:11:36'),
(21, 1, 2, '11-AA031LA', NULL, NULL, 'CARGADOR', 'DETALLES EN LA TAPA BAJA, RAYONES, CONTIENE SUCIEDAD', NULL, '2026-04-22 21:10:07', '2026-04-22 21:10:07'),
(22, 1, 3, 'LM1452', NULL, '1904', NULL, NULL, NULL, '2026-04-22 23:28:15', '2026-04-22 23:28:15'),
(23, 1, 5, 'travel mate', '12521212', '212122', 'ok', 'bueno', 'ok', '2026-05-05 20:17:53', '2026-05-05 20:17:53'),
(24, 1, 2, '14CM0033LA', '5CG93986DS', '3092', 'CARGADOR', 'BUENAS CONDICIONES', NULL, '2026-05-06 22:24:23', '2026-05-06 22:24:23'),
(25, 5, 13, '2203129G', NULL, NULL, NULL, 'PANTALLA DESPEGADA, NO ENCIENDE', NULL, '2026-05-11 22:51:11', '2026-05-11 22:51:11'),
(26, 1, 2, '14-dq1043cl', NULL, NULL, 'cargador', 'buenas condiciones', NULL, '2026-05-12 20:52:19', '2026-05-12 20:52:19'),
(27, 13, 42, 'sn', NULL, NULL, NULL, 'Buena', NULL, '2026-05-15 18:29:27', '2026-05-15 18:29:27'),
(28, 14, 43, 'S16', NULL, NULL, NULL, 'BUENO', NULL, '2026-05-15 18:31:43', '2026-05-15 18:31:43'),
(29, 1, 3, '81ST', NULL, NULL, NULL, NULL, NULL, '2026-05-16 19:17:33', '2026-05-16 19:17:33'),
(30, 1, 5, 'inspiron 1535', NULL, NULL, NULL, 'Bisagra Rota', NULL, '2026-05-16 20:27:19', '2026-05-16 20:27:19'),
(31, 1, 3, 'idead pad slim 3', NULL, NULL, NULL, NULL, NULL, '2026-05-16 22:39:53', '2026-05-16 22:39:53'),
(32, 1, 4, 'vivobook go14', NULL, NULL, 'mochila y cargador', 'buenas condiciones', NULL, '2026-05-18 19:03:08', '2026-05-18 19:03:08'),
(33, 1, 44, 'Macbook Air', NULL, NULL, 'cargador', 'buenas codiciones', NULL, '2026-05-18 23:28:47', '2026-05-18 23:28:47'),
(34, 1, 1, 'INSPIRON 3525', NULL, NULL, NULL, 'BISAGRA ROTA', NULL, '2026-05-20 17:33:02', '2026-05-20 17:33:02'),
(35, 5, 14, 'G50 5g', NULL, NULL, NULL, 'Display Roto', NULL, '2026-05-25 17:09:35', '2026-05-25 17:09:35'),
(36, 1, 4, 'FX507Z', NULL, NULL, NULL, 'NO ENCIENDE', NULL, '2026-05-25 19:03:08', '2026-05-25 19:03:08'),
(37, 1, 44, 'MackBook', NULL, NULL, 'Cargador, UBC USB', NULL, NULL, '2026-05-26 00:10:09', '2026-05-26 00:10:09'),
(38, 8, 29, 'DCP-T510W', NULL, NULL, NULL, NULL, NULL, '2026-05-26 18:11:41', '2026-05-26 18:11:41'),
(39, 1, 44, 'MacBook Pro', 'WQ030LFUATM', '1', 'CARGADOR', 'EQUIPO DE 2021 UN POCO DESCUIDADO Y SUCIA', NULL, '2026-05-27 19:00:00', '2026-05-27 19:00:00'),
(40, 9, 32, 'L3250', NULL, NULL, NULL, NULL, NULL, '2026-05-27 21:31:32', '2026-05-27 21:31:32'),
(41, 1, 2, 'g60', NULL, NULL, 'cargador', NULL, NULL, '2026-05-29 18:12:49', '2026-05-29 18:12:49'),
(42, 9, 32, 'L4150', NULL, NULL, 'CABLE USB', 'BUENA', NULL, '2026-06-05 23:01:48', '2026-06-05 23:01:48'),
(43, 9, 32, 'L4150', NULL, NULL, 'CABLE USB', 'BUENA', NULL, '2026-06-05 23:04:38', '2026-06-05 23:04:38'),
(44, 6, 45, 'Microsoft Surface Go 2', NULL, '2017', 'cargador, adaptador, usb 16gb', 'buena', NULL, '2026-06-06 17:07:45', '2026-06-06 17:07:45'),
(45, 9, 33, 'L3251', NULL, NULL, NULL, 'buena', NULL, '2026-06-08 22:00:36', '2026-06-08 22:00:36'),
(46, 1, 2, '14-DK1010LA', NULL, NULL, NULL, 'BISEL ROTO', NULL, '2026-06-10 00:11:22', '2026-06-10 00:11:22'),
(47, 1, 3, 'V15-IGL', NULL, NULL, 'CARGADOR Y USB DE 16GB', 'BUENA', NULL, '2026-06-17 17:38:57', '2026-06-17 17:38:57'),
(48, 1, 4, 'E410M', 'MBN0CX363165479', NULL, 'CARGADOR', 'REGULAR, TIENE UN ADAPTADOR DE TIPO-C ROTO EN LA ENTRADA.', NULL, '2026-06-22 16:56:28', '2026-06-22 16:56:28'),
(49, 1, 2, 'hp 245 gt', '5CG1061MLN', NULL, 'CARGADOR', 'LIGERA OPACIDAD Y SIN SOPORTE DE GOMA', 'rem048', '2026-06-22 20:00:18', '2026-06-22 20:00:18'),
(50, 1, 2, '245 G7', NULL, 'rem048', 'cargador.', 'buena', NULL, '2026-06-24 20:49:20', '2026-06-24 20:49:20'),
(51, 9, 33, 'MFC-J69400DW', 'U66629C3H618504', NULL, 'TINTAS', 'BUENA', NULL, '2026-06-25 22:37:37', '2026-06-25 22:37:37'),
(52, 1, 2, 'TPN-L141', NULL, NULL, 'CARGADOR', NULL, NULL, '2026-07-01 19:57:42', '2026-07-01 19:57:42'),
(53, 1, 3, 'IDEADPAD 14IGL05', NULL, NULL, 'CARGADOR', 'BUENA', NULL, '2026-07-04 17:29:30', '2026-07-04 17:29:30'),
(54, 5, 14, 'G7 PLUS', NULL, NULL, NULL, 'BUENO', NULL, '2026-07-04 17:43:22', '2026-07-04 17:43:22'),
(55, 8, 26, 'SMART TANK 500', NULL, NULL, NULL, 'BUENA', NULL, '2026-07-06 19:20:42', '2026-07-06 19:20:42'),
(56, 1, 2, '240 G2', NULL, 'turko', 'cargador', 'no sirve el puerto usb, y la bateria no retiene carga', NULL, '2026-07-10 19:56:18', '2026-07-31 17:32:40'),
(57, 1, 2, 'TPN-Q287', NULL, NULL, 'CARGADOR', 'BUENA', NULL, '2026-07-18 20:24:17', '2026-07-18 20:24:17'),
(58, 1, 2, 'TPN-Q183', NULL, NULL, 'CARGADOR', 'RUPTURA EN LA CARCASA INFERIOR DEL EQUIPO', NULL, '2026-07-20 20:07:27', '2026-07-20 20:07:27'),
(59, 9, 33, 'DCP-T730', 'U67686K4H204156', NULL, NULL, 'BUENA', NULL, '2026-07-23 20:45:53', '2026-07-23 20:45:53'),
(60, 4, 47, '23-r151la', '3CR6120BGX', NULL, 'CABLE DE FUENTE.', NULL, NULL, '2026-07-24 00:02:12', '2026-07-24 00:02:12'),
(61, 5, 13, 'POCO C40', NULL, NULL, NULL, 'DISPLAY ROTO', NULL, '2026-07-25 00:13:42', '2026-07-25 00:13:42'),
(62, 1, 2, '15-DB0004LA', 'CDN926517Q', '1996', 'CARGADOR', 'BUENA', NULL, '2026-07-28 23:34:41', '2026-07-28 23:34:41'),
(63, 5, 14, 'MOTO E7', NULL, NULL, NULL, 'BUENO', NULL, '2026-07-30 20:31:10', '2026-07-30 21:03:56'),
(64, 9, 33, 'DCP-T720DW', NULL, NULL, 'CABLE DE FUENTE Y CABLE DE DATOS', 'BUENA', NULL, '2026-08-03 19:23:51', '2026-08-03 19:23:51'),
(65, 1, 4, 'VIVOBOOK X1404V', NULL, 'Amoamiabuela', 'CARGADOR', NULL, NULL, '2026-08-04 17:46:31', '2026-08-04 18:04:59'),
(66, 9, 32, 'L1250', NULL, NULL, NULL, 'Buena', NULL, '2026-08-07 21:47:34', '2026-08-07 21:47:34'),
(67, 1, 2, '14-CF2512LA', '5CG208287Q', '200917', 'CARGADOR', 'SIN GOMAS TRASERAS PARTE SUPERIOR,RAYADA CARCASA SUPERIOR', NULL, '2026-08-08 16:55:57', '2026-08-08 16:55:57'),
(68, 5, 13, 'A', NULL, NULL, NULL, NULL, NULL, '2026-08-08 17:23:17', '2026-08-08 17:23:17'),
(69, 1, 2, '14-EM0027LA', NULL, 'C@rmen16', NULL, 'Buena', NULL, '2026-08-10 20:01:18', '2026-08-10 20:01:18'),
(70, 16, 48, 'A1489', NULL, NULL, NULL, NULL, NULL, '2026-08-13 20:15:02', '2026-08-13 20:15:02'),
(71, 5, 49, '8 PLUS', NULL, NULL, NULL, 'PANTALLA ROTA', NULL, '2026-08-13 20:16:30', '2026-08-13 20:16:30'),
(72, 9, 33, 'DCP-T426W', NULL, NULL, NULL, NULL, NULL, '2026-08-18 19:31:38', '2026-08-18 19:31:38'),
(73, 9, 30, 'HP DESKJET INK ADVANTAGE 2375', NULL, NULL, NULL, NULL, NULL, '2026-08-18 21:41:54', '2026-08-18 21:41:54'),
(74, 1, 2, 'TPN-117', 'CND5221YBM', NULL, 'CARGADOR', 'BISAGRA IZQUIERDA ROTA', NULL, '2026-08-24 20:55:00', '2026-08-24 20:55:00'),
(75, 1, 2, 'TPN-119', NULL, NULL, 'CARGADOR', NULL, NULL, '2026-08-28 00:50:42', '2026-08-28 00:50:42'),
(76, 9, 32, 'L3150', NULL, NULL, 'CABLE DE FUENTE DE ALIMENCACIÓN', NULL, NULL, '2026-08-29 18:36:11', '2026-08-29 18:36:11'),
(77, 1, 2, '15-DA0077LA', 'CDN92164G3', NULL, 'CARGADOR', NULL, NULL, '2026-09-01 00:29:57', '2026-09-01 00:29:57'),
(78, 1, 3, 'IdeadPad Slim 3', NULL, '2005123', 'Cargador', 'Buena', NULL, '2026-09-05 21:39:15', '2026-09-05 21:39:15'),
(79, 5, 12, 'GALAXY A05', NULL, '2580', NULL, 'DISPLAY ROTO', NULL, '2026-09-08 00:53:58', '2026-09-08 00:53:58'),
(80, 9, 33, 'DCP-710DW', NULL, NULL, 'CABLE DE FUENTE Y CABLE USB DE CONEXIÓN', 'REGULAR', NULL, '2026-09-11 23:51:15', '2026-09-11 23:51:15'),
(81, 1, 2, '14-AC146LA', NULL, NULL, 'CARGADOR, MALETIN', 'BUENA', NULL, '2026-09-24 00:44:11', '2026-09-24 00:44:11'),
(82, 1, 4, 'zectirus g14', NULL, '095276', 'cargador', NULL, NULL, '2026-09-24 16:50:04', '2026-09-24 16:50:04'),
(83, 1, 3, 'ideadpad 3 14IML05', NULL, 'n08072014', 'Cargador', 'Buenas condiciones', NULL, '2026-10-06 23:44:44', '2026-10-06 23:44:44'),
(84, 5, 14, 'g50', NULL, NULL, NULL, 'display roto', NULL, '2026-10-09 17:23:28', '2026-10-09 17:23:28'),
(85, 9, 33, 'DCP-T530DW', NULL, NULL, 'CAJA, CABLE DE FUENTE, CABLE USB.', 'BUENA', NULL, '2026-10-12 18:56:51', '2026-10-12 18:56:51'),
(86, 1, 50, 'VWNC51427-BL-S', NULL, NULL, NULL, 'BUENA', NULL, '2026-10-17 20:00:17', '2026-10-17 20:00:17'),
(87, 1, 2, 'ide pad 1 15IGL7', NULL, 'blas2008', 'CARGADOR', 'DISPLAY DAÑADO, RUPTURA EN LA PARTE POSTERIOR DEL TECLADO,', NULL, '2026-10-21 00:10:46', '2026-10-21 00:10:46'),
(88, 1, 2, '15-DY1002LA', NULL, NULL, 'CARGADOR Y MALETIN', 'BUENO', NULL, '2026-10-21 17:45:45', '2026-10-21 17:45:45'),
(89, 1, 3, 'n/a', 'n/a', NULL, 'SIN CARGADOR', 'REGULAR', 'PEQUEÑAS RAYADURAS, PATITA DESPEGADA Y CLIENTE MENCIONA QUE TIENE LENTITUD EXTREMA, AL ENCENDER SE ACTIVA COMPROBACION DE HDD', '2026-10-21 21:28:19', '2026-10-21 21:28:19'),
(90, 1, 51, 'HVY-WAP9', NULL, NULL, 'CARGADOR', 'PENDIENTE DE REVISAR', NULL, '2026-10-22 00:02:59', '2026-10-22 00:02:59'),
(91, 11, 52, 'BR-940733', '393740730476', NULL, 'ACCESORIOS', 'BUENA', NULL, '2026-10-26 22:42:24', '2026-10-26 22:42:24'),
(92, 5, 49, 'IPHONE 8 PLUS', NULL, NULL, NULL, 'BIEN', NULL, '2026-11-05 21:12:53', '2026-11-05 21:12:53'),
(93, 17, 53, 'Aspire x1430', NULL, NULL, NULL, 'Bien', NULL, '2026-11-08 00:36:17', '2026-11-08 00:36:17'),
(94, 18, 54, 'CHARAGE5', NULL, NULL, 'CABLE', 'NO SE VINCULA', NULL, '2026-11-13 23:25:57', '2026-11-13 23:25:57'),
(95, 9, 31, 'G2110', NULL, NULL, NULL, 'BUENA', NULL, '2026-11-15 19:14:17', '2026-11-15 19:14:17'),
(96, 9, 32, 'L3210', NULL, NULL, NULL, 'buena', NULL, '2026-11-20 21:24:42', '2026-11-20 21:24:42'),
(97, 9, 33, 'DCP-T510DW', NULL, NULL, NULL, 'NO ENCIENDE', NULL, '2026-11-21 18:27:02', '2026-11-21 18:27:02'),
(98, 1, 3, 'IDEADPAD 3 15IIL05', NULL, NULL, NULL, 'BIEN', NULL, '2026-11-24 00:01:46', '2026-11-24 00:01:46'),
(99, 9, 32, '38155', NULL, NULL, NULL, 'buena', NULL, '2026-11-26 21:24:11', '2026-11-26 21:24:11'),
(100, 9, 33, 'DCP-T510DW', NULL, NULL, NULL, 'BIEN', NULL, '2026-11-29 00:15:10', '2026-11-29 00:15:10'),
(101, 9, 33, 'DCP-T920DW', NULL, NULL, NULL, 'BUENA', NULL, '2026-12-01 20:31:49', '2026-12-01 20:31:49'),
(102, 9, 32, 'L6171', NULL, NULL, NULL, 'NO ENCIENDE', NULL, '2026-12-02 22:08:01', '2026-12-02 22:08:01'),
(103, 1, 2, '7265NGW', NULL, NULL, NULL, 'NO ENCIENDE', NULL, '2026-12-02 23:38:31', '2026-12-02 23:38:31'),
(104, 19, 55, '32H5G', NULL, NULL, 'Soporte', 'Buena', NULL, '2026-12-03 18:32:48', '2026-12-03 18:32:48'),
(105, 5, 14, 'MOTO G8 PLUS', NULL, NULL, NULL, 'DISPLAY ROTO', NULL, '2026-12-04 00:23:41', '2026-12-04 00:23:41'),
(106, 5, 56, 'CPH2669', NULL, NULL, NULL, 'BIEN', NULL, '2026-12-11 23:39:51', '2026-12-11 23:39:51');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `device_types`
--

CREATE TABLE `device_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `requires_password` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `device_types`
--

INSERT INTO `device_types` (`id`, `name`, `requires_password`, `created_at`, `updated_at`) VALUES
(1, 'Laptop', 1, '2026-03-14 20:13:12', '2026-03-14 20:13:12'),
(2, 'PC de Escritorio', 1, '2026-03-14 20:13:34', '2026-03-14 20:13:34'),
(3, 'Mini PC', 1, '2026-03-14 20:13:51', '2026-03-14 20:13:51'),
(4, 'All in One', 1, '2026-03-14 20:14:06', '2026-03-14 20:14:06'),
(5, 'Smartphone', 1, '2026-03-14 20:14:27', '2026-03-14 20:14:27'),
(6, 'Tablet', 1, '2026-03-14 20:14:35', '2026-03-14 20:14:35'),
(7, 'Impresora láser', 0, '2026-03-14 20:14:46', '2026-03-14 20:14:46'),
(8, 'Impresora de tinta', 0, '2026-03-14 20:14:57', '2026-03-14 20:14:57'),
(9, 'Impresora Multifuncional', 0, '2026-03-14 20:15:10', '2026-03-14 20:15:10'),
(10, 'Impresora térmica', 0, '2026-03-14 20:15:23', '2026-03-14 20:15:23'),
(11, 'Monitor', 0, '2026-03-14 20:15:43', '2026-03-14 20:15:43'),
(12, 'Proyector', 0, '2026-03-14 20:15:51', '2026-03-14 20:15:51'),
(13, 'Lector de Codigo', 0, '2026-05-15 18:26:35', '2026-05-15 18:26:35'),
(14, 'Reloj Inteligente', 0, '2026-05-15 18:26:50', '2026-05-15 18:26:50'),
(15, 'PLAYSTATION', 0, '2026-07-21 19:02:15', '2026-07-21 19:03:10'),
(16, 'IPAD', 0, '2026-08-13 20:12:54', '2026-08-13 20:12:54'),
(17, 'CPU', 0, '2026-11-08 00:33:57', '2026-11-08 00:33:57'),
(18, 'Bocina', 0, '2026-11-13 23:23:39', '2026-11-13 23:23:39'),
(19, 'Smart tv', 0, '2026-12-03 18:30:51', '2026-12-03 18:30:51');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `failed_jobs`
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
-- Estructura de tabla para la tabla `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_03_01_234420_create_device_types_table', 1),
(5, '2026_03_02_185611_create_brands_table', 1),
(6, '2026_03_02_211523_create_statuses_table', 1),
(7, '2026_03_02_211532_create_customers_table', 1),
(8, '2026_03_02_211539_create_devices_table', 1),
(9, '2026_03_02_211545_create_orders_table', 1),
(10, '2026_03_02_211552_create_order_status_history_table', 1),
(11, '2026_03_02_211558_create_order_notes_table', 1),
(12, '2026_03_02_211605_create_repairs_table', 1),
(13, '2026_03_02_211612_create_payments_table', 1),
(14, '2026_03_02_211619_create_deliveries_table', 1),
(15, '2026_03_02_215451_create_roles_table', 1),
(16, '2026_03_02_215522_add_role_id_to_users_table', 1),
(17, '2026_03_02_220030_add_role_id_to_users_table', 1),
(18, '2026_03_02_220035_add_diagnosis_fields_to_orders_table', 1),
(19, '2026_03_02_220539_create_personal_access_tokens_table', 1),
(20, '2026_03_02_221411_add_images_to_order_notes_table', 1),
(21, '2026_03_06_192600_add_diagnosis_fields_to_orders_table', 1),
(22, '2026_03_11_003234_add_requires_password_to_device_types_table', 1),
(23, '2026_03_12_183741_add_fields_to_repairs_table', 1),
(24, '2026_03_12_222145_fix_brands_unique_constraint', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `folio` varchar(255) NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `status_id` bigint(20) UNSIGNED NOT NULL,
  `issue_reported` text NOT NULL,
  `diagnosis` text DEFAULT NULL,
  `follow_up` text DEFAULT NULL,
  `solution` text DEFAULT NULL,
  `diagnosis_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`diagnosis_images`)),
  `follow_up_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`follow_up_images`)),
  `solution_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`solution_images`)),
  `technical_notes` text DEFAULT NULL,
  `estimated_cost` decimal(10,2) DEFAULT NULL,
  `estimated_days` int(11) DEFAULT NULL,
  `promised_date` timestamp NULL DEFAULT NULL,
  `created_by` varchar(255) NOT NULL,
  `assigned_to` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `orders`
--

INSERT INTO `orders` (`id`, `folio`, `customer_id`, `device_id`, `status_id`, `issue_reported`, `diagnosis`, `follow_up`, `solution`, `diagnosis_images`, `follow_up_images`, `solution_images`, `technical_notes`, `estimated_cost`, `estimated_days`, `promised_date`, `created_by`, `assigned_to`, `created_at`, `updated_at`) VALUES
(1, 'DXZ-032026-00001', 1, 1, 4, 'Revisar por que no imprime.', 'No efectúa ni escaneo ni impresión por ningún medio.', 'El usuario deja la impresora bajo su voluntad.', NULL, NULL, NULL, NULL, 'Realizar una inspeccion general de la impresora para verificar por que no imprime', NULL, NULL, NULL, 'Administrador', NULL, '2026-03-14 20:33:06', '2026-03-14 22:58:26'),
(2, 'DXZ-032026-00002', 2, 2, 3, 'Instalar un SO que soporte el equipo sea de cualquier linea', 'Instalar un SO que pueda soportar el equipo', 'Se realizo varias pruebas con diferentes distribuciones de linux y ANTILINUX es el ideal para el soporte del equipo', 'Se instalal SO de distribución de linux', NULL, NULL, NULL, 'El equipo es muy viejo se tendra que usar linux para el soporte de carga de SO', 250.00, NULL, NULL, 'Administrador', NULL, '2026-03-14 23:03:21', '2026-03-14 23:10:04'),
(3, 'DXZ-032026-00003', 3, 3, 3, 'Antivirus', 'Instalar Antivirus', 'Se realizo la inspección del equipo y se encontró variedades de excepciones y virus en el equipo', 'Instalación de Antivirus por 1 año', NULL, NULL, NULL, NULL, 250.00, NULL, NULL, 'Administrador', NULL, '2026-03-14 23:14:21', '2026-03-14 23:17:10'),
(4, 'DXZ-032026-00004', 4, 4, 3, 'hundimiento en la zona del mouse esquina inferior derecha, el programa adobe reader se cierra repentinamente, cuando va a acceder a google tarda tiempo en abrir, manifiesta que no conoce si tiene antivirus, solicita revisión y limpieza general, manifiesta que noto presencia de hormigas', 'Mantenimiento General e instalación de antivirus', 'El pencil ya funciona correctamente.', 'Licencia de office, instalacion de antivirus y mantenimiento general', NULL, NULL, NULL, NULL, 250.00, NULL, NULL, 'Administrador', NULL, '2026-03-14 23:23:36', '2026-03-14 23:27:23'),
(5, 'DXZ-032026-00005', 5, 5, 3, 'Lentitud al abrir whats appa y solicita revisión y limpieza general', 'El equipo presenta varios archivos contaminados por un virus que se encontro', 'Se instalara un antivirus', 'Se actualiza los parches de Windows y se instala un antivirus y un optimizador.', NULL, NULL, NULL, NULL, 250.00, NULL, NULL, 'Administrador', NULL, '2026-03-15 00:06:20', '2026-03-15 00:18:50'),
(6, 'DXZ-032026-00006', 6, 6, 3, 'licencia de office', 'Licencia de office', 'Instalación de licencia de office permanente', 'Licencia de office permanente', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Administrador', NULL, '2026-03-15 00:31:43', '2026-03-15 00:33:07'),
(7, 'DXZ-032026-00007', 7, 7, 3, 'BLOQUEO DE CUENTA', NULL, NULL, 'Se realiza desbloqueo de sistema', NULL, NULL, NULL, NULL, 450.00, NULL, NULL, 'Administrador', NULL, '2026-03-15 00:34:48', '2026-05-02 21:19:55'),
(8, 'DXZ-032026-00008', 8, 8, 3, 'Instalación de POS', NULL, NULL, 'Instalacion de POS', NULL, NULL, NULL, NULL, 450.00, NULL, NULL, 'Administrador', NULL, '2026-03-15 00:38:12', '2026-03-15 00:39:07'),
(9, 'DXZ-032026-00009', 9, 9, 3, 'ALMACENAMIENTO DE TINTA LLENO, LAS ALMOHADILLAS, REVISAR LOS RODILLOS HAY VECES QUE JALA 2 HOJAS ALA VEZ', 'Counter al limite, sensor de impresión no funciona', 'Se realiza un reseteo completo de la impresora para reiniciar el conteo para eliminar la sección de almacenamiento de tinta', 'Sin solución', NULL, NULL, NULL, NULL, 450.00, NULL, NULL, 'Administrador', NULL, '2026-03-15 00:40:37', '2026-06-19 16:39:02'),
(10, 'DXZ-032026-00010', 10, 10, 3, 'no enciende, pero si enciende los led', 'El voltaje no llega al procesador', 'El procesador no muestra arranque', 'no se aplico solucion', NULL, NULL, NULL, NULL, 250.00, NULL, NULL, 'Administrador', NULL, '2026-03-15 00:43:15', '2026-04-10 20:12:08'),
(11, 'DXZ-032026-00011', 11, 11, 3, 'La pantalla muestra inestabilidad y parpadeos frecuentes', 'Se encontró la bisagra mal ajustada', 'SE REALIZA ACOMODO DEL CABLE PARA EVITAR QUE LA VISAGRA SIGA APLASTANDO EL CABLE', 'SE REALIZA ACOMODO DEL CABLE PARA EVITAR QUE LA BISAGRA SIGA APLASTANDO EL CABLE', NULL, NULL, NULL, NULL, 250.00, NULL, NULL, 'Administrador', NULL, '2026-03-15 00:46:13', '2026-03-15 00:48:19'),
(12, 'DXZ-032026-00012', 12, 12, 3, 'CODELDRAW', 'INSTALACION DE LICENCIA Y SOFTWARE CORELDRAW', 'SE INSTALA LICENCIA Y SOFTWARE DE CORELDRAW', 'INSTALACION DE CORELDRAW CON LICENCIA', NULL, NULL, NULL, 'INSTALACION DEL SOFTWARE CODELDRAW Y LICENCIA PERMANENTE', 400.00, NULL, NULL, 'Administrador', NULL, '2026-03-18 18:56:01', '2026-03-18 19:13:56'),
(13, 'DXZ-042026-00001', 10, 13, 3, 'LICENCIA DE OFFICE', 'Licencia office 365', NULL, 'Se instala office 365 con licencia permanente', NULL, NULL, NULL, NULL, 349.99, NULL, NULL, 'Administrador', NULL, '2026-04-04 22:59:48', '2026-04-04 23:32:37'),
(14, 'DXZ-042026-00002', 10, 14, 3, 'REVISION GENERAL DEL EQUIPO Y CAMBIO DE BATERIA', 'Batería inflada y bisagra plástica dañada', NULL, 'No se aplica solucion', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Administrador', 'Mario alexis', '2026-04-04 23:05:25', '2026-04-11 21:19:25'),
(15, 'DXZ-042026-00003', 10, 15, 3, 'CAMBIO DE DISPLAY', 'Cambio de display, de bateria y conector de bateria', NULL, 'Cambio de display, de conector de bateria, de bateria', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Administrador', NULL, '2026-04-04 23:07:01', '2026-04-28 21:36:35'),
(16, 'DXZ-042026-00004', 13, 16, 2, 'El cliente Solicita cambio de batería', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 250.00, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-04-07 18:00:31', '2026-04-10 20:01:31'),
(17, 'DXZ-042026-00005', 13, 17, 2, 'No enciende', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 300.00, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-04-07 18:01:35', '2026-04-10 20:01:51'),
(18, 'DXZ-042026-00006', 14, 18, 3, 'REVISION DEL TECLADO, ELIMINAR SOFTWARE.', 'El equipo sufrió daño por humedad, afectando principalmente el teclado de forma irreversible', NULL, 'Aquisicion de teclado externo', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', 'Mario alexis', '2026-04-09 19:53:16', '2026-04-10 19:52:21'),
(19, 'DXZ-042026-00007', 14, 19, 3, 'REINSTALACION DE SO\nRESPALDO DE DATOS\nLICENCIA DE OFFICE', 'Reseteo, instalación de paquetería y antivirus', NULL, 'Se instala las aplicaciones solicitadas y se entrega', NULL, NULL, NULL, NULL, 550.00, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-04-09 23:18:06', '2026-04-13 17:32:56'),
(20, 'DXZ-042026-00008', 15, 20, 3, 'REVISION GENERAL', NULL, NULL, 'Solo Limpieza', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-04-21 21:11:36', '2026-04-22 23:12:45'),
(21, 'DXZ-042026-00009', 16, 21, 3, 'RESETEO\nPAQUETERIA', 'Instalación de SO y paqueteria', NULL, 'INSTALACION DE SO LINUX DISTRIBUCION ZORIN LITE 16', NULL, NULL, NULL, NULL, 800.00, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-04-22 21:10:08', '2026-04-28 22:08:05'),
(22, 'DXZ-042026-00010', 17, 22, 3, 'Paquetería de office', 'Instalación de paqueteria', NULL, 'Se instala paquetería', NULL, NULL, NULL, NULL, 300.00, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-04-22 23:28:16', '2026-04-22 23:30:04'),
(23, 'DXZ-052026-00001', 9, 23, 3, 'ok', NULL, NULL, 'ok', NULL, NULL, NULL, 'ok', 1000.00, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-05 20:17:53', '2026-05-05 20:21:16'),
(24, 'DXZ-052026-00002', 18, 24, 3, 'NO RETIENE CARGA, LIMPIEZA GENERAL. INSTALACION DE OFFICE', NULL, NULL, 'LIMPIEZA, REVISION, E INSTALACION DE PAQUETERIA CON LICENCIA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-06 22:24:23', '2026-05-07 00:39:44'),
(25, 'DXZ-052026-00003', 19, 25, 3, 'REVISION GENERAL DEL SMARTPHONE', 'Cambio de display', 'Se ordena pieza', 'Cambio de display', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-11 22:51:11', '2026-05-19 23:47:12'),
(26, 'DXZ-052026-00004', 20, 26, 3, 'PAQUETERIA CON LICENCIA', 'SE INSTALA PAQUETERIA CON LICENCIA', NULL, 'SE INSTALA PAQUETERIA Y SE REINSTALA DRIVERS DEL TECLADO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-12 20:52:19', '2026-05-12 21:19:17'),
(27, 'DXZ-052026-00005', 21, 27, 3, 'No Funciona', NULL, NULL, 'Se revisa y funciona correctamente', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-15 18:29:27', '2026-05-19 00:11:09'),
(28, 'DXZ-052026-00006', 21, 28, 3, 'Gestión de configuración', NULL, NULL, 'No se aplica solucion', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-15 18:31:43', '2026-05-19 00:12:36'),
(29, 'DXZ-052026-00007', 22, 29, 3, 'BLOQUEO DE PIN', NULL, NULL, 'No se aplica Solucion\nSe extrajo un archivo que el cliente requeria', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-16 19:17:33', '2026-05-16 21:06:55'),
(30, 'DXZ-052026-00008', 23, 30, 3, 'Reparar Bisagra', 'Daño severo en las coronas de sujeción del soporte del display', NULL, 'Reconstrucción con adhesivo de cianoacrilato y bicarbonato de sodio', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, '2026-05-19 23:45:22'),
(31, 'DXZ-052026-00009', 24, 31, 3, 'INSTALACION DE ANTIVIRUS Y PAQUETERIA', 'Instalacion de aplicaciones', NULL, 'Se instala aplicaciones', NULL, NULL, NULL, NULL, 500.00, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-16 22:39:53', '2026-05-17 00:28:22'),
(32, 'DXZ-052026-00010', 25, 32, 3, 'licencia alternativa de paqueteria', 'PAQUETERIA ALTERNATIVA', NULL, 'Se instala paquetería con licencia alternativa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-18 19:03:10', '2026-05-18 19:08:54'),
(33, 'DXZ-052026-00011', 24, 33, 3, 'Instalacion de aplicaciones', 'Instalación de programas', NULL, 'Se realiza instalación de programas', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-18 23:28:47', '2026-05-19 18:51:32'),
(34, 'DXZ-052026-00012', 23, 34, 3, 'BIASAGRA ROTA', NULL, NULL, 'SE REALIZA REPARACION DE BISAGRA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-20 17:33:02', '2026-05-20 17:33:35'),
(35, 'DXZ-052026-00013', 26, 35, 3, 'Cambio de display', 'CAMBIO DE DISPLAY', NULL, 'Se realiza Cambio de display', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-25 17:09:35', '2026-05-25 20:56:28'),
(36, 'DXZ-052026-00014', 27, 36, 3, 'VERIFICAR POR QUE NO ENCIENDE', 'REPARACIÓN DE BISAGRAS', NULL, 'Reparación de bisagras.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-25 19:03:08', '2026-09-29 22:54:36'),
(37, 'DXZ-052026-00015', 28, 37, 3, 'REINSTALACION DE SISTEMA OPERATIVO', 'Se realiza reinstalacion de SO', NULL, 'Se resetea e instala SO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-26 00:10:09', '2026-05-27 18:46:33'),
(38, 'DXZ-052026-00016', 29, 38, 3, 'LIMPIEZA DE ALMOHADILLA', 'Cambio de Almohadillas', NULL, 'Se habla con la clienta y con el ing. juan bernardo, donde llegaron a un acuerdo donde la empresa delux computación, le realiza una donacion de una impresora DCP-T530 ala escuela lic. benito juarez, debido a que la clienta es representante de dicha escuela y la impresora DCP-T520 queda a resguardo de la empresa delux computación.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-26 18:11:42', '2026-06-19 16:34:47'),
(39, 'DXZ-052026-00017', 28, 39, 3, 'RESPALDO DE INFORMACIÓN\nRESETEO\nREINSTALACION DE SO', NULL, NULL, 'Se realiza reseteo, instalacion MacOS, respaldo de informacion e instalacion de paqueteria con licencia alternativa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-27 19:00:01', '2026-06-02 22:52:32'),
(40, 'DXZ-052026-00018', 30, 40, 3, 'No imprime', 'Reseteo de contador', NULL, 'Se realiza reseteo de contador', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-27 21:31:32', '2026-05-29 21:26:33'),
(41, 'DXZ-052026-00019', 5, 41, 3, 'configuracion general', 'Slot y Memoria Ram dañadas.', 'Se recibe pieza', 'Se remplaza ram, se instala programas, se instala sistema operativo windows 7', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-05-29 18:12:49', '2026-06-06 17:04:48'),
(42, 'DXZ-062026-00001', 31, 42, 3, 'NO IMPRIME A COLOR, NO JALA LAS HOJAS DE LA BANDEJA DE ATRAS.', 'Cabezal Sucio y limite de hojas permitidas', NULL, 'Se realizo limpieza virtual de cabezal, se realizo reseteo del contador de impresiones, se realizo limpieza general de boquillas de tinta', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', 'Mario alexis', '2026-06-05 23:01:48', '2026-06-06 17:34:50'),
(43, 'DXZ-062026-00002', 31, 43, 4, 'NO IMPRIME A COLOR, NO JALA LAS HOJAS DE LA BANDEJA DE ATRAS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-06-05 23:04:38', '2026-06-06 17:26:24'),
(44, 'DXZ-062026-00003', 5, 44, 3, 'INSTALACION DE WINDOWS 10', 'Reseteo y reinstalación de sistema operativo 10', NULL, 'INSTALACION DE WINDOWS 10, INSTALACION DE APLICACIONES, INSTALACION DE PAQUETERIA CON LICENCIA ALTERNATIVA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-06-06 17:07:45', '2026-06-06 23:28:33'),
(45, 'DXZ-062026-00004', 30, 45, 3, 'NO IMPRIME', 'Cambio de almohadillas y de manguera de residuos', NULL, 'Se realiza cambio de almohadillas de cabezal, de residuos, reseteo de contador de impresiones y reajuste de manguera de residuos.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-06-08 22:00:36', '2026-06-19 16:31:07'),
(46, 'DXZ-062026-00005', 32, 46, 3, 'CAMBIO DE BISEL.', 'BISELO ROTO', NULL, 'Se realiza cambio de bisel', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-06-10 00:11:22', '2026-06-10 00:21:26'),
(47, 'DXZ-062026-00006', 34, 47, 3, 'INSTALACION DE AUTOCAD CON LICENCIA', 'INSTALACIÓN DE PROGRAMAS', NULL, 'Se realiza instalación del programa solicitado', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-06-17 17:38:58', '2026-06-17 20:00:13'),
(48, 'DXZ-062026-00007', 35, 48, 3, 'DIAGNOSTICO', 'Cambio de bateria', 'Se pide bateria original', 'BATERIA REMPLAZADA, EQUIPO FUNCIONANDO CORRECTAMENTE.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-06-22 16:56:28', '2026-06-23 21:23:15'),
(49, 'DXZ-062026-00008', 36, 49, 4, 'esta demasiado lenta, el cleinte manifiesta que nunca se le ha dado mantenimiento', NULL, NULL, NULL, NULL, NULL, NULL, 'contraseña rem048', NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-06-22 20:00:18', '2026-06-25 18:19:32'),
(50, 'DXZ-062026-00009', 36, 50, 3, 'Se realizara cambio de disco hdd a ssd.', 'Lentitud en el login. Cambio de disco HDD a SSD.', 'Llega en 2 días el disco SSD 1TB', 'Cambio de disco HDD a SSD 1TB, instalación de Windows 11 y respaldo de información del HDD.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-06-24 20:49:20', '2026-06-25 18:25:25'),
(51, 'DXZ-062026-00010', 37, 51, 3, 'ERROR 770\nDISPLAY MUESTRA ERROR DE QUE NO SE PUEDE INICIALIZAR', 'DAÑO EN CABEZAL, DAÑO DE TARJETA LOGICA', NULL, 'SIN SOLUCIÓN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-06-25 22:37:37', '2026-08-25 23:50:16'),
(52, 'DXZ-072026-00001', 34, 52, 3, 'PROGRAMAS', 'INSTALACIÓN DE PROGRAMAS.', NULL, 'SE INSTALAN PROGRAMAS PEDIDO POR EL CLIENTE.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-07-01 19:57:43', '2026-07-01 21:12:11'),
(53, 'DXZ-072026-00002', 38, 53, 3, 'ELIMINAR CONTRASEÑA', 'REINSTALACIÓN DE SO', NULL, 'INSTALACIÓN DE SISTEMA OPERATIVO, E INSTALACION DE PROGRAMAS BASICOS.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-07-04 17:29:30', '2026-07-04 22:11:22'),
(54, 'DXZ-072026-00003', 39, 54, 3, 'CAMBIO DE BATERIA', 'CAMBIO DE BATERIA, CAMBIO DE DISPLAY, CAMBIO DE PIN DE CARGA, CAMBIO DE HOME', 'SE ORDENA PIEZAS LLEGAN EL LUNES 06/06/2026', 'SE REALIZA CAMBIO DE DISPLAY, CAMBIO DE BATERIA Y CAMBIO DE HOME.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-07-04 17:43:22', '2026-07-07 00:43:42'),
(55, 'DXZ-072026-00004', 40, 55, 2, 'NO JALA LA TINTA, SI IMPRIME, IMPRIME EN TONOS AMARILLOS DE IMPRESIONES DIFERENTES', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-07-06 19:20:43', '2026-07-31 17:28:03'),
(56, 'DXZ-072026-00005', 41, 56, 3, 'LIMPIEZA GENERAL', NULL, NULL, 'Se repara bisagras y flex de encendido.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-07-10 19:56:19', '2026-11-24 19:15:06'),
(57, 'DXZ-072026-00006', 42, 57, 3, 'PROGRAMAS BASICOS', 'Instalaciones y actualizaciones del equipo.', NULL, 'INSTALACION DE PROGRAMAS, Y ACTUALIZACION DE PARCHES DE SEGURIDAD Y BIOS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-07-18 20:24:17', '2026-07-18 21:22:58'),
(58, 'DXZ-072026-00007', 43, 58, 3, 'REVISAR POR QUE SE APAGA REPENTINAMENTE.', 'Cambiar de sistema operativo por poco almacenamiento que tiene el equipo', NULL, 'Se instala una distribución de Linux Zorin Lite OS, para remplazo de uso de Windows por qué tiene almacenamiento menor de 32gb dejando con 22gb disponibles para su uso con Linux', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', 'Mario Alexis Vazquez Peralta', '2026-07-20 20:07:27', '2026-07-30 20:47:07'),
(59, 'DXZ-072026-00008', 44, 59, 3, 'LA CAMA DE ESCANEO SALE CON RAYAS NEGRAS INTERCALADO', 'ATASCO DE PAPEL, LIMPIEZA DE RODILLO Y MANTENIMIENTO/LIMPIEZA DE CABEZAL', 'Se realiza prueba de impresión y sale una raya manchada ala mitad de la hoja', 'ATASCO DE PAPEL, LIMPIEZA DE RODILLO Y MANTENIMIENTO/LIMPIEZA DE CABEZAL', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-07-23 20:45:53', '2026-07-23 23:42:06'),
(60, 'DXZ-072026-00009', 45, 60, 3, 'LINEAS EN EL DISPLAY PARTE SUPERIOR Y PARTE INFERIOR,', 'Cambio de display', NULL, 'SIN SOLUCIÓN APLICADA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-07-24 00:02:12', '2026-08-12 21:03:13'),
(61, 'DXZ-072026-00010', 46, 61, 3, 'CAMBIO DE DISPLAY', 'CAMBIO DE DISPLAY', NULL, 'CAMBIO DE DISPLAY', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-07-25 00:13:42', '2026-07-27 16:42:32'),
(62, 'DXZ-072026-00011', 47, 62, 3, 'REINSTALACION DE SISTEMA OPERATIVO Y PROGRAMAS', 'Cambio de disco HDD A SSD, INSTALACIÓN DE PROGRAMAS', NULL, 'Cambio de hdd a ssd, instalacion de Windows 10, instalación de programas de oficina con licencia alternativa y configuración general', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-07-28 23:34:41', '2026-07-30 20:26:46'),
(63, 'DXZ-072026-00012', 48, 63, 3, 'FORMATEO', 'Reseteo', NULL, 'Formateo', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', 'Mario alexis', '2026-07-30 20:31:10', '2026-07-30 22:40:00'),
(64, 'DXZ-082026-00001', 49, 64, 3, 'El cliente comenta que le lanza la alerta de tinta llena y bloqueo.', 'LIMPIEZA SENSOR Y ENCODER', NULL, 'LIMPIEZA DE CINTA ENCODER Y SENSOR.', NULL, NULL, NULL, 'Revisar las almohadillas', NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-08-03 19:23:51', '2026-08-08 22:03:38'),
(65, 'DXZ-082026-00002', 32, 65, 3, 'PAQUETERIA  Y APLICACIONES DE OFICINA', 'INSTALACIÓN DE PAQUETERIA', NULL, 'SE INSTALA PAQUETERIA E APLICACIONES BASICAS DE ADMINISTRACIÓN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', 'Mario alexis', '2026-08-04 17:46:32', '2026-08-04 20:20:43'),
(66, 'DXZ-082026-00003', 50, 66, 3, 'No imprime', 'Atasco de Hoja', NULL, 'SE REALIZA DESATASCO DE PAPEL, ADEMAS SE REALIZO PURGA Y LIMPIEZA DE RODILLO Y CINTA ENCODER Y FINALMENTE LIMPIEZA GENERAL DEL EQUIPO Y DEL CABEZAL.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-08-07 21:47:34', '2026-08-08 00:36:04'),
(67, 'DXZ-082026-00004', 51, 67, 3, 'REVICIÓN GENERAL', 'TARJETA DE WIFI Y MOUSEPAD DAÑADO, REINSTALACION DE SISTEMA OPERATIVO E INSTALACION DE PROGRAMAS BASICOS', NULL, 'REINSTALACION DE SISTEMA OPERATIVO, INSTALACION DE PROGRAMAS ADMINISTRATIVOS E INSTALACION DE PAQUETERIA CON LICENCIA ALTERNATIVA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-08-08 16:55:58', '2026-08-11 23:38:42'),
(68, 'DXZ-082026-00005', 48, 68, 3, 'BLOQUEO', NULL, NULL, 'Sin solución', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-08-08 17:23:17', '2026-10-19 19:47:04'),
(69, 'DXZ-082026-00006', 52, 69, 3, 'Revisión General', 'Limpieza general.', NULL, 'Limpieza y revisión general de la laptop', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-08-10 20:01:18', '2026-08-10 21:21:04'),
(70, 'DXZ-082026-00007', 53, 70, 2, 'NO ENCIENDE', 'DISPLAY ROTO', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-08-13 20:15:03', '2026-09-26 20:20:40'),
(71, 'DXZ-082026-00008', 53, 71, 2, 'NO ENCIENDE', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-08-13 20:16:30', '2026-10-05 21:10:08'),
(72, 'DXZ-082026-00009', 54, 72, 3, 'IMPRIME LENTO Y MANCHA LAS IMPRESIONES', 'ATASCO DE PAPEL', NULL, 'Desatasco de papel, limpieza profunda de cabezal, mantenimiento y limpieza general de los componentes.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-08-18 19:31:39', '2026-08-20 18:46:06'),
(73, 'DXZ-082026-00010', 55, 73, 3, 'NO RECONOCE LOS CARTUCHOS.', NULL, NULL, 'NO SE APLICA SOLUCION', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-08-18 21:41:54', '2026-08-25 23:42:00'),
(74, 'DXZ-082026-00011', 56, 74, 3, 'REPARACIÓN DE BISAGRA PARTE IZQUIERDA, E INSTALACION DE PAQUETERIA CON LICENCIA ALTERNATIVA PERMANENTE', NULL, NULL, 'Reparación de bisagra, cables de cámara web y de wifi, instalación de programas y paquetería con licencia alternativa permanente', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-08-24 20:55:00', '2026-09-01 17:40:22'),
(75, 'DXZ-082026-00012', 57, 75, 4, 'ACTUALIZACION.', NULL, NULL, NULL, NULL, NULL, NULL, 'REVISAR RAM, PROCESADOR Y TIPO DE ALMACENAMIENTO', NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-08-28 00:50:42', '2026-08-28 01:02:58'),
(76, 'DXZ-082026-00013', 58, 76, 3, 'EL CLIENTE MENCIONA QUE TIENE LOS INYECTORES TAPADOS, IMPRIME DESCOLORIDO,', 'Amortiguadores de color vacios, mangueras deterioradas.', NULL, 'SE REALIZO LIMPIEZA DE CABEZAL \nPURGA DE 3 AMORTIGUADORES\nLIMPIEZA DE CABEZAL Y PURGA SOFTWARE.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', 'Mario Alexis Vazquez Peralta', '2026-08-29 18:36:12', '2026-09-01 18:29:37'),
(77, 'DXZ-092026-00001', 59, 77, 3, 'CAMBIO DE DISCO HDD A UNIDAD DE ESTADO SOLIDO, E INSTALACION DE', 'Cambio de almacenamiento de HDD  a SDD', NULL, 'Cambio de almacenamiento, instalacion de programas basicos, instalacion de programas con licencia alternativa permanente, respaldo de información con softwere de recuperación', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-09-01 00:29:57', '2026-09-03 18:07:47'),
(78, 'DXZ-092026-00002', 60, 78, 3, 'Limpieza general, actualizacion de paqueteria con licencia.', 'CAMBIO DE ANTIVIRUS, Y ACTUALIZACION DE PAQUETERIA.', NULL, 'SE ACTUALIZA VERSION DE PAQUETERIA, SE INSTALA ANTIVIRUS POR COBERTURA DE 1 AÑO, SE REGISTRA CORREO PERSONAL DEL CLIENTE ALA CUENTA DE LA LAPTOP, Y SE RESTABLECE LA CONTRASEÑA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-09-05 21:39:16', '2026-09-06 00:43:01'),
(79, 'DXZ-092026-00003', 61, 79, 3, 'CAMBIO DE DISPLAY', 'Cambio de display', NULL, 'Cambio de display', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-09-08 00:53:58', '2026-09-09 17:08:49'),
(80, 'DXZ-092026-00004', 62, 80, 3, 'NO IMPRIME, NO PASA TINA,', 'FALLA DEL CABEZAL', NULL, 'DESATASCO DE PAPEL\nLIMPIEZA DE RODILLO Y CINTA ENCODER\nMANTENIMIENTO/LIMPIEZA DE CABEZAL', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-09-11 23:51:16', '2026-09-29 22:34:50'),
(81, 'DXZ-092026-00005', 63, 81, 3, 'RAYAS EN EL DISPLAY.\nVERIFICAR FLEX DE DISPLAY Y GENERAL', 'Sin reparación', NULL, '**Diagnóstico: Sin solución.**\n\nTras la revisión técnica, se determinó que el equipo presenta daño en la tarjeta madre y presencia de óxido en los puertos USB. Debido al estado en que se encuentra, se considera que el equipo no es viable para reparación.\n\nEl cliente ha sido informado del diagnóstico y manifiesta que no recogerá el equipo, por lo que acepta dejarlo en las instalaciones del establecimiento.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-09-24 00:44:11', '2026-10-19 19:41:37'),
(82, 'DXZ-092026-00006', 64, 82, 2, 'SOBRECALENTAMIENTO ANORMAL', 'Daño en el chip de video y daño en la tarjeta madre', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-09-24 16:50:04', '2026-12-12 18:03:44'),
(83, 'DXZ-102026-00001', 65, 83, 3, 'Actualización de HDD a SSD, anexando programas basicos de administración, recuperación de datos e paqueteria con licencia permanente', 'Cambio de disco HDD a SSD', 'El equipo es muy lento por qué tiene disco HDD', 'Cambio de disco HDD  a un unidad de estado solido (SSD)', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-10-06 23:44:44', '2026-10-07 21:57:07'),
(84, 'DXZ-102026-00002', 66, 84, 3, 'CAMBIO DE DISPLAY', 'Cambio de display', NULL, 'Sin solución', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-10-09 17:23:29', '2026-10-19 19:29:33'),
(85, 'DXZ-102026-00003', 67, 85, 3, 'REVISION GENERAL', 'ERROR 3B', NULL, 'Mantenimiento de cabezal.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-10-12 18:56:51', '2026-10-28 20:35:38'),
(86, 'DXZ-102026-00004', 68, 86, 3, 'FALLA DE BIOS', 'BLOQUEO POR BIOS', NULL, 'Desbloqueo de BIOS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-10-17 20:00:17', '2026-10-19 17:01:14'),
(87, 'DXZ-102026-00005', 69, 87, 3, 'CAMBIO DE DISPLAY', NULL, NULL, 'El cliente no requiere el servicio y se le hace la entrega', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-10-21 00:10:46', '2026-10-22 00:21:38'),
(88, 'DXZ-102026-00006', 70, 88, 3, 'CAMBIO DE BATERIA DE BIOS', 'Actualización de BIOS', NULL, 'Actualización de BIOS, actualizacion de drivers y controladores en general', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-10-21 17:45:46', '2026-10-22 00:39:03'),
(89, 'DXZ-102026-00007', 71, 89, 3, 'SE DETECTA LENTITUD EXTREMA Y AL INICIAR EL EQUIPO SE ACTIVA LA COMPROBVACION DEL DISCO DURO', 'Daño de sectores de disco HDD', NULL, 'El cliente prefiere no seguir con el servicio por el momento y se le entrega el equipo', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-10-21 21:28:19', '2026-10-22 00:28:38'),
(90, 'DXZ-102026-00008', 72, 90, 3, 'REVISAR SI NO TIENE AFECTACIÓN POR CAIDA', 'Revision General', NULL, 'Limpieza general', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-10-22 00:02:59', '2026-10-23 19:07:20'),
(91, 'DXZ-102026-00009', 73, 91, 3, 'NO DA IMAGEN', 'Daño chip de video', NULL, 'Sin solución, el cliente vende ala empresa su monitor por un monto de $500 la cual ya fue depositado a su cuenta.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-10-26 22:42:24', '2026-10-31 17:20:10'),
(92, 'DXZ-112026-00001', 74, 92, 3, 'CAMBIO DE LA TAPA TRASERA', 'Cambio de Tapa  Iphone 8 plus', NULL, 'Se realiza cambio de tapa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-11-05 21:12:53', '2026-11-09 20:36:03'),
(93, 'DXZ-112026-00002', 75, 93, 2, 'Diagnosticar por que no enciende, fallas en la entrada de hdmi.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-11-08 00:36:17', '2026-11-17 16:47:10'),
(94, 'DXZ-112026-00003', 76, 94, 3, 'REVISAR QUE NO SE VINCULA POR BLUETOOTH', 'Daño de placa de bluetooth', NULL, '!!!!SIN SOLUCIÓN APLICADA!!!!!', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-11-13 23:25:57', '2026-11-24 17:20:37'),
(95, 'DXZ-112026-00004', 77, 95, 3, 'No imprime.', 'Cambio de almohadillas y mantenimiento de cabezal.', NULL, 'Cambio de almohadillas, limpieza y mantenimiento de cabezal.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-11-15 19:14:18', '2026-12-07 18:53:41'),
(96, 'DXZ-112026-00005', 30, 96, 3, 'No imprime en negro.', 'Aire en los conductos de tinta.', NULL, 'Limpieza de cabezal, Manteminimiento de cabezal y liberacion de aire en los conductos de tinta.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-11-20 21:24:43', '2026-11-24 19:09:30'),
(97, 'DXZ-112026-00006', 78, 97, 3, 'NO ENCIENDE Y EL CLIENTE COMENTA QUE SE TRABA LAS HOJAS', 'Daño en fuente de poder, corto en tarjeta logica.', NULL, '!!!!!!!!!! SIN SOLUCIÓN !!!!!!!!!!\nSE CAMBIO DE FUENTE DE PODER Y SE HIZO PRUEBAS CON TARJETA LOGICA Y EL EQUIPO NO PASO LAS PRUEBAS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-11-21 18:27:03', '2026-12-09 19:09:07'),
(98, 'DXZ-112026-00007', 79, 98, 3, 'NO TIENE SONIDO, REVISAR ACTUALIZACIONES Y DRIVERS', 'Drivers y parches corruptos', NULL, '****** SOLUCIÓN APLICADA ******\nELIMINACIÓN DE DRIVERS CORRUPTOS O DAÑADOS E INSTALACION DE PARCHES DE SEGURIDAD Y DE DRIVES COMPLEMENTARIOS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-11-24 00:01:47', '2026-11-25 18:32:25'),
(99, 'DXZ-112026-00008', 30, 99, 3, 'REVISAR Y MANTENIMIENTO', 'Cambio de almohadillas y limpieza de cabezal', NULL, '!!!!!SIN SOLUCIÓN!!!!!', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-11-26 21:24:11', '2026-12-03 18:03:00'),
(100, 'DXZ-112026-00009', 80, 100, 2, 'LIMPIEZA GENERAL Y PURGACION DE TINTA, EL CLIENTE REPORTA QUE EN EL TANQUE AMARILLO LO CONTAMINO CON TINTA VEGETAL ROJA', 'Contaminación de tanque de tinta Yellow y fuente de conducto de tinta y limpieza general a nivel componente', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-11-29 00:15:10', '2026-12-04 00:07:24'),
(101, 'DXZ-122026-00001', 81, 101, 3, 'LIMPIEZA DE CABEZAL Y CONFIGURACIÓN DE CONEXIÓN WIFI', 'Mantenimiento de cabezal y limpieza a nivel componente.', NULL, 'LIMPIEZA DE CABEZAL Y CONFIGURACIÓN DE CONEXIÓN WIFI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-12-01 20:31:49', '2026-12-02 17:33:45'),
(102, 'DXZ-122026-00002', 82, 102, 2, 'EL EQUIPO NO ENCIENDE, COMENTA EL CLIENTE QUE LO LLEVO RECIENTEMENTE CON OTRO TECNICO DONDE SU FALLA ERA QUE IMPRIMIA SOLO EL COLOR ROSA MESES DESPUES COMENTA QUE LA FALLA ERA DE LA TARJETA LOGICA.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-12-02 22:08:01', '2026-12-04 00:06:24'),
(103, 'DXZ-122026-00003', 43, 103, 3, 'NO ENCIENDE', 'Corto circuito en placa', NULL, '!!!!!!!! SIN SOLUCIÓN !!!!!!', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-12-02 23:38:31', '2026-12-09 18:57:56'),
(104, 'DXZ-122026-00004', 83, 104, 2, 'Enciende el led pero no da imágen', 'Tira LED de retroiluminación en corto, que sobrecargo el circuito driver de la placa principal/fuente. Se comprueba daño en placa logica', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Administrador', NULL, '2026-12-03 18:32:48', '2026-12-04 00:05:28'),
(105, 'DXZ-122026-00005', 76, 105, 3, 'CAMBIO DE DISPLAY Y DE BATERIA', 'CAMBIO DE DISPLAY Y DE BATERIA', NULL, 'BATERIA REMPLAZADA, FUNCIONANDO CORRECTAMENTE, SE REALIZO CAMBIO DE DISPLAY Y FUNCIONA CORRECTAMENTE.', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-12-04 00:23:41', '2026-12-12 17:56:05'),
(106, 'DXZ-122026-00006', 84, 106, 2, 'BLOQUEO DE CUENTA GOOGLE', 'CPU DRILL', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Mario Alexis Vazquez Peralta', NULL, '2026-12-11 23:39:51', '2026-12-12 17:50:43');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `order_notes`
--

CREATE TABLE `order_notes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `note` text NOT NULL,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`images`)),
  `is_internal` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `order_notes`
--

INSERT INTO `order_notes` (`id`, `order_id`, `note`, `images`, `is_internal`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'Se realiza diagnostico', NULL, 0, 'Administrador', '2026-03-14 22:55:02', '2026-03-14 22:55:02'),
(2, 1, '🔧 Diagnóstico agregado: No efectúa ni escaneo ni impresión por ningún medio....', NULL, 1, 'Administrador', '2026-03-14 22:56:00', '2026-03-14 22:56:00'),
(3, 1, '📝 Seguimiento: Se realizo un mantenimiento completo ala impresora y se encontró un engrane que no procesaba la hoj...', NULL, 1, 'Administrador', '2026-03-14 22:56:52', '2026-03-14 22:56:52'),
(4, 1, 'Se encontró el problema, en la parte del rodillo de arrastre tenia el engrane mal ajustado y se procede a realizar su ajuste.', NULL, 0, 'Administrador', '2026-03-14 22:57:02', '2026-03-14 22:57:02'),
(5, 1, 'Se realizo la búsqueda de tóner para su remplazo se encontró un paquete de tóner genuinas con un costo de 9mil con proveedores que no se manejan y en proveedores que se tiene alcance solo se encuentra dos colores el magueta y el cian', NULL, 0, 'Administrador', '2026-03-14 22:57:13', '2026-03-14 22:57:13'),
(6, 1, 'Se realizo un mantenimiento completo ala impresora y se encontro un engrane que no procesaba la hoja', NULL, 0, 'Administrador', '2026-03-14 22:57:24', '2026-03-14 22:57:24'),
(7, 1, 'Durante la ejecución de pruebas, se encontró que la impresora no reconoce el tóner, además de que existen fallas al reconocer la impresora.', NULL, 1, 'Administrador', '2026-03-14 22:57:33', '2026-03-14 22:57:33'),
(8, 1, '📝 Seguimiento: El usuario deja la impresora bajo su voluntad....', NULL, 1, 'Administrador', '2026-03-14 22:57:42', '2026-03-14 22:57:42'),
(9, 1, 'El usuario no recogió su impresora, se realizo contacto con el y bajo su consentimiento deja el equipo en las oficinas.', NULL, 1, 'Administrador', '2026-03-14 22:57:51', '2026-03-14 22:57:51'),
(10, 2, '🔧 Diagnóstico agregado: Instalar un SO que pueda soportar el equipo...', NULL, 1, 'Administrador', '2026-03-14 23:04:07', '2026-03-14 23:04:07'),
(11, 2, '📝 Seguimiento: Se realizo varias pruebas con diferentes distribuciones de linux y ANTILINUX es el ideal para el sop...', NULL, 1, 'Administrador', '2026-03-14 23:06:02', '2026-03-14 23:06:02'),
(12, 2, 'El equipo no enciende, se intenta con cargador de la empresa y se verifica que existe voltaje, razón por la cual se le llama al usuario para solicitar pueda traer su cargador y realizar el mantenimiento solicitado', NULL, 1, 'Administrador', '2026-03-14 23:06:17', '2026-03-14 23:06:17'),
(13, 2, 'El equipo enciende exitosamente, se procede con la instalacion de una distribucion de linux', NULL, 0, 'Administrador', '2026-03-14 23:06:28', '2026-03-14 23:06:28'),
(14, 2, 'Se realizo la instalación de varias distribuciones, para que el equipo pueda arrancarlo, pero la GPU esta llegando al 100% en todas', NULL, 0, 'Administrador', '2026-03-14 23:06:39', '2026-03-14 23:06:39'),
(15, 2, 'Con la instalacion de las distribuciones de linux se detecto que el touchpad y el teclado no responden, se intentara instalar los drivers', NULL, 0, 'Administrador', '2026-03-14 23:06:47', '2026-03-14 23:06:47'),
(16, 2, 'Se intento instalar los drivers, pero el equipo sigue sin reconocerlos.', NULL, 0, 'Administrador', '2026-03-14 23:06:55', '2026-03-14 23:06:55'),
(17, 2, 'Se tomo de inventario una memoria USB de 64GB, para hospedar al SO, el disco que dejo el cliente no funciono', NULL, 0, 'Administrador', '2026-03-14 23:07:03', '2026-03-14 23:07:03'),
(18, 2, 'Se realiza la instalación del SO en la memoria de 64, se revisaran los drivers de los periféricos.', NULL, 0, 'Administrador', '2026-03-14 23:07:52', '2026-03-14 23:07:52'),
(19, 2, 'Al usar periféricos externos, funciona y ejecuta la funcion.', NULL, 0, 'Administrador', '2026-03-14 23:08:15', '2026-03-14 23:08:15'),
(20, 2, '✅ Solución: Se instalal SO de distribución de linux...', NULL, 0, 'Administrador', '2026-03-14 23:10:04', '2026-03-14 23:10:04'),
(21, 3, '🔧 Diagnóstico agregado: Instalar Antivirus...', NULL, 1, 'Administrador', '2026-03-14 23:14:44', '2026-03-14 23:14:44'),
(22, 3, '📝 Seguimiento: Se realizo la inspección del equipo y se encontró variedades de excepciones y virus en el equipo...', NULL, 1, 'Administrador', '2026-03-14 23:15:03', '2026-03-14 23:15:03'),
(23, 3, 'Se encontró archivos maliciosos (TROYAN), se procede con la desinsectación.', NULL, 0, 'Administrador', '2026-03-14 23:15:16', '2026-03-14 23:15:16'),
(24, 3, 'Se realizo la desinfección de 4mil archivos y componentes del equipo.', NULL, 0, 'Administrador', '2026-03-14 23:15:25', '2026-03-14 23:15:25'),
(25, 3, 'El proceso de eliminación y actualización de bases de datos termino con éxito.', NULL, 0, 'Administrador', '2026-03-14 23:15:32', '2026-03-14 23:15:32'),
(26, 3, 'El antivirus elimino el antivirus de McAfee.', NULL, 1, 'Administrador', '2026-03-14 23:15:41', '2026-03-14 23:15:41'),
(27, 3, 'Se finaliza instalación del antivirus Kaspersky, se deja a 1 año de servicio, Se realizo la limpieza general del equipo y se elimino los virus encontrados.', NULL, 0, 'Administrador', '2026-03-14 23:15:48', '2026-03-14 23:15:48'),
(28, 3, 'Se le explica que se instaló solo la protección de un año pero que es una protección más amplia.', NULL, 0, 'Administrador', '2026-03-14 23:15:57', '2026-03-14 23:15:57'),
(29, 3, '✅ Solución: Instalación de Antivirus por 1 año...', NULL, 0, 'Administrador', '2026-03-14 23:17:09', '2026-03-14 23:17:09'),
(30, 4, '🔧 Diagnóstico agregado: Mantenimiento General e instalación de antivirus...', NULL, 1, 'Administrador', '2026-03-14 23:24:09', '2026-03-14 23:24:09'),
(31, 4, '📝 Seguimiento: El equipo tiene una particion y la mayoria de archivos estan alojados en la principal, ademas de que...', NULL, 1, 'Administrador', '2026-03-14 23:25:16', '2026-03-14 23:25:16'),
(32, 4, 'El equipo cuenta con parches de Windows no descargados, se procederá a descargarlos para tener el equipo actualizado.', NULL, 0, 'Administrador', '2026-03-14 23:25:28', '2026-03-14 23:25:28'),
(33, 4, 'Se realizara la instalación de antivirus para optimizar, se eliminara el navegador chrome, genera mucho intervalo de consumo de tiempo', NULL, 0, 'Administrador', '2026-03-14 23:25:36', '2026-03-14 23:25:36'),
(34, 4, 'Se tiene doble particion del equipo, ademas el alamacenamiento principal se encuentra totalmente lleno', NULL, 1, 'Administrador', '2026-03-14 23:25:44', '2026-03-14 23:25:44'),
(35, 4, 'Se recuperara cuenta de google\r\nSe realizo la instalación de un navegador brave', NULL, 0, 'Administrador', '2026-03-14 23:25:57', '2026-03-14 23:25:57'),
(36, 4, '📝 Seguimiento: El pencil ya funciona correctamente....', NULL, 1, 'Administrador', '2026-03-14 23:26:03', '2026-03-14 23:26:03'),
(37, 4, 'Se realiza exportacion de datos de la cuenta de google al navegador brave', NULL, 0, 'Administrador', '2026-03-14 23:26:09', '2026-03-14 23:26:09'),
(38, 4, 'Se realiza inspeccion del equipo con ayuda del antivirus y se encontro varias irregulariades.', NULL, 0, 'Administrador', '2026-03-14 23:26:14', '2026-03-14 23:26:14'),
(39, 4, 'Se elimino el antivirus avastfree, por recomendacion de kasperky, quien efectuaba problemas en el equipo.', NULL, 0, 'Administrador', '2026-03-14 23:26:18', '2026-03-14 23:26:18'),
(40, 4, 'Se realizo la actualizacion de base de datos y se genero una correccion y limpia de los archivos total: 5mil', NULL, 0, 'Administrador', '2026-03-14 23:26:23', '2026-03-14 23:26:23'),
(41, 4, 'Se le instala la licencia de office. Se le instala el adobe.', NULL, 0, 'Administrador', '2026-03-14 23:26:28', '2026-03-14 23:26:28'),
(42, 4, '✅ Solución: Licencia de office, instalacion de antivirus y mantenimiento general...', NULL, 0, 'Administrador', '2026-03-14 23:27:22', '2026-03-14 23:27:22'),
(43, 5, '🔧 Diagnóstico agregado: El equipo presenta varios archivos contaminados por un virus que se encontro...', NULL, 1, 'Administrador', '2026-03-15 00:07:40', '2026-03-15 00:07:40'),
(44, 5, '📝 Seguimiento: Se instalara un antivirus...', NULL, 1, 'Administrador', '2026-03-15 00:08:00', '2026-03-15 00:08:00'),
(45, 5, 'Se Realiza un mantenimiento preventivo del equipo y encontro un malware HEUR 19.63764', NULL, 0, 'Administrador', '2026-03-15 00:08:20', '2026-03-15 00:08:20'),
(46, 5, 'Se realiza la eliminación del virus.', NULL, 0, 'Administrador', '2026-03-15 00:08:32', '2026-03-15 00:08:32'),
(47, 5, 'Se instalara antivirus kasperky para optimización.', NULL, 1, 'Administrador', '2026-03-15 00:08:42', '2026-03-15 00:08:42'),
(48, 5, 'Se realizo una desinfección de 6 mil archivos,', NULL, 1, 'Administrador', '2026-03-15 00:11:36', '2026-03-15 00:11:36'),
(49, 5, 'Se encontró dos malware en el equipo y se procedio con la eliminación.', NULL, 0, 'Administrador', '2026-03-15 00:11:50', '2026-03-15 00:11:50'),
(50, 5, 'Se actualizan, parches pendientes de Windows.', NULL, 1, 'Administrador', '2026-03-15 00:12:06', '2026-03-15 00:12:06'),
(51, 5, 'El usuario contiene aplicaciones que son muy pesadas y que para el rendimiento de su equipo. sigue provocando mayor lentitud en el equipo', NULL, 0, 'Administrador', '2026-03-15 00:12:35', '2026-03-15 00:12:35'),
(52, 5, 'Se instala un optimizador para eliminar memoria cache que deja las demás aplicaciones. y se encuentra en una mejor criterio el equipo', NULL, 0, 'Administrador', '2026-03-15 00:12:46', '2026-03-15 00:12:46'),
(53, 5, '✅ Solución: Se actualiza los parches de Windows y se instala un antivirus y un optimizador....', NULL, 0, 'Administrador', '2026-03-15 00:18:49', '2026-03-15 00:18:49'),
(54, 6, '🔧 Diagnóstico agregado: Licencia de office...', NULL, 1, 'Administrador', '2026-03-15 00:31:59', '2026-03-15 00:31:59'),
(55, 6, '📝 Seguimiento: Instalación de licencia de office permanente...', NULL, 1, 'Administrador', '2026-03-15 00:32:18', '2026-03-15 00:32:18'),
(56, 6, 'Se le instala la licencia para office permanente', NULL, 0, 'Administrador', '2026-03-15 00:32:32', '2026-03-15 00:32:32'),
(57, 6, '✅ Solución: Licencia de office permanente...', NULL, 0, 'Administrador', '2026-03-15 00:33:06', '2026-03-15 00:33:06'),
(58, 7, 'EL EQUIPO ESTA BLOQUEADO CON BPR BYPASS UNA ENCRIPTACION DESDE FABRICA, AL MENOS SE REQUIERE EL CORREO O ALGUN DATO PARA PODER DESBLOQUEARLO', NULL, 0, 'Administrador', '2026-03-15 00:35:11', '2026-03-15 00:35:11'),
(59, 7, 'Se le explica al cliente que se puede intentar un desbloqueo pero que tardaría una semana aproximadamente y acepta dejar el equipo.', NULL, 0, 'Administrador', '2026-03-15 00:35:18', '2026-03-15 00:35:18'),
(60, 8, 'Se instala POS', NULL, 0, 'Administrador', '2026-03-15 00:38:36', '2026-03-15 00:38:36'),
(61, 8, '✅ Solución: Instalacion de POS...', NULL, 0, 'Administrador', '2026-03-15 00:39:07', '2026-03-15 00:39:07'),
(62, 9, '🔧 Diagnóstico agregado: Counter al limite, sensor de impresión no funciona...', NULL, 1, 'Administrador', '2026-03-15 00:41:13', '2026-03-15 00:41:13'),
(63, 9, 'El sensor indico que almacenamiento lleno de tinta', NULL, 0, 'Administrador', '2026-03-15 00:41:19', '2026-03-15 00:41:19'),
(64, 9, '📝 Seguimiento: Se realizo un mantenimiento preventivo ala impresora...', NULL, 1, 'Administrador', '2026-03-15 00:41:28', '2026-03-15 00:41:28'),
(65, 9, 'Se realiza una limpieza en la zona de los cartuchos se encontró tinta regada en esa zona', NULL, 0, 'Administrador', '2026-03-15 00:41:33', '2026-03-15 00:41:33'),
(66, 9, '📝 Seguimiento: Se realiza un reseteo completo de la impresora para reiniciar el conteo para eliminar la sección de...', NULL, 1, 'Administrador', '2026-03-15 00:41:42', '2026-03-15 00:41:42'),
(67, 9, 'Se revisa y se encontró el sensor de las tintas totalmente dañado y por ende el sistema de la impresora sigue detectando como abierto.', NULL, 0, 'Administrador', '2026-03-15 00:41:49', '2026-03-15 00:41:49'),
(68, 10, '🔧 Diagnóstico agregado: El voltaje no llega al procesador...', NULL, 1, 'Administrador', '2026-03-15 00:43:52', '2026-03-15 00:43:52'),
(69, 10, 'Se le da alimentacion de 12V al equipo y da respuesta, enciende el led de encendido pero no da imagen, se revisara el flex de la pantalla', NULL, 0, 'Administrador', '2026-03-15 00:43:57', '2026-03-15 00:43:57'),
(70, 10, 'Se realiza mantenimiento preventivo al equipo', NULL, 0, 'Administrador', '2026-03-15 00:44:05', '2026-03-15 00:44:05'),
(71, 10, 'Se revisa toda la placa madre y se realiza limpieza general', NULL, 0, 'Administrador', '2026-03-15 00:44:12', '2026-03-15 00:44:12'),
(72, 10, 'Se sigue sin recibir imagen en el equipo', NULL, 0, 'Administrador', '2026-03-15 00:44:19', '2026-03-15 00:44:19'),
(73, 10, 'Se conecta a un monitor para ver respuesta y nada', NULL, 0, 'Administrador', '2026-03-15 00:44:23', '2026-03-15 00:44:23'),
(74, 10, 'Se reviso la pila de la bios y de cada circuito y no esta llegando energia al procesador', NULL, 0, 'Administrador', '2026-03-15 00:44:30', '2026-03-15 00:44:30'),
(75, 10, '📝 Seguimiento: El procesador no muestra arranque...', NULL, 1, 'Administrador', '2026-03-15 00:44:52', '2026-03-15 00:44:52'),
(76, 11, 'SE REVISA Y LA PANTALLA FUNCIONA CORRECTAMENTE', NULL, 0, 'Administrador', '2026-03-15 00:46:33', '2026-03-15 00:46:33'),
(77, 11, 'SE ENCONTRO UNA ANOMALIA EN LA VISAGRA DEL EQUIPO SE PROCEDE A ABRIR', NULL, 0, 'Administrador', '2026-03-15 00:46:43', '2026-03-15 00:46:43'),
(78, 11, '🔧 Diagnóstico agregado: Se encontró la bisagra mal ajustada...', NULL, 1, 'Administrador', '2026-03-15 00:47:01', '2026-03-15 00:47:01'),
(79, 11, 'SE ABRE EL EQUIPO Y SE REALIZA LIMPIEZA GENERAL AL EQUIPO', NULL, 0, 'Administrador', '2026-03-15 00:47:11', '2026-03-15 00:47:11'),
(80, 11, 'SE ENCONTRO UN TORNILLO SUELTO Y LA BATERIA SUELTA SE AJUSTA', NULL, 0, 'Administrador', '2026-03-15 00:47:17', '2026-03-15 00:47:17'),
(81, 11, 'SE ENCONTRO QUE LA VISAGRA OPRIME AL FLEXOR DE LA LAP Y POR ENDE GENERABA ESOS PARPADEOS', NULL, 0, 'Administrador', '2026-03-15 00:47:23', '2026-03-15 00:47:23'),
(82, 11, '📝 Seguimiento: SE REALIZA ACOMODO DEL CABLE PARA EVITAR QUE LA VISAGRA SIGA APLASTANDO EL CABLE...', NULL, 1, 'Administrador', '2026-03-15 00:47:30', '2026-03-15 00:47:30'),
(83, 11, 'SE REVISA Y EL EQUIPO ESTA EN BUEN FUNCIONAMIENTO', NULL, 0, 'Administrador', '2026-03-15 00:47:36', '2026-03-15 00:47:36'),
(84, 11, '✅ Solución: SE REALIZA ACOMODO DEL CABLE PARA EVITAR QUE LA BISAGRA SIGA APLASTANDO EL CABLE...', NULL, 0, 'Administrador', '2026-03-15 00:48:18', '2026-03-15 00:48:18'),
(85, 11, '✅ Solución: SE REALIZA ACOMODO DEL CABLE PARA EVITAR QUE LA BISAGRA SIGA APLASTANDO EL CABLE...', NULL, 0, 'Administrador', '2026-03-15 00:48:19', '2026-03-15 00:48:19'),
(86, 12, '🔧 Diagnóstico agregado: INSTALACION DE LICENCIA Y SOFTWARE CORELDRAW...', NULL, 1, 'Administrador', '2026-03-18 19:10:50', '2026-03-18 19:10:50'),
(87, 12, '📝 Seguimiento: SE INSTALA LICENCIA Y SOFTWARE DE CORELDRAW...', NULL, 1, 'Administrador', '2026-03-18 19:11:15', '2026-03-18 19:11:15'),
(88, 12, '✅ Solución: INSTALACION DE CORELDRAW CON LICENCIA...', NULL, 0, 'Administrador', '2026-03-18 19:13:56', '2026-03-18 19:13:56'),
(89, 9, 'Se realiza desbloqueo de ABS', NULL, 0, 'Administrador', '2026-03-20 23:20:21', '2026-03-20 23:20:21'),
(90, 9, 'Se resetea los cartuchos', NULL, 0, 'Administrador', '2026-03-20 23:20:33', '2026-03-20 23:20:33'),
(91, 9, 'se reviso el bloqueo de ats no se logra reparar', NULL, 0, 'Administrador', '2026-03-20 23:21:07', '2026-03-20 23:21:07'),
(92, 9, 'Sin reparacion daño en mec int', NULL, 0, 'Administrador', '2026-03-20 23:21:59', '2026-03-20 23:21:59'),
(93, 7, 'se realiza drill  cpu para eliminar las particiones y así desbloquear el equipo', NULL, 0, 'Administrador', '2026-03-20 23:25:09', '2026-03-20 23:25:09'),
(94, 13, '🔧 Diagnóstico agregado: Licencia office 365...', NULL, 1, 'Administrador', '2026-04-04 23:32:04', '2026-04-04 23:32:04'),
(95, 13, '✅ Solución: Se instala office 365 con licencia permanente...', NULL, 0, 'Administrador', '2026-04-04 23:32:36', '2026-04-04 23:32:36'),
(96, 14, '🔧 Diagnóstico agregado: Bateria inflada, plastico de la visagra destrozada...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-04-06 18:54:32', '2026-04-06 18:54:32'),
(97, 14, 'Se observa batería con signos de hinchamiento y deterioro estructural en el plástico de la bisagra.', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1775501770\\/notes\\/gbhrws9e2z2e5xrtxaus.jpg\",\"public_id\":\"notes\\/gbhrws9e2z2e5xrtxaus\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-06 18:56:11', '2026-04-06 18:56:11'),
(98, 14, 'La bisagra esta totalmente rota, inclusive en el soporte del monitor', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1775501894\\/notes\\/ozfxo8so4rra2lmriqdw.jpg\",\"public_id\":\"notes\\/ozfxo8so4rra2lmriqdw\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-06 18:58:14', '2026-04-06 18:58:14'),
(99, 14, 'se realizo una limpieza general de los componentes y tarjeta madre', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1775501970\\/notes\\/oryerircd3fnqgvdpybf.jpg\",\"public_id\":\"notes\\/oryerircd3fnqgvdpybf\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-06 18:59:30', '2026-04-06 18:59:30'),
(100, 14, '🔧 Diagnóstico agregado: Batería inflada y bisagra plástica dañada...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-04-06 19:00:37', '2026-04-06 19:00:37'),
(101, 14, 'Se reviso el daño de la bisagra y es irreparable, se aconseja comprar un black cover para remplazar la pieza', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-06 23:25:13', '2026-04-06 23:25:13'),
(102, 18, 'El usuario reporta fallas en el teclado, se usa un teclado externo y se encontro las mismas fallas', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-09 19:59:30', '2026-04-09 19:59:30'),
(103, 18, 'Se realiza actualización de parches de seguridad del equipo.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-09 20:00:00', '2026-04-09 20:00:00'),
(104, 18, 'Se revisara el teclado y se realizara una limpieza de componentes', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-09 20:03:45', '2026-04-09 20:03:45'),
(105, 18, '🔧 Diagnóstico agregado: El equipo sufrió daño por humedad, afectando principalmente el teclado de forma irreversible...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:39:43', '2026-04-10 19:39:43'),
(106, 18, 'Se encontro bastante suciedad en el equipo y se realizo la limpieza de todos los componentes', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1775850307\\/notes\\/mvpoftfjir9zbztf6sp6.png\",\"public_id\":\"notes\\/mvpoftfjir9zbztf6sp6\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:45:08', '2026-04-10 19:45:08'),
(107, 18, 'Se encontró humedad en los componentes y cableado del equipo.', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1775850454\\/notes\\/xqhsyqu3wylwpa4dlmfm.png\",\"public_id\":\"notes\\/xqhsyqu3wylwpa4dlmfm\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:47:35', '2026-04-10 19:47:35'),
(108, 18, 'No se reviso el teclado por que esta integrado con el case pero se encontro humedad dentro del teclado', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:49:19', '2026-04-10 19:49:19'),
(109, 18, 'Se realizo la búsqueda de la pieza pero no esta en existencia, se le recomienda al cliente usar un teclado externo para su uso', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:50:09', '2026-04-10 19:50:09'),
(110, 18, 'Se hablo con el cliente y acepta adquirir un teclado externo para su uso y se bloquea el driver del teclado.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:50:50', '2026-04-10 19:50:50'),
(111, 18, '✅ Solución: Aquisicion de teclado externo...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:52:21', '2026-04-10 19:52:21'),
(112, 19, '🔧 Diagnóstico agregado: Reseteo e instalación de paqueteria...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:52:48', '2026-04-10 19:52:48'),
(113, 19, 'Se realiza respaldo de información del cliente', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:53:19', '2026-04-10 19:53:19'),
(114, 19, 'Se instala SO windows 11', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1775850992\\/notes\\/rvy5cugdvwmbd9aupirz.png\",\"public_id\":\"notes\\/rvy5cugdvwmbd9aupirz\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:56:33', '2026-04-10 19:56:33'),
(115, 19, 'Se finaliza instalacion del sistema operativo', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1775851063\\/notes\\/fl1slo9cmxqcsgw98vyx.png\",\"public_id\":\"notes\\/fl1slo9cmxqcsgw98vyx\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:57:44', '2026-04-10 19:57:44'),
(116, 19, 'Se instala paqueteria ver. 2019', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1775851117\\/notes\\/uk4gggqjvk9vteyh6rzt.png\",\"public_id\":\"notes\\/uk4gggqjvk9vteyh6rzt\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:58:38', '2026-04-10 19:58:38'),
(117, 19, 'Se instala licencia alternativa', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1775851167\\/notes\\/y4eb9vx6wmqgcc4dcmlr.png\",\"public_id\":\"notes\\/y4eb9vx6wmqgcc4dcmlr\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 19:59:28', '2026-04-10 19:59:28'),
(118, 19, 'Se finaliza paquetería con licencia alternativa', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1775851220\\/notes\\/jndbjncbxrx0axfu2356.png\",\"public_id\":\"notes\\/jndbjncbxrx0axfu2356\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 20:00:21', '2026-04-10 20:00:21'),
(119, 16, 'Se realizara busqueda de bateria', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 20:01:46', '2026-04-10 20:01:46'),
(120, 17, 'Se realizara busqueda de la bateria.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 20:02:00', '2026-04-10 20:02:00'),
(121, 15, 'Se realiza limpieza general', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1775851422\\/notes\\/zefgdtesfyudrrjwmhzg.png\",\"public_id\":\"notes\\/zefgdtesfyudrrjwmhzg\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 20:03:42', '2026-04-10 20:03:42'),
(122, 15, 'Se realiza cambio de pantalla', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1775851532\\/notes\\/ir5zt9hbq7ryap12gjma.png\",\"public_id\":\"notes\\/ir5zt9hbq7ryap12gjma\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 20:05:32', '2026-04-10 20:05:32'),
(123, 15, '🔧 Diagnóstico agregado: Cambio de display y de bateria...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-04-10 20:05:52', '2026-04-10 20:05:52'),
(124, 15, 'Se encontro que la bateria se encuentra totalmente descargada, se requiere el remplazo de la bateria', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 20:06:16', '2026-04-10 20:06:16'),
(125, 10, '✅ Solución: no se aplico solucion...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-10 20:12:07', '2026-04-10 20:12:07'),
(126, 19, '🔧 Diagnóstico agregado: Reseteo, instalación de paquetería y antivirus...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-04-10 20:21:23', '2026-04-10 20:21:23'),
(127, 14, '✅ Solución: No se aplica solucion...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-11 21:19:25', '2026-04-11 21:19:25'),
(128, 19, '✅ Solución: Se instala las aplicaciones solicitadas y se entrega...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-13 17:32:56', '2026-04-13 17:32:56'),
(129, 19, '✅ Solución: Se instala las aplicaciones solicitadas y se entrega...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-13 17:32:56', '2026-04-13 17:32:56'),
(130, 20, 'Se revisa el equipo y tiene lentitud como comento el usuario', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-21 22:35:24', '2026-04-21 22:35:24'),
(131, 20, 'Se revisa que el equipo tiene parches de seguridad no actualizados', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-21 22:35:46', '2026-04-21 22:35:46'),
(132, 20, 'ademas de que se encontro archivos no reconocidos que hacen que el consumo del equipo se eleve al 100%', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-21 22:36:12', '2026-04-21 22:36:12'),
(133, 20, 'Se abre el equipo y se encuentra que los soportes de los tornillos de la bisagra estan rotos no es posible reparar', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-21 22:36:38', '2026-04-21 22:36:38'),
(134, 20, 'Se realiza limpieza de los componentes en general', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-21 22:36:52', '2026-04-21 22:36:52'),
(135, 20, 'base de tornillo roto', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1776815967\\/notes\\/yak6it5v4mzcpfai1s0s.png\",\"public_id\":\"notes\\/yak6it5v4mzcpfai1s0s\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-21 23:59:28', '2026-04-21 23:59:28'),
(136, 20, 'Bisagra suelta por soporte de tornillos rota', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1776816057\\/notes\\/puvdwlkgcjongxvx3ccq.png\",\"public_id\":\"notes\\/puvdwlkgcjongxvx3ccq\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-04-22 00:00:58', '2026-04-22 00:00:58'),
(137, 20, '✅ Solución: Solo Limpieza...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-22 23:12:45', '2026-04-22 23:12:45'),
(138, 22, '🔧 Diagnóstico agregado: Instalación de paqueteria...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-04-22 23:28:40', '2026-04-22 23:28:40'),
(139, 22, 'Se instala paquetería con licencia alternativa', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-22 23:29:31', '2026-04-22 23:29:31'),
(140, 22, '✅ Solución: Se instala paquetería...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-22 23:30:04', '2026-04-22 23:30:04'),
(141, 21, '🔧 Diagnóstico agregado: Instalación de SO y paqueteria...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-04-23 00:00:09', '2026-04-23 00:00:09'),
(142, 21, 'Se instalo windows 11 lite lo cual no funciona debido al almacenamiento que el equipo trae de 32gb', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-23 00:00:37', '2026-04-23 00:00:37'),
(143, 21, 'Se habla con el cliente parar la instalación de otro sistema operativo para un uso de almacenamiento considerado', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-23 00:01:03', '2026-04-23 00:01:03'),
(144, 15, '✅ Solución: CAMBIO...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-28 21:36:34', '2026-04-28 21:36:34'),
(145, 15, '✅ Solución: CAMBIO...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-28 21:36:35', '2026-04-28 21:36:35'),
(146, 15, '✅ Solución: CAMBIO...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-28 21:36:35', '2026-04-28 21:36:35'),
(147, 21, '✅ Solución: INSTALACION DE SO LINUX DISTRIBUCION ZORIN LITE 16...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-04-28 22:08:00', '2026-04-28 22:08:00'),
(148, 7, '✅ Solución: Se realiza desbloqueo de sistema...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-02 21:19:55', '2026-05-02 21:19:55'),
(149, 23, '✅ Solución: ok...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-05 20:21:16', '2026-05-05 20:21:16'),
(150, 24, '✅ Solución: LIMPIEZA, REVISION, E INSTALACION DE PAQUETERIA CON LICENCIA...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-07 00:39:43', '2026-05-07 00:39:43'),
(151, 26, '🔧 Diagnóstico agregado: SE INSTALA PAQUETERIA CON LICENCIA...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-12 20:53:36', '2026-05-12 20:53:36'),
(152, 26, 'SE ENCONTRO BLOQUEADO EL TECLADO', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-12 20:53:48', '2026-05-12 20:53:48'),
(153, 26, '✅ Solución: SE INSTALA PAQUETERIA Y SE REINSTALA DRIVERS DEL TECLADO...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-12 21:19:17', '2026-05-12 21:19:17'),
(159, 29, '✅ Solución: No se aplica Solucion\nSe extrajo un archivo que el cliente requeria...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-16 21:06:55', '2026-05-16 21:06:55'),
(160, 31, '🔧 Diagnóstico agregado: Instalacion de aplicaciones...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-17 00:27:46', '2026-05-17 00:27:46'),
(161, 31, '✅ Solución: Se instala aplicaciones...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-17 00:28:22', '2026-05-17 00:28:22'),
(162, 32, '🔧 Diagnóstico agregado: PAQUETERIA ALTERNATIVA...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-18 19:07:54', '2026-05-18 19:07:54'),
(163, 32, 'Se aplica instalación de paquetería alternativa', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-18 19:08:16', '2026-05-18 19:08:16'),
(164, 32, '✅ Solución: Se instala paquetería con licencia alternativa...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-18 19:08:54', '2026-05-18 19:08:54'),
(165, 27, '✅ Solución: Se revisa y funciona correctamente...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-19 00:11:09', '2026-05-19 00:11:09'),
(166, 28, '✅ Solución: No se aplica solucion...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-19 00:12:36', '2026-05-19 00:12:36'),
(167, 33, '🔧 Diagnóstico agregado: Instalación de programas...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-19 18:50:51', '2026-05-19 18:50:51'),
(168, 33, '✅ Solución: Se realiza instalación de programas...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-19 18:51:32', '2026-05-19 18:51:32'),
(169, 30, '🔧 Diagnóstico agregado: Daño severo en las coronas de sujeccion del soporte de display...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-19 23:40:26', '2026-05-19 23:40:26'),
(170, 30, '🔧 Diagnóstico agregado: Daño severo en las coronas de sujeción del soporte del display...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-19 23:41:04', '2026-05-19 23:41:04'),
(171, 30, 'Se realiza una mezcla con plasti-acero esperando haga efecto en 16hrs', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-19 23:41:41', '2026-05-19 23:41:41'),
(172, 30, 'Se realizan pruebas y no funciono', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-19 23:41:50', '2026-05-19 23:41:50'),
(173, 30, 'Se realiza una segunda mezcla con kola loka y carbonato.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-19 23:43:13', '2026-05-19 23:43:13'),
(174, 30, 'Se revisa y si funciono', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-19 23:44:01', '2026-05-19 23:44:01'),
(175, 30, '✅ Solución: Reconstrucción con adhesivo de cianoacrilato y bicarbonato de sodio...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-19 23:45:22', '2026-05-19 23:45:22'),
(176, 25, '🔧 Diagnóstico agregado: Cambio de display...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-19 23:45:42', '2026-05-19 23:45:42'),
(177, 25, '📝 Seguimiento: Se ordena pieza...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-19 23:46:22', '2026-05-19 23:46:22'),
(178, 25, 'Se realiza cambio de display', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-19 23:46:35', '2026-05-19 23:46:35'),
(179, 25, '✅ Solución: Cambio de display...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-19 23:47:12', '2026-05-19 23:47:12'),
(180, 34, '✅ Solución: SE REALIZA REPARACION DE BISAGRA...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-20 17:33:35', '2026-05-20 17:33:35'),
(181, 35, '🔧 Diagnóstico agregado: CAMBIO DE DISPLAY...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-25 20:53:39', '2026-05-25 20:53:39'),
(182, 35, '✅ Solución: Se realiza Cambio de display...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-25 20:56:28', '2026-05-25 20:56:28'),
(183, 37, '🔧 Diagnóstico agregado: Se realiza reinstalacion de SO...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-27 18:45:14', '2026-05-27 18:45:14'),
(184, 37, 'Se instalan apps que solicito el cliente', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-27 18:45:28', '2026-05-27 18:45:28'),
(185, 37, '✅ Solución: Se resetea e instala SO...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-27 18:46:32', '2026-05-27 18:46:32'),
(186, 36, 'Se encontro coronas de soporte de bisagras rotas', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-27 18:47:27', '2026-05-27 18:47:27'),
(187, 38, '🔧 Diagnóstico agregado: Cambio de Almohadillas...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-27 19:00:38', '2026-05-27 19:00:38'),
(188, 38, 'Las Almohadillas estan sucias y manchadas se recomienda adquiriri nuevas se verificara con proveedores', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-27 19:01:09', '2026-05-27 19:01:09'),
(189, 39, 'Cargador no en buenas condiciones', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-27 19:16:09', '2026-05-27 19:16:09'),
(190, 39, 'bateria no retiene carga', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-27 19:16:18', '2026-05-27 19:16:18'),
(191, 40, '🔧 Diagnóstico agregado: Reseteo de contador...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-29 21:24:57', '2026-05-29 21:24:57'),
(192, 40, 'Se realiza reseteo de contador', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-29 21:25:11', '2026-05-29 21:25:11'),
(193, 40, 'Se realiza limpieza de cabezales', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-29 21:25:20', '2026-05-29 21:25:20'),
(194, 40, 'Se verifica e imprime de manera correcta.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-29 21:25:30', '2026-05-29 21:25:30'),
(195, 40, 'Se le notifica al cliente que estar pendiente en caso de que salga tinta para el cambio de almohadillas', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-29 21:25:58', '2026-05-29 21:25:58'),
(196, 40, '✅ Solución: Se realiza reseteo de contador...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-29 21:26:33', '2026-05-29 21:26:33'),
(197, 41, '🔧 Diagnóstico agregado: Reinstalación de Sistema Operativo...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-05-29 22:09:55', '2026-05-29 22:09:55'),
(198, 41, 'Se verifica y el sistema operativo esta corrupto', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-29 22:10:10', '2026-05-29 22:10:10'),
(199, 41, 'Se le comenta al cliente y acepta que se reinstale el sistema operativo', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-05-29 22:10:23', '2026-05-29 22:10:23'),
(200, 41, 'Se aplica reinstalacion del SO Windows 7 Premium pero se identifico problemas', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-02 22:42:19', '2026-06-02 22:42:19'),
(201, 41, 'Se realiza limpieza general del equipo', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-02 22:42:27', '2026-06-02 22:42:27'),
(202, 41, 'Se verifica y la memoria ram ddr2 esta dañada', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-02 22:42:40', '2026-06-02 22:42:40'),
(203, 39, 'Se realiza reseteo', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-02 22:42:59', '2026-06-02 22:42:59'),
(204, 39, 'Se realizo previamente respaldo de la info de la mac', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-02 22:43:09', '2026-06-02 22:43:09'),
(205, 39, 'Se aplica instalacion de MacOS High Sierra 10.1.3', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-02 22:43:34', '2026-06-02 22:43:34'),
(206, 39, 'Se instala paqueteria con licencia alternativa', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-02 22:43:51', '2026-06-02 22:43:51'),
(207, 39, '✅ Solución: Se realiza reseteo, instalacion MacOS, respaldo de informacion e instalacion de paqueteria con licen...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-02 22:52:32', '2026-06-02 22:52:32'),
(208, 41, '🔧 Diagnóstico agregado: Slot y Memoria Ram dañadas....', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-06-05 20:29:47', '2026-06-05 20:29:47'),
(209, 41, '📝 Seguimiento: Se ordena pieza llega en 2 dias...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-06-05 20:31:59', '2026-06-05 20:31:59'),
(210, 41, '📝 Seguimiento: Se recibe pieza...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-06-05 20:32:06', '2026-06-05 20:32:06'),
(211, 41, 'Se realiza compra de la memoria Ram DDR2 2 GB SODIMM para el remplazo', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-05 20:32:53', '2026-06-05 20:32:53'),
(212, 41, 'Se realiza instalacion de sistema operativo Windows 7 Home Premium.', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780691732\\/notes\\/n929rkluxibi7f2xkvov.jpg\",\"public_id\":\"notes\\/n929rkluxibi7f2xkvov\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-05 20:35:33', '2026-06-05 20:35:33'),
(213, 41, 'Instalación completa sin ningun error.', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780691786\\/notes\\/lckkfjip66lfihmbvpgj.jpg\",\"public_id\":\"notes\\/lckkfjip66lfihmbvpgj\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-05 20:36:26', '2026-06-05 20:36:26'),
(214, 41, 'Se encontro que el sistema operativo requeria una licencia para la activacion.', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780691850\\/notes\\/no79qdqvpp4lhbhozmyu.jpg\",\"public_id\":\"notes\\/no79qdqvpp4lhbhozmyu\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-05 20:37:30', '2026-06-05 20:37:30'),
(215, 41, 'Se aplica instalación de licencia al sistema operativo.', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780691974\\/notes\\/sfh5kprlnxpcxc2ysehh.jpg\",\"public_id\":\"notes\\/sfh5kprlnxpcxc2ysehh\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-05 20:39:35', '2026-06-05 20:39:35'),
(216, 41, 'Se verifica y se tiene licencia activas y permanente de windows', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780692096\\/notes\\/ofbojqczhltzossxhovv.jpg\",\"public_id\":\"notes\\/ofbojqczhltzossxhovv\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-05 20:41:37', '2026-06-05 20:41:37'),
(217, 41, 'Se instala paqueteria 2010', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780692198\\/notes\\/petekrymisafuudqoyl8.jpg\",\"public_id\":\"notes\\/petekrymisafuudqoyl8\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-05 20:43:19', '2026-06-05 20:43:19'),
(218, 41, 'Se realiza activacion de licencia para paqueteria 2010, agregando licencia alternativa permanente.', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780692264\\/notes\\/wqnz1vk5f70ec3xpy8fo.jpg\",\"public_id\":\"notes\\/wqnz1vk5f70ec3xpy8fo\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-05 20:44:25', '2026-06-05 20:44:25'),
(219, 41, '✅ Solución: Se remplaza ram, se instala programas, se instala sistema operativo windows 7...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-06 17:04:48', '2026-06-06 17:04:48'),
(220, 42, 'Se verifica y no imprime', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-06 17:26:45', '2026-06-06 17:26:45'),
(221, 42, '🔧 Diagnóstico agregado: Cabezal Sucio y limite de hojas permitidas...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-06-06 17:28:53', '2026-06-06 17:28:53'),
(222, 42, 'Se instala driver para pruebas', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-06 17:29:21', '2026-06-06 17:29:21'),
(223, 42, 'Se realiza un tests de la impresora y se encontro que esta desde uso desde 2019 y ha realizado mas de 20mil impresiones, se habla con cliente y comenta que jamas se ha hecho mantenimiento.', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780767047\\/notes\\/hrghgzn5i1pvaqnpt2yy.jpg\",\"public_id\":\"notes\\/hrghgzn5i1pvaqnpt2yy\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-06 17:30:47', '2026-06-06 17:30:47'),
(224, 42, 'Se realiza un reseteo de counter y ya imprime a color', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-06 17:31:00', '2026-06-06 17:31:00'),
(225, 42, 'durante las pruebas de impresion a color se encontro que tiene tinta seca', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780767101\\/notes\\/jmsie32kiigyeehq4uwp.jpg\",\"public_id\":\"notes\\/jmsie32kiigyeehq4uwp\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-06 17:31:42', '2026-06-06 17:31:42'),
(226, 42, 'Se revisa nuevamente y se encontro un pedazo de papel en el rodillo', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-06 17:31:59', '2026-06-06 17:31:59'),
(227, 42, 'Se realiza limpieza virtual de cabezal y de tinta y imprime de manera correcta', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780767196\\/notes\\/ztcfg1zdzd9jhhcjvz8f.jpg\",\"public_id\":\"notes\\/ztcfg1zdzd9jhhcjvz8f\"}]', 0, 'Administrador', '2026-06-06 17:33:16', '2026-06-06 17:33:16'),
(228, 42, '✅ Solución: Se realizo limpieza virtual de cabezal, se realizo reseteo del contador de impresiones, se realizo l...', NULL, 0, 'Administrador', '2026-06-06 17:34:50', '2026-06-06 17:34:50'),
(229, 44, '🔧 Diagnóstico agregado: Reseteo y reinstalación de sistema operativo 10...', NULL, 1, 'Administrador', '2026-06-06 22:24:29', '2026-06-06 22:24:29'),
(230, 44, 'Se resetea el equipo', NULL, 0, 'Administrador', '2026-06-06 22:24:45', '2026-06-06 22:24:45'),
(231, 44, 'Se instala Windows 10', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780784697\\/notes\\/gnkyzzsk4onqqrrbfifw.jpg\",\"public_id\":\"notes\\/gnkyzzsk4onqqrrbfifw\"}]', 0, 'Administrador', '2026-06-06 22:24:58', '2026-06-06 22:24:58'),
(232, 44, 'Se instala paquetería', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780784709\\/notes\\/odszynnmsgpmvcnpkljw.jpg\",\"public_id\":\"notes\\/odszynnmsgpmvcnpkljw\"}]', 0, 'Administrador', '2026-06-06 22:25:10', '2026-06-06 22:25:10'),
(233, 44, 'Se ingresa la licencia alternativa de la paquetería', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780785245\\/notes\\/flzjsjh4cxwaglsldkpr.jpg\",\"public_id\":\"notes\\/flzjsjh4cxwaglsldkpr\"}]', 0, 'Administrador', '2026-06-06 22:34:05', '2026-06-06 22:34:05'),
(234, 44, 'Se instala adobe Acrobat', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1780787234\\/notes\\/qcrmhsrgg4nx3ecrghuj.jpg\",\"public_id\":\"notes\\/qcrmhsrgg4nx3ecrghuj\"}]', 0, 'Administrador', '2026-06-06 23:07:15', '2026-06-06 23:07:15'),
(235, 44, '✅ Solución: INSTALACION DE WINDOWS 10, INSTALACION DE APLICACIONES, INSTALACION DE PAQUETERIA CON LICENCIA ALTER...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-06 23:28:32', '2026-06-06 23:28:32'),
(237, 38, 'Se realiza cambios de almohadillas inferiores, y almohadillas de los tanques,', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-07 00:55:17', '2026-06-07 00:55:17'),
(238, 38, 'Limpieza del contenedor de almohadillas, limpieza de tanques de reciduo de tinta.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-07 00:55:53', '2026-06-07 00:55:53'),
(239, 38, 'Limpieza de tanques de tinta por contaminacion (mezcla de tintas en tanques)', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-07 00:57:04', '2026-06-07 00:57:04'),
(242, 38, 'Se verifica y se encontro que los tanques de tinta estan contaminados, se hara remplazo de ellos', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-09 21:47:40', '2026-06-09 21:47:40'),
(243, 38, 'Ademas se encuentra el justificable de por que la impresora tenia tinta en exceso en toda la cubierta, el tanque de tinta negro se encontro perforada.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-09 21:48:38', '2026-06-09 21:48:38'),
(244, 46, '🔧 Diagnóstico agregado: BISELO ROTO...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-06-10 00:11:34', '2026-06-10 00:11:34'),
(245, 46, 'Se realiza cambio de bisel y se hacen pruebas', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-10 00:13:17', '2026-06-10 00:13:17'),
(249, 46, '✅ Solución: Se realiza cambio de bisel...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-10 00:21:26', '2026-06-10 00:21:26'),
(250, 47, '🔧 Diagnóstico agregado: INSTALACIÓN DE PROGRAMAS...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-06-17 18:04:54', '2026-06-17 18:04:54'),
(251, 47, 'Se realiza instalación de programas requeridos por el cliente', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1781719785\\/notes\\/ufdwtm3oom30j7tv3i8o.jpg\",\"public_id\":\"notes\\/ufdwtm3oom30j7tv3i8o\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-17 18:09:45', '2026-06-17 18:09:45'),
(252, 47, '🔧 Diagnóstico agregado: INSTALACIÓN DE PROGRAMAS...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-06-17 19:59:38', '2026-06-17 19:59:38'),
(253, 47, '✅ Solución: Se realiza instalación del programa solicitado...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-17 20:00:11', '2026-06-17 20:00:11'),
(254, 45, '🔧 Diagnóstico agregado: Cambio de almohadillas y de manguera de residuos...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:27:29', '2026-06-19 16:27:29'),
(255, 45, 'Se realiza reseteo de contador de impresiones.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:27:51', '2026-06-19 16:27:51'),
(256, 45, 'Se realiza cambio de almohadillas', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:28:08', '2026-06-19 16:28:08'),
(257, 45, 'Se realiza limpieza de cabezal.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:28:18', '2026-06-19 16:28:18'),
(258, 45, 'Se verifica y se encuentra la manguera de residuos perforada y dañada', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:28:38', '2026-06-19 16:28:38'),
(259, 45, 'Se realiza reajuste de la manguera de residuos y no se encontro residuos de tinta', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:29:05', '2026-06-19 16:29:05'),
(260, 45, 'Se realizan pruebas generales del equipo y se encontro impresiones a color limpias y sin tinta regada en la cubierta.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:29:33', '2026-06-19 16:29:33'),
(261, 45, '✅ Solución: Se realiza cambio de almohadillas de cabezal, de residuos, reseteo de contador de impresiones y reaj...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:31:06', '2026-06-19 16:31:06'),
(262, 38, 'Se habla con la clienta y con el ing. juan bernardo, donde llegaron a un acuerdo donde la empresa delux computación, le realiza una donacion de una impresora DCP-T530 ala escuela lic. benito juarez, debido a que la clienta es representante de dicha escuela y la impresora DCP-T520 queda a resguardo de la empresa delux computación.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:33:59', '2026-06-19 16:33:59'),
(263, 38, '✅ Solución: Se habla con la clienta y con el ing. juan bernardo, donde llegaron a un acuerdo donde la empresa de...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:34:46', '2026-06-19 16:34:46'),
(264, 9, 'Se envia a puebla para dar soporte adicional.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:35:44', '2026-06-19 16:35:44'),
(265, 9, 'Reporta tecnicos de puebla que no tiene reparacion', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:35:56', '2026-06-19 16:35:56'),
(266, 9, '✅ Solución: Sin solución...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-19 16:39:02', '2026-06-19 16:39:02'),
(267, 49, 'Se encuentra bastante lento hasta en iniciar el login', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-23 00:11:00', '2026-06-23 00:11:00'),
(268, 49, 'Se revisa y se encuentra que tiene disco duro', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-23 00:11:10', '2026-06-23 00:11:10'),
(269, 49, 'Se revisa y se encuentra la pasta termica seca.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-23 18:05:28', '2026-06-23 18:05:28'),
(270, 49, 'Se remueve la pasta termica seca que tiene y se pone una nueva pasta termica', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1782242009\\/notes\\/qfxrobicva71fplmlbcy.jpg\",\"public_id\":\"notes\\/qfxrobicva71fplmlbcy\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-23 19:13:30', '2026-06-23 19:13:30'),
(271, 48, '🔧 Diagnóstico agregado: Cambio de bateria...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-06-23 21:00:26', '2026-06-23 21:00:26'),
(272, 48, 'Se habla con cliente y pide cambio de bateria. se realiza orden', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-23 21:01:17', '2026-06-23 21:01:17'),
(273, 48, '📝 Seguimiento: Se pide bateria original...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-06-23 21:01:31', '2026-06-23 21:01:31'),
(274, 48, 'llega bateria nueva para remplazo', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1782248644\\/notes\\/okbpc5dpj1nupcx3nzjk.jpg\",\"public_id\":\"notes\\/okbpc5dpj1nupcx3nzjk\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-23 21:04:05', '2026-06-23 21:04:05'),
(275, 48, 'Se realiza remplazo de bateria', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1782249601\\/notes\\/cah0zk6ziyfoqr4uwlps.jpg\",\"public_id\":\"notes\\/cah0zk6ziyfoqr4uwlps\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-23 21:20:01', '2026-06-23 21:20:01'),
(276, 48, 'Se verifica y funciona bien la bateria nueva.', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1782249630\\/notes\\/sa39dnu0aakqijxd5b8t.jpg\",\"public_id\":\"notes\\/sa39dnu0aakqijxd5b8t\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-06-23 21:20:31', '2026-06-23 21:20:31'),
(277, 48, '✅ Solución: BATERIA REMPLAZADA, EQUIPO FUNCIONANDO CORRECTAMENTE....', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-06-23 21:23:15', '2026-06-23 21:23:15'),
(278, 50, '🔧 Diagnóstico agregado: Lentitud en el login. Cambio de disco HDD a SSD....', NULL, 1, 'Administrador', '2026-06-25 18:20:03', '2026-06-25 18:20:03'),
(279, 50, 'Se verifica y se encuentra que usa disco HDD por eso la lentitud, se habla con usuario para hacer cambio de disco a un SSD', NULL, 0, 'Administrador', '2026-06-25 18:21:05', '2026-06-25 18:21:05'),
(280, 50, '📝 Seguimiento: Llega en 2 días el disco SSD 1TB...', NULL, 1, 'Administrador', '2026-06-25 18:21:51', '2026-06-25 18:21:51'),
(281, 50, 'Se realiza limpieza y mantenimiento del equipo', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1782411734\\/notes\\/pdcbz8sujlgtni4n9wsp.jpg\",\"public_id\":\"notes\\/pdcbz8sujlgtni4n9wsp\"}]', 0, 'Administrador', '2026-06-25 18:22:16', '2026-06-25 18:22:16'),
(282, 50, 'Se instala SSD nuevo al equipo', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1782411781\\/notes\\/rw17zrgkj7fckxfz0rdv.jpg\",\"public_id\":\"notes\\/rw17zrgkj7fckxfz0rdv\"}]', 0, 'Administrador', '2026-06-25 18:23:01', '2026-06-25 18:23:01');
INSERT INTO `order_notes` (`id`, `order_id`, `note`, `images`, `is_internal`, `created_by`, `created_at`, `updated_at`) VALUES
(283, 50, 'Se usa Ubuntu para realizar respaldo de información del HDD', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1782411805\\/notes\\/sqfys0rkkhwptmksqlyl.jpg\",\"public_id\":\"notes\\/sqfys0rkkhwptmksqlyl\"}]', 0, 'Administrador', '2026-06-25 18:23:26', '2026-06-25 18:23:26'),
(284, 50, 'Se realiza traspaso de información del respaldo al nuevo disco ya con Windows instalado', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1782411846\\/notes\\/s6pdouzma8eqvkgtsfti.jpg\",\"public_id\":\"notes\\/s6pdouzma8eqvkgtsfti\"}]', 0, 'Administrador', '2026-06-25 18:24:07', '2026-06-25 18:24:07'),
(285, 50, '✅ Solución: Cambio de disco HDD a SSD 1TB, instalación de Windows 11 y respaldo de información del HDD....', NULL, 0, 'Administrador', '2026-06-25 18:25:24', '2026-06-25 18:25:24'),
(286, 52, '🔧 Diagnóstico agregado: INSTALACIÓN DE PROGRAMAS....', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-07-01 21:10:21', '2026-07-01 21:10:21'),
(287, 52, 'SE INSTALA OFFICE 209 CON LICENCIA ALTERNTATIVA PERMANENTE', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-01 21:10:43', '2026-07-01 21:10:43'),
(288, 52, 'SE INSTALA NITRO PDF CON LICENCIA PERMANENTE.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-01 21:10:56', '2026-07-01 21:10:56'),
(289, 52, 'SE INSTALA AUTOCAD VER 2020 ESPAÑOL CON LICENCIA ALTERNATIVA', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-01 21:11:25', '2026-07-01 21:11:25'),
(290, 52, '✅ Solución: SE INSTALAN PROGRAMAS PEDIDO POR EL CLIENTE....', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-01 21:12:11', '2026-07-01 21:12:11'),
(291, 53, '🔧 Diagnóstico agregado: REINSTALACIÓN DE SO...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-07-04 22:08:00', '2026-07-04 22:08:00'),
(292, 53, 'El cliente opta por reseteo y reinstalar el sistema operativo', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-04 22:08:28', '2026-07-04 22:08:28'),
(293, 53, 'se realiza reinstalación de sistema operativo', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-04 22:08:42', '2026-07-04 22:08:42'),
(294, 53, 'Se instalan programas basicos', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-04 22:10:25', '2026-07-04 22:10:25'),
(295, 53, 'se realiza limpieza general', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-04 22:10:38', '2026-07-04 22:10:38'),
(296, 53, 'Se actualizan parches de seguridad', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-04 22:10:48', '2026-07-04 22:10:48'),
(297, 53, '✅ Solución: INSTALACIÓN DE SISTEMA OPERATIVO, E INSTALACION DE PROGRAMAS BASICOS....', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-04 22:11:22', '2026-07-04 22:11:22'),
(298, 54, '🔧 Diagnóstico agregado: CAMBIO DE BATERIA, CAMBIO DE DISPLAY, CAMBIO DE PIN DE CARGA, CAMBIO DE HOME...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-07-04 22:45:18', '2026-07-04 22:45:18'),
(299, 54, '📝 Seguimiento: SE ORDENA PIEZAS LLEGAN EL LUNES 06/06/2026...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-07-04 22:45:54', '2026-07-04 22:45:54'),
(300, 54, 'SE HABLA CON CLIENTE SOBRE EL DAÑO DE DISPLAY, DE PIN DE CARGA QUE NO SIRVE Y DE DAÑO DE HOME HUELLA Y AUTORIZA HACER TODAS LAS REPARACIONES', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-04 22:46:40', '2026-07-04 22:46:40'),
(301, 51, 'FALLA EN LA TARJETA LOGICA', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-04 22:47:04', '2026-07-04 22:47:04'),
(302, 51, 'SE CANALIZA A PUEBLA', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-04 22:47:10', '2026-07-04 22:47:10'),
(303, 54, 'SE REALIZA CAMBIO DE BATERIA', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-07 00:39:34', '2026-07-07 00:39:34'),
(304, 54, 'SE REALIZA CAMBIO DE DISPLAY', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-07 00:39:42', '2026-07-07 00:39:42'),
(305, 54, 'SE REALIZA CAMBIO DE HOME', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-07 00:39:47', '2026-07-07 00:39:47'),
(306, 54, 'SE ENCONTRO EN ESTAS CONDICIONES EL EQUIPO, SE VISUALIZA DISPLAY ALZADO.', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1783384876\\/notes\\/unnmestobrp0tskqeihb.jpg\",\"public_id\":\"notes\\/unnmestobrp0tskqeihb\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-07-07 00:41:16', '2026-07-07 00:41:16'),
(307, 54, 'SE ENCONTRO DE ESTA FORMA EL DISPLAY CON MANCHAS NEGRAS EN LA PARTE SUPERIOR E INFERIOR', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1783384946\\/notes\\/x2lnaj3ycdbb7slmw45d.jpg\",\"public_id\":\"notes\\/x2lnaj3ycdbb7slmw45d\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-07-07 00:42:27', '2026-07-07 00:42:27'),
(308, 54, 'SE REVISA Y EL EQUIPO FUNCIONA DE MANERA CORRECTA', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-07 00:42:58', '2026-07-07 00:42:58'),
(309, 54, '✅ Solución: SE REALIZA CAMBIO DE DISPLAY, CAMBIO DE BATERIA Y CAMBIO DE HOME....', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-07 00:43:41', '2026-07-07 00:43:41'),
(310, 57, '🔧 Diagnóstico agregado: Instalaciones y actualizaciones del equipo....', NULL, 1, 'Administrador', '2026-07-18 20:58:43', '2026-07-18 20:58:43'),
(311, 57, 'Se actualiza BIOS', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1784408340\\/notes\\/u0bx6kqa0mbafqchp1di.jpg\",\"public_id\":\"notes\\/u0bx6kqa0mbafqchp1di\"}]', 0, 'Administrador', '2026-07-18 20:59:00', '2026-07-18 20:59:00'),
(312, 57, 'Se instala paquetería y se agrega licencia permanente alternativa', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1784408467\\/notes\\/mrwh0dounsa4krv7s7h1.jpg\",\"public_id\":\"notes\\/mrwh0dounsa4krv7s7h1\"}]', 0, 'Administrador', '2026-07-18 21:01:08', '2026-07-18 21:01:08'),
(313, 57, 'Se actualiza parches de actualización', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1784408510\\/notes\\/g43ej8hxqa4ys4vknbvb.jpg\",\"public_id\":\"notes\\/g43ej8hxqa4ys4vknbvb\"}]', 0, 'Administrador', '2026-07-18 21:01:50', '2026-07-18 21:01:50'),
(314, 57, 'Se instala aplicaciónes de uso básicas', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1784408585\\/notes\\/wzuquf4llmx7zdnj79ru.jpg\",\"public_id\":\"notes\\/wzuquf4llmx7zdnj79ru\"}]', 0, 'Administrador', '2026-07-18 21:03:06', '2026-07-18 21:03:06'),
(315, 57, 'Instalacion de antivirus', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1784408820\\/notes\\/ueg7tdemcg71q5nr11oh.jpg\",\"public_id\":\"notes\\/ueg7tdemcg71q5nr11oh\"}]', 0, 'Administrador', '2026-07-18 21:07:01', '2026-07-18 21:07:01'),
(316, 57, '✅ Solución: INSTALACION DE PROGRAMAS, Y ACTUALIZACION DE PARCHES DE SEGURIDAD Y BIOS...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-18 21:22:58', '2026-07-18 21:22:58'),
(317, 58, '🔧 Diagnóstico agregado: Poco espacio de almacenamiento...', NULL, 1, 'Administrador', '2026-07-20 21:28:15', '2026-07-20 21:28:15'),
(318, 58, '🔧 Diagnóstico agregado: Cambiar de sistema operativo por poco almacenamiento que tiene el equipo...', NULL, 1, 'Administrador', '2026-07-20 21:28:41', '2026-07-20 21:28:41'),
(319, 58, 'Se revisa el equipo y se realiza limpieza', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1784582944\\/notes\\/tnlf3oxlfuc8e2xhupy1.jpg\",\"public_id\":\"notes\\/tnlf3oxlfuc8e2xhupy1\"}]', 0, 'Administrador', '2026-07-20 21:29:04', '2026-07-20 21:29:04'),
(320, 58, 'Se realiza cambio de pasta térmica', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1784582961\\/notes\\/ill3sdqcrj10yxpyelc6.jpg\",\"public_id\":\"notes\\/ill3sdqcrj10yxpyelc6\"}]', 0, 'Administrador', '2026-07-20 21:29:22', '2026-07-20 21:29:22'),
(321, 58, 'Se verifica y se encuentra registros de apagones inesperados', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1784582988\\/notes\\/r0lsamraesbz04v5y2qi.jpg\",\"public_id\":\"notes\\/r0lsamraesbz04v5y2qi\"}]', 0, 'Administrador', '2026-07-20 21:29:49', '2026-07-20 21:29:49'),
(322, 58, 'Se verifica y se encuentra que el equipo contiene 32gb de almacenamiento lo cual está generando que el sistema operativo se quede colgado y se apague', NULL, 0, 'Administrador', '2026-07-20 21:31:00', '2026-07-20 21:31:00'),
(323, 58, 'Se habla con la clienta y se le da el diagnóstico y se le da las opciones de solucion\r\nInstalar una distribución de Linux o liberar espacio del disco o adquirir nuevo equipo de espera respuesta de la clienta.', NULL, 0, 'Administrador', '2026-07-20 21:31:56', '2026-07-20 21:31:56'),
(324, 59, '🔧 Diagnóstico agregado: Limpieza de cabezal y limpieza general....', NULL, 1, 'Administrador', '2026-07-23 23:21:54', '2026-07-23 23:21:54'),
(325, 59, '📝 Seguimiento: Se realiza prueba de impresión y sale una raya manchada ala mitad de la hoja...', NULL, 1, 'Administrador', '2026-07-23 23:22:38', '2026-07-23 23:22:38'),
(326, 59, 'Se revisa y se encontró un pedazo de papel con tinta excesiva que causaba la mancha', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1784849265\\/notes\\/hjapqg3osist1ebutwbh.jpg\",\"public_id\":\"notes\\/hjapqg3osist1ebutwbh\"}]', 0, 'Administrador', '2026-07-23 23:27:46', '2026-07-23 23:27:46'),
(327, 59, 'Se visualiza', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1784849280\\/notes\\/iistpeiyboayk9zz75ln.jpg\",\"public_id\":\"notes\\/iistpeiyboayk9zz75ln\"}]', 0, 'Administrador', '2026-07-23 23:28:01', '2026-07-23 23:28:01'),
(328, 59, 'Después de la limpieza del rodillo \r\nSe limpia la cinta encoder', NULL, 0, 'Administrador', '2026-07-23 23:28:19', '2026-07-23 23:28:19'),
(329, 59, 'Se verifica y la impresión sale con líneas mal, se realiza limpieza de tinta y cabezal', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1784849433\\/notes\\/qp0rrtodx4cliway9b0z.jpg\",\"public_id\":\"notes\\/qp0rrtodx4cliway9b0z\"}]', 0, 'Administrador', '2026-07-23 23:30:34', '2026-07-23 23:30:34'),
(330, 59, 'Se realiza limpieza de cabezal y las impresiones salen así y se muestra al cliente', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1784849456\\/notes\\/qlgkxxw4fmo8gtfrs3j0.jpg\",\"public_id\":\"notes\\/qlgkxxw4fmo8gtfrs3j0\"}]', 0, 'Administrador', '2026-07-23 23:30:56', '2026-07-23 23:30:56'),
(331, 59, '🔧 Diagnóstico agregado: ATASCO DE PAPEL, LIMPIEZA DE RODILLO Y MANTENIMIENTO/LIMPIEZA DE CABEZAL...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-07-23 23:41:34', '2026-07-23 23:41:34'),
(332, 59, '✅ Solución: ATASCO DE PAPEL, LIMPIEZA DE RODILLO Y MANTENIMIENTO/LIMPIEZA DE CABEZAL...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-23 23:42:06', '2026-07-23 23:42:06'),
(333, 61, '🔧 Diagnóstico agregado: CAMBIO DE DISPLAY...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-07-27 16:38:04', '2026-07-27 16:38:04'),
(334, 61, 'Se realiza cambio de display', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785170356\\/notes\\/uiflxa5hxbteitiwynyu.jpg\",\"public_id\":\"notes\\/uiflxa5hxbteitiwynyu\"}]', 0, 'Administrador', '2026-07-27 16:39:16', '2026-07-27 16:39:16'),
(335, 61, '✅ Solución: CAMBIO DE DISPLAY...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-27 16:42:31', '2026-07-27 16:42:31'),
(336, 62, '🔧 Diagnóstico agregado: Cambio de disco HDD A SSD, INSTALACIÓN DE PROGRAMAS...', NULL, 1, 'Administrador', '2026-07-30 20:21:49', '2026-07-30 20:21:49'),
(337, 62, 'Se instala Windows 10 con disco SSD', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785442943\\/notes\\/nne9qjwnyqj1jul4xign.jpg\",\"public_id\":\"notes\\/nne9qjwnyqj1jul4xign\"}]', 0, 'Administrador', '2026-07-30 20:22:24', '2026-07-30 20:22:24'),
(338, 62, 'Se realiza limpieza general', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785442972\\/notes\\/l7vx3aamc4dcfjybmiav.jpg\",\"public_id\":\"notes\\/l7vx3aamc4dcfjybmiav\"}]', 0, 'Administrador', '2026-07-30 20:22:53', '2026-07-30 20:22:53'),
(339, 62, 'Se cambia pasta termica', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785442987\\/notes\\/zbramywxu4xrbep7ehj7.jpg\",\"public_id\":\"notes\\/zbramywxu4xrbep7ehj7\"}]', 0, 'Administrador', '2026-07-30 20:23:08', '2026-07-30 20:23:08'),
(340, 62, 'La batería está a 72% de usabilidad', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785443015\\/notes\\/wchbpwd9klolhhcjuhsp.jpg\",\"public_id\":\"notes\\/wchbpwd9klolhhcjuhsp\"}]', 0, 'Administrador', '2026-07-30 20:23:36', '2026-07-30 20:23:36'),
(341, 62, 'Se instala paquetería y de agrega licencia alternativa permanente', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785443039\\/notes\\/gfeqxctvu9jj5jspoux5.jpg\",\"public_id\":\"notes\\/gfeqxctvu9jj5jspoux5\"}]', 0, 'Administrador', '2026-07-30 20:24:00', '2026-07-30 20:24:00'),
(342, 62, 'Se instala nitro pro con licencia alternativa permanente', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785443059\\/notes\\/d9y3z74uxwqgfdqimyuo.jpg\",\"public_id\":\"notes\\/d9y3z74uxwqgfdqimyuo\"}]', 0, 'Administrador', '2026-07-30 20:24:20', '2026-07-30 20:24:20'),
(343, 62, 'Se realiza respaldo de información y copiado de datos con distribución de Linux', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785443092\\/notes\\/qnocs55wd7qnilli4jne.jpg\",\"public_id\":\"notes\\/qnocs55wd7qnilli4jne\"}]', 0, 'Administrador', '2026-07-30 20:24:52', '2026-07-30 20:24:52'),
(344, 62, '✅ Solución: Cambio de hdd a ssd, instalacion de Windows 10, instalación de programas de oficina con licencia al...', NULL, 0, 'Administrador', '2026-07-30 20:26:46', '2026-07-30 20:26:46'),
(345, 58, 'Se instala zorin OS Lite 16.3', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785444320\\/notes\\/onhbszpodxyepktwvgfa.jpg\",\"public_id\":\"notes\\/onhbszpodxyepktwvgfa\"}]', 0, 'Administrador', '2026-07-30 20:45:21', '2026-07-30 20:45:21'),
(346, 58, 'Quedando libre 22gb para su uso', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785444345\\/notes\\/vwerqnmc24zdxchocqqy.jpg\",\"public_id\":\"notes\\/vwerqnmc24zdxchocqqy\"}]', 0, 'Administrador', '2026-07-30 20:45:46', '2026-07-30 20:45:46'),
(347, 58, '✅ Solución: Se instala una distribución de Linux Zorin Lite OS, para remplazo de uso de Windows por qué tiene ...', NULL, 0, 'Administrador', '2026-07-30 20:47:07', '2026-07-30 20:47:07'),
(348, 63, 'Se elimina cuenta google para evitar bloqueo de FRP.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-30 22:35:04', '2026-07-30 22:35:04'),
(349, 63, '🔧 Diagnóstico agregado: Reseteo...', NULL, 1, 'Administrador', '2026-07-30 22:35:28', '2026-07-30 22:35:28'),
(350, 63, 'Se aplica reseteo', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785450941\\/notes\\/bun1f8jybpteex5j265t.jpg\",\"public_id\":\"notes\\/bun1f8jybpteex5j265t\"}]', 0, 'Administrador', '2026-07-30 22:35:41', '2026-07-30 22:35:41'),
(351, 63, 'Se revisa y equipo limpio y reseteado', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785450960\\/notes\\/fnsgjtufh5d0k4aommly.jpg\",\"public_id\":\"notes\\/fnsgjtufh5d0k4aommly\"}]', 0, 'Administrador', '2026-07-30 22:36:01', '2026-07-30 22:36:01'),
(352, 63, '✅ Solución: Formateo...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-30 22:40:00', '2026-07-30 22:40:00'),
(353, 60, '🔧 Diagnóstico agregado: Cambio de display...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-07-31 17:26:52', '2026-07-31 17:26:52'),
(354, 60, 'Se revisa y se recomienda cambiar de display', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-31 17:27:09', '2026-07-31 17:27:09'),
(355, 60, 'a espera de una respuesta del cliente para autorizar cotización de reparación', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-31 17:27:41', '2026-07-31 17:27:41'),
(356, 55, 'Se revisa y las mangueras estan cargados de aire', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-31 17:28:18', '2026-07-31 17:28:18'),
(357, 55, 'Se realiza purgas de aire en las mangueras', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-31 17:28:48', '2026-07-31 17:28:48'),
(358, 55, 'Se revisa los cabezales y se encuentra un daño irreparable, debido ala inyeccion mal de la tinta, se congestiono el cabezal y daño el sensor con la tinta, se recomienda remplazarlos pero con el riesgo de que la tarjeta logica no los reconozca', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-07-31 17:30:40', '2026-07-31 17:30:40'),
(359, 56, 'Se realiza limpieza general del equipo', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785519273\\/notes\\/nt6qibixy9ulcpd8mwhi.jpg\",\"public_id\":\"notes\\/nt6qibixy9ulcpd8mwhi\"}]', 0, 'Administrador', '2026-07-31 17:34:34', '2026-07-31 17:34:34'),
(360, 56, 'Limpieza del ventilador', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785519307\\/notes\\/plzjngekhf0sbfwjbrb7.jpg\",\"public_id\":\"notes\\/plzjngekhf0sbfwjbrb7\"}]', 0, 'Administrador', '2026-07-31 17:35:08', '2026-07-31 17:35:08'),
(361, 56, 'Cambio de pasta térmica', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785519327\\/notes\\/novo4bfzbequwatmdf7u.jpg\",\"public_id\":\"notes\\/novo4bfzbequwatmdf7u\"}]', 0, 'Administrador', '2026-07-31 17:35:28', '2026-07-31 17:35:28'),
(362, 56, 'Se encontró el Flex de encendido dañado, se busca el remplazo, se le informa al cliente', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1785519373\\/notes\\/kixi2wlc4eypjaypd8iq.jpg\",\"public_id\":\"notes\\/kixi2wlc4eypjaypd8iq\"}]', 0, 'Administrador', '2026-07-31 17:36:13', '2026-07-31 17:36:13'),
(363, 65, '🔧 Diagnóstico agregado: INSTALACIÓN DE PAQUETERIA...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-08-04 20:20:06', '2026-08-04 20:20:06'),
(364, 65, '✅ Solución: SE INSTALA PAQUETERIA E APLICACIONES BASICAS DE ADMINISTRACIÓN...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-04 20:20:43', '2026-08-04 20:20:43'),
(365, 66, '🔧 Diagnóstico agregado: Atasco de Hoja...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-08-07 23:52:23', '2026-08-07 23:52:23'),
(366, 66, 'Se revisa y no imprime', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-07 23:52:40', '2026-08-07 23:52:40'),
(367, 66, 'Se revisa y en el rodillo tiene papel atascado', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1786146957\\/notes\\/jgiqykpxmem5livyyxlw.jpg\",\"public_id\":\"notes\\/jgiqykpxmem5livyyxlw\"}]', 0, 'Administrador', '2026-08-07 23:55:58', '2026-08-07 23:55:58'),
(368, 66, 'Se descubre y se encontró está de papel', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1786146977\\/notes\\/yfkcpgfct7infikdh8vq.jpg\",\"public_id\":\"notes\\/yfkcpgfct7infikdh8vq\"}]', 0, 'Administrador', '2026-08-07 23:56:17', '2026-08-07 23:56:17'),
(369, 66, 'Se realiza purga de colores', NULL, 0, 'Administrador', '2026-08-07 23:56:25', '2026-08-07 23:56:25'),
(370, 66, 'Se realiza limpieza general', NULL, 0, 'Administrador', '2026-08-07 23:56:32', '2026-08-07 23:56:32'),
(371, 66, '✅ Solución: SE REALIZA DESATASCO DE PAPEL, ADEMAS SE REALIZO PURGA Y LIMPIEZA DE RODILLO Y CINTA ENCODER Y FINAL...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-08 00:36:04', '2026-08-08 00:36:04'),
(372, 64, '🔧 Diagnóstico agregado: LIMPIEZA SENSOR Y ENCODER...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-08-08 22:00:41', '2026-08-08 22:00:41'),
(373, 64, 'SE CANALIZA A PUEBLA', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-08 22:00:50', '2026-08-08 22:00:50'),
(374, 64, 'EL TECNICO DE PUEBLA NOS COMENTA QUE REALIZA UN SEGUNDO SERVICIO Y LE DA LIMPIEZA AL SENSOR Y ALA CINTA ENCODER', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-08 22:01:28', '2026-08-08 22:01:28'),
(375, 64, '✅ Solución: LIMPIEZA DE CINTA ENCODER Y SENSOR....', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-08 22:03:37', '2026-08-08 22:03:37'),
(377, 69, '🔧 Diagnóstico agregado: Limpieza general....', NULL, 1, 'Administrador', '2026-08-10 20:42:26', '2026-08-10 20:42:26'),
(378, 69, 'Se revisa sistema y programas que funcionen correctamente', NULL, 0, 'Administrador', '2026-08-10 20:42:44', '2026-08-10 20:42:44'),
(379, 69, 'En la inspección interna se encontró un insecto y suciedad', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1786394586\\/notes\\/jxb4sj5zmfxniocgitg9.jpg\",\"public_id\":\"notes\\/jxb4sj5zmfxniocgitg9\"}]', 0, 'Administrador', '2026-08-10 20:43:07', '2026-08-10 20:43:07'),
(380, 69, 'Se realizó limpieza general interna', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1786394606\\/notes\\/jova1nu4ifwldoakdtab.jpg\",\"public_id\":\"notes\\/jova1nu4ifwldoakdtab\"}]', 0, 'Administrador', '2026-08-10 20:43:27', '2026-08-10 20:43:27'),
(381, 69, 'Falta de actualización de parches de seguridad', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1786394700\\/notes\\/h6ubbakiqkp4kcys2qbv.jpg\",\"public_id\":\"notes\\/h6ubbakiqkp4kcys2qbv\"}]', 0, 'Administrador', '2026-08-10 20:45:01', '2026-08-10 20:45:01'),
(382, 69, 'Se realiza revision general', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-10 21:20:18', '2026-08-10 21:20:18'),
(383, 69, '✅ Solución: Limpieza y revisión general de la laptop...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-10 21:21:04', '2026-08-10 21:21:04'),
(384, 67, '🔧 Diagnóstico agregado: TARJETA DE WIFI Y MOUSEPAD DAÑADO, REINSTALACION DE SISTEMA OPERATIVO E INSTALACION DE PROGRAMAS BA...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-08-11 23:37:51', '2026-08-11 23:37:51'),
(385, 67, '✅ Solución: REINSTALACION DE SISTEMA OPERATIVO, INSTALACION DE PROGRAMAS ADMINISTRATIVOS E INSTALACION DE PAQUET...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-11 23:38:42', '2026-08-11 23:38:42'),
(386, 67, '🔧 Diagnóstico agregado: TARJETA DE WIFI Y MOUSEPAD DAÑADO, REINSTALACION DE SISTEMA OPERATIVO E INSTALACION DE PROGRAMAS BA...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-08-11 23:55:54', '2026-08-11 23:55:54'),
(387, 60, 'Se canaliza con tecnico de puebla para su reparación', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-12 21:02:00', '2026-08-12 21:02:00'),
(388, 60, 'El tecnico nos comenta que el display es generico y que por ende no es compatible.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-12 21:02:22', '2026-08-12 21:02:22'),
(389, 60, 'Se le comenta al cliente la situación y razona con no continuar con la reparación', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-12 21:02:45', '2026-08-12 21:02:45'),
(390, 60, '✅ Solución: SIN SOLUCIÓN APLICADA...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-12 21:03:13', '2026-08-12 21:03:13'),
(391, 68, 'Se realiza reseteo FASBOOT como indico el cliente, con el riesgo de tener bloqueo por FPR', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-12 21:04:22', '2026-08-12 21:04:22'),
(392, 68, 'Se efectua reseteo y despues se comprueba que el equipo esta bloqueado por FPR', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-12 21:04:44', '2026-08-12 21:04:44'),
(393, 68, 'Se le comenta al cliente la situación y comenta que buscara la forma de conseguir el correo para poder acceder, queda en espera.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-12 21:05:29', '2026-08-12 21:05:29'),
(394, 17, 'Se encuentra proveedor de la bateria y se le informa al cliente, a espera de respuesta de adquirirlo', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-12 21:06:45', '2026-08-12 21:06:45'),
(395, 72, 'Se revisa el equipo y imprime con suciedad', NULL, 0, 'Administrador', '2026-08-20 18:41:42', '2026-08-20 18:41:42'),
(396, 72, 'Se revisa internamente y se encontró variedad de suciedad en el rodillo y pista', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1787251343\\/notes\\/pov9zpr4nkxtogofq0hw.jpg\",\"public_id\":\"notes\\/pov9zpr4nkxtogofq0hw\"}]', 0, 'Administrador', '2026-08-20 18:42:24', '2026-08-20 18:42:24'),
(397, 72, 'Así mismo se encontró la razón por la cual las impresiones salían sucias por un pedazo de papel atorado en el rodillo', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1787251376\\/notes\\/xbceywnyxiouznruq6zy.jpg\",\"public_id\":\"notes\\/xbceywnyxiouznruq6zy\"}]', 0, 'Administrador', '2026-08-20 18:42:56', '2026-08-20 18:42:56'),
(398, 72, 'Se encontró el escáner sucio y sacaba copias opacas', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1787251395\\/notes\\/vmy1l6j60kjkwqzmv7jy.jpg\",\"public_id\":\"notes\\/vmy1l6j60kjkwqzmv7jy\"}]', 0, 'Administrador', '2026-08-20 18:43:16', '2026-08-20 18:43:16'),
(399, 72, 'Después de la limpieza general se ejerció limpieza del cabezal y purga para tener mejor calidad de impresión', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1787251431\\/notes\\/rjeclnnfeildwk1evlnn.jpg\",\"public_id\":\"notes\\/rjeclnnfeildwk1evlnn\"}]', 0, 'Administrador', '2026-08-20 18:43:52', '2026-08-20 18:43:52'),
(400, 72, 'Finalmente se realiza una limpieza al escáner para tener una mejor impresión', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1787251487\\/notes\\/qzyhpjxzg3jtesczdeij.jpg\",\"public_id\":\"notes\\/qzyhpjxzg3jtesczdeij\"}]', 0, 'Administrador', '2026-08-20 18:44:48', '2026-08-20 18:44:48'),
(401, 72, '🔧 Diagnóstico agregado: ATASCO DE PAPEL...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-08-20 18:45:11', '2026-08-20 18:45:11'),
(402, 72, '✅ Solución: Desatasco de papel, limpieza profunda de cabezal, mantenimiento y limpieza general de los componente...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-20 18:46:06', '2026-08-20 18:46:06'),
(403, 73, '✅ Solución: NO SE APLICA SOLUCION...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-25 23:42:00', '2026-08-25 23:42:00'),
(404, 51, '🔧 Diagnóstico agregado: DAÑO EN CABEZAL, DAÑO DE TARJETA LOGICA...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-08-25 23:49:52', '2026-08-25 23:49:52'),
(405, 51, '✅ Solución: SIN SOLUCIÓN...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-25 23:50:16', '2026-08-25 23:50:16'),
(406, 76, 'Se revisa el equipo y muestra que nada mas imprime bien el color negro los colores no imprime nada', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-08-29 21:22:09', '2026-08-29 21:22:09'),
(407, 74, 'Se canaliza a Puebla para reparación de bisagra', NULL, 0, 'Administrador', '2026-09-01 17:38:24', '2026-09-01 17:38:24'),
(408, 74, 'Nos notifican que se reparo la bisagra, los cables de wifi y de cámara web', NULL, 0, 'Administrador', '2026-09-01 17:38:45', '2026-09-01 17:38:45'),
(409, 74, 'El equipo llega a la sucursal de Zacapoaxtla', NULL, 0, 'Administrador', '2026-09-01 17:38:57', '2026-09-01 17:38:57'),
(410, 74, 'Se realiza instalación de programas y de paquetería con licencia alternativa permanente', NULL, 0, 'Administrador', '2026-09-01 17:39:17', '2026-09-01 17:39:17'),
(411, 74, '✅ Solución: Reparación de bisagra, cables de cámara web y de wifi, instalación de programas y paquetería con...', NULL, 0, 'Administrador', '2026-09-01 17:40:22', '2026-09-01 17:40:22'),
(412, 76, 'Se revisa el equipo y solo imprime el color negro y los de color no imprime nada', NULL, 0, 'Administrador', '2026-09-01 17:48:47', '2026-09-01 17:48:47'),
(413, 76, 'Se encontró los amortiguadores de color vacíos de tinta', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1788284981\\/notes\\/awvbtf183ctbybqlf7ko.jpg\",\"public_id\":\"notes\\/awvbtf183ctbybqlf7ko\"}]', 0, 'Administrador', '2026-09-01 17:49:42', '2026-09-01 17:49:42'),
(414, 76, 'Se realiza limpieza y purga y solamente se recuperó el color rosa y amarillo', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1788285009\\/notes\\/jzoqdekpscmwj1tdxdoa.jpg\",\"public_id\":\"notes\\/jzoqdekpscmwj1tdxdoa\"}]', 0, 'Administrador', '2026-09-01 17:50:10', '2026-09-01 17:50:10'),
(415, 76, 'Se realiza una limpieza de cabezal y una purga para recuperar el color azul', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1788285036\\/notes\\/lrj5bpsubp97w1xarvan.jpg\",\"public_id\":\"notes\\/lrj5bpsubp97w1xarvan\"}]', 0, 'Administrador', '2026-09-01 17:50:37', '2026-09-01 17:50:37'),
(416, 76, 'Se encontró otro problema, las mangueras de distribución de tinta están deterioradas', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1788285065\\/notes\\/xw8n4dfc14ba1mgnnbec.jpg\",\"public_id\":\"notes\\/xw8n4dfc14ba1mgnnbec\"}]', 0, 'Administrador', '2026-09-01 17:51:06', '2026-09-01 17:51:06'),
(417, 76, '🔧 Diagnóstico agregado: Amortiguadores de color vacios, mangueras deterioradas....', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-09-01 18:28:01', '2026-09-01 18:28:01'),
(418, 76, '✅ Solución: SE REALIZO LIMPIEZA DE CABEZAL \nPURGA DE 3 AMORTIGUADORES\nLIMPIEZA DE CABEZAL Y PURGA SOFTWARE....', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-01 18:29:36', '2026-09-01 18:29:36'),
(420, 77, '🔧 Diagnóstico agregado: Cambio de almacenamiento de HDD  a SDD...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-09-03 18:02:21', '2026-09-03 18:02:21'),
(421, 77, 'Se realiza cambio de almacenamiento', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-03 18:04:43', '2026-09-03 18:04:43'),
(422, 77, 'Se instala sistema operativo', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-03 18:04:52', '2026-09-03 18:04:52'),
(423, 77, 'Se realiza limpieza general', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-03 18:05:02', '2026-09-03 18:05:02'),
(424, 77, 'Se instalan programas basicos de administración', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-03 18:05:15', '2026-09-03 18:05:15'),
(425, 77, 'Se instala paqueteria con licencia permanente', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-03 18:05:26', '2026-09-03 18:05:26'),
(426, 77, 'Se instala editor de pdf con licencia permanente', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-03 18:05:36', '2026-09-03 18:05:36'),
(427, 77, 'Se realiza respaldo de informacion del almacenamiento HDD con Ubuntu', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-03 18:06:04', '2026-09-03 18:06:04'),
(428, 77, 'Se realiza traspaso de informacion ala laptop', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-03 18:06:22', '2026-09-03 18:06:22'),
(429, 77, 'Se realizan actualizaciones de parches y se revisa en general para entrega', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-03 18:06:46', '2026-09-03 18:06:46'),
(430, 77, '✅ Solución: Cambio de almacenamiento, instalacion de programas basicos, instalacion de programas con licencia al...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-03 18:07:46', '2026-09-03 18:07:46'),
(431, 78, '🔧 Diagnóstico agregado: CAMBIO DE ANTIVIRUS, Y ACTUALIZACION DE PAQUETERIA....', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-09-06 00:39:33', '2026-09-06 00:39:33'),
(432, 78, 'se actualiza paqueteria version 2016 por 265', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-06 00:40:31', '2026-09-06 00:40:31'),
(433, 78, 'se actualiza los parches de seguridad', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-06 00:40:41', '2026-09-06 00:40:41'),
(434, 78, 'Se elimina el antivirus avast y se le agrega el antivirus kasperky', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-06 00:41:05', '2026-09-06 00:41:05'),
(435, 78, 'se vincula el correo principal del cliente ala cuenta de la laptop', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-06 00:41:20', '2026-09-06 00:41:20'),
(436, 78, 'se elimina la contraseña que tenia puesta y se agrega una nueva\r\nsilvia8472 se le comparte al cliente y se mantiene el pin para inicio de sesion', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-06 00:41:49', '2026-09-06 00:41:49'),
(437, 78, 'se realiza ultimas inspecciones y el equipo esta bien.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-06 00:42:15', '2026-09-06 00:42:15'),
(438, 78, '✅ Solución: SE ACTUALIZA VERSION DE PAQUETERIA, SE INSTALA ANTIVIRUS POR COBERTURA DE 1 AÑO, SE REGISTRA CORREO...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-06 00:43:01', '2026-09-06 00:43:01'),
(439, 79, '🔧 Diagnóstico agregado: Cambio de display...', NULL, 1, 'Administrador', '2026-09-09 17:03:14', '2026-09-09 17:03:14'),
(440, 79, 'Nos entregan el display roto', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1788973548\\/notes\\/c5edjjxnvcgvpvcvqpnu.jpg\",\"public_id\":\"notes\\/c5edjjxnvcgvpvcvqpnu\"}]', 0, 'Administrador', '2026-09-09 17:05:49', '2026-09-09 17:05:49'),
(441, 79, 'Se desarma el equipo', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1788973571\\/notes\\/jieugqgl6hvv3lik3ced.jpg\",\"public_id\":\"notes\\/jieugqgl6hvv3lik3ced\"}]', 0, 'Administrador', '2026-09-09 17:06:13', '2026-09-09 17:06:13'),
(442, 79, 'Se realiza cambio de display y se realiza limpieza y testeo del display', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1788973613\\/notes\\/ke4zt1cmlwizoowmpt2i.jpg\",\"public_id\":\"notes\\/ke4zt1cmlwizoowmpt2i\"}]', 0, 'Administrador', '2026-09-09 17:06:54', '2026-09-09 17:06:54'),
(443, 79, '✅ Solución: Cambio de display...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-09 17:08:48', '2026-09-09 17:08:48'),
(444, 70, '🔧 Diagnóstico agregado: DISPLAY ROTO...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-09-26 20:20:40', '2026-09-26 20:20:40'),
(445, 36, '🔧 Diagnóstico agregado: REPARACIÓN DE BISAGRAS...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-09-29 19:21:17', '2026-09-29 19:21:17'),
(446, 36, 'INFORMA TECNICO DE PUEBLA QUE SE REALIZO REPARACION DE BISAGRAS, PERO RECOMIENDA QUE SE TENGA EL EQUIPO DE MANERA FIJA, LAS BISAGRAS FUNCIONAN BIEN EL UNICO DETALLE ES QUE ENTRE TANTAS PERIODOS DE ABRIR Y CERRAR EL EQUIPO PUEDE AFECTAR NUEVAMENTE LAS BISAGRAS', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-29 19:23:23', '2026-09-29 19:23:23'),
(447, 36, 'ADEMAS COMENTARON ACERCA DEL SOBRECALENTAMIENTO LA CUAL ES NORMAL EN PROCESOS DE ALTA EXIGENCIA,', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-29 19:23:46', '2026-09-29 19:23:46'),
(448, 80, '🔧 Diagnóstico agregado: FALLA DEL CABEZAL...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-09-29 21:46:25', '2026-09-29 21:46:25'),
(449, 80, 'El cliente comento que su impresora no imprime los colores.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-29 21:46:49', '2026-09-29 21:46:49'),
(450, 80, 'Se reviso y en efecto la impresora no imprime a color', NULL, 0, 'Administrador', '2026-09-29 21:48:05', '2026-09-29 21:48:05'),
(451, 80, 'Se reviso el equipo y se hizo desmontaje y se encontró trozos de papel la cual afectan a su funcionamiento', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1790718552\\/notes\\/hembwnjbawludvzkncrw.jpg\",\"public_id\":\"notes\\/hembwnjbawludvzkncrw\"}]', 0, 'Administrador', '2026-09-29 21:49:13', '2026-09-29 21:49:13'),
(452, 80, 'Después de retirar todos los papeles atascados se realizó una limpieza general', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1790718603\\/notes\\/d3cs5kbt4hx3lzapgvwo.jpg\",\"public_id\":\"notes\\/d3cs5kbt4hx3lzapgvwo\"}]', 0, 'Administrador', '2026-09-29 21:50:03', '2026-09-29 21:50:03'),
(453, 80, 'Una vez ensamblada se realiza purga para ver nuevamente la calidad de impresión pero notamos que en calidad normal imprime con unas líneas', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1790718653\\/notes\\/srnbzdua3mapkgqrxnp4.jpg\",\"public_id\":\"notes\\/srnbzdua3mapkgqrxnp4\"}]', 0, 'Administrador', '2026-09-29 21:50:54', '2026-09-29 21:50:54'),
(454, 80, 'Se intenta con calidad media y alta e imprime bien', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1790718689\\/notes\\/hnknbdgtg1omlktypvqz.jpg\",\"public_id\":\"notes\\/hnknbdgtg1omlktypvqz\"}]', 0, 'Administrador', '2026-09-29 21:51:29', '2026-09-29 21:51:29'),
(455, 80, 'Pero en calidad normal sigue apareciendo esas rayas, se pide autorización al cliente para enviarla a la sucursal de Puebla para una revisión más profunda', NULL, 0, 'Administrador', '2026-09-29 21:52:02', '2026-09-29 21:52:02'),
(456, 80, 'Los técnicos de Puebla nos comentaron que el problema es el cabezal se puede imprimir pero con calidad alta pero en normal seguirá el problema, recomienda un cambio de cabezal se consulta con cliente', NULL, 0, 'Administrador', '2026-09-29 21:52:47', '2026-09-29 21:52:47'),
(457, 80, 'el cliente no autoriza el cambio del cabezal se cierra el ticket', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-29 22:33:16', '2026-09-29 22:33:16'),
(458, 80, '✅ Solución: DESATASCO DE PAPEL\nLIMPIEZA DE RODILLO Y CINTA ENCODER\nMANTENIMIENTO/LIMPIEZA DE CABEZAL...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-29 22:34:50', '2026-09-29 22:34:50'),
(459, 36, '✅ Solución: Reparación de bisagras....', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-09-29 22:54:36', '2026-09-29 22:54:36'),
(460, 83, '🔧 Diagnóstico agregado: Cambio de disco HDD a SSD...', NULL, 1, 'Administrador', '2026-10-07 21:51:25', '2026-10-07 21:51:25'),
(461, 83, '📝 Seguimiento: El equipo es muy lento por qué tiene disco HDD...', NULL, 1, 'Administrador', '2026-10-07 21:52:37', '2026-10-07 21:52:37'),
(462, 83, 'Se revisa y se hace cambio de unidad de estado sólido SSD', NULL, 0, 'Administrador', '2026-10-07 21:53:00', '2026-10-07 21:53:00'),
(463, 83, 'Se realiza respaldo de información usando Ubuntu 24.4', NULL, 0, 'Administrador', '2026-10-07 21:53:14', '2026-10-07 21:53:14'),
(464, 83, 'Se instala sistema operativo', NULL, 0, 'Administrador', '2026-10-07 21:53:21', '2026-10-07 21:53:21'),
(465, 83, 'Se instala paquetería versión 2019 con licencia alternativa permanente', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1791410028\\/notes\\/t7smmhjkssiitg7lu62v.jpg\",\"public_id\":\"notes\\/t7smmhjkssiitg7lu62v\"}]', 0, 'Administrador', '2026-10-07 21:53:49', '2026-10-07 21:53:49'),
(466, 83, 'Se realizó limpieza general y mantenimiento y cambio de pasta térmica', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1791410055\\/notes\\/rzvasrcmqbdx3davbu8t.jpg\",\"public_id\":\"notes\\/rzvasrcmqbdx3davbu8t\"}]', 0, 'Administrador', '2026-10-07 21:54:15', '2026-10-07 21:54:15'),
(467, 83, 'Se instala editor y lectura de pdf\'s con licencia alternativa permanente', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1791410101\\/notes\\/y5kcg6a7dmxqmv3rtib3.jpg\",\"public_id\":\"notes\\/y5kcg6a7dmxqmv3rtib3\"}]', 0, 'Administrador', '2026-10-07 21:55:02', '2026-10-07 21:55:02'),
(468, 83, 'Se instala antivirus y programas básicos de administración', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1791410117\\/notes\\/e3o76fmnndlmjarcx8kd.jpg\",\"public_id\":\"notes\\/e3o76fmnndlmjarcx8kd\"}]', 0, 'Administrador', '2026-10-07 21:55:18', '2026-10-07 21:55:18'),
(469, 83, 'Se realizan pruebas instalación de parches el equipo funciona correctamente', NULL, 0, 'Administrador', '2026-10-07 21:55:41', '2026-10-07 21:55:41'),
(470, 83, '✅ Solución: Cambio de disco HDD  a un unidad de estado solido (SSD)...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-07 21:57:07', '2026-10-07 21:57:07'),
(471, 86, '🔧 Diagnóstico agregado: BLOQUEO POR BIOS...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-10-17 20:46:35', '2026-10-17 20:46:35'),
(472, 86, 'Se revisa el equipo  y se descarta falla de la bateria.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-17 20:46:53', '2026-10-17 20:46:53'),
(473, 86, 'Se verifica y la fecha de bios lo tiene mal', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-17 20:47:04', '2026-10-17 20:47:04'),
(474, 86, 'se desactiva el secure boot y se guardan cambios', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-17 20:47:35', '2026-10-17 20:47:35'),
(475, 86, 'Se arranca windows con normalidad', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-17 20:47:49', '2026-10-17 20:47:49'),
(476, 86, '✅ Solución: Desbloqueo de BIOS...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-19 17:01:14', '2026-10-19 17:01:14'),
(477, 84, '🔧 Diagnóstico agregado: Cambio de display...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-10-19 19:28:23', '2026-10-19 19:28:23'),
(478, 84, 'Se revisa y el equipo esta dañado no procede.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-19 19:29:08', '2026-10-19 19:29:08'),
(479, 84, '✅ Solución: Sin solución...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-19 19:29:32', '2026-10-19 19:29:32'),
(480, 81, '🔧 Diagnóstico agregado: Sin reparación...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-10-19 19:30:01', '2026-10-19 19:30:01'),
(481, 81, 'Se revisa y la tarjeta madre está sulfatada', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1792438405\\/notes\\/lrgwiu7ybw8yaysizmou.jpg\",\"public_id\":\"notes\\/lrgwiu7ybw8yaysizmou\"}]', 0, 'Administrador', '2026-10-19 19:33:26', '2026-10-19 19:33:26'),
(482, 81, 'se intento realizar una limpieza con ALCOHOL ISOPROPILICO para quitar lo sulfatado esperando que funcione', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-19 19:35:41', '2026-10-19 19:35:41'),
(483, 81, 'Se realizan pruebas y no pasaron, no el equipo esta dañado', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-19 19:36:10', '2026-10-19 19:36:10'),
(484, 81, '✅ Solución: **Diagnóstico: Sin solución.**\n\nTras la revisión técnica, se determinó que el equipo presenta d...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-19 19:41:36', '2026-10-19 19:41:36'),
(485, 68, '✅ Solución: Sin solución...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-19 19:47:04', '2026-10-19 19:47:04'),
(486, 85, '🔧 Diagnóstico agregado: ERROR 3B...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-10-21 19:44:19', '2026-10-21 19:44:19'),
(487, 85, 'Se envio a centro de atención', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-21 19:44:33', '2026-10-21 19:44:33'),
(488, 87, 'Se cotiza y se informa a cliente', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-21 19:44:55', '2026-10-21 19:44:55'),
(489, 87, '✅ Solución: El cliente no requiere el servicio y se le hace la entrega...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-22 00:21:38', '2026-10-22 00:21:38'),
(490, 89, '🔧 Diagnóstico agregado: Daño de sectores de disco HDD...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-10-22 00:26:43', '2026-10-22 00:26:43'),
(491, 89, 'Se le recomienda al cliente, cambiar de disco ssd', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-22 00:27:35', '2026-10-22 00:27:35'),
(492, 89, '✅ Solución: El cliente prefiere no seguir con el servicio por el momento y se le entrega el equipo...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-22 00:28:37', '2026-10-22 00:28:37'),
(493, 88, '🔧 Diagnóstico agregado: Actualización de BIOS...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-10-22 00:37:39', '2026-10-22 00:37:39'),
(494, 88, 'Se realizo actualización de parches y de bios', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-22 00:38:07', '2026-10-22 00:38:07'),
(495, 88, 'Se aplico actualizacion de drivers y controladores de video y en general al equipo', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-22 00:38:25', '2026-10-22 00:38:25'),
(496, 88, '✅ Solución: Actualización de BIOS, actualizacion de drivers y controladores en general...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-22 00:39:03', '2026-10-22 00:39:03'),
(497, 88, '✅ Solución: Actualización de BIOS, actualizacion de drivers y controladores en general...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-22 00:39:03', '2026-10-22 00:39:03'),
(498, 90, '🔧 Diagnóstico agregado: Revision General...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-10-23 19:06:16', '2026-10-23 19:06:16'),
(499, 90, 'Se revisa camara y se limpia conectores', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-23 19:06:42', '2026-10-23 19:06:42'),
(500, 90, 'Se revisa y se realiza una limpieza general', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-23 19:06:57', '2026-10-23 19:06:57'),
(501, 90, '✅ Solución: Limpieza general...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-23 19:07:20', '2026-10-23 19:07:20'),
(502, 85, 'El tecnico reporta que fue daño de cabezal', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-28 20:34:40', '2026-10-28 20:34:40'),
(503, 85, 'Realizo mantenimiento con cabezal', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-28 20:34:50', '2026-10-28 20:34:50'),
(504, 85, 'El equipo funciona bien', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-28 20:35:07', '2026-10-28 20:35:07'),
(505, 85, '✅ Solución: Mantenimiento de cabezal....', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-28 20:35:38', '2026-10-28 20:35:38'),
(506, 91, '🔧 Diagnóstico agregado: Daño chip de video...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-10-31 17:17:50', '2026-10-31 17:17:50'),
(507, 91, 'Se revisa y el problema de que no da imagen es por el chip de video dañado', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 17:18:09', '2026-10-31 17:18:09'),
(508, 91, 'Ademas de los conectores HDMI que tambien fallan', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 17:18:23', '2026-10-31 17:18:23'),
(509, 91, 'Se le cotiza el servicio al cliente y comenta que no esta interesado en adquirir el servicio.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 17:18:48', '2026-10-31 17:18:48'),
(510, 91, 'Por la cual se le da al cliente la opción de comprar su monitor, se le ofrecio en $500 y acepto', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 17:19:22', '2026-10-31 17:19:22'),
(511, 91, 'Se da por terminado el ticket', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 17:19:32', '2026-10-31 17:19:32'),
(512, 91, '✅ Solución: Sin solución, el cliente vende ala empresa su monitor por un monto de $500 la cual ya fue depositad...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 17:20:10', '2026-10-31 17:20:10'),
(513, 82, 'Se realizo mantenimiento general', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 21:27:59', '2026-10-31 21:27:59'),
(514, 82, 'Se realizo cambio de pasta termica', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 21:28:09', '2026-10-31 21:28:09'),
(515, 82, 'Se aplico limpieza interna de componentes', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 21:28:18', '2026-10-31 21:28:18'),
(516, 82, 'Durante las pruebas se encontro el problema de que el equipo sufre de sobrecalentamiento', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 21:28:47', '2026-10-31 21:28:47'),
(517, 82, 'Se reviso la opción de enviar el equipo a puebla, solicitando autorización del cliente.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 21:29:21', '2026-10-31 21:29:21'),
(518, 82, 'El tecnico de puebla nos da diagnostico y nos comenta que es problema del chip de video, ademas de que existe un corto en el circuito por la cual se da la sugerencia de que se envie a laboratorio para la reparación.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 21:30:47', '2026-10-31 21:30:47'),
(519, 82, 'El cliente aprueba la solución y asi mismo se le  comenta el cliente los riesgos y posibilidades de la reparación ademas de que es tardado, alrededor de 20 dias habiles, se le dara estatus al cliente hasta el dia 25 de noviembre del año en curso.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-10-31 21:32:21', '2026-10-31 21:32:21'),
(520, 92, '🔧 Diagnóstico agregado: Cambio de Tapa  Iphone 8 plus...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-11-09 20:35:39', '2026-11-09 20:35:39'),
(521, 92, '✅ Solución: Se realiza cambio de tapa...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-09 20:36:02', '2026-11-09 20:36:02'),
(522, 92, '✅ Solución: Se realiza cambio de tapa...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-09 20:36:07', '2026-11-09 20:36:07'),
(523, 95, 'Se revisa el motivo por la cual no imprime', NULL, 0, 'Administrador', '2026-11-17 16:43:56', '2026-11-17 16:43:56'),
(524, 95, 'Se encontró mucha suciedad en el equipo', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1794933873\\/notes\\/j8t8arbndxsphfg5st28.jpg\",\"public_id\":\"notes\\/j8t8arbndxsphfg5st28\"}]', 0, 'Administrador', '2026-11-17 16:44:33', '2026-11-17 16:44:33'),
(525, 95, 'El equipo imprime bien', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1794933893\\/notes\\/xhkciwt03mf9xwktcaxo.jpg\",\"public_id\":\"notes\\/xhkciwt03mf9xwktcaxo\"}]', 0, 'Administrador', '2026-11-17 16:44:54', '2026-11-17 16:44:54'),
(526, 95, 'Se encontraron las almohadillas saturadas de tinta se requiere cambio inmediato', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1794933931\\/notes\\/dhep3dn2rq4lavhqcqes.jpg\",\"public_id\":\"notes\\/dhep3dn2rq4lavhqcqes\"}]', 0, 'Administrador', '2026-11-17 16:45:31', '2026-11-17 16:45:31'),
(527, 95, 'Se encontró restos de tinta en los soportes del cabezal se realizó una limpieza', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1794933959\\/notes\\/vrrvpqfphv9zjbkgdkr7.jpg\",\"public_id\":\"notes\\/vrrvpqfphv9zjbkgdkr7\"}]', 0, 'Administrador', '2026-11-17 16:46:00', '2026-11-17 16:46:00'),
(528, 95, 'Se habla con el cliente para que autorice el cambio de almohadillas y lo autoriza', NULL, 0, 'Administrador', '2026-11-17 16:46:55', '2026-11-17 16:46:55'),
(529, 93, 'Se reviso y se encontró falla en la fuente de poder', NULL, 0, 'Administrador', '2026-11-17 16:47:43', '2026-11-17 16:47:43'),
(530, 93, 'Se probó con otra fuente y el equipo enciende', NULL, 0, 'Administrador', '2026-11-17 16:47:51', '2026-11-17 16:47:51'),
(531, 93, 'Se verifica que el equipo no da imágen de manera completa se visualiza opaco', NULL, 0, 'Administrador', '2026-11-17 16:48:07', '2026-11-17 16:48:07'),
(532, 93, 'Se realizó mantenimiento y cambio de pasta térmica y de batería de bios y aún así no se encontró solución', NULL, 0, 'Administrador', '2026-11-17 16:48:31', '2026-11-17 16:48:31');
INSERT INTO `order_notes` (`id`, `order_id`, `note`, `images`, `is_internal`, `created_by`, `created_at`, `updated_at`) VALUES
(533, 93, 'Se habla con cliente si desea que se repare su fuente de poder o no', NULL, 0, 'Administrador', '2026-11-17 16:48:46', '2026-11-17 16:48:46'),
(534, 93, 'El cliente comenta que lo que mas requiere es poder recuperar su información queda ala espera de la autorización del cliente', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:16:17', '2026-11-24 17:16:17'),
(535, 95, 'Se envia equipo ala sucursal de puebla el dia viernes 20 de noviembre, se espera estatus', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:18:13', '2026-11-24 17:18:13'),
(536, 94, 'Se revisa el equipo y se considera que no es original', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:18:46', '2026-11-24 17:18:46'),
(537, 94, 'El daño es de la tarjeta logica de bluetooth, la cual es complicado poder encontrar una pieza para su remplazo', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:19:31', '2026-11-24 17:19:31'),
(538, 94, 'El cliente opta por cerrar el ticket y se le entrega su bocina sin reparación', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:19:56', '2026-11-24 17:19:56'),
(539, 94, '🔧 Diagnóstico agregado: Daño de placa de bluetooth...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:20:12', '2026-11-24 17:20:12'),
(540, 94, '✅ Solución: !!!!SIN SOLUCIÓN APLICADA!!!!!...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:20:36', '2026-11-24 17:20:36'),
(541, 97, '🔧 Diagnóstico agregado: Daño en fuente de poder...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:25:47', '2026-11-24 17:25:47'),
(542, 97, 'Se revisa el equipo y no enciende', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:26:04', '2026-11-24 17:26:04'),
(543, 97, 'Se demonta el equipo para revisión interna', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:26:22', '2026-11-24 17:26:22'),
(544, 97, 'Se encontró mucha suciedad y además se encontró restos de insectos', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1795541221\\/notes\\/du2y4bcnvod6srnc4t0s.jpg\",\"public_id\":\"notes\\/du2y4bcnvod6srnc4t0s\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:27:01', '2026-11-24 17:27:01'),
(545, 97, 'Se encontró cucarachas en todo el equipo', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1795541255\\/notes\\/dwctfit23mua1ibccksq.jpg\",\"public_id\":\"notes\\/dwctfit23mua1ibccksq\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:27:36', '2026-11-24 17:27:36'),
(546, 97, 'Al encontrar estos restos, se toma como diagnóstico que la falla de la fuente de poder es por la misma razón', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 17:32:28', '2026-11-24 17:32:28'),
(547, 96, '🔧 Diagnóstico agregado: Aire en los conductos de tinta....', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-11-24 19:07:40', '2026-11-24 19:07:40'),
(548, 96, 'Se reviso e imprime negro y color amarillo y azul pero no el rosa', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 19:08:05', '2026-11-24 19:08:05'),
(549, 96, 'Se realiza limpieza de cabezal', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 19:08:15', '2026-11-24 19:08:15'),
(550, 96, 'Se realiza mantenimiento de cabezal', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 19:08:25', '2026-11-24 19:08:25'),
(551, 96, 'Se libreran los conductos de aire y ya imprimen todos los colores', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 19:08:44', '2026-11-24 19:08:44'),
(552, 96, '✅ Solución: Limpieza de cabezal, Manteminimiento de cabezal y liberacion de aire en los conductos de tinta....', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 19:09:29', '2026-11-24 19:09:29'),
(553, 56, '✅ Solución: Se repara bisagras y flex de encendido....', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-24 19:15:06', '2026-11-24 19:15:06'),
(554, 98, '🔧 Diagnóstico agregado: Drivers y parches corruptos...', NULL, 1, 'Administrador', '2026-11-24 22:18:40', '2026-11-24 22:18:40'),
(555, 98, 'Se revisa y no se escucha ninguna reproducción \r\nAdemás se nota que el driver de audio está con una alerta', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1795558776\\/notes\\/uom2stcp6wbjhftaj6tc.jpg\",\"public_id\":\"notes\\/uom2stcp6wbjhftaj6tc\"}]', 0, 'Administrador', '2026-11-24 22:19:36', '2026-11-24 22:19:36'),
(556, 98, 'El equipo cayó en recovery por parches corruptos', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1795558844\\/notes\\/rzv2k8xwkavjj024i1dl.jpg\",\"public_id\":\"notes\\/rzv2k8xwkavjj024i1dl\"}]', 0, 'Administrador', '2026-11-24 22:20:45', '2026-11-24 22:20:45'),
(557, 98, 'Se agregan comandos para borrar drivers dañados y parches incompletos', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1795558882\\/notes\\/ngflrwltragb5fgkoftb.jpg\",\"public_id\":\"notes\\/ngflrwltragb5fgkoftb\"}]', 0, 'Administrador', '2026-11-24 22:21:23', '2026-11-24 22:21:23'),
(558, 98, 'El equipo inicia bien y se procede con la actualización de parches para su correcta instalación', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1795558912\\/notes\\/qkafstyjcpnk5v8ocrc1.jpg\",\"public_id\":\"notes\\/qkafstyjcpnk5v8ocrc1\"}]', 0, 'Administrador', '2026-11-24 22:21:53', '2026-11-24 22:21:53'),
(559, 98, 'Se efectúa la instalación y se procede a instalar drivers y parches faltantes', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1795558938\\/notes\\/clheseglxwtggbvg5ufq.jpg\",\"public_id\":\"notes\\/clheseglxwtggbvg5ufq\"}]', 0, 'Administrador', '2026-11-24 22:22:19', '2026-11-24 22:22:19'),
(560, 98, 'El equipo responde bien, se tiene audio en videos y en general, no queda pendiente ningún parche de seguridad \r\nSe hacen pruebas de rendimiento para valorar y encontrar alguna falla lo cual no se encontró ninguna', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1795559012\\/notes\\/ijgsdio5kuvqilbfop08.jpg\",\"public_id\":\"notes\\/ijgsdio5kuvqilbfop08\"}]', 0, 'Administrador', '2026-11-24 22:23:33', '2026-11-24 22:23:33'),
(561, 98, '✅ Solución: ****** SOLUCIÓN APLICADA ******\nELIMINACIÓN DE DRIVERS CORRUPTOS O DAÑADOS E INSTALACION DE PARCH...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-11-25 18:32:25', '2026-11-25 18:32:25'),
(562, 101, '🔧 Diagnóstico agregado: Mantenimiento de cabezal y limpieza a nivel componente....', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-12-02 00:24:49', '2026-12-02 00:24:49'),
(563, 101, 'Se realiza prueba de impresión con el cliente y la impresora imprime correctamente, y no muestra el error que mencionaba el cliente', NULL, 0, 'Administrador', '2026-12-02 00:29:21', '2026-12-02 00:29:21'),
(564, 101, 'Se revisa a nivel componente y se realiza limpieza a nivel componente', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1796171400\\/notes\\/l9wjctizmaegidp4fb17.jpg\",\"public_id\":\"notes\\/l9wjctizmaegidp4fb17\"}]', 0, 'Administrador', '2026-12-02 00:30:01', '2026-12-02 00:30:01'),
(565, 101, 'Suciedad en base de ADF se realiza limpieza', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1796171500\\/notes\\/g8bdc833wm84jxjjagcu.jpg\",\"public_id\":\"notes\\/g8bdc833wm84jxjjagcu\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-12-02 00:31:40', '2026-12-02 00:31:40'),
(566, 101, 'Se encontro sucio el diodo de la placa logica lo cual activo la alerta E3 obstucción\r\nSe realiza limpieza a nivel componente de la tarjeta logica.', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1796171749\\/notes\\/beykjxtomzksk37kzv2l.jpg\",\"public_id\":\"notes\\/beykjxtomzksk37kzv2l\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-12-02 00:35:49', '2026-12-02 00:35:49'),
(567, 101, 'Se encontro restos de insecto en la base de impresion, se procede a limpiar la zona y descontaminar', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1796171822\\/notes\\/ata6tvlpdo70cfzms7uw.jpg\",\"public_id\":\"notes\\/ata6tvlpdo70cfzms7uw\"}]', 0, 'Mario Alexis Vazquez Peralta', '2026-12-02 00:37:02', '2026-12-02 00:37:02'),
(568, 101, '✅ Solución: LIMPIEZA DE CABEZAL Y CONFIGURACIÓN DE CONEXIÓN WIFI...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-02 17:33:44', '2026-12-02 17:33:44'),
(571, 99, '🔧 Diagnóstico agregado: Cambio de almohadillas y limpieza de cabezal...', NULL, 1, 'Administrador', '2026-12-03 17:31:44', '2026-12-03 17:31:44'),
(572, 99, 'Se encontró suciedad y restos de insectos en la pista de cabezal', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1796319149\\/notes\\/rsm3gkgu4om5amv3dhxe.jpg\",\"public_id\":\"notes\\/rsm3gkgu4om5amv3dhxe\"}]', 0, 'Administrador', '2026-12-03 17:32:29', '2026-12-03 17:32:29'),
(573, 99, 'Se encontró suciedad en la bandeja adf de escaneo se realizó limpieza', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1796319175\\/notes\\/f1ksgmmiqfkf64eefcs5.jpg\",\"public_id\":\"notes\\/f1ksgmmiqfkf64eefcs5\"}]', 0, 'Administrador', '2026-12-03 17:32:56', '2026-12-03 17:32:56'),
(574, 99, 'Se observa que las almohadillas están sobrecargadas de tinta la cual se le comenta al cliente que se realice el cambio para su mejor funcionamiento a futuro', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1796319216\\/notes\\/bmzllwp1agzyftd4buj2.jpg\",\"public_id\":\"notes\\/bmzllwp1agzyftd4buj2\"}]', 0, 'Administrador', '2026-12-03 17:33:36', '2026-12-03 17:33:36'),
(575, 99, 'Se solicita autorización con cliente para enviarla a puebla y se realice el cambio de almohadillas, el cliente opta por no continuar por el costo del servicio y se da por terminado la atención', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-03 17:34:50', '2026-12-03 17:34:50'),
(576, 99, '✅ Solución: !!!!!SIN SOLUCIÓN!!!!!...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-03 18:02:59', '2026-12-03 18:02:59'),
(577, 99, '✅ Solución: !!!!!SIN SOLUCIÓN!!!!!...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-03 18:03:00', '2026-12-03 18:03:00'),
(578, 104, '🔧 Diagnóstico agregado: Corto circuito en la placa base y corto en la tira led...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:04:37', '2026-12-04 00:04:37'),
(579, 104, '🔧 Diagnóstico agregado: Tira LED de retroiluminación en corto, que sobrecargo el circuito driver de la placa principal/fuen...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:05:28', '2026-12-04 00:05:28'),
(580, 100, '🔧 Diagnóstico agregado: Contaminación de tanque de tinta Yellow y fuente de conducto de tinta y limpieza general a nivel co...', NULL, 1, 'Administrador', '2026-12-04 00:07:24', '2026-12-04 00:07:24'),
(581, 100, 'Se realiza succión de tinta vegetal', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1796342871\\/notes\\/qrfevbqurzcn6wvfr8k4.jpg\",\"public_id\":\"notes\\/qrfevbqurzcn6wvfr8k4\"}]', 0, 'Administrador', '2026-12-04 00:07:52', '2026-12-04 00:07:52'),
(582, 100, 'Se realiza limpieza y descontaminación del tanque de tinta', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1796342895\\/notes\\/m8wspcjxdzjoaapr1hqn.jpg\",\"public_id\":\"notes\\/m8wspcjxdzjoaapr1hqn\"}]', 0, 'Administrador', '2026-12-04 00:08:15', '2026-12-04 00:08:15'),
(583, 102, 'Se revisa causa de no encendido', NULL, 0, 'Administrador', '2026-12-04 00:08:38', '2026-12-04 00:08:38'),
(584, 102, 'Se encontró suciedad en el equipo posible causa de que no encienda', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1796342947\\/notes\\/dh0cv4iycbkjrqwiwhfm.jpg\",\"public_id\":\"notes\\/dh0cv4iycbkjrqwiwhfm\"}]', 0, 'Administrador', '2026-12-04 00:09:07', '2026-12-04 00:09:07'),
(585, 102, 'Se encontró suciedad y restos de insectos en la caja de mantenimiento', '[{\"url\":\"https:\\/\\/res.cloudinary.com\\/dgszgrwj6\\/image\\/upload\\/v1796342973\\/notes\\/niq9idqm9qmobbmgqxz6.jpg\",\"public_id\":\"notes\\/niq9idqm9qmobbmgqxz6\"}]', 0, 'Administrador', '2026-12-04 00:09:33', '2026-12-04 00:09:33'),
(586, 97, 'Se verifico y la placa logica tiene un corto causante del motivo de que no encienda.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:16:37', '2026-12-04 00:16:37'),
(587, 97, 'Se realizara pruebas con otra fuente de poder y con otra tarjeta logica, en caso de que no funcione el equipo no tendria reparación', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:17:20', '2026-12-04 00:17:20'),
(588, 95, 'Reporta tecnico de puebla que se realizo el cambio de almohadillas con exito.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:17:59', '2026-12-04 00:17:59'),
(589, 95, 'Ademas comenta que se realizo una limpia de cabezal negro por que se encontro tapado por ende no imprimia', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:18:20', '2026-12-04 00:18:20'),
(590, 95, 'El equipo esta listo y verificado su función se espera a que llegue ala sucursal de zacapoaxtla en los proximos dias.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:18:48', '2026-12-04 00:18:48'),
(591, 93, 'Se espera que llegue un case para SATA 3.5 para poder sacar su información y poder pasarla al cliente.', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:19:34', '2026-12-04 00:19:34'),
(592, 70, 'Se realizo el montaje con marco original de apple para su integración al display', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:21:45', '2026-12-04 00:21:45'),
(593, 71, 'Se cambio la tarjeta logica y por ende se da como sin reparación', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:22:24', '2026-12-04 00:22:24'),
(594, 105, '🔧 Diagnóstico agregado: CAMBIO DE DISPLAY Y DE BATERIA...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:24:03', '2026-12-04 00:24:03'),
(595, 105, 'Se realizo cambio de display', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:25:30', '2026-12-04 00:25:30'),
(596, 105, 'Se espera que llegue la bateria para finalizar reparación', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-04 00:25:46', '2026-12-04 00:25:46'),
(597, 95, '🔧 Diagnóstico agregado: Cambio de almohadillas y mantenimiento de cabezal....', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-12-07 18:52:45', '2026-12-07 18:52:45'),
(598, 95, '✅ Solución: Cambio de almohadillas, limpieza y mantenimiento de cabezal....', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-07 18:53:41', '2026-12-07 18:53:41'),
(599, 103, '🔧 Diagnóstico agregado: Corto circuito en placa...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-12-09 18:57:26', '2026-12-09 18:57:26'),
(600, 103, '✅ Solución: !!!!!!!! SIN SOLUCIÓN !!!!!!...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-09 18:57:56', '2026-12-09 18:57:56'),
(601, 97, '🔧 Diagnóstico agregado: Daño en fuente de poder, corto en tarjeta logica....', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-12-09 19:07:46', '2026-12-09 19:07:46'),
(602, 97, '✅ Solución: !!!!!!!!!! SIN SOLUCIÓN !!!!!!!!!!\nSE CAMBIO DE FUENTE DE PODER Y SE HIZO PRUEBAS CON TARJETA LOGIC...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-09 19:09:07', '2026-12-09 19:09:07'),
(603, 97, '✅ Solución: !!!!!!!!!! SIN SOLUCIÓN !!!!!!!!!!\nSE CAMBIO DE FUENTE DE PODER Y SE HIZO PRUEBAS CON TARJETA LOGIC...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-09 19:09:07', '2026-12-09 19:09:07'),
(604, 106, '🔧 Diagnóstico agregado: CPU DRILL...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-12-12 17:50:43', '2026-12-12 17:50:43'),
(605, 106, 'Se envia a laboratorio para espera de diagnostico y solución', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-12 17:51:16', '2026-12-12 17:51:16'),
(606, 105, 'Se realiza cambio de bateria y la bateria reponde correctamente ala corriente y carga', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-12 17:54:06', '2026-12-12 17:54:06'),
(607, 105, '✅ Solución: BATERIA REMPLAZADA, FUNCIONANDO CORRECTAMENTE, SE REALIZO CAMBIO DE DISPLAY Y FUNCIONA CORRECTAMENTE...', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-12 17:56:05', '2026-12-12 17:56:05'),
(608, 82, 'Nos comenta desde puebla que en laboratorio se realizo pruebas con el chip de video y no dio imagen, se volvio a probar con un chip de video nuevo y no paso las pruebas, por ende se revisa tarjeta madre y nos comentan que la falla es desde la mother board, por ende se da como sin reparación', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-12 18:00:38', '2026-12-12 18:00:38'),
(609, 82, '🔧 Diagnóstico agregado: Daño en el chip de video y daño en la tarjeta madre...', NULL, 1, 'Mario Alexis Vazquez Peralta', '2026-12-12 18:03:44', '2026-12-12 18:03:44'),
(610, 93, 'Recibimos el case 3.5 para proceder con el respaldo de información', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-12 18:05:05', '2026-12-12 18:05:05'),
(611, 93, 'Se realiza respaldo teniendo 254gb de archivos, se habla con cliente para saber que continua', NULL, 0, 'Mario Alexis Vazquez Peralta', '2026-12-12 18:05:24', '2026-12-12 18:05:24');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `order_status_history`
--

CREATE TABLE `order_status_history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `status_id` bigint(20) UNSIGNED NOT NULL,
  `notes` text DEFAULT NULL,
  `changed_by` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `order_status_history`
--

INSERT INTO `order_status_history` (`id`, `order_id`, `status_id`, `notes`, `changed_by`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Orden creada', 'Administrador', '2026-03-14 20:33:06', '2026-03-14 20:33:06'),
(2, 1, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-14 20:33:41', '2026-03-14 20:33:41'),
(3, 1, 4, 'Estado cambiado a Cancelado', 'Administrador', '2026-03-14 22:58:26', '2026-03-14 22:58:26'),
(4, 2, 1, 'Orden creada', 'Administrador', '2026-03-14 23:03:21', '2026-03-14 23:03:21'),
(5, 2, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-14 23:03:41', '2026-03-14 23:03:41'),
(6, 2, 3, 'Se realiza entrega funcionando correctamente con las observaciones mencionadas al usuario y con su validación de aceptar el servicio aplicado.', 'Administrador', '2026-03-14 23:10:04', '2026-03-14 23:10:04'),
(7, 3, 1, 'Orden creada', 'Administrador', '2026-03-14 23:14:21', '2026-03-14 23:14:21'),
(8, 3, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-14 23:16:08', '2026-03-14 23:16:08'),
(9, 3, 3, 'Se realiza instalación y se elimina archivos maliciosos que afectaban al equipo', 'Administrador', '2026-03-14 23:17:10', '2026-03-14 23:17:10'),
(10, 4, 1, 'Orden creada', 'Administrador', '2026-03-14 23:23:36', '2026-03-14 23:23:36'),
(11, 4, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-14 23:23:43', '2026-03-14 23:23:43'),
(12, 4, 3, 'se entrega al cliente en buen funcionamiento.', 'Administrador', '2026-03-14 23:27:23', '2026-03-14 23:27:23'),
(13, 5, 1, 'Orden creada', 'Administrador', '2026-03-15 00:06:20', '2026-03-15 00:06:20'),
(14, 5, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-15 00:07:00', '2026-03-15 00:07:00'),
(15, 5, 3, 'se entrega al equipo funcionando', 'Administrador', '2026-03-15 00:18:50', '2026-03-15 00:18:50'),
(16, 6, 1, 'Orden creada', 'Administrador', '2026-03-15 00:31:43', '2026-03-15 00:31:43'),
(17, 6, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-15 00:31:49', '2026-03-15 00:31:49'),
(18, 6, 3, 'se entrega el equipo con software instalado', 'Administrador', '2026-03-15 00:33:07', '2026-03-15 00:33:07'),
(19, 7, 1, 'Orden creada', 'Administrador', '2026-03-15 00:34:48', '2026-03-15 00:34:48'),
(20, 7, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-15 00:34:56', '2026-03-15 00:34:56'),
(21, 8, 1, 'Orden creada', 'Administrador', '2026-03-15 00:38:12', '2026-03-15 00:38:12'),
(22, 8, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-15 00:38:21', '2026-03-15 00:38:21'),
(23, 8, 3, 'Se prueba punto de venta en sitio y se aprueba por cliente.', 'Administrador', '2026-03-15 00:39:07', '2026-03-15 00:39:07'),
(24, 9, 1, 'Orden creada', 'Administrador', '2026-03-15 00:40:37', '2026-03-15 00:40:37'),
(25, 9, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-15 00:40:51', '2026-03-15 00:40:51'),
(26, 10, 1, 'Orden creada', 'Administrador', '2026-03-15 00:43:15', '2026-03-15 00:43:15'),
(27, 11, 1, 'Orden creada', 'Administrador', '2026-03-15 00:46:14', '2026-03-15 00:46:14'),
(28, 11, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-15 00:46:29', '2026-03-15 00:46:29'),
(29, 11, 3, 'se entrega el equipo funcionando de manera correcta', 'Administrador', '2026-03-15 00:48:19', '2026-03-15 00:48:19'),
(30, 11, 3, 'se entrega el equipo funcionando de manera correcta', 'Administrador', '2026-03-15 00:48:19', '2026-03-15 00:48:19'),
(31, 10, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-15 18:54:58', '2026-03-15 18:54:58'),
(32, 12, 1, 'Orden creada', 'Administrador', '2026-03-18 18:56:01', '2026-03-18 18:56:01'),
(33, 12, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-18 18:58:47', '2026-03-18 18:58:47'),
(34, 12, 3, 'SE ENTREGA EL EQUIPO CON ACEPTACION DEL CLIENTE.', 'Administrador', '2026-03-18 19:13:56', '2026-03-18 19:13:56'),
(35, 10, 1, 'Estado cambiado a Abierto', 'Administrador', '2026-03-19 20:19:57', '2026-03-19 20:19:57'),
(36, 10, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-03-20 18:50:22', '2026-03-20 18:50:22'),
(37, 13, 1, 'Orden creada', 'Administrador', '2026-04-04 22:59:48', '2026-04-04 22:59:48'),
(38, 14, 1, 'Orden creada', 'Administrador', '2026-04-04 23:05:25', '2026-04-04 23:05:25'),
(39, 15, 1, 'Orden creada', 'Administrador', '2026-04-04 23:07:01', '2026-04-04 23:07:01'),
(40, 13, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-04-04 23:31:41', '2026-04-04 23:31:41'),
(41, 13, 3, 'se entrega equipo', 'Administrador', '2026-04-04 23:32:37', '2026-04-04 23:32:37'),
(42, 14, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-04-06 18:53:33', '2026-04-06 18:53:33'),
(43, 16, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-04-07 18:00:31', '2026-04-07 18:00:31'),
(44, 15, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-04-07 18:00:41', '2026-04-07 18:00:41'),
(45, 17, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-04-07 18:01:35', '2026-04-07 18:01:35'),
(46, 18, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-04-09 19:53:16', '2026-04-09 19:53:16'),
(47, 18, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-04-09 19:58:43', '2026-04-09 19:58:43'),
(48, 19, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-04-09 23:18:06', '2026-04-09 23:18:06'),
(49, 18, 3, 'Se le platica al cliente la situación y compra un teclado externo para su uso\nse compro un teclado INV - KIT TECLADO Y MOUSE INALAMBRICO BLUETOOTH RECARGABLE ERGONOMICO COMPACTO PERFECT CHOICE GENOVA - NEGRO/AZUL - PC-201250, PC-201274', 'Mario Alexis Vazquez Peralta', '2026-04-10 19:52:21', '2026-04-10 19:52:21'),
(50, 19, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-04-10 19:52:29', '2026-04-10 19:52:29'),
(51, 16, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-04-10 20:01:31', '2026-04-10 20:01:31'),
(52, 17, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-04-10 20:01:51', '2026-04-10 20:01:51'),
(53, 10, 3, 'no se aplico solucion', 'Mario Alexis Vazquez Peralta', '2026-04-10 20:12:08', '2026-04-10 20:12:08'),
(54, 14, 3, 'Se finaliza ticket sin solución.', 'Mario Alexis Vazquez Peralta', '2026-04-11 21:19:25', '2026-04-11 21:19:25'),
(55, 19, 3, 'se entrega equipo', 'Mario Alexis Vazquez Peralta', '2026-04-13 17:32:56', '2026-04-13 17:32:56'),
(56, 19, 3, 'se entrega equipo', 'Mario Alexis Vazquez Peralta', '2026-04-13 17:32:56', '2026-04-13 17:32:56'),
(57, 20, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-04-21 21:11:36', '2026-04-21 21:11:36'),
(58, 20, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-04-21 22:35:06', '2026-04-21 22:35:06'),
(59, 21, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-04-22 21:10:08', '2026-04-22 21:10:08'),
(60, 20, 3, 'Limpieza', 'Mario Alexis Vazquez Peralta', '2026-04-22 23:12:45', '2026-04-22 23:12:45'),
(61, 22, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-04-22 23:28:16', '2026-04-22 23:28:16'),
(62, 22, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-04-22 23:28:27', '2026-04-22 23:28:27'),
(63, 22, 3, 'Se instala paquetería con licencia alternativa', 'Mario Alexis Vazquez Peralta', '2026-04-22 23:30:04', '2026-04-22 23:30:04'),
(64, 21, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-04-22 23:59:48', '2026-04-22 23:59:48'),
(65, 15, 3, 'CAMBIO DE DISPLAY, DE BATERIA, DE CONECTOR DE BATERIA Y DE SERVICIO', 'Mario Alexis Vazquez Peralta', '2026-04-28 21:36:35', '2026-04-28 21:36:35'),
(66, 15, 3, 'CAMBIO DE DISPLAY, DE BATERIA, DE CONECTOR DE BATERIA Y DE SERVICIO', 'Mario Alexis Vazquez Peralta', '2026-04-28 21:36:38', '2026-04-28 21:36:38'),
(67, 15, 3, 'CAMBIO DE DISPLAY, DE BATERIA, DE CONECTOR DE BATERIA Y DE SERVICIO', 'Mario Alexis Vazquez Peralta', '2026-04-28 21:36:38', '2026-04-28 21:36:38'),
(68, 21, 3, 'SE ENTREGA EL EQUIPO EN FUNCIONAMIENTO', 'Mario Alexis Vazquez Peralta', '2026-04-28 22:08:05', '2026-04-28 22:08:05'),
(69, 7, 3, 'Se entrega al cliente vino a recoger su hijo y se llama a la dueña', 'Mario Alexis Vazquez Peralta', '2026-05-02 21:19:55', '2026-05-02 21:19:55'),
(70, 23, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-05 20:17:53', '2026-05-05 20:17:53'),
(71, 23, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-05 20:20:32', '2026-05-05 20:20:32'),
(72, 23, 3, 'ok', 'Mario Alexis Vazquez Peralta', '2026-05-05 20:21:16', '2026-05-05 20:21:16'),
(73, 24, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-06 22:24:23', '2026-05-06 22:24:23'),
(74, 24, 3, 'SE ENTREGA EQUIPO FUNCIONANDO Y REVISADO POR EL CLIENTE', 'Mario Alexis Vazquez Peralta', '2026-05-07 00:39:44', '2026-05-07 00:39:44'),
(75, 25, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-11 22:51:11', '2026-05-11 22:51:11'),
(76, 26, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-12 20:52:19', '2026-05-12 20:52:19'),
(77, 26, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-12 20:53:18', '2026-05-12 20:53:18'),
(78, 26, 3, 'SE INSTALA PAQUETERIA Y SE APLICA DESBLOQUEO DE TECLADO', 'Mario Alexis Vazquez Peralta', '2026-05-12 21:19:17', '2026-05-12 21:19:17'),
(79, 27, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-15 18:29:27', '2026-05-15 18:29:27'),
(80, 28, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-15 18:31:43', '2026-05-15 18:31:43'),
(81, 27, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-15 19:38:40', '2026-05-15 19:38:40'),
(82, 29, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-16 19:17:33', '2026-05-16 19:17:33'),
(83, 30, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-16 20:27:19', '2026-05-16 20:27:19'),
(86, 29, 3, 'No se aplica Solucion\nSe extrajo un archivo que el cliente requeria', 'Mario Alexis Vazquez Peralta', '2026-05-16 21:06:55', '2026-05-16 21:06:55'),
(87, 31, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-16 22:39:53', '2026-05-16 22:39:53'),
(88, 31, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-17 00:27:31', '2026-05-17 00:27:31'),
(89, 31, 3, 'Se instala aplicaciones', 'Mario Alexis Vazquez Peralta', '2026-05-17 00:28:22', '2026-05-17 00:28:22'),
(90, 32, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-18 19:03:10', '2026-05-18 19:03:10'),
(91, 32, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-18 19:07:43', '2026-05-18 19:07:43'),
(92, 32, 3, 'Se instala paquetería con licencia alternativa', 'Mario Alexis Vazquez Peralta', '2026-05-18 19:08:54', '2026-05-18 19:08:54'),
(93, 33, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-18 23:28:47', '2026-05-18 23:28:47'),
(94, 27, 3, 'Se entrega funcionando', 'Mario Alexis Vazquez Peralta', '2026-05-19 00:11:09', '2026-05-19 00:11:09'),
(95, 28, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-19 00:12:10', '2026-05-19 00:12:10'),
(96, 28, 3, 'No se aplica Solucion, se le comenta al cliente', 'Mario Alexis Vazquez Peralta', '2026-05-19 00:12:36', '2026-05-19 00:12:36'),
(97, 33, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-19 18:50:36', '2026-05-19 18:50:36'),
(98, 33, 3, 'Se realiza instalación de programas', 'Mario Alexis Vazquez Peralta', '2026-05-19 18:51:32', '2026-05-19 18:51:32'),
(99, 30, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-19 23:36:23', '2026-05-19 23:36:23'),
(100, 30, 3, 'Reconstrucción con adhesivo de cianoacrilato y bicarbonato de sodio', 'Mario Alexis Vazquez Peralta', '2026-05-19 23:45:22', '2026-05-19 23:45:22'),
(101, 25, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-19 23:46:38', '2026-05-19 23:46:38'),
(102, 25, 3, 'Se realiza Cambio de display y se entrega a cliente funcionando correctamente.', 'Mario Alexis Vazquez Peralta', '2026-05-19 23:47:12', '2026-05-19 23:47:12'),
(103, 34, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-20 17:33:02', '2026-05-20 17:33:02'),
(104, 34, 3, 'SE REALIZA REPARACION DE BISAGRA', 'Mario Alexis Vazquez Peralta', '2026-05-20 17:33:35', '2026-05-20 17:33:35'),
(105, 35, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-25 17:09:35', '2026-05-25 17:09:35'),
(106, 36, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-25 19:03:08', '2026-05-25 19:03:08'),
(107, 35, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-25 20:53:25', '2026-05-25 20:53:25'),
(108, 35, 3, 'Se encontro manchas en el display pero al paso del tiempo esas manchas se quitan, la cual existe una falla con el flex.', 'Mario Alexis Vazquez Peralta', '2026-05-25 20:56:28', '2026-05-25 20:56:28'),
(109, 37, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-26 00:10:09', '2026-05-26 00:10:09'),
(110, 38, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-26 18:11:42', '2026-05-26 18:11:42'),
(111, 37, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-27 18:44:37', '2026-05-27 18:44:37'),
(112, 37, 3, 'Se elimina cuenta, se quita contraseña, se instala SO, se instala apps que solicito el cliente', 'Mario Alexis Vazquez Peralta', '2026-05-27 18:46:33', '2026-05-27 18:46:33'),
(113, 36, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-27 18:47:16', '2026-05-27 18:47:16'),
(114, 39, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-27 19:00:01', '2026-05-27 19:00:01'),
(115, 38, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-27 19:00:24', '2026-05-27 19:00:24'),
(116, 39, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-27 19:15:53', '2026-05-27 19:15:53'),
(117, 40, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-27 21:31:32', '2026-05-27 21:31:32'),
(118, 41, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-05-29 18:12:49', '2026-05-29 18:12:49'),
(119, 40, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-29 21:25:01', '2026-05-29 21:25:01'),
(120, 40, 3, 'Se realiza reseteo de contador y limpieza de cabezal', 'Mario Alexis Vazquez Peralta', '2026-05-29 21:26:33', '2026-05-29 21:26:33'),
(121, 41, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-05-29 22:09:39', '2026-05-29 22:09:39'),
(122, 39, 3, 'Se realiza reseteo, instalacion MacOS, respaldo de informacion e instalacion de paqueteria con licencia alternativa', 'Mario Alexis Vazquez Peralta', '2026-06-02 22:52:32', '2026-06-02 22:52:32'),
(123, 42, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-06-05 23:01:48', '2026-06-05 23:01:48'),
(124, 43, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-06-05 23:04:38', '2026-06-05 23:04:38'),
(125, 41, 3, 'Se remplaza ram, se instala programas, se instala sistema operativo windows 7', 'Mario Alexis Vazquez Peralta', '2026-06-06 17:04:48', '2026-06-06 17:04:48'),
(126, 44, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-06-06 17:07:45', '2026-06-06 17:07:45'),
(127, 43, 4, 'Estado cambiado a Cancelado', 'Mario Alexis Vazquez Peralta', '2026-06-06 17:26:24', '2026-06-06 17:26:24'),
(128, 42, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-06-06 17:26:30', '2026-06-06 17:26:30'),
(129, 42, 3, 'Se realizo limpieza virtual de cabezal, se realizo reseteo del contador de impresiones, se realizo limpieza general de boquillas de tinta', 'Administrador', '2026-06-06 17:34:50', '2026-06-06 17:34:50'),
(130, 44, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-06-06 22:24:09', '2026-06-06 22:24:09'),
(131, 44, 3, 'INSTALACION DE WINDOWS 10, INSTALACION DE APLICACIONES, INSTALACION DE PAQUETERIA CON LICENCIA ALTERNATIVA', 'Mario Alexis Vazquez Peralta', '2026-06-06 23:28:33', '2026-06-06 23:28:33'),
(133, 45, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-06-08 22:00:36', '2026-06-08 22:00:36'),
(134, 46, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-06-10 00:11:22', '2026-06-10 00:11:22'),
(135, 46, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-06-10 00:13:04', '2026-06-10 00:13:04'),
(136, 46, 3, 'se realiza cambio de bisel', 'Mario Alexis Vazquez Peralta', '2026-06-10 00:14:41', '2026-06-10 00:14:41'),
(137, 46, 3, 'Se realiza cambio de bisel', 'Mario Alexis Vazquez Peralta', '2026-06-10 00:17:15', '2026-06-10 00:17:15'),
(138, 46, 3, 'Se cambia bisel', 'Mario Alexis Vazquez Peralta', '2026-06-10 00:18:36', '2026-06-10 00:18:36'),
(139, 46, 3, 'se realiza cambio de bisel', 'Mario Alexis Vazquez Peralta', '2026-06-10 00:21:26', '2026-06-10 00:21:26'),
(140, 47, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-06-17 17:38:58', '2026-06-17 17:38:58'),
(141, 47, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-06-17 18:04:40', '2026-06-17 18:04:40'),
(142, 47, 3, 'Se realiza instalación del programa solicitado', 'Mario Alexis Vazquez Peralta', '2026-06-17 20:00:13', '2026-06-17 20:00:13'),
(143, 45, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-06-19 16:27:35', '2026-06-19 16:27:35'),
(144, 45, 3, 'Se realiza cambio de almohadillas de cabezal, de residuos, reseteo de contador de impresiones y reajuste de manguera de residuos.', 'Mario Alexis Vazquez Peralta', '2026-06-19 16:31:07', '2026-06-19 16:31:07'),
(145, 38, 3, 'Se habla con la clienta y con el ing. juan bernardo, donde llegaron a un acuerdo donde la empresa delux computación, le realiza una donacion de una impresora DCP-T530 ala escuela lic. benito juarez, debido a que la clienta es representante de dicha escuela y la impresora DCP-T520 queda a resguardo de la empresa delux computación.', 'Mario Alexis Vazquez Peralta', '2026-06-19 16:34:47', '2026-06-19 16:34:47'),
(146, 9, 3, 'Sin solución', 'Mario Alexis Vazquez Peralta', '2026-06-19 16:39:02', '2026-06-19 16:39:02'),
(147, 48, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-06-22 16:56:28', '2026-06-22 16:56:28'),
(148, 49, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-06-22 20:00:18', '2026-06-22 20:00:18'),
(149, 49, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-06-23 00:10:45', '2026-06-23 00:10:45'),
(151, 48, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-06-23 21:00:18', '2026-06-23 21:00:18'),
(152, 48, 3, 'SE ENTREGA EQUIPO FUNCIONANDO', 'Mario Alexis Vazquez Peralta', '2026-06-23 21:23:15', '2026-06-23 21:23:15'),
(153, 50, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-06-24 20:49:20', '2026-06-24 20:49:20'),
(154, 49, 4, 'Estado cambiado a Cancelado', 'Administrador', '2026-06-25 18:19:32', '2026-06-25 18:19:32'),
(155, 50, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-06-25 18:20:32', '2026-06-25 18:20:32'),
(156, 50, 3, 'Cambio de disco HDD a SSD 1TB, instalación de Windows 11 y respaldo de información del HDD.', 'Administrador', '2026-06-25 18:25:25', '2026-06-25 18:25:25'),
(157, 51, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-06-25 22:37:37', '2026-06-25 22:37:37'),
(158, 52, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-07-01 19:57:43', '2026-07-01 19:57:43'),
(159, 52, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-07-01 21:10:02', '2026-07-01 21:10:02'),
(160, 52, 3, 'SE INSTALAN PROGRAMAS PEDIDO POR EL CLIENTE.', 'Mario Alexis Vazquez Peralta', '2026-07-01 21:12:11', '2026-07-01 21:12:11'),
(161, 53, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-07-04 17:29:30', '2026-07-04 17:29:30'),
(162, 54, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-07-04 17:43:22', '2026-07-04 17:43:22'),
(163, 53, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-07-04 22:08:01', '2026-07-04 22:08:01'),
(164, 53, 3, 'INSTALACIÓN DE SISTEMA OPERATIVO, E INSTALACION DE PROGRAMAS BASICOS.', 'Mario Alexis Vazquez Peralta', '2026-07-04 22:11:22', '2026-07-04 22:11:22'),
(165, 54, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-07-04 22:45:19', '2026-07-04 22:45:19'),
(166, 51, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-07-04 22:46:55', '2026-07-04 22:46:55'),
(167, 55, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-07-06 19:20:43', '2026-07-06 19:20:43'),
(168, 54, 3, 'SE REALIZA CAMBIO DE DISPLAY, CAMBIO DE BATERIA Y CAMBIO DE HOME.', 'Mario Alexis Vazquez Peralta', '2026-07-07 00:43:42', '2026-07-07 00:43:42'),
(169, 56, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-07-10 19:56:19', '2026-07-10 19:56:19'),
(170, 57, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-07-18 20:24:17', '2026-07-18 20:24:17'),
(171, 57, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-07-18 20:58:45', '2026-07-18 20:58:45'),
(172, 57, 3, 'INSTALACION DE PROGRAMAS, Y ACTUALIZACION DE PARCHES DE SEGURIDAD Y BIOS', 'Mario Alexis Vazquez Peralta', '2026-07-18 21:22:58', '2026-07-18 21:22:58'),
(173, 58, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-07-20 20:07:27', '2026-07-20 20:07:27'),
(174, 58, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-07-20 21:28:17', '2026-07-20 21:28:17'),
(175, 59, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-07-23 20:45:53', '2026-07-23 20:45:53'),
(176, 59, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-07-23 23:21:27', '2026-07-23 23:21:27'),
(177, 59, 3, 'ATASCO DE PAPEL, LIMPIEZA DE RODILLO Y MANTENIMIENTO/LIMPIEZA DE CABEZAL', 'Mario Alexis Vazquez Peralta', '2026-07-23 23:42:06', '2026-07-23 23:42:06'),
(178, 60, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-07-24 00:02:12', '2026-07-24 00:02:12'),
(179, 61, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-07-25 00:13:42', '2026-07-25 00:13:42'),
(180, 61, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-07-27 16:37:51', '2026-07-27 16:37:51'),
(181, 61, 3, 'CAMBIO DE DISPLAY', 'Mario Alexis Vazquez Peralta', '2026-07-27 16:42:32', '2026-07-27 16:42:32'),
(182, 62, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-07-28 23:34:41', '2026-07-28 23:34:41'),
(183, 62, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-07-28 23:35:52', '2026-07-28 23:35:52'),
(184, 62, 3, 'Cambio de hdd a ssd, instalacion de Windows 10, instalación de programas de oficina con licencia alternativa y configuración general', 'Administrador', '2026-07-30 20:26:46', '2026-07-30 20:26:46'),
(185, 63, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-07-30 20:31:10', '2026-07-30 20:31:10'),
(186, 58, 3, 'Se instala una distribución de Linux Zorin Lite OS, para remplazo de uso de Windows por qué tiene almacenamiento menor de 32gb dejando con 22gb disponibles para su uso con Linux', 'Administrador', '2026-07-30 20:47:07', '2026-07-30 20:47:07'),
(187, 63, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-07-30 22:34:34', '2026-07-30 22:34:34'),
(188, 63, 3, 'Formateo', 'Mario Alexis Vazquez Peralta', '2026-07-30 22:40:00', '2026-07-30 22:40:00'),
(189, 60, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-07-31 17:27:18', '2026-07-31 17:27:18'),
(190, 55, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-07-31 17:28:03', '2026-07-31 17:28:03'),
(191, 56, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-07-31 17:31:54', '2026-07-31 17:31:54'),
(192, 64, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-03 19:23:51', '2026-08-03 19:23:51'),
(193, 64, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-08-03 23:00:09', '2026-08-03 23:00:09'),
(194, 65, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-04 17:46:32', '2026-08-04 17:46:32'),
(195, 65, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-08-04 19:22:48', '2026-08-04 19:22:48'),
(196, 65, 3, 'SE INSTALA PAQUETERIA E APLICACIONES BASICAS DE ADMINISTRACIÓN', 'Mario Alexis Vazquez Peralta', '2026-08-04 20:20:43', '2026-08-04 20:20:43'),
(197, 66, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-07 21:47:34', '2026-08-07 21:47:34'),
(198, 66, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-08-07 23:52:14', '2026-08-07 23:52:14'),
(199, 66, 3, 'SE REALIZA DESATASCO DE PAPEL, ADEMAS SE REALIZO PURGA Y LIMPIEZA DE RODILLO Y CINTA ENCODER Y FINALMENTE LIMPIEZA GENERAL DEL EQUIPO Y DEL CABEZAL.', 'Mario Alexis Vazquez Peralta', '2026-08-08 00:36:04', '2026-08-08 00:36:04'),
(200, 67, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-08 16:55:58', '2026-08-08 16:55:58'),
(201, 68, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-08 17:23:17', '2026-08-08 17:23:17'),
(202, 64, 3, 'LIMPIEZA DE CINTA ENCODER Y SENSOR', 'Mario Alexis Vazquez Peralta', '2026-08-08 22:03:38', '2026-08-08 22:03:38'),
(204, 69, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-10 20:01:18', '2026-08-10 20:01:18'),
(205, 69, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-08-10 20:42:17', '2026-08-10 20:42:17'),
(206, 69, 3, 'Limpieza y revisión general de la laptop', 'Mario Alexis Vazquez Peralta', '2026-08-10 21:21:04', '2026-08-10 21:21:04'),
(207, 67, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-08-11 23:37:17', '2026-08-11 23:37:17'),
(208, 67, 3, 'REINSTALACION DE SISTEMA OPERATIVO, INSTALACION DE PROGRAMAS ADMINISTRATIVOS E INSTALACION DE PAQUETERIA CON LICENCIA ALTERNATIVA', 'Mario Alexis Vazquez Peralta', '2026-08-11 23:38:42', '2026-08-11 23:38:42'),
(209, 60, 3, 'SIN SOLUCIÓN APLICADA', 'Mario Alexis Vazquez Peralta', '2026-08-12 21:03:13', '2026-08-12 21:03:13'),
(210, 68, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-08-12 21:03:55', '2026-08-12 21:03:55'),
(211, 70, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-13 20:15:03', '2026-08-13 20:15:03'),
(212, 71, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-13 20:16:30', '2026-08-13 20:16:30'),
(213, 72, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-18 19:31:39', '2026-08-18 19:31:39'),
(214, 73, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-18 21:41:54', '2026-08-18 21:41:54'),
(215, 72, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-08-20 18:41:20', '2026-08-20 18:41:20'),
(216, 72, 3, 'Desatasco de papel, limpieza profunda de cabezal, mantenimiento y limpieza general de los componentes.', 'Mario Alexis Vazquez Peralta', '2026-08-20 18:46:06', '2026-08-20 18:46:06'),
(217, 74, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-24 20:55:00', '2026-08-24 20:55:00'),
(218, 73, 3, 'NO SE APLICA SOLUCION', 'Mario Alexis Vazquez Peralta', '2026-08-25 23:42:00', '2026-08-25 23:42:00'),
(219, 51, 3, 'SIN SOLUCIÓN', 'Mario Alexis Vazquez Peralta', '2026-08-25 23:50:16', '2026-08-25 23:50:16'),
(220, 75, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-28 00:50:42', '2026-08-28 00:50:42'),
(221, 75, 4, 'Estado cambiado a Cancelado', 'Mario Alexis Vazquez Peralta', '2026-08-28 01:02:58', '2026-08-28 01:02:58'),
(222, 76, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-08-29 18:36:12', '2026-08-29 18:36:12'),
(223, 76, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-08-29 21:21:49', '2026-08-29 21:21:49'),
(224, 77, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-09-01 00:29:57', '2026-09-01 00:29:57'),
(225, 74, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-09-01 17:36:03', '2026-09-01 17:36:03'),
(226, 74, 3, 'Reparación de bisagra, cables de cámara web y de wifi, instalación de programas y paquetería con licencia alternativa permanente', 'Administrador', '2026-09-01 17:40:22', '2026-09-01 17:40:22'),
(227, 76, 3, 'Se realizo limpieza de cabezal, llenado de amortiguadores de color, purga de caja de colores.', 'Mario Alexis Vazquez Peralta', '2026-09-01 18:29:37', '2026-09-01 18:29:37'),
(228, 76, 3, 'Se realizo limpieza de cabezal, llenado de amortiguadores de color, purga de caja de colores.', 'Mario Alexis Vazquez Peralta', '2026-09-01 18:29:37', '2026-09-01 18:29:37'),
(229, 77, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-09-03 18:01:53', '2026-09-03 18:01:53'),
(230, 77, 3, 'Cambio de almacenamiento, instalacion de programas basicos, instalacion de programas con licencia alternativa permanente, respaldo de información con softwere de recuperación', 'Mario Alexis Vazquez Peralta', '2026-09-03 18:07:47', '2026-09-03 18:07:47'),
(231, 78, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-09-05 21:39:16', '2026-09-05 21:39:16'),
(232, 78, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-09-06 00:39:04', '2026-09-06 00:39:04'),
(233, 78, 3, 'SE ACTUALIZA VERSION DE PAQUETERIA, SE INSTALA ANTIVIRUS POR COBERTURA DE 1 AÑO, SE REGISTRA CORREO PERSONAL DEL CLIENTE ALA CUENTA DE LA LAPTOP, Y SE RESTABLECE LA CONTRASEÑA', 'Mario Alexis Vazquez Peralta', '2026-09-06 00:43:01', '2026-09-06 00:43:01'),
(234, 79, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-09-08 00:53:58', '2026-09-08 00:53:58'),
(235, 79, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-09-09 17:05:01', '2026-09-09 17:05:01'),
(236, 79, 3, 'Cambio de display', 'Mario Alexis Vazquez Peralta', '2026-09-09 17:08:49', '2026-09-09 17:08:49'),
(237, 80, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-09-11 23:51:16', '2026-09-11 23:51:16'),
(238, 81, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-09-24 00:44:11', '2026-09-24 00:44:11'),
(239, 82, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-09-24 16:50:04', '2026-09-24 16:50:04'),
(240, 70, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-09-26 20:19:45', '2026-09-26 20:19:45'),
(241, 80, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-09-29 21:46:17', '2026-09-29 21:46:17'),
(242, 80, 3, 'el daño principal es el cabezal, la cual la reparacion sale en mas de 6mil y el cliente no autoriza ese servicio, pero se entrega el equipo funcionando pero con esa observación', 'Mario Alexis Vazquez Peralta', '2026-09-29 22:34:50', '2026-09-29 22:34:50'),
(243, 36, 3, 'Reparación de bisagras.', 'Mario Alexis Vazquez Peralta', '2026-09-29 22:54:36', '2026-09-29 22:54:36'),
(244, 71, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-10-05 21:10:08', '2026-10-05 21:10:08'),
(245, 83, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-10-06 23:44:44', '2026-10-06 23:44:44'),
(246, 83, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-10-07 21:52:24', '2026-10-07 21:52:24'),
(247, 83, 3, 'Se se le cargo paqueteria con licencia, aplicaciones basicas de administración y limpieza general.', 'Mario Alexis Vazquez Peralta', '2026-10-07 21:57:07', '2026-10-07 21:57:07'),
(248, 84, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-10-09 17:23:29', '2026-10-09 17:23:29'),
(249, 85, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-10-12 18:56:51', '2026-10-12 18:56:51'),
(250, 82, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-10-12 20:07:01', '2026-10-12 20:07:01'),
(251, 86, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-10-17 20:00:17', '2026-10-17 20:00:17'),
(252, 86, 3, 'Desbloqueo de BIOS', 'Mario Alexis Vazquez Peralta', '2026-10-19 17:01:14', '2026-10-19 17:01:14'),
(253, 84, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-10-19 19:28:10', '2026-10-19 19:28:10'),
(254, 84, 3, 'Sin solución', 'Mario Alexis Vazquez Peralta', '2026-10-19 19:29:33', '2026-10-19 19:29:33'),
(255, 81, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-10-19 19:31:15', '2026-10-19 19:31:15'),
(256, 81, 3, '**Diagnóstico: Sin solución.**\n\nTras la revisión técnica, se determinó que el equipo presenta daño en la tarjeta madre y presencia de óxido en los puertos USB. Debido al estado en que se encuentra, se considera que el equipo no es viable para reparación.\n\nEl cliente ha sido informado del diagnóstico y manifiesta que no recogerá el equipo, por lo que acepta dejarlo en las instalaciones del establecimiento.', 'Mario Alexis Vazquez Peralta', '2026-10-19 19:41:37', '2026-10-19 19:41:37'),
(257, 68, 3, 'Sin solución', 'Mario Alexis Vazquez Peralta', '2026-10-19 19:47:04', '2026-10-19 19:47:04'),
(258, 87, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-10-21 00:10:46', '2026-10-21 00:10:46'),
(259, 88, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-10-21 17:45:46', '2026-10-21 17:45:46'),
(260, 85, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-10-21 19:44:07', '2026-10-21 19:44:07'),
(261, 87, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-10-21 19:44:44', '2026-10-21 19:44:44'),
(262, 89, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-10-21 21:28:19', '2026-10-21 21:28:19'),
(263, 90, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-10-22 00:02:59', '2026-10-22 00:02:59'),
(264, 87, 3, 'El cliente no requiere el servicio y se le hace la entrega', 'Mario Alexis Vazquez Peralta', '2026-10-22 00:21:38', '2026-10-22 00:21:38'),
(265, 89, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-10-22 00:26:11', '2026-10-22 00:26:11'),
(266, 89, 3, 'El cliente prefiere no seguir con el servicio por el momento y se le entrega el equipo', 'Mario Alexis Vazquez Peralta', '2026-10-22 00:28:38', '2026-10-22 00:28:38'),
(267, 88, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-10-22 00:30:09', '2026-10-22 00:30:09'),
(268, 88, 3, 'Actualización de BIOS, actualizacion de drivers y controladores en general', 'Mario Alexis Vazquez Peralta', '2026-10-22 00:39:03', '2026-10-22 00:39:03'),
(269, 88, 3, 'Actualización de BIOS, actualizacion de drivers y controladores en general', 'Mario Alexis Vazquez Peralta', '2026-10-22 00:39:04', '2026-10-22 00:39:04'),
(270, 90, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-10-23 19:06:09', '2026-10-23 19:06:09'),
(271, 90, 3, 'Limpieza general', 'Mario Alexis Vazquez Peralta', '2026-10-23 19:07:20', '2026-10-23 19:07:20'),
(272, 91, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-10-26 22:42:24', '2026-10-26 22:42:24'),
(273, 85, 3, 'Mantenimiento de cabezal.', 'Mario Alexis Vazquez Peralta', '2026-10-28 20:35:38', '2026-10-28 20:35:38'),
(274, 91, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-10-31 17:17:41', '2026-10-31 17:17:41'),
(275, 91, 3, 'Sin solución, el cliente vende ala empresa su monitor por un monto de $500 la cual ya fue depositado a su cuenta.', 'Mario Alexis Vazquez Peralta', '2026-10-31 17:20:10', '2026-10-31 17:20:10'),
(276, 92, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-11-05 21:12:53', '2026-11-05 21:12:53'),
(277, 93, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-11-08 00:36:17', '2026-11-08 00:36:17'),
(278, 92, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-11-09 20:35:05', '2026-11-09 20:35:05'),
(279, 92, 3, 'Se realiza cambio de tapa', 'Mario Alexis Vazquez Peralta', '2026-11-09 20:36:03', '2026-11-09 20:36:03'),
(280, 92, 3, 'Se realiza cambio de tapa', 'Mario Alexis Vazquez Peralta', '2026-11-09 20:36:15', '2026-11-09 20:36:15'),
(281, 94, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-11-13 23:25:57', '2026-11-13 23:25:57'),
(282, 95, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-11-15 19:14:18', '2026-11-15 19:14:18'),
(283, 95, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-11-17 16:43:34', '2026-11-17 16:43:34'),
(284, 93, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-11-17 16:47:10', '2026-11-17 16:47:10'),
(285, 96, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-11-20 21:24:43', '2026-11-20 21:24:43'),
(286, 97, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-11-21 18:27:03', '2026-11-21 18:27:03'),
(287, 98, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-11-24 00:01:47', '2026-11-24 00:01:47'),
(288, 94, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-11-24 17:18:29', '2026-11-24 17:18:29'),
(289, 94, 3, '!!!!SIN SOLUCIÓN APLICADA!!!!!', 'Mario Alexis Vazquez Peralta', '2026-11-24 17:20:37', '2026-11-24 17:20:37'),
(290, 97, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-11-24 17:25:53', '2026-11-24 17:25:53'),
(291, 96, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-11-24 19:07:12', '2026-11-24 19:07:12'),
(292, 96, 3, 'Limpieza de cabezal, Manteminimiento de cabezal y liberacion de aire en los conductos de tinta.', 'Mario Alexis Vazquez Peralta', '2026-11-24 19:09:30', '2026-11-24 19:09:30'),
(293, 56, 3, 'Se repara bisagras y flex de encendido.', 'Mario Alexis Vazquez Peralta', '2026-11-24 19:15:06', '2026-11-24 19:15:06'),
(294, 98, 2, 'Estado cambiado a En Proceso', 'Administrador', '2026-11-24 22:18:23', '2026-11-24 22:18:23'),
(295, 98, 3, 'ELIMINACIÓN DE DRIVERS CORRUPTOS O DAÑADOS E INSTALACION DE PARCHES DE SEGURIDAD Y DE DRIVES COMPLEMENTARIOS', 'Mario Alexis Vazquez Peralta', '2026-11-25 18:32:25', '2026-11-25 18:32:25'),
(296, 99, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-11-26 21:24:11', '2026-11-26 21:24:11'),
(297, 100, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-11-29 00:15:11', '2026-11-29 00:15:11'),
(298, 101, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-12-01 20:31:49', '2026-12-01 20:31:49'),
(299, 101, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-12-02 00:24:22', '2026-12-02 00:24:22'),
(300, 101, 3, 'LIMPIEZA DE CABEZAL Y CONFIGURACIÓN DE CONEXIÓN WIFI', 'Mario Alexis Vazquez Peralta', '2026-12-02 17:33:45', '2026-12-02 17:33:45'),
(303, 102, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-12-02 22:08:01', '2026-12-02 22:08:01'),
(304, 103, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-12-02 23:38:31', '2026-12-02 23:38:31'),
(305, 99, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-12-03 17:31:09', '2026-12-03 17:31:09'),
(306, 99, 3, 'EL CLIENTE OPTA POR NO CONTINUAR CON EL SERVICIO', 'Mario Alexis Vazquez Peralta', '2026-12-03 18:03:00', '2026-12-03 18:03:00'),
(307, 99, 3, 'EL CLIENTE OPTA POR NO CONTINUAR CON EL SERVICIO', 'Mario Alexis Vazquez Peralta', '2026-12-03 18:03:00', '2026-12-03 18:03:00'),
(308, 104, 1, 'Orden creada', 'Administrador', '2026-12-03 18:32:48', '2026-12-03 18:32:48'),
(309, 104, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-12-04 00:01:57', '2026-12-04 00:01:57'),
(310, 102, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-12-04 00:06:24', '2026-12-04 00:06:24'),
(311, 100, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-12-04 00:06:31', '2026-12-04 00:06:31'),
(312, 105, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-12-04 00:23:41', '2026-12-04 00:23:41'),
(313, 105, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-12-04 00:23:50', '2026-12-04 00:23:50'),
(314, 103, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-12-04 00:25:56', '2026-12-04 00:25:56'),
(315, 95, 3, 'Cambio de almohadillas, limpieza y mantenimiento de cabezal.', 'Mario Alexis Vazquez Peralta', '2026-12-07 18:53:41', '2026-12-07 18:53:41'),
(316, 103, 3, '!!!!!!!! SIN SOLUCIÓN !!!!!!', 'Mario Alexis Vazquez Peralta', '2026-12-09 18:57:56', '2026-12-09 18:57:56'),
(317, 97, 3, 'SE CAMBIO DE FUENTE DE PODER Y SE HIZO PRUEBAS CON TARJETA LOGICA Y EL EQUIPO NO PASO LAS PRUEBAS', 'Mario Alexis Vazquez Peralta', '2026-12-09 19:09:07', '2026-12-09 19:09:07'),
(318, 97, 3, 'SE CAMBIO DE FUENTE DE PODER Y SE HIZO PRUEBAS CON TARJETA LOGICA Y EL EQUIPO NO PASO LAS PRUEBAS', 'Mario Alexis Vazquez Peralta', '2026-12-09 19:09:07', '2026-12-09 19:09:07'),
(319, 106, 1, 'Orden creada', 'Mario Alexis Vazquez Peralta', '2026-12-11 23:39:51', '2026-12-11 23:39:51'),
(320, 106, 2, 'Estado cambiado a En Proceso', 'Mario Alexis Vazquez Peralta', '2026-12-12 17:50:33', '2026-12-12 17:50:33'),
(321, 105, 3, 'Servicio terminado.', 'Mario Alexis Vazquez Peralta', '2026-12-12 17:56:05', '2026-12-12 17:56:05');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(255) NOT NULL,
  `reference` varchar(255) DEFAULT NULL,
  `received_by` varchar(255) NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `amount`, `payment_method`, `reference`, `received_by`, `notes`, `created_at`, `updated_at`) VALUES
(1, 2, 400.00, 'EFECTIVO', NULL, 'Administrador', 'Se realiza entrega funcionando correctamente con las observaciones mencionadas al usuario y con su validación de aceptar el servicio aplicado.', '2026-03-14 23:10:04', '2026-03-14 23:10:04'),
(2, 3, 250.00, 'EFECTIVO', NULL, 'Administrador', 'Se realiza instalación y se elimina archivos maliciosos que afectaban al equipo', '2026-03-14 23:17:10', '2026-03-14 23:17:10'),
(3, 4, 650.00, 'EFECTIVO', NULL, 'Administrador', 'se entrega al cliente en buen funcionamiento.', '2026-03-14 23:27:23', '2026-03-14 23:27:23'),
(4, 5, 350.00, 'EFECTIVO', NULL, 'Administrador', 'se entrega al equipo funcionando', '2026-03-15 00:18:50', '2026-03-15 00:18:50'),
(5, 6, 350.00, 'EFECTIVO', NULL, 'Administrador', 'se entrega el equipo con software instalado', '2026-03-15 00:33:07', '2026-03-15 00:33:07'),
(6, 8, 450.00, 'EFECTIVO', NULL, 'Administrador', 'Se prueba punto de venta en sitio y se aprueba por cliente.', '2026-03-15 00:39:07', '2026-03-15 00:39:07'),
(7, 11, 0.00, 'EFECTIVO', NULL, 'Administrador', 'se entrega el equipo funcionando de manera correcta', '2026-03-15 00:48:19', '2026-03-15 00:48:19'),
(8, 11, 0.00, 'EFECTIVO', NULL, 'Administrador', 'se entrega el equipo funcionando de manera correcta', '2026-03-15 00:48:19', '2026-03-15 00:48:19'),
(9, 12, 150.00, 'EFECTIVO', NULL, 'Administrador', 'SE ENTREGA EL EQUIPO CON ACEPTACION DEL CLIENTE.', '2026-03-18 19:13:56', '2026-03-18 19:13:56'),
(10, 13, 350.00, 'EFECTIVO', NULL, 'Administrador', 'se entrega equipo', '2026-04-04 23:32:37', '2026-04-04 23:32:37'),
(11, 18, 350.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se le platica al cliente la situación y compra un teclado externo para su uso\nse compro un teclado INV - KIT TECLADO Y MOUSE INALAMBRICO BLUETOOTH RECARGABLE ERGONOMICO COMPACTO PERFECT CHOICE GENOVA - NEGRO/AZUL - PC-201250, PC-201274', '2026-04-10 19:52:21', '2026-04-10 19:52:21'),
(12, 10, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'no se aplico solucion', '2026-04-10 20:12:08', '2026-04-10 20:12:08'),
(13, 14, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se finaliza ticket sin solución.', '2026-04-11 21:19:25', '2026-04-11 21:19:25'),
(14, 19, 750.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'se entrega equipo', '2026-04-13 17:32:56', '2026-04-13 17:32:56'),
(15, 19, 750.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'se entrega equipo', '2026-04-13 17:32:56', '2026-04-13 17:32:56'),
(16, 20, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Limpieza', '2026-04-22 23:12:45', '2026-04-22 23:12:45'),
(17, 22, 300.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se instala paquetería con licencia alternativa', '2026-04-22 23:30:04', '2026-04-22 23:30:04'),
(18, 15, 1500.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'CAMBIO DE DISPLAY, DE BATERIA, DE CONECTOR DE BATERIA Y DE SERVICIO', '2026-04-28 21:36:35', '2026-04-28 21:36:35'),
(21, 21, 450.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SE ENTREGA EL EQUIPO EN FUNCIONAMIENTO', '2026-04-28 22:08:05', '2026-04-28 22:08:05'),
(22, 7, 650.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se entrega al cliente vino a recoger su hijo y se llama a la dueña', '2026-05-02 21:19:55', '2026-05-02 21:19:55'),
(23, 23, 1500.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'ok', '2026-05-05 20:21:16', '2026-05-05 20:21:16'),
(24, 24, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SE ENTREGA EQUIPO FUNCIONANDO Y REVISADO POR EL CLIENTE', '2026-05-07 00:39:44', '2026-05-07 00:39:44'),
(25, 26, 300.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SE INSTALA PAQUETERIA Y SE APLICA DESBLOQUEO DE TECLADO', '2026-05-12 21:19:17', '2026-05-12 21:19:17'),
(26, 30, 100.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se extrajo archivo que requeria el cliente y no se continuo con el desbloqueo del pin', '2026-05-16 20:54:55', '2026-05-16 20:54:55'),
(27, 29, 100.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'No se aplica Solucion\nSe extrajo un archivo que el cliente requeria', '2026-05-16 21:06:55', '2026-05-16 21:06:55'),
(28, 31, 500.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se instala aplicaciones', '2026-05-17 00:28:22', '2026-05-17 00:28:22'),
(29, 32, 300.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se instala paquetería con licencia alternativa', '2026-05-18 19:08:54', '2026-05-18 19:08:54'),
(30, 27, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se entrega funcionando', '2026-05-19 00:11:09', '2026-05-19 00:11:09'),
(31, 28, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'No se aplica Solucion, se le comenta al cliente', '2026-05-19 00:12:36', '2026-05-19 00:12:36'),
(32, 33, 250.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se realiza instalación de programas', '2026-05-19 18:51:32', '2026-05-19 18:51:32'),
(33, 30, 380.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Reconstrucción con adhesivo de cianoacrilato y bicarbonato de sodio', '2026-05-19 23:45:22', '2026-05-19 23:45:22'),
(34, 25, 900.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se realiza Cambio de display y se entrega a cliente funcionando correctamente.', '2026-05-19 23:47:12', '2026-05-19 23:47:12'),
(35, 34, 380.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SE REALIZA REPARACION DE BISAGRA', '2026-05-20 17:33:35', '2026-05-20 17:33:35'),
(36, 35, 250.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se encontro manchas en el display pero al paso del tiempo esas manchas se quitan, la cual existe una falla con el flex.', '2026-05-25 20:56:28', '2026-05-25 20:56:28'),
(37, 37, 900.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se elimina cuenta, se quita contraseña, se instala SO, se instala apps que solicito el cliente', '2026-05-27 18:46:33', '2026-05-27 18:46:33'),
(38, 40, 250.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se realiza reseteo de contador y limpieza de cabezal', '2026-05-29 21:26:33', '2026-05-29 21:26:33'),
(39, 39, 1200.00, 'TRANSFERENCIA', NULL, 'Mario Alexis Vazquez Peralta', 'Se realiza reseteo, instalacion MacOS, respaldo de informacion e instalacion de paqueteria con licencia alternativa', '2026-06-02 22:52:32', '2026-06-02 22:52:32'),
(40, 41, 1500.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se remplaza ram, se instala programas, se instala sistema operativo windows 7', '2026-06-06 17:04:48', '2026-06-06 17:04:48'),
(41, 42, 400.00, 'EFECTIVO', NULL, 'Administrador', 'Se realizo limpieza virtual de cabezal, se realizo reseteo del contador de impresiones, se realizo limpieza general de boquillas de tinta', '2026-06-06 17:34:50', '2026-06-06 17:34:50'),
(42, 44, 900.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'INSTALACION DE WINDOWS 10, INSTALACION DE APLICACIONES, INSTALACION DE PAQUETERIA CON LICENCIA ALTERNATIVA', '2026-06-06 23:28:33', '2026-06-06 23:28:33'),
(43, 38, 600.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Cambio de almohadillas inferiores y almohadillas de tanque de residuos, y limpieza de tanques de tinta y rellenado de tintas (BK,Y,M,C)', '2026-06-07 01:00:09', '2026-06-07 01:00:09'),
(44, 46, 600.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'se realiza cambio de bisel', '2026-06-10 00:14:41', '2026-06-10 00:14:41'),
(47, 46, 200.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'se realiza cambio de bisel', '2026-06-10 00:21:26', '2026-06-10 00:21:26'),
(48, 47, 200.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se realiza instalación del programa solicitado', '2026-06-17 20:00:13', '2026-06-17 20:00:13'),
(49, 45, 1200.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se realiza cambio de almohadillas de cabezal, de residuos, reseteo de contador de impresiones y reajuste de manguera de residuos.', '2026-06-19 16:31:07', '2026-06-19 16:31:07'),
(50, 38, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se habla con la clienta y con el ing. juan bernardo, donde llegaron a un acuerdo donde la empresa delux computación, le realiza una donacion de una impresora DCP-T530 ala escuela lic. benito juarez, debido a que la clienta es representante de dicha escuela y la impresora DCP-T520 queda a resguardo de la empresa delux computación.', '2026-06-19 16:34:47', '2026-06-19 16:34:47'),
(51, 9, 380.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Sin solución', '2026-06-19 16:39:02', '2026-06-19 16:39:02'),
(52, 48, 650.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SE ENTREGA EQUIPO FUNCIONANDO', '2026-06-23 21:23:15', '2026-06-23 21:23:15'),
(53, 50, 1700.00, 'TRANSFERENCIA', NULL, 'Administrador', 'Cambio de disco HDD a SSD 1TB, instalación de Windows 11 y respaldo de información del HDD.', '2026-06-25 18:25:25', '2026-06-25 18:25:25'),
(54, 52, 500.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SE INSTALAN PROGRAMAS PEDIDO POR EL CLIENTE.', '2026-07-01 21:12:11', '2026-07-01 21:12:11'),
(55, 53, 650.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'INSTALACIÓN DE SISTEMA OPERATIVO, E INSTALACION DE PROGRAMAS BASICOS.', '2026-07-04 22:11:22', '2026-07-04 22:11:22'),
(56, 54, 750.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SE REALIZA CAMBIO DE DISPLAY, CAMBIO DE BATERIA Y CAMBIO DE HOME.', '2026-07-07 00:43:42', '2026-07-07 00:43:42'),
(57, 57, 350.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'INSTALACION DE PROGRAMAS, Y ACTUALIZACION DE PARCHES DE SEGURIDAD Y BIOS', '2026-07-18 21:22:58', '2026-07-18 21:22:58'),
(58, 59, 400.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'ATASCO DE PAPEL, LIMPIEZA DE RODILLO Y MANTENIMIENTO/LIMPIEZA DE CABEZAL', '2026-07-23 23:42:06', '2026-07-23 23:42:06'),
(59, 61, 360.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'CAMBIO DE DISPLAY', '2026-07-27 16:42:32', '2026-07-27 16:42:32'),
(60, 62, 1900.00, 'EFECTIVO', NULL, 'Administrador', 'Cambio de hdd a ssd, instalacion de Windows 10, instalación de programas de oficina con licencia alternativa y configuración general', '2026-07-30 20:26:46', '2026-07-30 20:26:46'),
(61, 58, 450.00, 'EFECTIVO', NULL, 'Administrador', 'Se instala una distribución de Linux Zorin Lite OS, para remplazo de uso de Windows por qué tiene almacenamiento menor de 32gb dejando con 22gb disponibles para su uso con Linux', '2026-07-30 20:47:07', '2026-07-30 20:47:07'),
(62, 63, 150.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Formateo', '2026-07-30 22:40:00', '2026-07-30 22:40:00'),
(63, 65, 450.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SE INSTALA PAQUETERIA E APLICACIONES BASICAS DE ADMINISTRACIÓN', '2026-08-04 20:20:43', '2026-08-04 20:20:43'),
(64, 66, 450.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SE REALIZA DESATASCO DE PAPEL, ADEMAS SE REALIZO PURGA Y LIMPIEZA DE RODILLO Y CINTA ENCODER Y FINALMENTE LIMPIEZA GENERAL DEL EQUIPO Y DEL CABEZAL.', '2026-08-08 00:36:04', '2026-08-08 00:36:04'),
(65, 64, 750.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'LIMPIEZA DE CINTA ENCODER Y SENSOR', '2026-08-08 22:03:38', '2026-08-08 22:03:38'),
(67, 69, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Limpieza y revisión general de la laptop', '2026-08-10 21:21:04', '2026-08-10 21:21:04'),
(68, 67, 500.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'REINSTALACION DE SISTEMA OPERATIVO, INSTALACION DE PROGRAMAS ADMINISTRATIVOS E INSTALACION DE PAQUETERIA CON LICENCIA ALTERNATIVA', '2026-08-11 23:38:42', '2026-08-11 23:38:42'),
(69, 60, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SIN SOLUCIÓN APLICADA', '2026-08-12 21:03:13', '2026-08-12 21:03:13'),
(70, 72, 400.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Desatasco de papel, limpieza profunda de cabezal, mantenimiento y limpieza general de los componentes.', '2026-08-20 18:46:06', '2026-08-20 18:46:06'),
(71, 73, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'NO SE APLICA SOLUCION', '2026-08-25 23:42:00', '2026-08-25 23:42:00'),
(72, 51, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SIN SOLUCIÓN', '2026-08-25 23:50:16', '2026-08-25 23:50:16'),
(73, 74, 1500.00, 'EFECTIVO', NULL, 'Administrador', 'Reparación de bisagra, cables de cámara web y de wifi, instalación de programas y paquetería con licencia alternativa permanente', '2026-09-01 17:40:22', '2026-09-01 17:40:22'),
(74, 76, 550.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se realizo limpieza de cabezal, llenado de amortiguadores de color, purga de caja de colores.', '2026-09-01 18:29:37', '2026-09-01 18:29:37'),
(76, 77, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Cambio de almacenamiento, instalacion de programas basicos, instalacion de programas con licencia alternativa permanente, respaldo de información con softwere de recuperación', '2026-09-03 18:07:47', '2026-09-03 18:07:47'),
(77, 78, 350.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SE ACTUALIZA VERSION DE PAQUETERIA, SE INSTALA ANTIVIRUS POR COBERTURA DE 1 AÑO, SE REGISTRA CORREO PERSONAL DEL CLIENTE ALA CUENTA DE LA LAPTOP, Y SE RESTABLECE LA CONTRASEÑA', '2026-09-06 00:43:01', '2026-09-06 00:43:01'),
(78, 79, 600.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Cambio de display', '2026-09-09 17:08:49', '2026-09-09 17:08:49'),
(79, 80, 450.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'el daño principal es el cabezal, la cual la reparacion sale en mas de 6mil y el cliente no autoriza ese servicio, pero se entrega el equipo funcionando pero con esa observación', '2026-09-29 22:34:50', '2026-09-29 22:34:50'),
(80, 36, 1100.00, 'TRANSFERENCIA', NULL, 'Mario Alexis Vazquez Peralta', 'Reparación de bisagras.', '2026-09-29 22:54:36', '2026-09-29 22:54:36'),
(81, 83, 2100.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se se le cargo paqueteria con licencia, aplicaciones basicas de administración y limpieza general.', '2026-10-07 21:57:07', '2026-10-07 21:57:07'),
(82, 86, 150.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Desbloqueo de BIOS', '2026-10-19 17:01:14', '2026-10-19 17:01:14'),
(83, 84, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Sin solución', '2026-10-19 19:29:33', '2026-10-19 19:29:33'),
(84, 81, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', '**Diagnóstico: Sin solución.**\n\nTras la revisión técnica, se determinó que el equipo presenta daño en la tarjeta madre y presencia de óxido en los puertos USB. Debido al estado en que se encuentra, se considera que el equipo no es viable para reparación.\n\nEl cliente ha sido informado del diagnóstico y manifiesta que no recogerá el equipo, por lo que acepta dejarlo en las instalaciones del establecimiento.', '2026-10-19 19:41:37', '2026-10-19 19:41:37'),
(85, 68, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Sin solución', '2026-10-19 19:47:04', '2026-10-19 19:47:04'),
(86, 87, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'El cliente no requiere el servicio y se le hace la entrega', '2026-10-22 00:21:38', '2026-10-22 00:21:38'),
(87, 89, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'El cliente prefiere no seguir con el servicio por el momento y se le entrega el equipo', '2026-10-22 00:28:38', '2026-10-22 00:28:38'),
(88, 88, 200.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Actualización de BIOS, actualizacion de drivers y controladores en general', '2026-10-22 00:39:03', '2026-10-22 00:39:03'),
(90, 90, 150.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Limpieza general', '2026-10-23 19:07:20', '2026-10-23 19:07:20'),
(91, 85, 550.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Mantenimiento de cabezal.', '2026-10-28 20:35:38', '2026-10-28 20:35:38'),
(92, 91, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Sin solución, el cliente vende ala empresa su monitor por un monto de $500 la cual ya fue depositado a su cuenta.', '2026-10-31 17:20:10', '2026-10-31 17:20:10'),
(93, 92, 300.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se realiza cambio de tapa', '2026-11-09 20:36:03', '2026-11-09 20:36:03'),
(94, 92, 300.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se realiza cambio de tapa', '2026-11-09 20:36:15', '2026-11-09 20:36:15'),
(95, 94, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', '!!!!SIN SOLUCIÓN APLICADA!!!!!', '2026-11-24 17:20:37', '2026-11-24 17:20:37'),
(96, 96, 350.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Limpieza de cabezal, Manteminimiento de cabezal y liberacion de aire en los conductos de tinta.', '2026-11-24 19:09:30', '2026-11-24 19:09:30'),
(97, 56, 1200.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Se repara bisagras y flex de encendido.', '2026-11-24 19:15:06', '2026-11-24 19:15:06'),
(98, 98, 350.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'ELIMINACIÓN DE DRIVERS CORRUPTOS O DAÑADOS E INSTALACION DE PARCHES DE SEGURIDAD Y DE DRIVES COMPLEMENTARIOS', '2026-11-25 18:32:25', '2026-11-25 18:32:25'),
(99, 101, 300.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'LIMPIEZA DE CABEZAL Y CONFIGURACIÓN DE CONEXIÓN WIFI', '2026-12-02 17:33:45', '2026-12-02 17:33:45'),
(102, 99, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'EL CLIENTE OPTA POR NO CONTINUAR CON EL SERVICIO', '2026-12-03 18:03:00', '2026-12-03 18:03:00'),
(103, 99, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'EL CLIENTE OPTA POR NO CONTINUAR CON EL SERVICIO', '2026-12-03 18:03:00', '2026-12-03 18:03:00'),
(104, 95, 950.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Cambio de almohadillas, limpieza y mantenimiento de cabezal.', '2026-12-07 18:53:41', '2026-12-07 18:53:41'),
(105, 103, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', '!!!!!!!! SIN SOLUCIÓN !!!!!!', '2026-12-09 18:57:56', '2026-12-09 18:57:56'),
(106, 97, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SE CAMBIO DE FUENTE DE PODER Y SE HIZO PRUEBAS CON TARJETA LOGICA Y EL EQUIPO NO PASO LAS PRUEBAS', '2026-12-09 19:09:07', '2026-12-09 19:09:07'),
(107, 97, 0.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'SE CAMBIO DE FUENTE DE PODER Y SE HIZO PRUEBAS CON TARJETA LOGICA Y EL EQUIPO NO PASO LAS PRUEBAS', '2026-12-09 19:09:07', '2026-12-09 19:09:07'),
(108, 105, 800.00, 'EFECTIVO', NULL, 'Mario Alexis Vazquez Peralta', 'Servicio terminado.', '2026-12-12 17:56:05', '2026-12-12 17:56:05');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(6, 'App\\Models\\User', 1, 'auth_token', '198a8d48bbcb7010ea5b4f6f6d34b33ba5ee729910e314808f98ba61b61debad', '[\"*\"]', '2026-03-20 20:15:00', NULL, '2026-03-14 22:28:30', '2026-03-20 20:15:00'),
(7, 'App\\Models\\User', 1, 'auth_token', '59b376b5d9a1b655d5c6f4e7bd29f0c4796b22ae381808fdca9927c5ef16b591', '[\"*\"]', '2026-03-16 21:51:53', NULL, '2026-03-15 00:19:13', '2026-03-16 21:51:53'),
(8, 'App\\Models\\User', 1, 'auth_token', '1b90d7e0e0537760d90c45bff5abbdaf68cb951d10b0888ab4e2c4b3f093bab0', '[\"*\"]', '2026-12-04 05:09:46', NULL, '2026-03-15 14:40:25', '2026-12-04 05:09:46'),
(9, 'App\\Models\\User', 1, 'auth_token', '18d4357e52daecf6f2205fdd6cd0b484ba07d9e4b1d737a65ea17ce7e7217834', '[\"*\"]', '2026-04-24 23:48:16', NULL, '2026-03-15 20:14:11', '2026-04-24 23:48:16'),
(10, 'App\\Models\\User', 1, 'auth_token', '3c55da8b1bc78247c2a075e7b7c5e0224e010c8069b9121408edcea2b20cd7a7', '[\"*\"]', '2026-03-16 21:49:53', NULL, '2026-03-16 19:31:53', '2026-03-16 21:49:53'),
(11, 'App\\Models\\User', 3, 'auth_token', '3440cd031e9448e1fe6b92055fed5f2444ffd2d38e77d1372dc56a32f460d927', '[\"*\"]', '2026-03-23 22:34:46', NULL, '2026-03-20 19:03:22', '2026-03-23 22:34:46'),
(13, 'App\\Models\\User', 1, 'auth_token', '96cb9ab46c5858fc45fca35f448cc12618d6121183d372987a23d04ae5d9b939', '[\"*\"]', '2026-03-21 00:56:12', NULL, '2026-03-20 23:19:30', '2026-03-21 00:56:12'),
(14, 'App\\Models\\User', 1, 'auth_token', '7b735f298486741afb2f06008e659563db42c6251f391f2c8faebeca5df603f6', '[\"*\"]', '2026-03-24 00:58:17', NULL, '2026-03-23 19:08:40', '2026-03-24 00:58:17'),
(16, 'App\\Models\\User', 2, 'auth_token', '76c7986342bcb160f69bd1957c2f2f9d5db47a5ef7fbbde6a9700ddef9765748', '[\"*\"]', '2026-03-25 18:04:29', NULL, '2026-03-25 18:04:18', '2026-03-25 18:04:29'),
(17, 'App\\Models\\User', 1, 'auth_token', 'eba09317b351ce3430fdc26c2fe1aa6b535e87701e3e43430adf89a0e48600e4', '[\"*\"]', '2026-04-05 00:52:00', NULL, '2026-04-04 22:56:47', '2026-04-05 00:52:00'),
(18, 'App\\Models\\User', 2, 'auth_token', 'f826e1c684bda9cb086542cacf2927197a20adc8f632a361710e034a73c78288', '[\"*\"]', '2026-04-07 00:10:17', NULL, '2026-04-06 18:53:20', '2026-04-07 00:10:17'),
(19, 'App\\Models\\User', 2, 'auth_token', '159f055106f5585ecdab51f72dc50f0b84ffc26384daa67959a1d9ffe1a38b5f', '[\"*\"]', '2026-04-07 18:01:37', NULL, '2026-04-07 17:58:32', '2026-04-07 18:01:37'),
(20, 'App\\Models\\User', 2, 'auth_token', 'a871e24cabee4d26d351e91cf95d607573c85d85108c373c6abb9b391c388b4c', '[\"*\"]', '2026-04-08 00:57:30', NULL, '2026-04-07 21:48:48', '2026-04-08 00:57:30'),
(21, 'App\\Models\\User', 2, 'auth_token', 'c2a6d9ea4820b55f270033e43611f1a517ac6b7f8d61cd995460332ce3be95d4', '[\"*\"]', '2026-04-09 00:50:34', NULL, '2026-04-08 17:09:30', '2026-04-09 00:50:34'),
(22, 'App\\Models\\User', 2, 'auth_token', '6e97ebc47e5c12f37e675710447eb5d98258963818be72c2a384af27647ba26a', '[\"*\"]', '2026-04-10 00:54:22', NULL, '2026-04-09 19:45:49', '2026-04-10 00:54:22'),
(23, 'App\\Models\\User', 2, 'auth_token', 'd5741e6111478271be036a0e0b242e36cbdd1703342c50066ca5028873d8f960', '[\"*\"]', '2026-04-10 00:12:08', NULL, '2026-04-09 19:58:10', '2026-04-10 00:12:08'),
(24, 'App\\Models\\User', 2, 'auth_token', 'f0c2f1b846e781bdaa0a19e12f4cc896921b3de98834573ff9e43fe4c183eb01', '[\"*\"]', '2026-04-10 23:00:43', NULL, '2026-04-10 19:35:21', '2026-04-10 23:00:43'),
(25, 'App\\Models\\User', 2, 'auth_token', '7a6ecd145136a415bac197ec0ba3babc7b28772d94722187e2cdbcc30dc86c97', '[\"*\"]', '2026-04-11 21:19:25', NULL, '2026-04-11 21:18:31', '2026-04-11 21:19:25'),
(26, 'App\\Models\\User', 2, 'auth_token', '5737dfd4ca11a69474aa57c2e060808010c6ae361eb3468cb3944afe00f27209', '[\"*\"]', '2026-04-11 22:00:22', NULL, '2026-04-11 21:37:44', '2026-04-11 22:00:22'),
(27, 'App\\Models\\User', 2, 'auth_token', '58db13784dbab1ffb16c4771e5d1c915c6041794d42cd8ddb7c832d81f16accd', '[\"*\"]', '2026-04-14 00:59:37', NULL, '2026-04-13 17:30:23', '2026-04-14 00:59:37'),
(28, 'App\\Models\\User', 2, 'auth_token', '7904fcd6dbfbfaa409624ad973c08f4d65022db6fecad84bb8d9638877b6456b', '[\"*\"]', '2026-04-13 22:52:47', NULL, '2026-04-13 22:52:45', '2026-04-13 22:52:47'),
(29, 'App\\Models\\User', 2, 'auth_token', '01283ff24f8eaba65e4be4078a1b2f0b92d715e7a7901d96fe6d25e1bb12fc21', '[\"*\"]', '2026-04-14 17:55:56', NULL, '2026-04-14 17:41:27', '2026-04-14 17:55:56'),
(30, 'App\\Models\\User', 2, 'auth_token', '0aa6ea8f8108bb39bf64f1d1177a73c87e07b5896b2891e3bcc5a19fb46977c2', '[\"*\"]', '2026-04-15 00:51:41', NULL, '2026-04-14 19:43:08', '2026-04-15 00:51:41'),
(31, 'App\\Models\\User', 2, 'auth_token', 'e74b54f99eab74754e3742285b32f27c0e265349664361d9749ccd9e0d05a661', '[\"*\"]', '2026-04-22 00:57:33', NULL, '2026-04-21 21:08:03', '2026-04-22 00:57:33'),
(32, 'App\\Models\\User', 2, 'auth_token', '54475948f571ed003b050a2ede66d35e7c16bb88be53ac3dd895d147285018f3', '[\"*\"]', '2026-04-22 00:52:53', NULL, '2026-04-21 22:35:00', '2026-04-22 00:52:53'),
(33, 'App\\Models\\User', 2, 'auth_token', '259657f0751db26a0942f017394b8233cf03123ea089f94164a019eb6dd547f7', '[\"*\"]', '2026-04-23 00:52:29', NULL, '2026-04-22 20:07:02', '2026-04-23 00:52:29'),
(34, 'App\\Models\\User', 2, 'auth_token', 'c5c3795737346db6b84e8d4b54e505b4a2f58dd8db91467836756079950cf555', '[\"*\"]', '2026-04-23 00:57:48', NULL, '2026-04-22 20:46:46', '2026-04-23 00:57:48'),
(35, 'App\\Models\\User', 2, 'auth_token', '1f7f0af23fe37a7149aacc3a60c048708dbace26a8ca9b3b21d8ddae4e79cc4b', '[\"*\"]', '2026-04-24 20:23:44', NULL, '2026-04-24 19:31:08', '2026-04-24 20:23:44'),
(36, 'App\\Models\\User', 2, 'auth_token', 'fe0cfd09ec360159510c0fb258668f19b57dcf84e73c29025516f28d1957a406', '[\"*\"]', '2026-04-28 21:47:18', NULL, '2026-04-28 21:29:46', '2026-04-28 21:47:18'),
(37, 'App\\Models\\User', 2, 'auth_token', '1ccdb9813d2a1e3c52807be19463d7bd73d7aa9a6a4a6d8fb8e1bd70a6e56b05', '[\"*\"]', '2026-04-28 22:08:07', NULL, '2026-04-28 21:51:46', '2026-04-28 22:08:07'),
(38, 'App\\Models\\User', 2, 'auth_token', '960d3e274fba6c5af5d1c1ad3accf4af00118d5fb709cde79c37af3180bebb24', '[\"*\"]', '2026-04-29 00:55:47', NULL, '2026-04-28 22:07:38', '2026-04-29 00:55:47'),
(39, 'App\\Models\\User', 2, 'auth_token', '146a4f3a387bb63ccdf853e955d4e1a90240a75bdddc30294481b76ac9a05fc1', '[\"*\"]', '2026-05-02 21:29:26', NULL, '2026-05-02 21:14:12', '2026-05-02 21:29:26'),
(40, 'App\\Models\\User', 2, 'auth_token', '23bd12cd1ae157ad7570cd1e6871c6bd5af1cddf6952c39f613387c5a58c52ed', '[\"*\"]', '2026-05-02 21:46:19', NULL, '2026-05-02 21:46:04', '2026-05-02 21:46:19'),
(41, 'App\\Models\\User', 2, 'auth_token', '04541e5b39fc3f6fa7d076a1dfbe8acb2a5eddd9177e778d0dccc6e5e1b8323f', '[\"*\"]', '2026-05-05 20:54:39', NULL, '2026-05-05 20:14:24', '2026-05-05 20:54:39'),
(42, 'App\\Models\\User', 2, 'auth_token', 'b2aaa0af21a29de8212f0cd1dc03e300c3f8d365032fa4e05cbab5a5c17721bc', '[\"*\"]', '2026-05-05 20:35:47', NULL, '2026-05-05 20:35:12', '2026-05-05 20:35:47'),
(43, 'App\\Models\\User', 2, 'auth_token', '8dcea84ab94e2dd5824b329be86ce25f7a31b5c01cc0f2375b5332a1d384a35c', '[\"*\"]', '2026-05-07 00:39:44', NULL, '2026-05-06 22:22:09', '2026-05-07 00:39:44'),
(44, 'App\\Models\\User', 2, 'auth_token', '7eb7fd4524fa31637a7bcce925b9479bf5394ccb993ea29edcebadba0e4f94b1', '[\"*\"]', '2026-05-11 23:14:05', NULL, '2026-05-11 22:49:02', '2026-05-11 23:14:05'),
(45, 'App\\Models\\User', 2, 'auth_token', 'e2e0b3e02a33b0f9e9241470717505a473418abd94f5b77ddc903deb8aef3fd9', '[\"*\"]', '2026-05-12 00:49:14', NULL, '2026-05-11 23:14:13', '2026-05-12 00:49:14'),
(46, 'App\\Models\\User', 2, 'auth_token', '668db44d5729d502c61b525058d4e0b054787f6969faa66eb2600f34d55f2cc0', '[\"*\"]', '2026-05-13 00:51:43', NULL, '2026-05-12 20:50:13', '2026-05-13 00:51:43'),
(47, 'App\\Models\\User', 2, 'auth_token', '375e01200e583e32b75465f6a0a329d325e5a09488e60d72eccc32f6120832f1', '[\"*\"]', '2026-05-12 21:22:42', NULL, '2026-05-12 21:22:19', '2026-05-12 21:22:42'),
(48, 'App\\Models\\User', 2, 'auth_token', 'ea6e8958a7ac589c3031887d3a2f7ed0a6c00c398f6439a2951f43eb49d0df83', '[\"*\"]', '2026-05-13 23:55:35', NULL, '2026-05-13 23:42:38', '2026-05-13 23:55:35'),
(49, 'App\\Models\\User', 2, 'auth_token', 'bb8892024f9c93bba2e3cf21104c74600845830302eaaece875fc42588b5eb2b', '[\"*\"]', '2026-05-15 18:32:23', NULL, '2026-05-15 18:26:12', '2026-05-15 18:32:23'),
(50, 'App\\Models\\User', 2, 'auth_token', 'a0d802ac67656339d488985b1e6b1d92e78986a669ab4fb1386310b83e095d30', '[\"*\"]', '2026-05-16 00:52:27', NULL, '2026-05-15 19:38:31', '2026-05-16 00:52:27'),
(51, 'App\\Models\\User', 2, 'auth_token', '82bd19e5a43bb07169c36b05e4bb68089ceea3722579f9ca14039d56eb77a954', '[\"*\"]', '2026-05-17 01:07:15', NULL, '2026-05-16 19:15:53', '2026-05-17 01:07:15'),
(52, 'App\\Models\\User', 2, 'auth_token', 'ec268d23de2d087a11390ea7ef72b9e54b1bab814c3c2cd747118262913844bb', '[\"*\"]', '2026-05-17 01:00:00', NULL, '2026-05-16 21:41:47', '2026-05-17 01:00:00'),
(53, 'App\\Models\\User', 2, 'auth_token', '1ef37f69e9d6fbdba4021795c7ef5f0c3b0e1064da3ec4d9a5c5cef9ab890b23', '[\"*\"]', '2026-05-19 18:51:32', NULL, '2026-05-18 19:01:39', '2026-05-19 18:51:32'),
(54, 'App\\Models\\User', 2, 'auth_token', 'c0528bd3b9d8b424581d0b65b000211f9c6114e69e35c7bf367e9177b8e02502', '[\"*\"]', '2026-05-19 00:58:40', NULL, '2026-05-18 19:10:41', '2026-05-19 00:58:40'),
(55, 'App\\Models\\User', 2, 'auth_token', '06c29bc405635c1534f18da8fa27f0f2468fbaa6978d2ed4201b1e2838f4f9dd', '[\"*\"]', '2026-05-20 00:56:51', NULL, '2026-05-19 17:25:58', '2026-05-20 00:56:51'),
(56, 'App\\Models\\User', 2, 'auth_token', '780bf82a6878bae023e65e28332be70e614735f56aac6b6fe46befe0d5030000', '[\"*\"]', '2026-05-20 17:28:52', NULL, '2026-05-20 17:28:33', '2026-05-20 17:28:52'),
(57, 'App\\Models\\User', 2, 'auth_token', '0359afd39163d5659429956840839f54583739425f93e5cb1c72f7f4dcd79a9d', '[\"*\"]', '2026-05-20 17:33:35', NULL, '2026-05-20 17:30:31', '2026-05-20 17:33:35'),
(58, 'App\\Models\\User', 2, 'auth_token', '6716440dd091a2fa12c73a62b20f61603f7228a29953748619bf3c07c61bf6b4', '[\"*\"]', '2026-05-22 00:56:18', NULL, '2026-05-21 16:45:38', '2026-05-22 00:56:18'),
(59, 'App\\Models\\User', 2, 'auth_token', 'b74a9bb3d055859db7821ca91b0b51ebb581d4fce987d9d94c009316ffd547d7', '[\"*\"]', '2026-05-26 00:55:50', NULL, '2026-05-25 16:50:17', '2026-05-26 00:55:50'),
(60, 'App\\Models\\User', 2, 'auth_token', '0a6c3523afe9ee39bd2e29c64a89cee7e0ad37deaa1690b6a2e89d8d496ae174', '[\"*\"]', '2026-05-26 00:53:57', NULL, '2026-05-25 20:53:17', '2026-05-26 00:53:57'),
(61, 'App\\Models\\User', 2, 'auth_token', '136d39ba23c5a2fa1bca4c9e68e6dd1dad740c9dd47bc0827277be7e074196a2', '[\"*\"]', '2026-05-27 00:50:50', NULL, '2026-05-26 18:10:06', '2026-05-27 00:50:50'),
(62, 'App\\Models\\User', 2, 'auth_token', '4f7a0d4f3d9c519db70901c77324befea2fe9dac525a23e2d46b8931720236f6', '[\"*\"]', '2026-05-27 19:46:57', NULL, '2026-05-27 18:44:27', '2026-05-27 19:46:57'),
(63, 'App\\Models\\User', 2, 'auth_token', '7b1cce9af15ed486c328621da06f13d7903c975d7d84d6ac1ed0d74121bc82f0', '[\"*\"]', '2026-05-29 00:51:46', NULL, '2026-05-27 21:30:08', '2026-05-29 00:51:46'),
(64, 'App\\Models\\User', 2, 'auth_token', 'f9d8928b5947ad3a54d2c609dee77dfbccfa80100a9f9c5ec0077df5c582272a', '[\"*\"]', '2026-05-28 18:19:01', NULL, '2026-05-28 17:08:35', '2026-05-28 18:19:01'),
(65, 'App\\Models\\User', 2, 'auth_token', '22719635fc49a689532a94ef4ae767735dc7fe51a737b8a591001ed141a27015', '[\"*\"]', '2026-05-30 00:55:41', NULL, '2026-05-29 17:23:48', '2026-05-30 00:55:41'),
(66, 'App\\Models\\User', 2, 'auth_token', '7c5ba6f164b96a1bb92240e01de5e70bbb3440cb0db5d76b5cb2c75198cc96d3', '[\"*\"]', '2026-05-29 22:10:30', NULL, '2026-05-29 21:20:48', '2026-05-29 22:10:30'),
(67, 'App\\Models\\User', 2, 'auth_token', 'c803c5632c391bd47530398089cd290bbaa72475921a4fe06c1dbbe436af186d', '[\"*\"]', '2026-06-03 01:00:29', NULL, '2026-05-30 15:58:31', '2026-06-03 01:00:29'),
(68, 'App\\Models\\User', 2, 'auth_token', '7984b0fa8a3c2d04e3f9db3b375415f31a91f233e2a5375ba8a39ff0603263b5', '[\"*\"]', '2026-06-02 23:01:11', NULL, '2026-06-02 16:59:41', '2026-06-02 23:01:11'),
(69, 'App\\Models\\User', 2, 'auth_token', 'c60cca0af79ca4e3680654819b58027bd506aaa38c43fdfce8845d81f235c461', '[\"*\"]', '2026-06-11 02:40:50', NULL, '2026-06-02 23:09:33', '2026-06-11 02:40:50'),
(70, 'App\\Models\\User', 2, 'auth_token', 'a9a4ccc7586e098d54938506aa0b4d2ffaa8e6d11acd701468f359a334fd2cd0', '[\"*\"]', '2026-06-05 19:46:03', NULL, '2026-06-04 18:49:26', '2026-06-05 19:46:03'),
(71, 'App\\Models\\User', 2, 'auth_token', '8589e3854340a2956d78e7033b37bb8965e85c9340b7d5fce58223318fa9bf45', '[\"*\"]', '2026-06-05 23:27:11', NULL, '2026-06-05 20:27:31', '2026-06-05 23:27:11'),
(72, 'App\\Models\\User', 2, 'auth_token', '59fbe118d1583f6e59e975ded09e11b9ec6363c4de525db27674c95d7fd57ca7', '[\"*\"]', '2026-06-06 01:04:16', NULL, '2026-06-05 23:03:01', '2026-06-06 01:04:16'),
(73, 'App\\Models\\User', 2, 'auth_token', '2217ef8dc181886b3d74b3dc72902b0d8aabb11d6b19dd75e86dbec14698b8c2', '[\"*\"]', '2026-06-06 00:52:43', NULL, '2026-06-06 00:52:34', '2026-06-06 00:52:43'),
(74, 'App\\Models\\User', 2, 'auth_token', 'ee50bce008a255603346e24a0ace8de803b138748b446298858dc32cae7b8e75', '[\"*\"]', '2026-06-06 20:16:07', NULL, '2026-06-06 17:03:33', '2026-06-06 20:16:07'),
(75, 'App\\Models\\User', 2, 'auth_token', '506b481ca2edb26230477ebbc9be9a53aca78d6414b7b58da3fdb71e6279e956', '[\"*\"]', '2026-06-07 01:14:49', NULL, '2026-06-06 17:08:33', '2026-06-07 01:14:49'),
(76, 'App\\Models\\User', 2, 'auth_token', 'b67057f453e4e0a3dcc05e719c99602528ffd55c347fc0243738c019e18c335c', '[\"*\"]', '2026-06-07 01:04:46', NULL, '2026-06-06 21:51:49', '2026-06-07 01:04:46'),
(77, 'App\\Models\\User', 2, 'auth_token', '391ac3be5ed931d4d6e0c67f59c97a3b9851af92b3cf121a1a1a0f894c520946', '[\"*\"]', '2026-06-08 22:00:45', NULL, '2026-06-08 20:30:42', '2026-06-08 22:00:45'),
(78, 'App\\Models\\User', 2, 'auth_token', 'a18722bd98af670612cf3e6dbf43e43d1bd48cc37715a0911982e0d6f0b94c20', '[\"*\"]', '2026-06-08 22:01:14', NULL, '2026-06-08 22:01:05', '2026-06-08 22:01:14'),
(79, 'App\\Models\\User', 2, 'auth_token', 'c4eb4337636ed87c73dc40c33cc4b198fa557b0a9f1685405b886a8baee6d700', '[\"*\"]', '2026-06-10 00:57:38', NULL, '2026-06-09 19:56:25', '2026-06-10 00:57:38'),
(80, 'App\\Models\\User', 2, 'auth_token', '82eabe08fca1d44800a429563f16c348697754129b6fa3bf4680c432afd5418a', '[\"*\"]', '2026-06-10 16:47:40', NULL, '2026-06-10 16:47:39', '2026-06-10 16:47:40'),
(81, 'App\\Models\\User', 2, 'auth_token', 'b76d56872334753f07f85ed93c5dd01234b1d9fdec2f4aec44c769ee0107549a', '[\"*\"]', '2026-06-10 22:41:43', NULL, '2026-06-10 17:53:10', '2026-06-10 22:41:43'),
(82, 'App\\Models\\User', 2, 'auth_token', '20751a71ea4f2a4778893bb3f8e1b4f65b166949e4f56e0062592b4ab77a35d0', '[\"*\"]', '2026-06-11 17:15:24', NULL, '2026-06-11 17:15:19', '2026-06-11 17:15:24'),
(83, 'App\\Models\\User', 2, 'auth_token', 'e26aa6f80284b37565865854b6dd099bf4d6894af5466a805aacbd058f4c40e6', '[\"*\"]', '2026-06-13 00:52:39', NULL, '2026-06-12 22:53:20', '2026-06-13 00:52:39'),
(84, 'App\\Models\\User', 2, 'auth_token', '01fb9d22de481c9ee0f8591e95b3a275b5c49bec4b0ac6d29460b33b6098b7c5', '[\"*\"]', '2026-06-14 00:53:54', NULL, '2026-06-13 17:14:02', '2026-06-14 00:53:54'),
(85, 'App\\Models\\User', 2, 'auth_token', 'f30f688c20597e87adff1d02b942e887e082282e0945d87b4b2e3725a067face', '[\"*\"]', '2026-06-15 19:14:47', NULL, '2026-06-15 19:13:44', '2026-06-15 19:14:47'),
(86, 'App\\Models\\User', 2, 'auth_token', '22d076d4dcfef83e6e759d70b8f06d0a96bca62824993e21f6513abc0d2832a3', '[\"*\"]', '2026-06-18 01:00:59', NULL, '2026-06-17 17:37:36', '2026-06-18 01:00:59'),
(87, 'App\\Models\\User', 2, 'auth_token', 'f3d8bc623be885360c693db2d99cf2deaf4474925efd8b8948a1b4488c233555', '[\"*\"]', '2026-06-24 00:56:46', NULL, '2026-06-17 17:39:30', '2026-06-24 00:56:46'),
(88, 'App\\Models\\User', 2, 'auth_token', '62d48624515e237d6bd225291701ceb28500d719ab135c9716edae175551d472', '[\"*\"]', '2026-06-19 16:52:10', NULL, '2026-06-19 16:26:28', '2026-06-19 16:52:10'),
(89, 'App\\Models\\User', 2, 'auth_token', 'f60bdc3fcb3909ec2c1f7ab3d2eaf54361ddcc64343b874cce76304f0c54f390', '[\"*\"]', '2026-06-20 00:58:59', NULL, '2026-06-19 23:50:40', '2026-06-20 00:58:59'),
(90, 'App\\Models\\User', 2, 'auth_token', '83a360ff53ab1f6932b3de55447466817243d67396586219dbf0d2c3d4df943a', '[\"*\"]', '2026-06-21 00:45:08', NULL, '2026-06-20 19:31:09', '2026-06-21 00:45:08'),
(91, 'App\\Models\\User', 2, 'auth_token', '536806f54e4c54678997ba550600fca1445c8a3c228206dcbc2745b8f8557a32', '[\"*\"]', '2026-06-22 16:56:31', NULL, '2026-06-22 16:53:06', '2026-06-22 16:56:31'),
(92, 'App\\Models\\User', 2, 'auth_token', '3bbc7c7f7be6447e96132e434140b7ee7a21b89e1930946e930a294afc8811d5', '[\"*\"]', '2026-06-22 20:00:50', NULL, '2026-06-22 19:56:48', '2026-06-22 20:00:50'),
(93, 'App\\Models\\User', 2, 'auth_token', 'c0d07d7c49807711d6b27df2db3223656cd6d43e1503df89a763e0e0eaf88a4f', '[\"*\"]', '2026-06-22 20:03:34', NULL, '2026-06-22 20:03:24', '2026-06-22 20:03:34'),
(94, 'App\\Models\\User', 2, 'auth_token', 'b8c63515cb03da1152942795b7ac8cc5fb28bc549118552394a9cfa6b651ea5e', '[\"*\"]', '2026-06-22 23:42:35', NULL, '2026-06-22 20:10:34', '2026-06-22 23:42:35'),
(95, 'App\\Models\\User', 2, 'auth_token', '24661399a0ff0dcce005bc8928c145f05f99c0c0de2833ad5479497ea414da18', '[\"*\"]', '2026-06-23 21:23:15', NULL, '2026-06-23 00:06:12', '2026-06-23 21:23:15'),
(96, 'App\\Models\\User', 2, 'auth_token', '2e695375d341ef81237defbaaeb243080e0fbf9049e30b024810d74805ac8eed', '[\"*\"]', '2026-06-24 00:50:06', NULL, '2026-06-23 23:02:27', '2026-06-24 00:50:06'),
(97, 'App\\Models\\User', 2, 'auth_token', 'b38d7d0b58d11f6fe37dd1fe6fc29e6971965f0b057c0e1e114131b832d254eb', '[\"*\"]', '2026-06-24 20:49:23', NULL, '2026-06-24 17:41:54', '2026-06-24 20:49:23'),
(98, 'App\\Models\\User', 2, 'auth_token', 'd7402cbfd471fa0931d9e93c952fa24baa229cc9a41901cda469b4f5b4fa86ff', '[\"*\"]', '2026-06-25 18:25:33', NULL, '2026-06-25 18:24:22', '2026-06-25 18:25:33'),
(99, 'App\\Models\\User', 2, 'auth_token', '000174d03fe479cc29503896436de892fb4b0c565e9adb997bf8c7a0b973fc13', '[\"*\"]', '2026-06-25 22:37:39', NULL, '2026-06-25 22:14:43', '2026-06-25 22:37:39'),
(100, 'App\\Models\\User', 2, 'auth_token', 'db06b65600641f694c41a3f1235ac7c6fcaf5624c466c2516c5fc3da0af6e234', '[\"*\"]', '2026-06-26 00:54:24', NULL, '2026-06-25 22:39:02', '2026-06-26 00:54:24'),
(101, 'App\\Models\\User', 2, 'auth_token', '47483aca7d014c1d3142c92bafeecf4185bdfecc8fe9060a10f0f5667c9a2b27', '[\"*\"]', '2026-06-26 00:58:59', NULL, '2026-06-25 22:39:40', '2026-06-26 00:58:59'),
(102, 'App\\Models\\User', 2, 'auth_token', '72f32c776145104a9189fecd96f03a371c95c1b71cf7cf4cc93795e32da1f8f9', '[\"*\"]', '2026-07-01 22:21:27', NULL, '2026-07-01 19:55:52', '2026-07-01 22:21:27'),
(103, 'App\\Models\\User', 2, 'auth_token', 'c2057202107b81166acdd3eed5a2940e96cf30a85630236562354e6ac554c408', '[\"*\"]', '2026-07-02 01:14:16', NULL, '2026-07-01 19:58:13', '2026-07-02 01:14:16'),
(104, 'App\\Models\\User', 2, 'auth_token', '37ee90ddca16fac009dd79dc5f881d0eeea21a3daa5f1ef1626c8b50fc8d1c5f', '[\"*\"]', '2026-07-05 00:50:07', NULL, '2026-07-04 17:27:00', '2026-07-05 00:50:07'),
(105, 'App\\Models\\User', 2, 'auth_token', '71da96d923516c61fe58b10b7ce1368a5ae235fa2020bcffd67eb773d426a6a0', '[\"*\"]', '2026-07-04 17:30:00', NULL, '2026-07-04 17:29:58', '2026-07-04 17:30:00'),
(106, 'App\\Models\\User', 2, 'auth_token', '2cfed5e3d3f5c0e65a657ba8ae3f6b0064a2a90973a3c9edf3b5f3f55c84fae5', '[\"*\"]', '2026-07-04 17:43:42', NULL, '2026-07-04 17:31:21', '2026-07-04 17:43:42'),
(107, 'App\\Models\\User', 2, 'auth_token', 'e29e963df71015743320add044348d43bbf5aee363b08162200d343b0b464528', '[\"*\"]', '2026-07-07 00:52:58', NULL, '2026-07-06 19:18:15', '2026-07-07 00:52:58'),
(109, 'App\\Models\\User', 2, 'auth_token', '5eaa388c041fe2b4ca662b1e2a23355d0e7226e6f492379e566e367639cd2460', '[\"*\"]', '2026-07-07 00:57:15', NULL, '2026-07-06 19:22:31', '2026-07-07 00:57:15'),
(110, 'App\\Models\\User', 2, 'auth_token', '208b83c834a7173517646b08997d4efad7efd7feae650508f2623cd704a1af57', '[\"*\"]', '2026-07-09 00:51:03', NULL, '2026-07-07 21:17:23', '2026-07-09 00:51:03'),
(111, 'App\\Models\\User', 2, 'auth_token', 'd5fd19b83823d7799c3f43d99fbbe5c547ebef47bb18466785138941d56c6243', '[\"*\"]', '2026-07-10 19:56:21', NULL, '2026-07-10 19:48:24', '2026-07-10 19:56:21'),
(112, 'App\\Models\\User', 2, 'auth_token', '4b1a38d78580be2482482ad6480adea5e03d5695ef614b015345d42d2fecc6d7', '[\"*\"]', '2026-07-10 21:03:53', NULL, '2026-07-10 19:58:01', '2026-07-10 21:03:53'),
(113, 'App\\Models\\User', 2, 'auth_token', '89f83c428d1d2d6e7f20157e48f5e35dac8f46340160ab55845ab599aa1865d7', '[\"*\"]', '2026-07-11 01:04:32', NULL, '2026-07-11 00:44:47', '2026-07-11 01:04:32'),
(114, 'App\\Models\\User', 2, 'auth_token', 'c05c887b619a09f1fbba43e4a86e7ddabf5d28dac65c24fe337ae9860a7ba9fe', '[\"*\"]', '2026-07-11 19:31:10', NULL, '2026-07-11 19:20:23', '2026-07-11 19:31:10'),
(115, 'App\\Models\\User', 2, 'auth_token', 'a7ec60b1647c16269e2ffea8c4f7f2048626dfa79a4399c83b697c1af957e3f0', '[\"*\"]', '2026-07-12 00:29:44', NULL, '2026-07-11 21:49:28', '2026-07-12 00:29:44'),
(116, 'App\\Models\\User', 2, 'auth_token', '178cae60e37ae79c426298c3cc375ae7d4e2086d18608183eaeb378c47160faf', '[\"*\"]', '2026-07-14 20:22:51', NULL, '2026-07-14 20:22:36', '2026-07-14 20:22:51'),
(117, 'App\\Models\\User', 2, 'auth_token', 'b3f890a4577ef0155e97967ae3bc3650e461e9dd60ff651f2ba4e2362e1f7d98', '[\"*\"]', '2026-07-18 20:21:35', NULL, '2026-07-18 20:21:34', '2026-07-18 20:21:35'),
(118, 'App\\Models\\User', 2, 'auth_token', 'bb1521482e92d0967a129552bb04a57c3068fa8ce14e0b2b2ffbbe5320b98d27', '[\"*\"]', '2026-07-19 00:58:42', NULL, '2026-07-18 20:22:49', '2026-07-19 00:58:42'),
(119, 'App\\Models\\User', 2, 'auth_token', '6ec2ab49c61014b3addc27e199a39ad213d8db5e1c46f59883509d02f229835d', '[\"*\"]', '2026-07-24 00:03:48', NULL, '2026-07-18 20:24:42', '2026-07-24 00:03:48'),
(120, 'App\\Models\\User', 2, 'auth_token', '44872bb42a9f30c13282f715cfeab8d13e0e36db0440a51730861e779df4aed1', '[\"*\"]', '2026-07-21 01:05:15', NULL, '2026-07-20 19:42:40', '2026-07-21 01:05:15'),
(121, 'App\\Models\\User', 2, 'auth_token', '285c2074583abe9397b4278b4965e109d6157df30c4e7e108b6308ae07dd3cdb', '[\"*\"]', '2026-07-21 19:03:11', NULL, '2026-07-21 19:01:44', '2026-07-21 19:03:11'),
(122, 'App\\Models\\User', 2, 'auth_token', '9c820ff4fb1005df75afd8eb2144b84433f9451b2f4351ac3d1ce352e9f4949c', '[\"*\"]', '2026-07-21 19:42:16', NULL, '2026-07-21 19:42:12', '2026-07-21 19:42:16'),
(123, 'App\\Models\\User', 2, 'auth_token', 'eba245a47ab07be431b62377f00fcf1962e2a3120325abe79db24820a1388389', '[\"*\"]', '2026-07-23 17:18:11', NULL, '2026-07-23 17:18:01', '2026-07-23 17:18:11'),
(124, 'App\\Models\\User', 2, 'auth_token', '175ad114308c2b19def6693f2fa76d727aca8fed805ebde9cd37ed3b576c6272', '[\"*\"]', '2026-07-23 18:35:00', NULL, '2026-07-23 18:35:00', '2026-07-23 18:35:00'),
(125, 'App\\Models\\User', 2, 'auth_token', '958b693431deae528c8ed7452181e4394998a76962ce5d5f8ee582b92f458717', '[\"*\"]', '2026-07-23 20:46:04', NULL, '2026-07-23 20:39:04', '2026-07-23 20:46:04'),
(126, 'App\\Models\\User', 2, 'auth_token', 'ef52cbea2116f52d0cfcb379afe3b6f992480a31b83468b5fdb31ebaba5717eb', '[\"*\"]', '2026-07-23 23:42:06', NULL, '2026-07-23 23:40:45', '2026-07-23 23:42:06'),
(127, 'App\\Models\\User', 2, 'auth_token', '00bc5ee3b2b3b244e165a066ebaea2a3ebebc6b3ac1bb831dd8fbceda5aeb5d3', '[\"*\"]', '2026-07-24 00:02:15', NULL, '2026-07-23 23:56:25', '2026-07-24 00:02:15'),
(128, 'App\\Models\\User', 2, 'auth_token', '3fd710523bbe335ae2c7dbf645f9c2aada3bd88f8a16ae09c6d53446bb64b714', '[\"*\"]', '2026-07-25 00:48:07', NULL, '2026-07-24 17:35:24', '2026-07-25 00:48:07'),
(129, 'App\\Models\\User', 2, 'auth_token', 'ac65c868b75f00646e34a48a30564ff5fa4058b8bfd453c13767ad81a44e4f96', '[\"*\"]', '2026-07-25 00:17:46', NULL, '2026-07-25 00:17:42', '2026-07-25 00:17:46'),
(130, 'App\\Models\\User', 2, 'auth_token', '520f6f9bf0ea5706aeba7f6e03357061b6becf989f09391a34502bf3d94b24b3', '[\"*\"]', '2026-07-27 22:23:56', NULL, '2026-07-27 16:37:23', '2026-07-27 22:23:56'),
(131, 'App\\Models\\User', 2, 'auth_token', '66e656de88efd3902e30cfe436244562427bb28281f0502d5ac63a09c9ea3bb2', '[\"*\"]', '2026-07-28 23:34:49', NULL, '2026-07-28 18:51:59', '2026-07-28 23:34:49'),
(132, 'App\\Models\\User', 2, 'auth_token', '80d0ebf9b97cdb34f65777f751d718d1d644f52b4ac94048db9b4c4cae9b8dda', '[\"*\"]', '2026-08-10 20:04:07', NULL, '2026-07-28 23:35:34', '2026-08-10 20:04:07'),
(133, 'App\\Models\\User', 2, 'auth_token', '2ec4c86445a6881f3b4e0581828431b9b14ecfc605ec87424dc59ecb409b0b53', '[\"*\"]', '2026-07-30 22:40:00', NULL, '2026-07-30 20:20:58', '2026-07-30 22:40:00'),
(134, 'App\\Models\\User', 2, 'auth_token', '7b849f4412eb7ca5ff001b0d462b191c09e56704a577b2afa059899f6a1c1b60', '[\"*\"]', '2026-07-31 23:16:12', NULL, '2026-07-31 17:20:50', '2026-07-31 23:16:12'),
(135, 'App\\Models\\User', 2, 'auth_token', '03a5e1df6eae5255538f129de411f2ede4f946f200a434a308124acf1c9c5714', '[\"*\"]', '2026-08-03 19:24:03', NULL, '2026-08-03 19:20:48', '2026-08-03 19:24:03'),
(136, 'App\\Models\\User', 2, 'auth_token', 'b8c989523a5c4598d709e78bac11bc994cfd7c8bfe4f223d0421b9b1d432830b', '[\"*\"]', '2026-08-04 00:13:14', NULL, '2026-08-03 22:58:06', '2026-08-04 00:13:14'),
(137, 'App\\Models\\User', 2, 'auth_token', 'f1055c0d44562dc4133e388038046ebb12aa10646004ef813f424332c3128149', '[\"*\"]', '2026-08-04 21:27:56', NULL, '2026-08-04 17:35:27', '2026-08-04 21:27:56'),
(138, 'App\\Models\\User', 2, 'auth_token', 'dec407dc762a5a4a68131e7394600c5c7d6f78bd302dc57f3bd8678cff37d709', '[\"*\"]', '2026-08-06 00:26:33', NULL, '2026-08-05 22:15:20', '2026-08-06 00:26:33'),
(139, 'App\\Models\\User', 2, 'auth_token', '97a337a08b3017bc01cc0c996af037ac709d9a28b79535a95b9352cb806500a1', '[\"*\"]', '2026-08-07 21:47:43', NULL, '2026-08-07 21:46:30', '2026-08-07 21:47:43'),
(140, 'App\\Models\\User', 2, 'auth_token', 'badb96dd0a59c64fe5e333b39c271185b92f2dfdc0fe2465f63beeef685503e1', '[\"*\"]', '2026-08-08 00:54:36', NULL, '2026-08-07 23:52:08', '2026-08-08 00:54:36'),
(141, 'App\\Models\\User', 2, 'auth_token', 'a1a4b3a0f05a26a3b625940fbf2883cbda8c30e3c828e72960f6d3346f6452ba', '[\"*\"]', '2026-08-09 00:06:57', NULL, '2026-08-08 16:52:44', '2026-08-09 00:06:57'),
(142, 'App\\Models\\User', 2, 'auth_token', 'da4937daa1b267d3cc9160cafd0d4e8512d57d3ae805770befd6d91ea822e5f6', '[\"*\"]', '2026-08-10 20:01:20', NULL, '2026-08-10 16:48:33', '2026-08-10 20:01:20'),
(143, 'App\\Models\\User', 2, 'auth_token', '47b527fd668c4d74ba7fca2be798873e65e0a9f304847b47c59c6e1468c261d7', '[\"*\"]', '2026-08-10 21:57:12', NULL, '2026-08-10 20:07:53', '2026-08-10 21:57:12'),
(144, 'App\\Models\\User', 2, 'auth_token', 'f8b6bc55c599f09b7d57ee3c7212ab3bd7d100f88a430fdaf899cbef412123fc', '[\"*\"]', '2026-08-11 20:40:18', NULL, '2026-08-11 19:23:27', '2026-08-11 20:40:18'),
(145, 'App\\Models\\User', 2, 'auth_token', '6263d13a64527952a031b3054bf2cbeda67395cf21df56cd86592d4c2d3fe43e', '[\"*\"]', '2026-08-12 00:52:31', NULL, '2026-08-11 23:33:58', '2026-08-12 00:52:31'),
(146, 'App\\Models\\User', 2, 'auth_token', 'b6a6d8c190dfb1be46a7d2618e161b509ed29e3800d6b8d804c4381a108cdd31', '[\"*\"]', '2026-08-12 00:52:57', NULL, '2026-08-11 23:37:10', '2026-08-12 00:52:57'),
(147, 'App\\Models\\User', 2, 'auth_token', 'd3597d5f94f63c5ac6e17862c88c7409438134fa53089111c15aec541d9aad9a', '[\"*\"]', '2026-08-12 17:33:30', NULL, '2026-08-12 17:32:47', '2026-08-12 17:33:30'),
(148, 'App\\Models\\User', 2, 'auth_token', 'c869d5731700b4201a59e5d409f456dc05b5d988167de88cc75315acc05b71fc', '[\"*\"]', '2026-08-12 21:06:48', NULL, '2026-08-12 17:36:20', '2026-08-12 21:06:48'),
(149, 'App\\Models\\User', 2, 'auth_token', '6327fe314b396970c7fa170fb0fa9830a27eb512b07325c1efb7f20017188500', '[\"*\"]', '2026-08-13 22:53:24', NULL, '2026-08-13 20:10:19', '2026-08-13 22:53:24'),
(150, 'App\\Models\\User', 2, 'auth_token', '282f34ace84faf5f288b923140aaebe21ac494fee61948cb561ef1712dd775e1', '[\"*\"]', '2026-08-18 22:20:36', NULL, '2026-08-18 19:29:54', '2026-08-18 22:20:36'),
(151, 'App\\Models\\User', 2, 'auth_token', 'da47c14d3de0d6e03386764996b915980161e089fd14b4989a427283e0b073e6', '[\"*\"]', '2026-08-19 18:21:44', NULL, '2026-08-19 18:21:36', '2026-08-19 18:21:44'),
(152, 'App\\Models\\User', 2, 'auth_token', '022e100fe054e158226094b8a4f9529f8ca7c97b250b6001bae78950e452d986', '[\"*\"]', '2026-08-20 23:44:31', NULL, '2026-08-20 16:50:58', '2026-08-20 23:44:31'),
(153, 'App\\Models\\User', 2, 'auth_token', '9a8a8372270f7002cd618f1ce292770f2b64d7ee81b506bd35a4e606d7d419c2', '[\"*\"]', '2026-08-24 22:38:50', NULL, '2026-08-24 20:51:46', '2026-08-24 22:38:50'),
(154, 'App\\Models\\User', 2, 'auth_token', 'ca0fc35265fd3c55f35f4eb83a83e8e3c2cfa9a0a0f9f53fb03a64040b36ce78', '[\"*\"]', '2026-08-25 01:01:01', NULL, '2026-08-24 20:55:54', '2026-08-25 01:01:01'),
(155, 'App\\Models\\User', 2, 'auth_token', '8147188c5c80425c7bd4480adbbecbd8382181e48d1846f7d4012e41b3208f94', '[\"*\"]', '2026-08-25 23:51:27', NULL, '2026-08-25 20:55:50', '2026-08-25 23:51:27'),
(156, 'App\\Models\\User', 2, 'auth_token', 'cd25e1bb5e9a19e24eea01ab63c7072b7d2343abdc7720fd1ad81e9684b9ddcf', '[\"*\"]', '2026-08-28 01:03:01', NULL, '2026-08-27 18:39:00', '2026-08-28 01:03:01'),
(157, 'App\\Models\\User', 2, 'auth_token', '6e154268a9380a4b0c60b415473ede6bdaba8d51f5944d6163e9bb5f7722688d', '[\"*\"]', '2026-08-29 18:29:55', NULL, '2026-08-29 18:29:54', '2026-08-29 18:29:55'),
(158, 'App\\Models\\User', 2, 'auth_token', '08f08cc67d3a59ef063ba24d8aa8d9149bf9d5df55aa6fbe33c0b21741284d9d', '[\"*\"]', '2026-08-29 21:36:24', NULL, '2026-08-29 18:34:25', '2026-08-29 21:36:24'),
(159, 'App\\Models\\User', 2, 'auth_token', 'fdad6c484de99f2bd6f55c993e148c5cd15e3c1eff9821e26340755a4b998c1b', '[\"*\"]', '2026-08-31 23:28:43', NULL, '2026-08-31 23:28:34', '2026-08-31 23:28:43'),
(160, 'App\\Models\\User', 2, 'auth_token', '7dcf3772a21022dc353266f990e202f0ac79d39b5261e2a3e8fb8aebdcef1fb5', '[\"*\"]', '2026-09-01 00:29:59', NULL, '2026-08-31 23:30:17', '2026-09-01 00:29:59'),
(161, 'App\\Models\\User', 2, 'auth_token', '52d26e3b38953887e6468cfe4396c0a4a5611505bb21f965dc8f926af107c83b', '[\"*\"]', '2026-09-01 17:40:54', NULL, '2026-09-01 17:24:30', '2026-09-01 17:40:54'),
(162, 'App\\Models\\User', 2, 'auth_token', '10d59346bc2af0e1dd266fe5a06ce86631682e588cec4a04eeb97320a099ef6d', '[\"*\"]', '2026-09-02 00:58:19', NULL, '2026-09-01 18:26:52', '2026-09-02 00:58:19'),
(163, 'App\\Models\\User', 2, 'auth_token', '43aef4222b50ef9bca4bad6721e7dceef736f3aa3fb1f6565ab32742642114d9', '[\"*\"]', '2026-09-03 00:58:50', NULL, '2026-09-02 17:01:56', '2026-09-03 00:58:50'),
(164, 'App\\Models\\User', 2, 'auth_token', '4d163c1229759bee92e65f87a278719b08b9368ef3f81bd87a8ce2d9ebe9c807', '[\"*\"]', '2026-09-03 23:50:44', NULL, '2026-09-03 18:01:47', '2026-09-03 23:50:44'),
(165, 'App\\Models\\User', 2, 'auth_token', '104c7d5d093506198642b085a38d7ddfddf8f8dbf8859df8aee91f184180fede', '[\"*\"]', '2026-09-04 22:29:16', NULL, '2026-09-04 22:29:14', '2026-09-04 22:29:16'),
(166, 'App\\Models\\User', 2, 'auth_token', '15ba76c2509efcccca305cfdda2155bb71cb20bd897ae3d907dbc7991d2f7656', '[\"*\"]', '2026-09-06 01:11:17', NULL, '2026-09-05 21:32:34', '2026-09-06 01:11:17'),
(167, 'App\\Models\\User', 2, 'auth_token', 'f46ff3f31124e8f0611445fd879f55abb067b78ca88ccdfdfcb684cda02274f1', '[\"*\"]', '2026-09-08 00:54:00', NULL, '2026-09-08 00:50:49', '2026-09-08 00:54:00'),
(168, 'App\\Models\\User', 2, 'auth_token', 'e5b23b6f4f7a4eb9b18927792e404139ba2527acedab2dcb277fcb2d09104208', '[\"*\"]', '2026-09-08 18:55:12', NULL, '2026-09-08 16:53:11', '2026-09-08 18:55:12'),
(169, 'App\\Models\\User', 2, 'auth_token', 'd2400963d75733c813415b4718c26c0118ed19d1a5ebb0f23407ddb85b5dfe3b', '[\"*\"]', '2026-09-10 00:59:26', NULL, '2026-09-09 17:08:15', '2026-09-10 00:59:26'),
(170, 'App\\Models\\User', 2, 'auth_token', 'e73aebcc9efaa08def1a156bf44b6942ab5b943c90a58670da3bc342e984aa00', '[\"*\"]', '2026-09-11 23:51:18', NULL, '2026-09-11 23:49:07', '2026-09-11 23:51:18'),
(171, 'App\\Models\\User', 2, 'auth_token', 'f93f5b6e5090b7f23a01465ae27e32f8f1c23a96970aa96c41464af105de137f', '[\"*\"]', '2026-09-12 20:24:19', NULL, '2026-09-12 18:14:53', '2026-09-12 20:24:19'),
(172, 'App\\Models\\User', 2, 'auth_token', '458d1e567cf90876fd7491e2388d237842be41ef5b801e4263e4fb74aea2e074', '[\"*\"]', '2026-09-15 01:02:27', NULL, '2026-09-14 16:44:27', '2026-09-15 01:02:27'),
(173, 'App\\Models\\User', 2, 'auth_token', '6d9593aea67da2db9ead394a2b1bd0078913a9c3d049ec39c61ff763081580f5', '[\"*\"]', '2026-09-15 20:28:52', NULL, '2026-09-15 17:29:47', '2026-09-15 20:28:52'),
(174, 'App\\Models\\User', 2, 'auth_token', '889e44a6ef90dea21a43295feb1cf6b88c9325e54e371d543a5410a6a64b1e85', '[\"*\"]', '2026-09-17 22:15:03', NULL, '2026-09-17 22:14:51', '2026-09-17 22:15:03'),
(175, 'App\\Models\\User', 2, 'auth_token', 'b9dcbb554193629396dd10c9f43a18e1047ecd81df1027d0854c89349da8afff', '[\"*\"]', '2026-09-18 20:12:26', NULL, '2026-09-18 20:12:26', '2026-09-18 20:12:26'),
(176, 'App\\Models\\User', 2, 'auth_token', '2bf24e7f7c84c2099ab4a4bd5aa5199c5601e6be461f86a889ea370574b42ce7', '[\"*\"]', '2026-09-19 17:10:27', NULL, '2026-09-19 17:10:27', '2026-09-19 17:10:27'),
(177, 'App\\Models\\User', 2, 'auth_token', '0396f5a73486ffd94d11a815a1f0e9408fd46fb4607e9cf5d65a020893abeffa', '[\"*\"]', '2026-09-21 23:48:28', NULL, '2026-09-21 18:33:34', '2026-09-21 23:48:28'),
(178, 'App\\Models\\User', 2, 'auth_token', '0e9c5354e7c9e36b13cf2fa5b9c58378ba98090f73b408f9f314565b34c68119', '[\"*\"]', '2026-09-23 00:57:52', NULL, '2026-09-23 00:14:29', '2026-09-23 00:57:52'),
(179, 'App\\Models\\User', 2, 'auth_token', '01dcc9bddb0ceb2b72f17e820090d7d6c7bae9f0068e6afb75a31948783ae3bd', '[\"*\"]', '2026-09-24 00:44:13', NULL, '2026-09-24 00:41:35', '2026-09-24 00:44:13'),
(180, 'App\\Models\\User', 2, 'auth_token', '4bf5a76790256e21b114733610f3518a0bac2633110e1bea0ce92f5430bdb665', '[\"*\"]', '2026-09-25 00:57:59', NULL, '2026-09-24 16:31:53', '2026-09-25 00:57:59'),
(181, 'App\\Models\\User', 2, 'auth_token', '115a65320452cfbd86ef017f56ff7a8e5c9e35ffc0dc2419656f4dcafcc86cbe', '[\"*\"]', '2026-09-27 00:03:51', NULL, '2026-09-26 20:18:59', '2026-09-27 00:03:51'),
(182, 'App\\Models\\User', 2, 'auth_token', 'b1db99723b8f93cc4e17106fd42f5231784d6bc4072b691b2032e5243a11db96', '[\"*\"]', '2026-09-29 23:53:23', NULL, '2026-09-29 18:23:37', '2026-09-29 23:53:23'),
(183, 'App\\Models\\User', 2, 'auth_token', '70b1285517e24205d52554fa86845e63fc1200d37ed57f7edcb9d76e94bbb4a7', '[\"*\"]', '2026-09-30 00:00:11', NULL, '2026-09-29 23:54:00', '2026-09-30 00:00:11'),
(184, 'App\\Models\\User', 2, 'auth_token', '12a86645f55d849db99ac51eebe0eeecc46dc465639a634bc5c90bcace512fbb', '[\"*\"]', '2026-09-30 20:09:12', NULL, '2026-09-30 18:59:49', '2026-09-30 20:09:12'),
(185, 'App\\Models\\User', 2, 'auth_token', '137be83f2926d491d50ab024e9c11fa33656cb6ea99da0aca3a36b5aff8dbb50', '[\"*\"]', '2026-10-02 00:10:53', NULL, '2026-10-01 20:52:40', '2026-10-02 00:10:53'),
(186, 'App\\Models\\User', 2, 'auth_token', 'e0f0c01caa180a8567583621381c8f658d52de63ff267fb6efcd9bada29b93c0', '[\"*\"]', '2026-10-03 00:58:25', NULL, '2026-10-02 20:19:46', '2026-10-03 00:58:25'),
(187, 'App\\Models\\User', 2, 'auth_token', 'bcf3fca5f1d9a4902e35bcf52dc0ee99aeb7fef41c0d2d5193f5028b8aec387c', '[\"*\"]', '2026-10-05 21:14:49', NULL, '2026-10-05 21:09:53', '2026-10-05 21:14:49'),
(188, 'App\\Models\\User', 2, 'auth_token', 'f377b26131e64c7e0682967190a7cf210ec3230be01302a418ab8b5fdf6eda97', '[\"*\"]', '2026-10-07 00:04:18', NULL, '2026-10-06 23:42:14', '2026-10-07 00:04:18'),
(189, 'App\\Models\\User', 2, 'auth_token', '64bcf3e6bacbd403b2aab44c1f9537b1d683ac94bfc999faaa57498d249dc6b6', '[\"*\"]', '2026-10-07 01:02:02', NULL, '2026-10-07 00:43:56', '2026-10-07 01:02:02'),
(190, 'App\\Models\\User', 2, 'auth_token', '03b75b0194a4f26330b993ec3198ba8315d3dd71db1ec42aca7f41072a0813f9', '[\"*\"]', '2026-10-08 00:36:32', NULL, '2026-10-07 15:29:51', '2026-10-08 00:36:32'),
(191, 'App\\Models\\User', 2, 'auth_token', '6c2759403986d545468fdac77fd6000ea65a96a31c9eaa851356f913f17ce401', '[\"*\"]', '2026-10-09 01:00:05', NULL, '2026-10-08 16:37:57', '2026-10-09 01:00:05'),
(192, 'App\\Models\\User', 2, 'auth_token', '37a7725bbe0966c82c73e6d1d813eaef7324506c598bbdf7bb2be21d8ee5847e', '[\"*\"]', '2026-10-09 23:19:10', NULL, '2026-10-09 17:20:40', '2026-10-09 23:19:10'),
(193, 'App\\Models\\User', 2, 'auth_token', 'a738ce1a0b47faccbd91fb1dccba503edd9bec59113a7f209b92e6cf22827b31', '[\"*\"]', '2026-10-10 00:58:06', NULL, '2026-10-09 17:24:26', '2026-10-10 00:58:06'),
(194, 'App\\Models\\User', 2, 'auth_token', '3def7f8ae2a952e74225359f8102c5bb7343ccc6ffe8308d192dc20272d8ccee', '[\"*\"]', '2026-10-11 00:54:06', NULL, '2026-10-10 19:50:11', '2026-10-11 00:54:06'),
(195, 'App\\Models\\User', 2, 'auth_token', 'fb3d058bf5fe56077c39ba61a3903c21d82362f91caef8875fc6137576a826b0', '[\"*\"]', '2026-10-13 00:58:50', NULL, '2026-10-12 18:55:08', '2026-10-13 00:58:50'),
(196, 'App\\Models\\User', 2, 'auth_token', '7398e4c9305c3bd6ca584c5bcd2c0fc6fda6d5916b7870e4e1deded953a3057a', '[\"*\"]', '2026-10-18 00:08:45', NULL, '2026-10-17 19:57:37', '2026-10-18 00:08:45'),
(197, 'App\\Models\\User', 2, 'auth_token', '18b981a119c32150ba2d5b940fbf6fd3fca092daac0a918d1a38331590454c23', '[\"*\"]', '2026-10-19 17:01:53', NULL, '2026-10-19 17:00:30', '2026-10-19 17:01:53'),
(198, 'App\\Models\\User', 2, 'auth_token', '03a2d576ff336bcd915fae4487f68165097f6e7a9a4f2be09781c9ad62471797', '[\"*\"]', '2026-10-20 00:23:12', NULL, '2026-10-19 19:26:49', '2026-10-20 00:23:12'),
(199, 'App\\Models\\User', 2, 'auth_token', 'ffc82184c2f884fd44a359863d46a57c360f8b8ede7c2abb290993a0e99082bb', '[\"*\"]', '2026-10-21 00:38:05', NULL, '2026-10-21 00:05:18', '2026-10-21 00:38:05'),
(200, 'App\\Models\\User', 2, 'auth_token', 'f05e970e587df5fd932bf2a27e185a2e780240003ae9a331cfbad8882ec23aa0', '[\"*\"]', '2026-10-22 00:39:58', NULL, '2026-10-21 17:43:59', '2026-10-22 00:39:58'),
(201, 'App\\Models\\User', 2, 'auth_token', '80befcf530503c4347feffc1974b034ec15aac37ecd2f3facd610801a69ce801', '[\"*\"]', '2026-10-22 00:59:57', NULL, '2026-10-22 00:41:00', '2026-10-22 00:59:57'),
(202, 'App\\Models\\User', 2, 'auth_token', '2cc5dd81002de964253b8333558b7617daeee215e359b0b3bce703347893bea8', '[\"*\"]', '2026-10-22 18:34:51', NULL, '2026-10-22 16:50:48', '2026-10-22 18:34:51'),
(203, 'App\\Models\\User', 2, 'auth_token', '7d3ebe6a5c7ff2756b90273e8014e69f1818bad9737f7f9ef9c168efda6c7ff0', '[\"*\"]', '2026-10-23 20:14:57', NULL, '2026-10-23 19:06:03', '2026-10-23 20:14:57'),
(204, 'App\\Models\\User', 2, 'auth_token', 'ea7a7c1cf923850a4b4d3b77d6a909e529a99273c9707f968016b32991a03f7f', '[\"*\"]', '2026-10-26 20:04:24', NULL, '2026-10-26 20:04:18', '2026-10-26 20:04:24'),
(205, 'App\\Models\\User', 2, 'auth_token', 'ddf2e38764aee5384ed764e6f5c11c0c31f0c1d1235af5f7bc6146c0bb91aa17', '[\"*\"]', '2026-10-26 22:42:26', NULL, '2026-10-26 22:34:19', '2026-10-26 22:42:26'),
(206, 'App\\Models\\User', 2, 'auth_token', 'f1de43295b88e4746a7d79b384c08f7b442341625b85d2d55edc69560f65b7cf', '[\"*\"]', '2026-10-27 22:45:56', NULL, '2026-10-27 21:14:50', '2026-10-27 22:45:56'),
(207, 'App\\Models\\User', 2, 'auth_token', '1658611caa6974a4194ebc6a905ba0ba32184fbc55162364156b1f79787c1c23', '[\"*\"]', '2026-10-28 21:58:40', NULL, '2026-10-28 19:32:26', '2026-10-28 21:58:40'),
(208, 'App\\Models\\User', 2, 'auth_token', '1aab56e5875b38c977bd77ce5da438bddb0ca716cea2c837b5536eae1d45f523', '[\"*\"]', '2026-10-29 23:17:30', NULL, '2026-10-29 21:42:09', '2026-10-29 23:17:30'),
(209, 'App\\Models\\User', 2, 'auth_token', 'b8ce8286a7ce0011ea52e32c8adda6e802f7b8519f74a330e3f681a17be9f1f7', '[\"*\"]', '2026-10-31 21:32:50', NULL, '2026-10-31 17:11:54', '2026-10-31 21:32:50'),
(210, 'App\\Models\\User', 2, 'auth_token', '42a9fb53eb5b554c0f3336dfb30fde3ea45bb7b25a7ff6d0710f2660e0335101', '[\"*\"]', '2026-11-05 21:12:55', NULL, '2026-11-05 20:18:35', '2026-11-05 21:12:55'),
(211, 'App\\Models\\User', 2, 'auth_token', 'e30fc16da9336f2e5663088a5e7623b29dc8c03810bd79c149b63c9624af9bf6', '[\"*\"]', '2026-11-08 00:38:16', NULL, '2026-11-07 19:08:25', '2026-11-08 00:38:16'),
(212, 'App\\Models\\User', 2, 'auth_token', '231b0582dad1d9212c68895563301abd0142cf17226b6702ea191e7d53527fb4', '[\"*\"]', '2026-11-09 23:49:47', NULL, '2026-11-09 20:34:56', '2026-11-09 23:49:47'),
(213, 'App\\Models\\User', 2, 'auth_token', '68ee1157ad5d8e7c9f10f286985ee5129bd61c08cf3f9dcc361b0a4ef0b19870', '[\"*\"]', '2026-11-11 01:08:11', NULL, '2026-11-10 17:31:36', '2026-11-11 01:08:11'),
(214, 'App\\Models\\User', 2, 'auth_token', '1cc5c0f3fe99bdc138d3722f5bd4dac2676fff0f7a2b1d201a696473d331b372', '[\"*\"]', '2026-11-12 00:06:46', NULL, '2026-11-12 00:06:32', '2026-11-12 00:06:46'),
(215, 'App\\Models\\User', 2, 'auth_token', '0e1e919cb3191fefc25d8bc425217d6485b2d83177ead0eeb4e5e831f8f1d73c', '[\"*\"]', '2026-11-13 23:26:01', NULL, '2026-11-13 23:23:25', '2026-11-13 23:26:01'),
(216, 'App\\Models\\User', 2, 'auth_token', 'b0fe4bcfe5b8d88022019027f38eedc032265b375b49ab659ff099982e8c1057', '[\"*\"]', '2026-11-15 00:33:57', NULL, '2026-11-14 23:52:26', '2026-11-15 00:33:57'),
(217, 'App\\Models\\User', 2, 'auth_token', '9a818518f3da14adafc2e1fcfdedf0d517e5b108208a90b92a9f4fa05c5ac644', '[\"*\"]', '2026-11-15 19:14:22', NULL, '2026-11-15 19:12:52', '2026-11-15 19:14:22'),
(218, 'App\\Models\\User', 2, 'auth_token', '7ba51d1b29d5f0a143e9b97de198a6e9824bf50b0297f0b1ed9140167491d2f2', '[\"*\"]', '2026-11-16 22:52:41', NULL, '2026-11-16 17:39:33', '2026-11-16 22:52:41'),
(219, 'App\\Models\\User', 2, 'auth_token', 'dcc5e8bca27a93e7a9ebf84e252c6a698ae97282dd5fddab8801136dc4699164', '[\"*\"]', '2026-11-18 01:26:53', NULL, '2026-11-17 16:42:37', '2026-11-18 01:26:53'),
(220, 'App\\Models\\User', 2, 'auth_token', '2af55653a1eecc676b775140de083722a2d6d3664bbf20def8559bd00f2dd950', '[\"*\"]', '2026-11-19 01:20:10', NULL, '2026-11-18 19:50:25', '2026-11-19 01:20:10'),
(221, 'App\\Models\\User', 2, 'auth_token', '597a80ba77f47b684a620d69935735b5c2bbcc7483cda02a7b9e914707613424', '[\"*\"]', '2026-11-19 20:21:13', NULL, '2026-11-19 20:21:09', '2026-11-19 20:21:13'),
(222, 'App\\Models\\User', 2, 'auth_token', '407ba834f93dee56a36dc42a91fb9cbc9ca528d8570e16d95a57ff92b3f991f9', '[\"*\"]', '2026-11-20 21:24:45', NULL, '2026-11-20 21:23:42', '2026-11-20 21:24:45'),
(223, 'App\\Models\\User', 2, 'auth_token', '0ec64950b56dddbf15a068ca2046db4f7ee9106a4527005396236e8e7149d384', '[\"*\"]', '2026-11-21 18:27:16', NULL, '2026-11-21 18:23:56', '2026-11-21 18:27:16'),
(224, 'App\\Models\\User', 2, 'auth_token', '1453fbe4060d3c25accb4af4f7c38d999509a6ef303f655b2ed0d68f3c0295b2', '[\"*\"]', '2026-11-24 00:01:49', NULL, '2026-11-23 23:57:44', '2026-11-24 00:01:49'),
(225, 'App\\Models\\User', 2, 'auth_token', 'f5bed326c03575c53c275087e341c030235c3947ae2ea4f7731768042ddca358', '[\"*\"]', '2026-11-24 19:15:07', NULL, '2026-11-24 17:14:51', '2026-11-24 19:15:07'),
(226, 'App\\Models\\User', 2, 'auth_token', 'e42d5ac4f6b0d2a255e2d729fdf2a36dcf937e15f3b232063fcb0c76a8cfdb64', '[\"*\"]', '2026-12-02 00:37:16', NULL, '2026-11-24 17:25:23', '2026-12-02 00:37:16'),
(227, 'App\\Models\\User', 2, 'auth_token', '1adf8770032ceda42ebd1fdcaa986d3823fc5fc324e5d9b6d9ef9e39a28c2c45', '[\"*\"]', '2026-11-24 21:42:02', NULL, '2026-11-24 21:41:56', '2026-11-24 21:42:02'),
(228, 'App\\Models\\User', 2, 'auth_token', 'b6a9419e64c92d0c0f3656498d19edb96f9986439f962e16f02f023ab2ac7c7f', '[\"*\"]', '2026-11-25 18:32:26', NULL, '2026-11-25 18:25:44', '2026-11-25 18:32:26'),
(229, 'App\\Models\\User', 2, 'auth_token', '91fc76b23edb1794a54da3bcbc422706cf9173be3fcca8b5886e531c73aec4aa', '[\"*\"]', '2026-11-26 21:24:14', NULL, '2026-11-26 21:23:33', '2026-11-26 21:24:14'),
(230, 'App\\Models\\User', 2, 'auth_token', '17e1cefd44887570aa59a0c8c9bc29f20ad8a4dc3968750f42733a74da6b5c48', '[\"*\"]', '2026-11-29 00:15:13', NULL, '2026-11-28 23:04:14', '2026-11-29 00:15:13'),
(231, 'App\\Models\\User', 2, 'auth_token', 'c8c987b82e5a2f185636eae0dbaedb3b43ae5c521ba9b2fa5a99f4c156e259ab', '[\"*\"]', '2026-11-30 23:35:46', NULL, '2026-11-30 17:49:05', '2026-11-30 23:35:46'),
(232, 'App\\Models\\User', 2, 'auth_token', '6561ebae90ca44bfa169199e4b622f864e47483b40db7187341ab50d6ed85018', '[\"*\"]', '2026-12-02 00:54:47', NULL, '2026-12-01 17:14:33', '2026-12-02 00:54:47'),
(233, 'App\\Models\\User', 2, 'auth_token', 'b61209796944773c43a593b0663c274eac9b279b476374fe99f587e6387e1b15', '[\"*\"]', '2026-12-03 00:08:49', NULL, '2026-12-02 17:32:09', '2026-12-03 00:08:49'),
(234, 'App\\Models\\User', 2, 'auth_token', 'e13993a773ab4cf12e7fe26adfa7e5cd04b6b6b6c7a0161a6c7417226d3cfbee', '[\"*\"]', '2026-12-04 00:56:19', NULL, '2026-12-03 17:30:49', '2026-12-04 00:56:19'),
(235, 'App\\Models\\User', 2, 'auth_token', '43fc1e4c1720f16e45899fc1870347e0a81588afb78768de0597bf4ee3219f0c', '[\"*\"]', '2026-12-04 01:00:48', NULL, '2026-12-03 19:13:41', '2026-12-04 01:00:48'),
(236, 'App\\Models\\User', 2, 'auth_token', '88e0a42a1034565399d2ef63d29c0cdac363af554432d4ec8cfc0cf5527bc5ae', '[\"*\"]', '2026-12-04 18:07:17', NULL, '2026-12-04 17:04:58', '2026-12-04 18:07:17'),
(237, 'App\\Models\\User', 2, 'auth_token', '015ecada8344bfcfc70be1fcbdd158d94f91c57bd3339ee9c23b8f3c3cde8c22', '[\"*\"]', '2026-12-06 00:46:09', NULL, '2026-12-06 00:46:02', '2026-12-06 00:46:09'),
(238, 'App\\Models\\User', 2, 'auth_token', '59412a6a53e558624c8948861c737e0c93346b753c2eafa4326cc8387073c98e', '[\"*\"]', '2026-12-07 18:53:41', NULL, '2026-12-07 18:08:34', '2026-12-07 18:53:41'),
(239, 'App\\Models\\User', 2, 'auth_token', 'f0fde8e98899dba7ec5c88913da6f41f4ea102189c1301d6223a3f07cc017775', '[\"*\"]', '2026-12-07 23:58:32', NULL, '2026-12-07 22:56:30', '2026-12-07 23:58:32'),
(240, 'App\\Models\\User', 2, 'auth_token', 'b4ee82a2afc02656fc139a790ea19a2c0c8a43e4038eda5625746fb2fc37b302', '[\"*\"]', '2026-12-09 22:55:21', NULL, '2026-12-09 18:32:49', '2026-12-09 22:55:21'),
(241, 'App\\Models\\User', 2, 'auth_token', '5b68ba3c1d0673514c30248a3d4ec2b23615bfe0daac23ef8a1ebdbe15518b25', '[\"*\"]', '2026-12-11 23:39:53', NULL, '2026-12-11 23:37:49', '2026-12-11 23:39:53'),
(243, 'App\\Models\\User', 2, 'auth_token', '99a949358c9d759e58cbf61be9e9a92911b64abffbb549a27946a85b940026e8', '[\"*\"]', '2026-12-12 18:06:10', NULL, '2026-12-12 18:05:59', '2026-12-12 18:06:10'),
(245, 'App\\Models\\User', 2, 'auth_token', 'aa9ac566166e509c5a08eed1f3b2b99af2d8a0c6d99684a604695489c044f514', '[\"*\"]', '2026-12-12 22:58:58', NULL, '2026-12-12 22:26:59', '2026-12-12 22:58:58'),
(246, 'App\\Models\\User', 2, 'auth_token', 'af953810977e62c61cc6e32c519a2b34647965b6cc28c52b42551c04c02261ec', '[\"*\"]', '2026-12-14 18:40:45', NULL, '2026-12-14 18:21:15', '2026-12-14 18:40:45');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `repairs`
--

CREATE TABLE `repairs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `part_model` varchar(255) DEFAULT NULL,
  `supplier` varchar(255) DEFAULT NULL,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `type` enum('ORIGINAL','GENERICO') NOT NULL DEFAULT 'ORIGINAL',
  `created_by` varchar(255) DEFAULT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `warranty_days` int(11) NOT NULL DEFAULT 30,
  `is_completed` tinyint(1) NOT NULL DEFAULT 0,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `repairs`
--

INSERT INTO `repairs` (`id`, `order_id`, `description`, `part_model`, `supplier`, `quantity`, `type`, `created_by`, `cost`, `price`, `warranty_days`, `is_completed`, `completed_at`, `created_at`, `updated_at`) VALUES
(2, 2, 'MEMORIA 64GB', 'KINGSTON', 'DELUX', 1, 'ORIGINAL', 'Administrador', 150.00, NULL, 30, 0, NULL, '2026-03-14 23:07:33', '2026-03-14 23:07:33'),
(5, 15, 'Conector de bateria', NULL, 'MR PHONE', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 550.00, NULL, 30, 0, NULL, '2026-04-28 21:31:09', '2026-04-28 21:31:09'),
(6, 15, 'Bateria', 'Y9A', 'MR PHONE', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 300.00, NULL, 30, 0, NULL, '2026-04-28 21:31:20', '2026-04-28 21:31:20'),
(7, 15, 'Display', 'FRL-L23', 'MR PHONE', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 450.00, NULL, 30, 0, NULL, '2026-04-28 21:34:17', '2026-04-28 21:34:17'),
(8, 15, 'Servicio', NULL, 'DELUX', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 200.00, NULL, 30, 0, NULL, '2026-04-28 21:34:17', '2026-04-28 21:34:17'),
(9, 25, 'Display', 'OLED 12 LITE', 'MR PHONE', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 600.00, NULL, 30, 0, NULL, '2026-05-19 23:46:04', '2026-05-19 23:46:04'),
(10, 35, 'Display', 'G50', 'MR PHONE', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 220.00, NULL, 30, 0, NULL, '2026-05-25 20:53:57', '2026-05-25 20:53:57'),
(11, 39, 'USB 64GB KINGSTON', 'KINGSTON', 'DELUX COMPUTACION', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 200.00, NULL, 30, 0, NULL, '2026-06-02 22:44:34', '2026-06-02 22:44:34'),
(12, 41, 'Memoria Ram', 'SODIM', 'COMUNIDAD SERVILAPS', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 400.00, NULL, 30, 0, NULL, '2026-06-05 20:30:33', '2026-06-05 20:30:33'),
(17, 38, 'ALMOHADILLAS', 'BROTHER T510W', 'FRANKTONER', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 400.00, NULL, 30, 0, NULL, '2026-06-07 00:53:03', '2026-06-07 00:53:03'),
(19, 46, 'BISEL', NULL, 'MERCADO LIBRE', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 600.00, NULL, 30, 0, NULL, '2026-06-10 00:16:52', '2026-06-10 00:16:52'),
(20, 48, 'BATERIA ASUS E410', 'E410', 'MERCADO LIBRE', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 600.00, NULL, 30, 0, NULL, '2026-06-23 21:00:46', '2026-06-23 21:00:46'),
(21, 50, 'Disco SSD 1TB', 'Sandisk', 'Delux computación', 1, 'ORIGINAL', 'Administrador', 1200.00, NULL, 30, 0, NULL, '2026-06-25 18:20:29', '2026-06-25 18:20:29'),
(22, 54, 'BATERIA', 'BATERIA MOTOG7PLUS', 'IREFACCIONES', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 190.00, NULL, 30, 0, NULL, '2026-07-07 00:37:35', '2026-07-07 00:37:35'),
(23, 54, 'DISPLAY', 'DISPLAY MOTOG7PLUS', 'MR PHONE', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 210.00, NULL, 30, 0, NULL, '2026-07-07 00:38:48', '2026-07-07 00:38:48'),
(24, 54, 'HOME', 'HOME MOTOROLAG7PLUS', 'MR PHONE', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 100.00, NULL, 30, 0, NULL, '2026-07-07 00:39:18', '2026-07-07 00:39:18'),
(25, 61, 'DISPLAY', 'POCO C40', 'REFACION I', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 220.00, NULL, 30, 0, NULL, '2026-07-27 16:38:26', '2026-07-27 16:38:26'),
(26, 62, 'Unidad de estado sólido', '1tb', 'Delux computación', 1, 'ORIGINAL', 'Administrador', 1200.00, NULL, 30, 0, NULL, '2026-07-30 20:26:09', '2026-07-30 20:26:09'),
(27, 77, 'INV - UNIDAD SSD 1TB X400 SANDISK SATA 2.5 SD8SB8U-1T00-2000 SEM', 'SSD SATA 1TB', 'DELUX COMPUTACION', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 600.00, NULL, 30, 0, NULL, '2026-09-03 18:03:04', '2026-09-03 18:03:04'),
(28, 79, 'Display Galaxy A05', 'A05', 'Refacciones móviles', 1, 'ORIGINAL', 'Administrador', 440.00, NULL, 30, 0, NULL, '2026-09-09 17:04:58', '2026-09-09 17:04:58'),
(29, 70, 'CAMBIO DE DISPLAY', NULL, NULL, 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 650.00, NULL, 30, 0, NULL, '2026-09-26 20:25:20', '2026-09-26 20:25:20'),
(30, 36, 'SERVICIO DE REPARACION', NULL, NULL, 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 850.00, NULL, 30, 0, NULL, '2026-09-29 19:22:10', '2026-09-29 19:22:10'),
(31, 71, 'TARJETA LOGICA QUALCOMM', NULL, NULL, 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 500.00, NULL, 30, 0, NULL, '2026-10-05 21:10:31', '2026-10-05 21:10:31'),
(32, 83, 'INV - UNIDAD SSD 480GB ADATA SU630 SATA III 2.5 (ASU630SS-480GQ-R) UNIDAD DE ESTADO SOLIDO', 'ADATA', 'DELUX COMPUTACION', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 1450.00, NULL, 30, 0, NULL, '2026-10-07 21:52:15', '2026-10-07 21:52:15'),
(33, 104, 'Tiras LED', '32H5G', 'IREFACCIONES', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 650.00, NULL, 30, 0, NULL, '2026-12-04 00:06:12', '2026-12-04 00:06:12'),
(34, 70, 'Marco completo', 'apple', 'IREFACCIONES', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 1500.00, NULL, 30, 0, NULL, '2026-12-04 00:21:00', '2026-12-04 00:21:00'),
(35, 105, 'DISPLAY', 'G8PLUS', 'IREFACCIONES', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 350.00, NULL, 30, 0, NULL, '2026-12-04 00:25:13', '2026-12-04 00:25:13'),
(36, 100, 'INV - ALCOHOL ISOPROPILICO 1 LITRO', NULL, 'DELUX COMPUTACION', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 150.00, NULL, 30, 0, NULL, '2026-12-04 18:04:23', '2026-12-04 18:04:23'),
(37, 100, 'INV - BOTELLA DE TINTA BROTHER AMARILLO BT 5001Y', NULL, 'DELUX COMPUTACION', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 220.00, NULL, 30, 0, NULL, '2026-12-04 18:04:52', '2026-12-04 18:04:52'),
(38, 105, 'BATERIA', 'MOTO G8 PLUS', 'FIXOEM', 1, 'ORIGINAL', 'Mario Alexis Vazquez Peralta', 200.00, NULL, 30, 0, NULL, '2026-12-12 17:52:06', '2026-12-12 17:52:06');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'ADMIN', 'Acceso total al sistema', '2026-03-02 22:00:54', '2026-03-02 22:00:54'),
(2, 'TECNICO', 'Puede crear órdenes, cerrarlas y agregar notas', '2026-03-02 22:00:54', '2026-03-02 22:00:54'),
(3, 'VENTAS', 'Solo puede crear órdenes y ver el progreso', '2026-03-02 22:00:54', '2026-03-02 22:00:54');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `statuses`
--

CREATE TABLE `statuses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `color` varchar(255) DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `statuses`
--

INSERT INTO `statuses` (`id`, `code`, `name`, `color`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'ABIERTO', 'Abierto', '#3b82f6', 1, '2026-03-14 00:53:41', '2026-03-14 00:53:41'),
(2, 'EN PROCESO', 'En Proceso', '#f59e0b', 2, '2026-03-14 00:56:15', '2026-03-14 19:38:55'),
(3, 'TERMINADO', 'Terminado', '#8b5cf6', 3, '2026-03-14 00:56:30', '2026-03-14 19:39:06'),
(4, 'CANCELADO', 'Cancelado', '#ef4444', 4, '2026-03-14 22:58:21', '2026-03-14 22:58:21'),
(5, 'ENTREGADO', 'Entregado', '#10b981', 5, '2026-05-29 17:36:10', '2026-05-29 17:36:18');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_login` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `email`, `phone`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role_id`, `is_active`, `last_login`) VALUES
(1, 'Administrador', 'admin', 'admin@soporte.com', NULL, NULL, '$2y$12$.U40Xx.kSUNWmwpzKUus2.4aq8IdwGAQjT5vCMaFxU.87D7gAdQMq', NULL, '2026-03-02 22:01:01', '2026-04-04 22:56:47', 1, 1, '2026-04-04 22:56:47'),
(2, 'Mario Alexis Vazquez Peralta', 'Mario_Alexis', 'ma.vazquezperalta@gmail.com', '2331343478', NULL, '$2y$12$9WdHhwPu5SYByVncBG0t3OMeagY5uIcTrfNHZwsViEhRiGOL2KSdS', NULL, '2026-03-16 19:24:59', '2026-12-14 18:21:15', 1, 1, '2026-12-14 18:21:15'),
(3, 'Juan bernardo', 'juan_bernardo', 'juanbernardoamadorgonzalez@gmail.com', '2225070410', NULL, '$2y$12$9frCxXeIcJnCBmwqRjyDtOpl0te7nsb2d7vypgqZ8bYmdefaQcLeu', NULL, '2026-03-20 19:03:04', '2026-03-20 22:07:48', 1, 1, '2026-03-20 22:07:48');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_name_device_type_id_unique` (`name`,`device_type_id`),
  ADD KEY `brands_device_type_id_foreign` (`device_type_id`);

--
-- Indices de la tabla `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indices de la tabla `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indices de la tabla `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `customers_phone_email_unique` (`phone`,`email`),
  ADD KEY `customers_phone_index` (`phone`),
  ADD KEY `customers_email_index` (`email`);

--
-- Indices de la tabla `deliveries`
--
ALTER TABLE `deliveries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `deliveries_order_id_foreign` (`order_id`);

--
-- Indices de la tabla `devices`
--
ALTER TABLE `devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `devices_serial_number_unique` (`serial_number`),
  ADD KEY `devices_device_type_id_foreign` (`device_type_id`),
  ADD KEY `devices_brand_id_foreign` (`brand_id`),
  ADD KEY `devices_serial_number_index` (`serial_number`);

--
-- Indices de la tabla `device_types`
--
ALTER TABLE `device_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `device_types_name_unique` (`name`);

--
-- Indices de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indices de la tabla `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indices de la tabla `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_folio_unique` (`folio`),
  ADD KEY `orders_device_id_foreign` (`device_id`),
  ADD KEY `orders_folio_index` (`folio`),
  ADD KEY `orders_customer_id_index` (`customer_id`),
  ADD KEY `orders_status_id_index` (`status_id`),
  ADD KEY `orders_created_at_index` (`created_at`);

--
-- Indices de la tabla `order_notes`
--
ALTER TABLE `order_notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_notes_order_id_foreign` (`order_id`);

--
-- Indices de la tabla `order_status_history`
--
ALTER TABLE `order_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_status_history_order_id_foreign` (`order_id`),
  ADD KEY `order_status_history_status_id_foreign` (`status_id`);

--
-- Indices de la tabla `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indices de la tabla `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_order_id_foreign` (`order_id`);

--
-- Indices de la tabla `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indices de la tabla `repairs`
--
ALTER TABLE `repairs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `repairs_order_id_foreign` (`order_id`);

--
-- Indices de la tabla `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_unique` (`name`);

--
-- Indices de la tabla `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indices de la tabla `statuses`
--
ALTER TABLE `statuses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `statuses_code_unique` (`code`);

--
-- Indices de la tabla `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `brands`
--
ALTER TABLE `brands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT de la tabla `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT de la tabla `deliveries`
--
ALTER TABLE `deliveries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=109;

--
-- AUTO_INCREMENT de la tabla `devices`
--
ALTER TABLE `devices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT de la tabla `device_types`
--
ALTER TABLE `device_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT de la tabla `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=107;

--
-- AUTO_INCREMENT de la tabla `order_notes`
--
ALTER TABLE `order_notes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=612;

--
-- AUTO_INCREMENT de la tabla `order_status_history`
--
ALTER TABLE `order_status_history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=322;

--
-- AUTO_INCREMENT de la tabla `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=109;

--
-- AUTO_INCREMENT de la tabla `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=247;

--
-- AUTO_INCREMENT de la tabla `repairs`
--
ALTER TABLE `repairs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT de la tabla `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `statuses`
--
ALTER TABLE `statuses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `brands`
--
ALTER TABLE `brands`
  ADD CONSTRAINT `brands_device_type_id_foreign` FOREIGN KEY (`device_type_id`) REFERENCES `device_types` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `deliveries`
--
ALTER TABLE `deliveries`
  ADD CONSTRAINT `deliveries_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `devices`
--
ALTER TABLE `devices`
  ADD CONSTRAINT `devices_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`),
  ADD CONSTRAINT `devices_device_type_id_foreign` FOREIGN KEY (`device_type_id`) REFERENCES `device_types` (`id`);

--
-- Filtros para la tabla `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`),
  ADD CONSTRAINT `orders_device_id_foreign` FOREIGN KEY (`device_id`) REFERENCES `devices` (`id`),
  ADD CONSTRAINT `orders_status_id_foreign` FOREIGN KEY (`status_id`) REFERENCES `statuses` (`id`);

--
-- Filtros para la tabla `order_notes`
--
ALTER TABLE `order_notes`
  ADD CONSTRAINT `order_notes_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `order_status_history`
--
ALTER TABLE `order_status_history`
  ADD CONSTRAINT `order_status_history_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_status_history_status_id_foreign` FOREIGN KEY (`status_id`) REFERENCES `statuses` (`id`);

--
-- Filtros para la tabla `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `repairs`
--
ALTER TABLE `repairs`
  ADD CONSTRAINT `repairs_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Filtros para la tabla `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
