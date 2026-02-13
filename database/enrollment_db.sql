-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 27, 2024 at 03:01 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `enrollment_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `enrollment`
--

CREATE TABLE `enrollment` (
  `id` int(30) NOT NULL,
  `student_id` int(30) NOT NULL,
  `school_year` int(30) NOT NULL,
  `level_section_id` int(30) NOT NULL,
  `faculty_id` int(30) NOT NULL,
  `status` tinyint(30) NOT NULL DEFAULT 1 COMMENT '0 = inactive , 1 = Active',
  `date_updated` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enrollment`
--

INSERT INTO `enrollment` (`id`, `student_id`, `school_year`, `level_section_id`, `faculty_id`, `status`, `date_updated`) VALUES
(2, 8, 2, 1, 1, 1, '2020-09-11 15:45:50'),
(3, 9, 2, 1, 1, 1, '2024-05-17 09:33:30'),
(4, 10, 1, 1, 1, 0, '2024-05-27 08:10:41'),
(5, 11, 1, 1, 1, 0, '2024-05-27 08:39:57'),
(6, 12, 1, 1, 1, 0, '2024-05-27 08:39:58'),
(7, 13, 1, 1, 1, 0, '2024-05-27 08:39:55'),
(8, 14, 1, 1, 1, 0, '2024-05-27 08:40:00'),
(9, 15, 1, 1, 1, 0, '2024-05-27 08:44:24'),
(10, 16, 1, 1, 1, 0, '2024-05-27 08:57:51'),
(11, 17, 1, 1, 1, 1, '2024-05-27 08:44:14'),
(12, 18, 1, 1, 1, 1, '2024-05-27 08:57:44');

-- --------------------------------------------------------

--
-- Table structure for table `faculty`
--

