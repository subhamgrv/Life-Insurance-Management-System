-- phpMyAdmin SQL Dump
-- version 5.0.4
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 31, 2021 at 01:23 PM
-- Server version: 10.4.17-MariaDB
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lims`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `countgender` ()  NO SQL
SELECT sex,COUNT(*) from client group by sex$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `Sold_by_agent` ()  NO SQL
SELECT agent_id,COUNT(*) from client group by agent_id$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `agent`
--

CREATE TABLE `agent` (
  `agent_id` varchar(50) NOT NULL,
  `agent_password` varchar(30) NOT NULL,
  `name` varchar(50) NOT NULL,
  `branch` varchar(50) NOT NULL,
  `phone` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `agent`
--

INSERT INTO `agent` (`agent_id`, `agent_password`, `name`, `branch`, `phone`) VALUES
('10', '100', 'ROHAN JAISWAL', 'purnia', '9931916029'),
('11', '100', 'karan kumar', 'bagha ka sher', '9353875455'),
('12', '100', 'sahid akthar', 'gadwa', '1234567890'),
('16', '1234', 'Sumukh', 'Bangalore', '5334534534'),
('sadasda', 'asdasdas', 'asdasd', 'asdasd', '2342342423'),
('Subham', '12345', 'Master User', '', '');

--
-- Triggers `agent`
--
DELIMITER $$
CREATE TRIGGER `Delete_agent_log` BEFORE DELETE ON `agent` FOR EACH ROW insert into log_agent values (null,old.agent_id,'Deleted',now())
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `insert_agent_log` AFTER INSERT ON `agent` FOR EACH ROW insert into log_agent values (null,NEW.agent_id,'Inserted',now())
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `client`
--

CREATE TABLE `client` (
  `client_id` varchar(200) NOT NULL,
  `client_password` varchar(30) NOT NULL,
  `name` varchar(50) NOT NULL,
  `sex` varchar(20) NOT NULL,
  `birth_date` varchar(20) NOT NULL,
  `marital_status` varchar(20) NOT NULL,
  `nid` varchar(50) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` varchar(50) NOT NULL,
  `policy_id` varchar(50) NOT NULL,
  `agent_id` varchar(20) NOT NULL,
  `image` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `client`
--

INSERT INTO `client` (`client_id`, `client_password`, `name`, `sex`, `birth_date`, `marital_status`, `nid`, `phone`, `address`, `policy_id`, `agent_id`, `image`) VALUES
('1610914210', '12345', 'sibly jamal', 'female', '01/01/1958', 'divorse', '123456', '1234567890', 'patna', '1001', 'Subham', ''),
('1610914827', '1001', 'aman agarwal', 'male', '02/03/1978', 'married', '1234567', '9876655556', 'kanpur', '1000', '10', ''),
('1610916769', '1002', 'Lionel Messi', 'male', '02/03/1977', 'married', '123456755', '1223667776', 'argentina', '1002', '10', ''),
('1610916935', '1003', 'tisha kumari', 'female', '21/01/1958', 'single', '1223445676', '2347876543', 'pune', '1001', '10', ''),
('1610917110', '1004', 'Cristiano Ronaldo', 'male', '28/09/1958', 'married', '12345699', '3456781234', ' Portugal', '1001', '10', ''),
('1610917324', '1005', 'Rashmika Mandanna', 'female', '02/03/1977', 'single', '12234456765', '7654326543', 'banglore', '1001', '10', ''),
('1610917918', '1006', 'Nithya Menen', 'female', '13/07/1977', 'married', '1223445676', '9934567856', 'kerela', '1002', '11', ''),
('1610918237', '1007', 'Mahesh Babu', 'male', '19/07/1979', 'married', '12234456', '6543221432', 'Chennai', '1000', '11', '');

--
-- Triggers `client`
--
DELIMITER $$
CREATE TRIGGER `deletelog` BEFORE DELETE ON `client` FOR EACH ROW insert into log_client values(null,OLD.client_id,'deleted',now())
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `insertlog` AFTER INSERT ON `client` FOR EACH ROW insert into log_client values(null,NEW.client_id,'inserted',now())
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `updatelog` AFTER UPDATE ON `client` FOR EACH ROW insert into log_client values(null,new.client_id,'updated',now())
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `log_agent`
--

