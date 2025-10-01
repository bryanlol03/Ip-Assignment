-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 13, 2025 at 01:05 PM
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
-- Database: `ip_assignment`
--

-- --------------------------------------------------------

--
-- Table structure for table `account`
--

CREATE TABLE `account` (
  `account_id` varchar(10) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(500) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phoneNum` varchar(12) NOT NULL,
  `role` varchar(10) NOT NULL,
  `status` varchar(20) NOT NULL,
  `failed_attempts` int(11) DEFAULT NULL,
  `last_failed_attempt` timestamp NULL DEFAULT NULL,
  `account_locked` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `account`
--

INSERT INTO `account` (`account_id`, `username`, `password`, `name`, `email`, `phoneNum`, `role`, `status`, `failed_attempts`, `last_failed_attempt`, `account_locked`, `created_at`, `updated_at`) VALUES
('U0001', 'admin', '$2y$10$MrAnAg11v3CsWP57D6pUHuYYRuKlfoO8LGFyAK8OroyPxwHqsCdwC', 'Admin', 'admin@gmail.com', '0129876543', 'admin', 'active', 0, NULL, 0, '2025-08-22 10:13:02', '2025-09-13 04:16:31'),
('U0002', 'dudu', '$2y$10$U.30KFutjmke.ZSwPgdxM.RCm4hsPOqv2ul4Wq2uj4pCPvLJpHohe', 'Dudu', 'dudu@gmail.com', '0123456789', 'employee', 'active', 0, '2025-08-26 03:22:28', 0, '2025-08-26 03:12:11', '2025-08-26 06:45:58'),
('U0003', 'shun', '$2y$10$mV7aWYNjsG1dx5MsP8PSfOU9aTdnjN/zOGtIOZs8sG7nT9t2IKSWS', 'Shun', 'shun@gmail.com', '0131234567', 'customer', 'active', 0, NULL, 0, '2025-08-26 03:13:25', '2025-09-13 04:05:14');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `cart_id` int(11) NOT NULL,
  `customer_id` varchar(10) DEFAULT NULL,
  `product_id` varchar(10) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `customer_id` varchar(10) NOT NULL,
  `account_id` varchar(10) NOT NULL,
  `address` mediumtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`customer_id`, `account_id`, `address`) VALUES
('C0003', 'U0003', 'PV13');

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `employee_id` varchar(10) NOT NULL,
  `account_id` varchar(10) NOT NULL,
  `position` varchar(50) DEFAULT NULL,
  `joinDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`employee_id`, `account_id`, `position`, `joinDate`) VALUES
('E0001', 'U0001', 'Admin', '2025-08-26'),
('E0002', 'U0002', 'Manager', '2025-08-26');

-- --------------------------------------------------------

--
-- Table structure for table `orderdetails`
--

