-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 23, 2025 at 10:16 AM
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
-- Database: `school_db`
--

-- --------------------------------------------------------

--
-- Structure for view `school_dbvw`
--

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `school_dbvw`  AS SELECT `s`.`student_id` AS `student_id`, `s`.`name` AS `name`, `s`.`age` AS `age`, `s`.`grade` AS `grade`, `s`.`email` AS `email`, `a`.`street` AS `street`, `a`.`city` AS `city`, `a`.`state` AS `state`, `a`.`pincode` AS `pincode`, `att`.`total_classes` AS `total_classes`, `att`.`attended_classes` AS `attended_classes`, `att`.`percentage` AS `attendance_percentage`, `m`.`math` AS `math`, `m`.`science` AS `science`, `m`.`english` AS `english`, `m`.`history` AS `history`, `m`.`computer` AS `computer`, `m`.`total` AS `total_marks`, `m`.`percentage` AS `marks_percentage` FROM (((`students` `s` join `student_address` `a` on(`s`.`student_id` = `a`.`student_id`)) join `student_attendance` `att` on(`s`.`student_id` = `att`.`student_id`)) join `student_marks` `m` on(`s`.`student_id` = `m`.`student_id`)) ;

--
-- VIEW `school_dbvw`
-- Data: None
--

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