CREATE TABLE `log_agent` (
  `id` int(11) NOT NULL,
  `Agent_id` varchar(20) NOT NULL,
  `action` varchar(20) NOT NULL,
  `cdate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `log_agent`
--

INSERT INTO `log_agent` (`id`, `Agent_id`, `action`, `cdate`) VALUES
(1, 'dsadasdasdas', 'Inserted', '2021-01-18'),
(2, 'dsadasdasdas', 'Deleted', '2021-01-18'),
(3, '16', 'Inserted', '2021-01-18'),
(4, 'sadasda', 'Inserted', '2021-01-18');

-- --------------------------------------------------------

--
-- Table structure for table `log_client`
--

CREATE TABLE `log_client` (
  `id` int(11) NOT NULL,
  `client_id` varchar(15) NOT NULL,
  `action` varchar(10) NOT NULL,
  `cdate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `log_client`
--

INSERT INTO `log_client` (`id`, `client_id`, `action`, `cdate`) VALUES
(32, '1610798242', 'deleted', '2021-01-18'),
(33, '1610798379', 'deleted', '2021-01-18'),
(34, '1610914210', 'inserted', '2021-01-18'),
(35, '1610914827', 'inserted', '2021-01-18'),
(36, '1610916769', 'inserted', '2021-01-18'),
(37, '1610916935', 'inserted', '2021-01-18'),
(38, '1610917110', 'inserted', '2021-01-18'),
(39, '1610917324', 'inserted', '2021-01-18'),
(40, '1610917918', 'inserted', '2021-01-18'),
(41, '1610918237', 'inserted', '2021-01-18'),
(42, '1610918237', 'updated', '2021-01-18'),
(43, '1610914827', 'updated', '2021-01-18'),
(44, '1610916769', 'updated', '2021-01-18'),
(45, '1610916935', 'updated', '2021-01-18'),
(46, '1610917110', 'updated', '2021-01-18'),
(47, '1610917324', 'updated', '2021-01-18'),
(48, '1610917918', 'updated', '2021-01-18'),
(49, '1610918237', 'updated', '2021-01-18'),
(50, '1610918237', 'updated', '2021-01-18'),
(51, '1610917918', 'updated', '2021-01-18'),
(52, '1610917324', 'updated', '2021-01-18'),
(53, '1610917324', 'updated', '2021-01-18'),
(54, '1610914210', 'updated', '2021-01-18'),
(55, '1610914827', 'updated', '2021-01-18'),
(56, '1610916769', 'updated', '2021-01-18'),
(57, '1610917110', 'updated', '2021-01-18'),
(58, '1610916935', 'updated', '2021-01-18');

-- --------------------------------------------------------

--
-- Table structure for table `nominee`
--

CREATE TABLE `nominee` (
  `nominee_id` varchar(200) NOT NULL,
  `client_id` varchar(100) NOT NULL,
  `name` varchar(50) NOT NULL,
  `sex` varchar(20) NOT NULL,
  `birth_date` varchar(50) NOT NULL,
  `nid` varchar(50) NOT NULL,
  `relationship` varchar(20) NOT NULL,
  `priority` varchar(20) NOT NULL,
  `phone` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `nominee`
--

INSERT INTO `nominee` (`nominee_id`, `client_id`, `name`, `sex`, `birth_date`, `nid`, `relationship`, `priority`, `phone`) VALUES
('1610914210-559594765', '1610914210', 'shreya kumari', '', '01/02/1997', '123456788', 'divorse', '1', '3224566667'),
('1610914827-374854721', '1610914827', 'simran', '', '04/02/1988', '1233455', 'wife ', '2', '8988333333'),
('1610916769-1870705256', '1610916769', 'Antonela Roccuzzo', 'female', '01/02/1988', '1234467', 'wife ', '1', '1324354565'),
('1610916935-1155904675', '1610916935', 'rishu kumar', 'male', '24/04/1988', '133456784', 'brother', '1', '6765432456'),
('1610917110-309319860', '1610917110', ' Mateo Ronaldo', 'male', '08/07/2005', '675432', 'children', '1', '6754326543'),
('1610917324-1371226129', '1610917324', 'arjun kumar', '', '22/08/1999', '876543', 'brother', '1', '7865434322'),
('1610917918-1571311226', '1610917918', 'ankush sharma ', 'male', '12/09/1999', '45321', 'husband', '1', '8765432233'),
('1610918237-1696616336', '1610918237', 'Ramesh Babu Ghattamaneni', 'male', '16/03/1977', '456756', 'brother', '1', '6543265432');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `recipt_no` varchar(20) NOT NULL,
  `client_id` varchar(50) NOT NULL,
  `month` varchar(50) NOT NULL,
  `amount` varchar(50) NOT NULL,
  `due` varchar(50) NOT NULL,
  `fine` varchar(50) NOT NULL,
  `agent_id` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`recipt_no`, `client_id`, `month`, `amount`, `due`, `fine`, `agent_id`) VALUES
('1611817782_125910122', '1610916769	', '19/10/2020', '1212', '0', '33', 'Subham');

-- --------------------------------------------------------

--
-- Table structure for table `policy`
--

CREATE TABLE `policy` (
  `policy_id` varchar(50) NOT NULL,
  `term` varchar(50) NOT NULL,
  `health_status` varchar(50) NOT NULL,
  `system` varchar(50) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `coverage` varchar(50) NOT NULL,
  `age_limit` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `policy`
--

INSERT INTO `policy` (`policy_id`, `term`, `health_status`, `system`, `payment_method`, `coverage`, `age_limit`) VALUES
('1000', '10 year', '500000', '3000', 'Cash/Check', '100%', '50'),
('1001', '15 Years', '1000000', '6500', 'Cash/Check', '95%', '50'),
('1002', '20 Years', '2000000', '13000', 'Cash/Check', '98%', '65');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `agent`
--
ALTER TABLE `agent`
  ADD PRIMARY KEY (`agent_id`),
  ADD UNIQUE KEY `agent_id` (`agent_id`);

--
-- Indexes for table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`client_id`),
  ADD UNIQUE KEY `client_id` (`client_id`);

--
-- Indexes for table `log_agent`
--
ALTER TABLE `log_agent`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `log_client`
--
ALTER TABLE `log_client`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nominee`
--
ALTER TABLE `nominee`
  ADD PRIMARY KEY (`nominee_id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`recipt_no`),
  ADD UNIQUE KEY `recipt_no` (`recipt_no`);

--
-- Indexes for table `policy`
--
ALTER TABLE `policy`
  ADD PRIMARY KEY (`policy_id`),
  ADD UNIQUE KEY `policy_id` (`policy_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `log_agent`
--
ALTER TABLE `log_agent`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `log_client`
--
ALTER TABLE `log_client`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
