-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 15, 2025 at 05:59 AM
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
-- Database: `shop3nf`
--

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(10) UNSIGNED NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `address` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`customer_id`, `full_name`, `address`) VALUES
(1, 'Anne Curtis', '123 Main St, New York, USA'),
(2, 'Cardo Dalisay', '56 Avenida Central, Madrid, Spain'),
(3, 'Bryan Aquino', '45 Market Rd, Dubai, UAE'),
(4, 'Kent Sarsalejo', '89 Orchard Rd, Singapore'),
(5, 'Daniel Cruz', '77 Mabini St, Manila, Philippines');

-- --------------------------------------------------------

--
-- Table structure for table `customer_contacts`
--

CREATE TABLE `customer_contacts` (
  `contact_id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `contact_type` enum('phone','email','other') DEFAULT 'phone',
  `contact_value` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customer_contacts`
--

INSERT INTO `customer_contacts` (`contact_id`, `customer_id`, `contact_type`, `contact_value`) VALUES
(1, 1, 'phone', '4562452'),
(2, 2, 'phone', '5454757'),
(3, 3, 'phone', '4542121'),
(4, 4, 'phone', '2254321'),
(5, 5, 'phone', '21245462');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `shipping_address` varchar(255) NOT NULL,
  `order_ts` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `shipping_address`, `order_ts`) VALUES
(1001, 1, 'Boulevard, St August', '2025-09-01 09:00:00'),
(1002, 2, '56 Avenida Central, Madrid, Spain', '2025-09-02 10:00:00'),
(1003, 3, 'Beach Club, Lanang', '2025-09-03 11:00:00'),
(1004, 4, '89 Orchard Rd, Singapore', '2025-09-01 08:00:00'),
(1005, 5, '00 Quezon Ave, Manila, Philippines', '2025-09-07 12:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_id` int(10) UNSIGNED NOT NULL,
  `line_no` smallint(5) UNSIGNED NOT NULL,
  `product_id` varchar(10) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_id`, `line_no`, `product_id`, `quantity`, `unit_price`) VALUES
(1001, 1, 'P101', 1, 750.00),
(1001, 2, 'P102', 2, 25.00),
(1002, 1, 'P103', 1, 450.00),
(1003, 1, 'P104', 1, 1200.00),
(1003, 2, 'P105', 1, 300.00),
(1003, 3, 'P106', 3, 15.00),
(1004, 1, 'P107', 1, 200.00),
(1004, 2, 'P108', 4, 50.00),
(1005, 1, 'P109', 2, 300.00);

-- --------------------------------------------------------

--
-- Table structure for table `order_status_history`
--

CREATE TABLE `order_status_history` (
  `history_id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `status_id` tinyint(3) UNSIGNED NOT NULL,
  `event_date` date NOT NULL,
  `note` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_status_history`
--

INSERT INTO `order_status_history` (`history_id`, `order_id`, `status_id`, `event_date`, `note`) VALUES
(1, 1001, 1, '2025-09-01', NULL),
(2, 1001, 2, '2025-09-03', NULL),
(3, 1001, 3, '2025-09-05', NULL),
(4, 1002, 1, '2025-09-02', NULL),
(5, 1002, 5, '2025-09-02', NULL),
(6, 1003, 1, '2025-09-03', NULL),
(7, 1003, 2, '2025-09-06', NULL),
(8, 1004, 1, '2025-09-01', NULL),
(9, 1004, 2, '2025-09-02', NULL),
(10, 1004, 3, '2025-09-04', NULL),
(11, 1004, 4, '2025-09-05', NULL),
(12, 1005, 1, '2025-09-07', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `payment_method_id` tinyint(3) UNSIGNED NOT NULL,
  `details` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `order_id`, `payment_method_id`, `details`) VALUES
(1, 1001, 1, 'VISA-4567-XXXX-7890'),
(2, 1002, 2, 'maria@paypal.com'),
(3, 1003, 3, 'MASTERCARD-1234-XXXX-5678'),
(4, 1004, 4, NULL),
(5, 1005, 5, 'GCash-#09991234567');

-- --------------------------------------------------------

--
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `payment_method_id` tinyint(3) UNSIGNED NOT NULL,
  `method_name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`payment_method_id`, `method_name`) VALUES
(4, 'Cash on Delivery'),
(1, 'Credit Card'),
(3, 'Debit Card'),
(5, 'GCash'),
(2, 'PayPal');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` varchar(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `list_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `name`, `list_price`) VALUES
('P101', 'Laptop', 750.00),
('P102', 'Mouse', 25.00),
('P103', 'Phone', 450.00),
('P104', 'TV', 1200.00),
('P105', 'Soundbar', 300.00),
('P106', 'HDMI Cable', 15.00),
('P107', 'Desk', 200.00),
('P108', 'Chair', 50.00),
('P109', 'Printer', 300.00);

-- --------------------------------------------------------

--
-- Table structure for table `statuses`
--

