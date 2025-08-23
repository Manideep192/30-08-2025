-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 23, 2025 at 10:17 AM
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
-- Stand-in structure for view `school_dbvw`
-- (See below for the actual view)
--
CREATE TABLE `school_dbvw` (
`student_id` int(11)
,`name` varchar(50)
,`age` int(11)
,`grade` varchar(10)
,`email` varchar(100)
,`street` varchar(100)
,`city` varchar(50)
,`state` varchar(50)
,`pincode` varchar(10)
,`total_classes` int(11)
,`attended_classes` int(11)
,`attendance_percentage` decimal(5,2)
,`math` int(11)
,`science` int(11)
,`english` int(11)
,`history` int(11)
,`computer` int(11)
,`total_marks` int(11)
,`marks_percentage` decimal(5,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `student_id` int(11) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `grade` varchar(10) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`student_id`, `name`, `age`, `grade`, `email`) VALUES
(1, 'Amit Sharma', 15, '10th', 'amit.sharma@example.com'),
(2, 'Priya Verma', 14, '9th', 'priya.verma@example.com'),
(3, 'Rahul Mehta', 16, '11th', 'rahul.mehta@example.com'),
(4, 'Sneha Reddy', 13, '8th', 'sneha.reddy@example.com'),
(5, 'Arjun Singh', 17, '12th', 'arjun.singh@example.com'),
(6, 'Neha Gupta', 15, '10th', 'neha.gupta@example.com'),
(7, 'Ravi Kumar', 14, '9th', 'ravi.kumar@example.com'),
(8, 'Simran Kaur', 16, '11th', 'simran.kaur@example.com'),
(9, 'Manish Yadav', 13, '8th', 'manish.yadav@example.com'),
(10, 'Pooja Patel', 17, '12th', 'pooja.patel@example.com');

-- --------------------------------------------------------

--
-- Table structure for table `student_address`
--

CREATE TABLE `student_address` (
  `address_id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `street` varchar(100) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `pincode` varchar(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_address`
--

INSERT INTO `student_address` (`address_id`, `student_id`, `street`, `city`, `state`, `pincode`) VALUES
(1, 1, '12 MG Road', 'Delhi', 'Delhi', '110001'),
(2, 2, '45 Nehru Nagar', 'Lucknow', 'Uttar Pradesh', '226001'),
(3, 3, '78 Civil Lines', 'Jaipur', 'Rajasthan', '302001'),
(4, 4, '23 Jubilee Hills', 'Hyderabad', 'Telangana', '500033'),
(5, 5, '9 Park Street', 'Kolkata', 'West Bengal', '700016'),
(6, 6, '56 Laxmi Nagar', 'Pune', 'Maharashtra', '411030'),
(7, 7, '88 Patel Nagar', 'Patna', 'Bihar', '800020'),
(8, 8, '34 Sector 17', 'Chandigarh', 'Chandigarh', '160017'),
(9, 9, '21 Anna Nagar', 'Chennai', 'Tamil Nadu', '600040'),
(10, 10, '67 Ellis Bridge', 'Ahmedabad', 'Gujarat', '380006');

-- --------------------------------------------------------

--
-- Table structure for table `student_attendance`
--

CREATE TABLE `student_attendance` (
  `attendance_id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `total_classes` int(11) DEFAULT NULL,
  `attended_classes` int(11) DEFAULT NULL,
  `percentage` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_attendance`
--

INSERT INTO `student_attendance` (`attendance_id`, `student_id`, `total_classes`, `attended_classes`, `percentage`) VALUES
(1, 1, 200, 180, 90.00),
(2, 2, 200, 170, 85.00),
(3, 3, 200, 160, 80.00),
(4, 4, 200, 150, 75.00),
(5, 5, 200, 190, 95.00),
(6, 6, 200, 175, 87.50),
(7, 7, 200, 165, 82.50),
(8, 8, 200, 155, 77.50),
(9, 9, 200, 185, 92.50),
(10, 10, 200, 195, 97.50);

-- --------------------------------------------------------

--
-- Table structure for table `student_marks`
--

CREATE TABLE `student_marks` (
  `marks_id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `math` int(11) DEFAULT NULL,
  `science` int(11) DEFAULT NULL,
  `english` int(11) DEFAULT NULL,
  `history` int(11) DEFAULT NULL,
  `computer` int(11) DEFAULT NULL,
  `total` int(11) DEFAULT NULL,
  `percentage` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_marks`
--

INSERT INTO `student_marks` (`marks_id`, `student_id`, `math`, `science`, `english`, `history`, `computer`, `total`, `percentage`) VALUES
(1, 1, 85, 78, 90, 88, 92, 433, 86.60),
(2, 2, 75, 80, 70, 72, 76, 373, 74.60),
(3, 3, 60, 65, 70, 68, 72, 335, 67.00),
(4, 4, 95, 92, 94, 96, 98, 475, 95.00),
(5, 5, 88, 85, 90, 84, 89, 436, 87.20),
(6, 6, 72, 74, 70, 76, 78, 370, 74.00),
(7, 7, 80, 82, 78, 79, 81, 400, 80.00),
(8, 8, 65, 60, 68, 62, 64, 319, 63.80),
(9, 9, 90, 88, 92, 91, 93, 454, 90.80),
(10, 10, 85, 87, 83, 82, 88, 425, 85.00);

-- --------------------------------------------------------

--
-- Structure for view `school_dbvw`
--
DROP TABLE IF EXISTS `school_dbvw`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `school_dbvw`  AS SELECT `s`.`student_id` AS `student_id`, `s`.`name` AS `name`, `s`.`age` AS `age`, `s`.`grade` AS `grade`, `s`.`email` AS `email`, `a`.`street` AS `street`, `a`.`city` AS `city`, `a`.`state` AS `state`, `a`.`pincode` AS `pincode`, `att`.`total_classes` AS `total_classes`, `att`.`attended_classes` AS `attended_classes`, `att`.`percentage` AS `attendance_percentage`, `m`.`math` AS `math`, `m`.`science` AS `science`, `m`.`english` AS `english`, `m`.`history` AS `history`, `m`.`computer` AS `computer`, `m`.`total` AS `total_marks`, `m`.`percentage` AS `marks_percentage` FROM (((`students` `s` join `student_address` `a` on(`s`.`student_id` = `a`.`student_id`)) join `student_attendance` `att` on(`s`.`student_id` = `att`.`student_id`)) join `student_marks` `m` on(`s`.`student_id` = `m`.`student_id`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`student_id`);

--
-- Indexes for table `student_address`
--
ALTER TABLE `student_address`
  ADD PRIMARY KEY (`address_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `student_attendance`
--
ALTER TABLE `student_attendance`
  ADD PRIMARY KEY (`attendance_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `student_marks`
--
ALTER TABLE `student_marks`
  ADD PRIMARY KEY (`marks_id`),
  ADD KEY `student_id` (`student_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `student_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `student_address`
--
ALTER TABLE `student_address`
  MODIFY `address_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `student_attendance`
--
ALTER TABLE `student_attendance`
  MODIFY `attendance_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `student_marks`
--
ALTER TABLE `student_marks`
  MODIFY `marks_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `student_address`
--
ALTER TABLE `student_address`
  ADD CONSTRAINT `student_address_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `student_attendance`
--
ALTER TABLE `student_attendance`
  ADD CONSTRAINT `student_attendance_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);

--
-- Constraints for table `student_marks`
--
ALTER TABLE `student_marks`
  ADD CONSTRAINT `student_marks_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