CREATE TABLE `faculty` (
  `id` int(30) NOT NULL,
  `firstname` varchar(50) NOT NULL,
  `middlename` varchar(50) NOT NULL,
  `lastname` varchar(50) NOT NULL,
  `level_section_id` int(30) NOT NULL,
  `user_id` int(30) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '0 = Inactive , 1 = Active',
  `date_updated` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faculty`
--

INSERT INTO `faculty` (`id`, `firstname`, `middlename`, `lastname`, `level_section_id`, `user_id`, `status`, `date_updated`) VALUES
(1, 'toting', 'okay', 'payts', 1, 4, 1, '2024-05-15 22:24:07');

-- --------------------------------------------------------

--
-- Table structure for table `last_school`
--

CREATE TABLE `last_school` (
  `id` int(30) NOT NULL,
  `last_school` text NOT NULL,
  `last_address` text NOT NULL,
  `enrollment_id` int(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `last_school`
--

INSERT INTO `last_school` (`id`, `last_school`, `last_address`, `enrollment_id`) VALUES
(1, 'Maltana', 'Maltana, Tampakan, South Cotabato', 2),
(2, 'dhs', 'dhs', 3),
(3, 'ffghgfh', 'gdfgfgf', 4),
(4, 'fghjkl', 'adsfghjk', 5),
(5, 'fghjkl', 'adsfghjk', 6),
(6, 'fghjkl', 'adsfghjk', 7),
(7, 'fghjkl', 'adsfghjk', 8),
(8, 'fghjkl', 'adsfghjk', 9),
(9, 'ffghgfh', 'Cebuano, Tupi, South Cotabato', 10),
(10, 'gfhgfhgf', 'hgfhgfhfgh', 11),
(11, 'ffghgfh', 'dsdsdsd', 12);

-- --------------------------------------------------------

--
-- Table structure for table `level_section`
--

CREATE TABLE `level_section` (
  `id` int(30) NOT NULL,
  `level` varchar(20) NOT NULL,
  `section` varchar(50) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '0 = Inactive , 1 = Active',
  `date_updated` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `level_section`
--

INSERT INTO `level_section` (`id`, `level`, `section`, `status`, `date_updated`) VALUES
(1, 'Grade 7', 'A', 1, '2024-05-15 22:24:49'),
(2, 'Grade 8', 'B', 1, '2024-05-15 22:24:57'),
(3, 'Grade 9', 'C', 1, '2024-05-15 22:25:02'),
(4, 'Grade 10', 'D', 1, '2024-05-15 22:25:11'),
(6, 'Grade 11', 'E', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `school_year`
--

CREATE TABLE `school_year` (
  `id` int(30) NOT NULL,
  `school_year` varchar(100) NOT NULL,
  `is_on` tinyint(1) DEFAULT 1,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '0 = Inactive, 1 = Active',
  `date_updated` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `school_year`
--

INSERT INTO `school_year` (`id`, `school_year`, `is_on`, `status`, `date_updated`) VALUES
(1, 'SY 2022-2023', 1, 1, '2024-05-27 08:08:43'),
(2, 'SY 2023-2024', 0, 1, '2024-05-27 08:00:26'),
(3, 'SY 2021-2022', 0, 1, '2024-05-27 08:08:43'),
(4, 'SY 2020-2021', 0, 1, '2024-05-15 22:23:42');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(30) NOT NULL,
  `name` varchar(250) NOT NULL,
  `address` text NOT NULL,
  `img_path` text NOT NULL,
  `date_updated` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `name`, `address`, `img_path`, `date_updated`) VALUES
(1, 'Cebuano Enrollment System', 'Cebuano, Tupi, South Cotabato', '1715783160_logo.jpg', '2024-05-15 22:26:35');

-- --------------------------------------------------------

--
-- Table structure for table `student_list`
--

CREATE TABLE `student_list` (
  `id` int(30) NOT NULL,
  `student_code` varchar(50) NOT NULL,
  `firstname` varchar(50) NOT NULL,
  `middlename` varchar(50) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `gender` varchar(20) NOT NULL,
  `dob` date NOT NULL,
  `address` text NOT NULL,
  `student_email` varchar(200) NOT NULL,
  `parents` varchar(100) NOT NULL,
  `contact` int(11) NOT NULL,
  `cp_address` text NOT NULL,
  `type` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1= new , 2 =regular,3=transferee , 4= returnee',
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '0 = inactive , 1= active',
  `date_created` date NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_list`
--

INSERT INTO `student_list` (`id`, `student_code`, `firstname`, `middlename`, `lastname`, `gender`, `dob`, `address`, `student_email`, `parents`, `contact`, `cp_address`, `type`, `status`, `date_created`, `date_updated`) VALUES
(8, '2020-00001\n', 'Toting', 'Earl', 'Christian', 'male', '2005-06-28', 'Bitan-ag', '', '', 0, '', 1, 1, '2020-09-11', '2024-05-15 22:28:04'),
(9, '2024-00001\n', 'okay', 'payts', 'ahh', 'male', '2024-05-24', 'bitan-ag', 'ejdhsjdhs@gmail.com', 'okay haha', 2147483647, '', 1, 1, '2024-05-17', '2024-05-17 09:33:30'),
(10, '2024-00002\n', 'eddsdds', 'dsds', 'dsdsd', 'male', '2024-05-21', 'fdgfhjklj', 'erfdfsfsss', 'fgjhk.', 41451156, '', 1, 1, '2024-05-27', '2024-05-27 08:10:27'),
(11, '2024-00003\n', 'dfhjhkgh', 'gfhjkl', 'hjkl', 'female', '2015-06-11', 'fghjk', '', 'fgfhjkl', 44164646, '', 1, 1, '2024-05-27', '2024-05-27 08:37:59'),
(12, '2024-00004\n', 'dfhjhkgh', 'gfhjkl', 'hjkl', 'female', '2015-06-11', 'fghjk', '', 'fgfhjkl', 44164646, '', 1, 1, '2024-05-27', '2024-05-27 08:38:04'),
(13, '2024-00005\n', 'dfhjhkgh', 'gfhjkl', 'hjkl', 'female', '2015-06-11', 'fghjk', '', 'fgfhjkl', 0, '', 1, 1, '2024-05-27', '2024-05-27 08:38:37'),
(14, '2024-00006\n', 'dfhjhkgh', 'gfhjkl', 'hjkl', 'female', '2015-06-11', 'fghjk', '', 'fgfhjkl', 44164646, '', 1, 1, '2024-05-27', '2024-05-27 08:39:42'),
(15, '2024-00007\n', 'dfhjhkgh', 'gfhjkl', 'hjkl', 'female', '2015-06-11', 'fghjk', '', 'fgfhjkl', 567890, '', 1, 1, '2024-05-27', '2024-05-27 08:39:47'),
(16, '2024-00008\n', 'fdhgj', 'hfhfhgf', 'fghfghfgh', 'male', '2024-05-02', 'Cebuano National High School', 'hhfhhfhfdd', 'fgjhk', 12891011, '', 1, 1, '2024-05-27', '2024-05-27 08:40:33'),
(17, '2024-00009\n', 'ddsdgff', 'hgfghdsf', 'dfgdgdfg', 'male', '2024-05-04', 'dsgfhfgh', 'dsdsdsdsdsdsd', 'ddfhggjg', 45766, '', 1, 1, '2024-05-27', '2024-05-27 08:44:14'),
(18, '2024-00010\n', 'dsdsd', 'dsdsdsdsd', 'fdfdee', 'male', '0000-00-00', '54545454', 'eedksdjsd@gmail', 'dsdsdsdsd', 4565656, '', 1, 1, '2024-05-27', '2024-05-27 08:57:44');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(30) NOT NULL,
  `name` varchar(150) NOT NULL,
  `user_type` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1 = admin',
  `username` varchar(25) NOT NULL,
  `password` varchar(25) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT ' 0 = incative , 1 = active',
  `date_updated` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `user_type`, `username`, `password`, `status`, `date_updated`) VALUES
(1, 'Administrator', 1, 'admin', 'admin123', 1, '2020-09-08 16:42:28'),
(4, 'toting okay payts', 2, 'toting', 'toting123', 1, '2024-05-15 22:24:07');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `enrollment`
--
ALTER TABLE `enrollment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `faculty`
--
ALTER TABLE `faculty`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `last_school`
--
ALTER TABLE `last_school`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `level_section`
--
ALTER TABLE `level_section`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `school_year`
--
ALTER TABLE `school_year`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `student_list`
--
ALTER TABLE `student_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `enrollment`
--
ALTER TABLE `enrollment`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `faculty`
--
ALTER TABLE `faculty`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `last_school`
--
ALTER TABLE `last_school`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `level_section`
--
ALTER TABLE `level_section`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `school_year`
--
ALTER TABLE `school_year`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `student_list`
--
ALTER TABLE `student_list`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(30) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