CREATE TABLE `statuses` (
  `status_id` tinyint(3) UNSIGNED NOT NULL,
  `status_name` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `statuses`
--

INSERT INTO `statuses` (`status_id`, `status_name`) VALUES
(5, 'Cancelled'),
(4, 'Delivered'),
(1, 'Ordered'),
(2, 'Packed'),
(3, 'Shipped');

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_orders_wide`
-- (See below for the actual view)
--
CREATE TABLE `vw_orders_wide` (
`order_id` int(10) unsigned
,`customer_name` varchar(100)
,`customer_address` varchar(255)
,`contact_numbers` mediumtext
,`product_ids` mediumtext
,`product_names` mediumtext
,`quantities` mediumtext
,`prices` mediumtext
,`payment_method` varchar(30)
,`card_details` varchar(255)
,`delivery_address` varchar(255)
,`delivery_dates` mediumtext
,`status_updates` mediumtext
);

-- --------------------------------------------------------

--
-- Structure for view `vw_orders_wide`
--
DROP TABLE IF EXISTS `vw_orders_wide`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_orders_wide`  AS SELECT `o`.`order_id` AS `order_id`, `c`.`full_name` AS `customer_name`, `c`.`address` AS `customer_address`, group_concat(distinct `cc`.`contact_value` order by `cc`.`contact_value` ASC separator ', ') AS `contact_numbers`, group_concat(`oi`.`product_id` order by `oi`.`line_no` ASC separator ', ') AS `product_ids`, group_concat(`p`.`name` order by `oi`.`line_no` ASC separator ', ') AS `product_names`, group_concat(`oi`.`quantity` order by `oi`.`line_no` ASC separator ', ') AS `quantities`, group_concat(`oi`.`unit_price` order by `oi`.`line_no` ASC separator ', ') AS `prices`, `pm`.`method_name` AS `payment_method`, `pay`.`details` AS `card_details`, `o`.`shipping_address` AS `delivery_address`, group_concat(date_format(`osh`.`event_date`,'%Y-%m-%d') order by `osh`.`event_date` ASC separator ', ') AS `delivery_dates`, group_concat(`s`.`status_name` order by `osh`.`event_date` ASC separator ', ') AS `status_updates` FROM ((((((((`orders` `o` join `customers` `c` on(`c`.`customer_id` = `o`.`customer_id`)) left join `customer_contacts` `cc` on(`cc`.`customer_id` = `c`.`customer_id`)) left join `order_items` `oi` on(`oi`.`order_id` = `o`.`order_id`)) left join `products` `p` on(`p`.`product_id` = `oi`.`product_id`)) left join `payments` `pay` on(`pay`.`order_id` = `o`.`order_id`)) left join `payment_methods` `pm` on(`pm`.`payment_method_id` = `pay`.`payment_method_id`)) left join `order_status_history` `osh` on(`osh`.`order_id` = `o`.`order_id`)) left join `statuses` `s` on(`s`.`status_id` = `osh`.`status_id`)) GROUP BY `o`.`order_id`, `c`.`full_name`, `c`.`address`, `pm`.`method_name`, `pay`.`details`, `o`.`shipping_address` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `customer_contacts`
--
ALTER TABLE `customer_contacts`
  ADD PRIMARY KEY (`contact_id`),
  ADD UNIQUE KEY `uq_customer_contact` (`customer_id`,`contact_type`,`contact_value`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `fk_orders_customer` (`customer_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_id`,`line_no`),
  ADD UNIQUE KEY `uq_order_product` (`order_id`,`product_id`),
  ADD KEY `fk_oi_product` (`product_id`);

--
-- Indexes for table `order_status_history`
--
ALTER TABLE `order_status_history`
  ADD PRIMARY KEY (`history_id`),
  ADD KEY `fk_hist_order` (`order_id`),
  ADD KEY `fk_hist_status` (`status_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD UNIQUE KEY `order_id` (`order_id`),
  ADD KEY `fk_pay_method` (`payment_method_id`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`payment_method_id`),
  ADD UNIQUE KEY `method_name` (`method_name`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `statuses`
--
ALTER TABLE `statuses`
  ADD PRIMARY KEY (`status_id`),
  ADD UNIQUE KEY `status_name` (`status_name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `customer_contacts`
--
ALTER TABLE `customer_contacts`
  MODIFY `contact_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `order_status_history`
--
ALTER TABLE `order_status_history`
  MODIFY `history_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `payment_method_id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `statuses`
--
ALTER TABLE `statuses`
  MODIFY `status_id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `customer_contacts`
--
ALTER TABLE `customer_contacts`
  ADD CONSTRAINT `fk_contact_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`) ON UPDATE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_oi_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_oi_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`) ON UPDATE CASCADE;

--
-- Constraints for table `order_status_history`
--
ALTER TABLE `order_status_history`
  ADD CONSTRAINT `fk_hist_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_hist_status` FOREIGN KEY (`status_id`) REFERENCES `statuses` (`status_id`) ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `fk_pay_method` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`payment_method_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pay_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
