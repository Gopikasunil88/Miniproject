-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 02, 2025 at 05:14 AM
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
-- Database: `blog_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `first_name`, `last_name`, `username`, `password`) VALUES
(1, 'Elias', 'A', 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `id` int(11) NOT NULL,
  `category` varchar(127) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`id`, `category`) VALUES
(1, 'Academic & Study Tips'),
(4, 'College admissions and Scholarships'),
(5, 'Campus Life and Student Experience'),
(6, 'Career and Interships'),
(10, 'College News and Events'),
(11, 'Social and Cultural Topics');

-- --------------------------------------------------------

--
-- Table structure for table `comment`
--

CREATE TABLE `comment` (
  `comment_id` int(11) NOT NULL,
  `comment` varchar(255) NOT NULL,
  `user_id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `crated_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `comment`
--

INSERT INTO `comment` (`comment_id`, `comment`, `user_id`, `post_id`, `crated_at`) VALUES
(31, 'Good', 13, 31, '2025-03-29 11:00:35'),
(32, 'good', 17, 31, '2025-03-29 14:26:31');

-- --------------------------------------------------------

--
-- Table structure for table `post`
--

CREATE TABLE `post` (
  `post_id` int(11) NOT NULL,
  `post_title` varchar(127) NOT NULL,
  `post_text` text NOT NULL,
  `category` int(11) NOT NULL,
  `cover_url` varchar(255) NOT NULL DEFAULT 'default.jpg',
  `crated_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post`
--

INSERT INTO `post` (`post_id`, `post_title`, `post_text`, `category`, `cover_url`, `crated_at`) VALUES
(25, 'Kshithi', 'Art is a diverse range of human activity and its resulting product that involves creative or imaginative talent generally expressive of technical proficiency, beauty, emotional power, or conceptual ideas.', 10, 'COVER-67d292032c8db7.93709077.jpeg', '2025-03-13 13:36:27'),
(26, 'International Day of Women and Girls in Science', 'International Day of Women and Girls in Science The Postgraduate Department of Chemistry, Vimala College, Thrissur, invites you to a special event on \"Closing the Gender Gap in Science: Accelerating Action.\" Speaker: Dr. Jiya Jose, Assistant Professor, Rajagiri College of Social Sciences, Cochin ', 10, 'COVER-67d293a18e7797.66747262.jpg', '2025-03-13 13:43:21'),
(27, 'Mesmer 2025: A Spectacle of Creativity and Fashion', 'Mesmer 2025 is the grand culmination of the creative journey undertaken by the third-year students of B.Sc. Textiles and Fashion Technology at Vimala College. This much-anticipated fashion show serves as the final presentation for these budding designers, offering them a prestigious platform to unveil their meticulously crafted garments, each inspired by a unique and thought-provoking theme. Through this event, the students transform their academic learning into a captivating visual spectacle, showcasing their innovative designs and artistic flair. ', 10, 'COVER-67d29511dcb064.45253432.jpeg', '2025-03-13 13:49:29'),
(28, 'Thaandavam - Fine Arts Fest 2024-25', 'Vimala College (Autonomous), Thrissur, proudly presents \"Thaandavam,\" the Fine Arts Fest 2024-25, organized by the College Union and Fine Arts Committee. The festival will be inaugurated by renowned actor and television personality, Govind Padmasoorya, on 09-01-2025. Join us in the college auditorium at 9:30 AM for a vibrant celebration of art, culture and creativity.', 10, 'COVER-67d29589883fe7.73584150.jpeg', '2025-03-13 13:51:29'),
(29, 'Extravaganza', 'compSport pertains to any form of physical activity or game, often etitive and organized, that aims to use, maintain, or improve physical ability and skills while casesproviding enjoyment to participants and, in som, entertainment to spectators', 1, 'COVER-67d296bb060261.71818794.jpg', '2025-03-13 13:56:35'),
(31, 'IGNITE 2K25', 'The Postgraduate Department of Commerce and Research of Vimala College (Autonomous), Thrissur is hosting the Management Fest Ignite 2k25 - Business Track on December 17, 2024. The event, organised by the college\'s Postgraduate Department of Commerce, will feature various events such as a business quiz, HR game, skill quest, corporate walk, group dance, photography competition, and ad reel-making competition. The event will take place in five venues and will be attended by Ms Aiswarya Nandilath, the chief guest. The event is aimed at fostering creativity and teamwork.', 10, 'COVER-67e783d9583d74.92398497.jpg', '2025-03-29 10:53:37'),
(32, 'Career Options and Growth', 'Vimala College (Autonomous), Thrissur, in association with LIC of India, Thrissur Division, invites you to a seminar on \"Career Options and Growth through LIC\". Learn from industry experts, Smt. A.G. Geetha, Chief Manager, and Sri. Wilson George, Manager (Sales), about the diverse career paths and growth opportunities within LIC. The seminar will be held on December 12, 2024, at 10:30 AM in Marian Hall.\r\n  ', 6, 'COVER-67eca890a2ae57.55305675.png', '2025-04-02 08:31:36'),
(33, 'College Experience', 'The college experience is different for everyone, but it’s usually a mix of academic challenges, personal growth, and social exploration.', 5, 'COVER-67eca928c8d1e3.48167441.jpg', '2025-04-02 08:34:08'),
(34, 'College Admission', 'College admission is the process of applying and being accepted into a college or university. It typically involves submitting academic records, standardized test scores, essays, recommendation letters, and other materials.', 4, 'COVER-67eca994372360.31133183.png', '2025-04-02 08:35:56'),
(35, 'Association Day', 'Inaugural Ceremony of Silver Jubilee Celebrations & Association Day 2024', 11, 'COVER-67ecab34438c49.28556934.jpeg', '2025-04-02 08:42:52');

-- --------------------------------------------------------

--
-- Table structure for table `post_like`
--

CREATE TABLE `post_like` (
  `like_id` int(11) NOT NULL,
  `liked_by` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `liked_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post_like`
--

INSERT INTO `post_like` (`like_id`, `liked_by`, `post_id`, `liked_at`) VALUES
(75, 11, 29, '2025-03-19 14:40:41'),
(77, 13, 31, '2025-03-29 11:00:24'),
(78, 13, 28, '2025-03-29 11:01:21'),
(79, 16, 31, '2025-03-29 13:48:36'),
(80, 17, 31, '2025-03-29 14:26:17');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `fname` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `fname`, `username`, `password`) VALUES
(13, 'Apsara P A', 'S-278-23', '$2y$10$9.iQoBeLcMsxLaqg3gcHw.10lF0bSdtR9KGn6y/KRKAZMpzvJQBx.'),
(14, 'Gopika Sunil', 'S-113-23', '$2y$10$aO6nAYiaQRIwXd/nPJ.qcuNlQv0ovTUiRmfLwvJsv6wbypIi/zNZq'),
(15, 'Anjana K S', 'S-212-23', '$2y$10$6OgRZKtqO4v/4qAnmvvhIOqdE.tUNmR51ngZGwoQvv5Ln/i0S/YEW'),
(16, 'Navya K S', 'S-069-23', '$2y$10$rE1.sKE0ZETaDPH8HUNj1e1n.sWDbBGaVoXmC0mMf5x6RyFO.dyIC'),
(17, 'Navya ks', 'Navya', '$2y$10$iKgZU/dnfa8AeceS/0UT5e6Qt73qgqnLAPNO4FJHP8u8ClMTMljSe');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comment`
--
ALTER TABLE `comment`
  ADD PRIMARY KEY (`comment_id`);

--
-- Indexes for table `post`
--
ALTER TABLE `post`
  ADD PRIMARY KEY (`post_id`);

--
-- Indexes for table `post_like`
--
ALTER TABLE `post_like`
  ADD PRIMARY KEY (`like_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `comment`
--
ALTER TABLE `comment`
  MODIFY `comment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `post`
--
ALTER TABLE `post`
  MODIFY `post_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `post_like`
--
ALTER TABLE `post_like`
  MODIFY `like_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