CREATE TABLE `orderdetails` (
  `orderdetails_id` int(11) NOT NULL,
  `order_id` varchar(10) NOT NULL,
  `product_id` varchar(10) NOT NULL,
  `quantity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orderdetails`
--

INSERT INTO `orderdetails` (`orderdetails_id`, `order_id`, `product_id`, `quantity`) VALUES
(1, 'O0001', 'P0001', 1),
(11, 'O0002', 'P0001', 1),
(12, 'O0003', 'P0001', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` varchar(10) NOT NULL,
  `orderDate` date NOT NULL,
  `customer_id` varchar(10) NOT NULL,
  `employee_id` varchar(10) DEFAULT NULL,
  `recipientName` varchar(100) DEFAULT NULL,
  `contactNum` varchar(12) DEFAULT NULL,
  `address` mediumtext DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `orderDate`, `customer_id`, `employee_id`, `recipientName`, `contactNum`, `address`, `status`) VALUES
('O0001', '2025-08-26', 'C0003', 'E0001', 'fMHVA0cCfV1Uo1rFULDo2RF6dPnhaun/ATPdZr4Yej8=', '7QJO5gpnrN0s', 'ard1oHa07qn1lSXMYQ2Z7ULvLnbXpNkHD6VNUJXio04=', 'Rated'),
('O0002', '2025-09-13', 'C0003', NULL, 'fMHVA0cCfV1Uo1rFULDo2RF6dPnhaun/ATPdZr4Yej8=', '7QJO5gpnrN0s', 'ard1oHa07qn1lSXMYQ2Z7ULvLnbXpNkHD6VNUJXio04=', 'New'),
('O0003', '2025-09-13', 'C0003', NULL, 'qCaXTscMbZPlmunL6FBrtX9jDxOu4afBP+0s3xsiccE=', 'VTkivA5N2tC1', 'GXBEXkB1vCi4n6pDEiR8OX0Es1dz0cfxsQ7vZGckUTE=', 'New');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` varchar(10) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `description` mediumtext NOT NULL,
  `category` varchar(50) NOT NULL,
  `stock` int(11) NOT NULL,
  `price` decimal(20,2) NOT NULL,
  `image` varchar(50) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`product_id`, `product_name`, `description`, `category`, `stock`, `price`, `image`, `status`) VALUES
('P0001', 'Acer Aspire', 'Windows 11 Home; Intel®Processor N150; 8GB DDR5 RAM; 512GB PCIe NVMe Gen4 SSD; 14\" WUXGA IPS Display; Intel® UHD Graphics; Warranty : 2 Year Local Warranty with 1st Year International Travelers Warranty (ITW); Microsoft Office Home & Student (Perpetual) + M365 Basic (1 Year)', 'Laptop', 4, 3500.00, '../ProductImage/68adb7fb31d36.jpg', 'Available');

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `review_id` varchar(10) NOT NULL,
  `order_id` varchar(10) NOT NULL,
  `product_id` varchar(10) NOT NULL,
  `rating` int(11) NOT NULL,
  `review` varchar(255) NOT NULL,
  `review_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `photo` varchar(255) DEFAULT NULL,
  `comment` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`review_id`, `order_id`, `product_id`, `rating`, `review`, `review_date`, `photo`, `comment`) VALUES
('R0001', 'O0001', 'P0001', 4, 'Nice, Availability 10/10, Performance 10/10, Security 10/10', '2025-08-26 08:03:47', '/uploads/68a9ca28d9009.jpg', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `transaction`
--

CREATE TABLE `transaction` (
  `transaction_id` varchar(10) NOT NULL,
  `order_id` varchar(10) NOT NULL,
  `total_payment` decimal(10,2) NOT NULL,
  `payment_method` varchar(20) NOT NULL,
  `transaction_date` date NOT NULL,
  `is_cancelled` tinyint(1) DEFAULT NULL,
  `cancel_reason` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaction`
--

INSERT INTO `transaction` (`transaction_id`, `order_id`, `total_payment`, `payment_method`, `transaction_date`, `is_cancelled`, `cancel_reason`) VALUES
('T0001', 'O0001', 3500.00, 'CashOnDelivery', '2025-08-26', NULL, NULL),
('T0002', 'O0002', 3500.00, 'CashOnDelivery', '2025-09-13', NULL, NULL),
('T0003', 'O0003', 3500.00, 'Stripe', '2025-09-13', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wishlist`
--

CREATE TABLE `wishlist` (
  `wishlist_id` int(11) NOT NULL,
  `customer_id` varchar(10) NOT NULL,
  `product_id` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wishlist`
--

INSERT INTO `wishlist` (`wishlist_id`, `customer_id`, `product_id`) VALUES
(1, 'C0003', 'P0001');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account`
--
ALTER TABLE `account`
  ADD PRIMARY KEY (`account_id`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`cart_id`),
  ADD KEY `cart_product` (`product_id`),
  ADD KEY `cart_customer` (`customer_id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`customer_id`),
  ADD KEY `customer_account` (`account_id`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`employee_id`),
  ADD KEY `employee_account` (`account_id`);

--
-- Indexes for table `orderdetails`
--
ALTER TABLE `orderdetails`
  ADD PRIMARY KEY (`orderdetails_id`),
  ADD KEY `orderdetails_order` (`order_id`),
  ADD KEY `orderdetails_product` (`product_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `order_customer` (`customer_id`),
  ADD KEY `order_employee` (`employee_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `review_order` (`order_id`),
  ADD KEY `review_product` (`product_id`);

--
-- Indexes for table `transaction`
--
ALTER TABLE `transaction`
  ADD PRIMARY KEY (`transaction_id`),
  ADD KEY `transaction_order` (`order_id`);

--
-- Indexes for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD PRIMARY KEY (`wishlist_id`),
  ADD KEY `wishlist_customer` (`customer_id`),
  ADD KEY `wishlist_product` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `orderdetails`
--
ALTER TABLE `orderdetails`
  MODIFY `orderdetails_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `wishlist`
--
ALTER TABLE `wishlist`
  MODIFY `wishlist_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  ADD CONSTRAINT `cart_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`);

--
-- Constraints for table `customer`
--
ALTER TABLE `customer`
  ADD CONSTRAINT `customer_account` FOREIGN KEY (`account_id`) REFERENCES `account` (`account_id`);

--
-- Constraints for table `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `employee_account` FOREIGN KEY (`account_id`) REFERENCES `account` (`account_id`);

--
-- Constraints for table `orderdetails`
--
ALTER TABLE `orderdetails`
  ADD CONSTRAINT `orderdetails_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `orderdetails_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `order_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  ADD CONSTRAINT `order_employee` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`);

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `review_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `review_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`);

--
-- Constraints for table `transaction`
--
ALTER TABLE `transaction`
  ADD CONSTRAINT `transaction_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Constraints for table `wishlist`
--
ALTER TABLE `wishlist`
  ADD CONSTRAINT `wishlist_customer` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  ADD CONSTRAINT `wishlist_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
