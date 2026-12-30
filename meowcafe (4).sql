-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 30, 2026 at 06:16 AM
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
-- Database: `meowcafe`
--

-- --------------------------------------------------------

--
-- Table structure for table `bill`
--

CREATE TABLE `bill` (
  `bill_id` varchar(11) NOT NULL,
  `customer_id` varchar(11) NOT NULL,
  `order_id` varchar(11) NOT NULL,
  `bill_date` date NOT NULL,
  `bill_time` time NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(50) NOT NULL,
  `payment_status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bill`
--

INSERT INTO `bill` (`bill_id`, `customer_id`, `order_id`, `bill_date`, `bill_time`, `total_amount`, `payment_method`, `payment_status`) VALUES
('A0009', 'CD000009', 'A0009', '2026-12-05', '10:00:00', 10.00, 'CARD', 'PAID'),
('A0010', 'CD00017', 'A0010', '2026-12-05', '10:00:00', 12.00, 'CARD', 'PAID'),
('B-0001', 'CD000001', 'A0001', '2026-11-01', '00:00:12', 10.00, 'CASH', 'PAID'),
('B-0002', 'CD000002', 'A0002', '2026-11-11', '17:11:00', 15.10, 'CASH', 'PAID'),
('B-0003', 'CD000003', 'A0003', '2026-11-30', '08:45:00', 14.90, 'CARD', 'PENDING'),
('B-0004', 'CD000004', 'A0004', '2026-11-30', '09:36:00', 12.00, 'CASH', 'PAID'),
('B-0005', 'CD000005', 'A0005', '2026-12-05', '08:56:00', 14.90, 'E-WALLET', 'PENDING'),
('B-0006', 'CD000006', 'A0006', '2026-12-05', '08:50:00', 12.00, 'CARD', 'PAID'),
('B-0007', 'CD000006', 'A0007', '2026-12-05', '09:00:00', 15.90, 'CASH', 'PAID'),
('B-0008', 'CD000003', 'A0008', '2026-12-05', '09:30:00', 14.00, 'E-WALLET', 'PAID'),
('B-0011', 'CD000020', 'A0011', '2026-12-05', '11:30:00', 8.90, 'CARD', 'PENDING'),
('B-0012', 'CD000008', 'A0012', '2026-12-05', '11:30:00', 14.90, 'E-WALLET', 'PENDING'),
('B-0013', 'CD000008', 'A0013', '2026-12-06', '08:30:00', 8.00, 'E-WALLET', 'PAID'),
('B-0014', 'CD000003', 'A0014', '2026-12-06', '08:50:00', 8.00, 'CASH', 'PAID'),
('B-0015', 'CD000016', 'A0015', '2026-12-12', '09:40:00', 14.90, 'E-WALLET', 'PAID'),
('B-0016', 'CD000016', 'A0016', '2026-12-12', '10:15:00', 8.00, 'CARD', 'PENDING'),
('B-0017', 'CD000015', 'A0017', '2026-12-12', '10:30:00', 12.00, 'CARD', 'PENDING'),
('B-0018', 'CD000003', 'A0018', '2026-12-12', '11:00:00', 13.00, 'CASH', 'PAID'),
('B-0019', 'CD000016', 'A0019', '2026-12-12', '11:40:00', 15.90, 'CASH', 'PAID'),
('B-0020', 'CD000006', 'A0020', '2026-12-12', '12:05:00', 13.00, 'E-WALLET', 'PAID');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `customer_id` varchar(11) NOT NULL,
  `membership_status` varchar(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone_number` int(20) NOT NULL,
  `address` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`customer_id`, `membership_status`, `name`, `phone_number`, `address`) VALUES
('CD000001', 'ACTIVE', 'Marigold Celestia', 145791102, '31 PSN BERCHAM UTARA 1 KAW INDUSTRI PINGGIR BERCHAM\r\nIpoh\r\nPerak\r\n31400\r\nMalaysia'),
('CD000002', 'ACTIVE', 'Zoë Tan Wei Ling', 143656708, '12 Jalan Bukit Bintang, 55100 Kuala Lumpur'),
('CD000003', 'INACTIVE', 'Ahmad Khalid Al-Walid bin Ismail Iskandar', 198765432, '45 Jalan Ampang, 50450 Kuala Lumpur'),
('CD000004', 'ACTIVE', 'Kevin Lim Chee Keong', 167891234, 'B-3-2 Residensi Suasana, Jalan PJU 1A/41, 47301 Petaling Jaya, Selangor'),
('CD000005', 'NONE', 'Nurul \'Aisyah binti Roslan', 112345678, '88 Jalan SS2/24, 47300 Petaling Jaya, Selangor'),
('CD000006', 'ACTIVE', 'Míngzé Chángfēng ', 176543210, '22-1 Jalan Desa Bahagia, Taman Desa, 58100 Kuala Lumpur'),
('CD000007', 'EXPIRED', 'Farah Adibah binti Kamal', 139876543, '5-5-1 Menara Alpha, Jalan Wangsa Maju, 53300 Kuala Lumpur'),
('CD000008', 'NONE', 'Ahmad Faizal bin Ismail', 182345678, '9 Lebuh Armenian, 10200 George Town, Pulau Pinang'),
('CD000009', 'ACTIVE', 'Raphaël St. Clair', 145678912, '15 Jalan Gombak, 53000 Kuala Lumpur'),
('CD000010', 'INACTIVE', 'Kavitha a/p Subramaniam', 144319857, 'A-12-08, Sunway Geo Residences, Jalan Lagoon Selatan, 47500 Subang Jaya, Selangor'),
('CD000011', 'ACTIVE', 'Qiū  Xiāo  ', 163056779, '33 Jalan Maarof, Bangsar, 59100 Kuala Lumpur'),
('CD000012', 'NONE', 'Siti Aminah binti Hassan', 194567891, '7 Jalan Tun Razak, 50400 Kuala Lumpur'),
('CD000013', 'ACTIVE', 'Bhuvan Arvind a/l Nirav', 103448782, '50-2 Jalan Metro Wangsa, Wangsa Maju, 53300 Kuala Lumpur'),
('CD000014', 'EXPIRED', 'Melissa Chin', 179901002, '12 Jalan Molek 1/10, Taman Molek, 81100 Johor Bahru, Johor'),
('CD000015', 'ACTIVE', 'Zay’nah Qamariyya Al-Shams', 134567890, '101 Jalan Pudu, 55100 Kuala Lumpur'),
('CD000016', 'NONE', 'Muhammad Fai\'ruz Al Fajr bin Azhar', 187654321, '14 Jalan SS15/4, 47500 Subang Jaya, Selangor'),
('CD000017', 'INACTIVE', 'Sébastien Vale Ashford', 126789012, '42 Jalan Klang Lama, 58000 Kuala Lumpur'),
('CD000018', 'ACTIVE', 'Alden Ambrose Thorne', 168901464, '3-1 Jalan Damai, Ampang, 55000 Selangor'),
('CD000019', 'INACTIVE', 'Henry Lim', 190173956, '66 Jalan Setiabudi, Bukit Damansara, 50490 Kuala Lumpur'),
('CD000020', 'ACTIVE', 'Xīzhé Miǎoruì', 188765432, '8 Jalan Ara, Bangsar, 59100 Kuala Lumpur');

-- --------------------------------------------------------

--
-- Table structure for table `dining table`
--

CREATE TABLE `dining table` (
  `table_number` int(11) NOT NULL,
  `seating_capacity` int(11) NOT NULL,
  `zone` text NOT NULL,
  `status` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dining table`
--

INSERT INTO `dining table` (`table_number`, `seating_capacity`, `zone`, `status`) VALUES
(10001, 4, 'INDOOR', 'AVAILABLE'),
(10002, 2, 'MAIN FLOOR', 'AVAILABLE'),
(10003, 2, 'MAIN FLOOR', 'OCCUPIED'),
(10004, 4, 'MAIN  FLOOR', 'AVAILABLE'),
(10005, 2, 'WINDOW CAT LOUNGE', 'AVAILABLE '),
(10006, 2, 'WINDOW CAT LOUNGE', 'RESERVED'),
(10007, 4, 'WINDOW CAT LOUNGE', 'AVAILABLE'),
(10008, 4, 'WINDOW CAT LOUNGE', 'AVAILABLE'),
(10009, 4, 'ENCLOSED PATIO', 'AVAILABLE'),
(10010, 4, 'ENCLOSED PATIO', 'RESERVED');

-- --------------------------------------------------------

--
-- Table structure for table `dishes`
--

CREATE TABLE `dishes` (
  `dishes_id` varchar(10) NOT NULL,
  `dishes_name` varchar(255) NOT NULL,
  `categories` varchar(50) NOT NULL,
  `status` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dishes`
--

INSERT INTO `dishes` (`dishes_id`, `dishes_name`, `categories`, `status`, `price`, `description`) VALUES
('D0001', 'MATCHA LATTE', 'MATCHA SERIES', 'AVAILABLE', 15.00, 'Green tea leaves and oatmilk'),
('D0002', 'AGILIO E OLIO PASTA', 'PASTA', 'AVAILABLE', 14.00, 'A classic Italian pasta dish made with spaghetti tossed in olive oil and sautéed garlic. It is seasoned with chili flakes, black pepper and fresh parsley to create a light, aromatic and slightly spicy flavour.'),
('D0003', 'CARBONARA PASTA', 'PASTA', 'OUT OF STOCK', 14.90, 'Carbonara Pasta Spaghetti served with a rich and creamy carbonara sauce made from cooking cream, parmesan cheese, garlic and black pepper. It is topped with crispy beef bacon to add a savoury taste and a delicious texture.'),
('D0004', 'CREAMY MUSHROOM PASTA', 'PASTA', 'OUT OF STOCK', 15.90, 'Creamy Mushroom Pasta used Penne pasta cooked in a smooth and creamy mushroom sauce with fresh sliced mushrooms, garlic and parmesan cheese. The combination creates a rich, savoury flavour with a soft and creamy texture.'),
('D0005', 'CHICKEN SANDWICH', 'LIGHT BITES', 'AVAILABLE', 12.00, 'Chicken Sandwich served with Fresh bread filled with juicy grilled chicken, crispy lettuce, sliced cheese and creamy mayonnaise. It is prepared with fresh ingredients to provide a delicious and satisfying meal for customers.'),
('D0006', 'TUNA SANDWICH', 'LIGHT BITES', 'AVAILABLE', 10.00, 'Tuna Sandwich served with Soft bread filled with a tasty tuna mixture combined with mayonnaise, fresh lettuce, cucumber and black pepper. It offers a creamy and refreshing flavour, making it a suitable choice for a light meal.'),
('D0007', 'CHEEZY BAKED POTATO', 'CLASSIC WESTERN', 'AVAILABLE', 15.90, 'Cheesy Baked Potato, A freshly baked potato topped with melted cheddar cheese, butter and creamy sauce. It is baked until the potato becomes soft inside, while the cheese adds a rich and savoury flavour to every bite.'),
('D0008', 'BEEF MAC AND CHEESE ', 'CLASSIC WESTERN', 'OUT OF STOCK', 14.90, 'Beef Mac and Cheese served with Elbow macaroni cooked with a thick and creamy cheese sauce, mixed with seasoned minced beef. The dish is topped with extra melted cheese to create a rich, cheesy flavour and satisfying texture.'),
('D0009', 'CHICKEN LASAGNA', 'CLASSIC WESTERN', 'AVAILABLE', 14.90, 'Chicken Lasagna, Layers of lasagna pasta sheets filled with seasoned chicken, rich tomato sauce and creamy white sauce. It is topped with melted mozzarella cheese and baked until golden and slightly crispy on top'),
('D0010', 'A SLICE OF CHEESE CAKE', 'DESSERT', 'OUT OF STOCK', 12.90, 'Cheesecake A delicious slice of cheesecake,  made with smooth cream cheese filling and a buttery biscuit base. It has a soft and creamy texture with a slightly sweet and tangy flavour, making it a perfect dessert after a meal.'),
('D0011', 'A SLICE OF CAKE INDULGENCE', 'DESSERT', 'AVAILABLE', 14.90, 'A rich and moist chocolate cake layered with smooth chocolate cream and topped with chocolate decoration. Each layer provides a soft texture and deep chocolate flavour for customers who enjoy sweet treats.'),
('D0012', 'MINI PACK BROWNIES', 'DESSERT', 'AVAILABLE', 14.90, 'Mini Pack Brownies, A small pack of freshly baked chocolate brownies with a rich chocolate flavour and a soft, fudgy texture. Each piece is packed in a convenient portion, making it suitable for a quick snack or dessert.'),
('D0013', 'A SLICE OF BLACK FOREST CAKE', 'DESSERT', 'OUT OF STOCK', 13.90, 'A Slice of Black Forest Cake, A  chocolate sponge cake layered with fresh whipped cream and sweet cherry filling. It is decorated with chocolate shavings and cherries, creating a balanced combination of chocolate and fruity flavours.'),
('D0014', 'MATCHA LATTE', 'MATCHA SERIES', 'AVAILABLE', 12.00, 'A smooth drink made with premium Japanese matcha powder blended with fresh milk. It has a creamy texture with a balanced combination of earthy matcha flavour and mild sweetness.'),
('D0015', 'MATCHA STRAWBERRIES', 'MATCHA SERIES', 'AVAILABLE', 13.00, 'Matcha Strawberries, A smooth layered drink combining Japanese matcha, fresh milk and sweet strawberry flavour. The fruity strawberry taste blends with the earthy matcha flavour to create a unique and creamy beverage.'),
('D0016', 'MATCHA BLUEBERRIES', 'MATCHA SERIES', 'AVAILABLE', 13.00, 'Matcha Blueberries, A delicious combination of Japanese matcha, fresh milk and sweet blueberry flavour. This drink offers a creamy texture with a fruity taste that complements the slightly bitter matcha flavour.'),
('D0017', 'MATCHA CHOCLATE', 'MATCHA SERIES', 'OUT OF STOCK', 12.00, 'Matcha Chocolate , A rich beverage made by combining Japanese matcha powder, chocolate and fresh milk. The chocolate adds sweetness and richness, while the matcha provides a distinctive earthy flavour.'),
('D0018', 'AMERICANO', 'COFFEE SERIES', 'AVAILABLE', 8.00, 'Americano,  combination freshly brewed espresso with hot water. It has a smooth and light texture with a strong coffee aroma and a slightly bitter taste.'),
('D0019', 'LATTE', 'COFFEE SERIES', 'AVAILABLE', 8.00, 'Latte made with freshly brewed espresso and steamed milk. It is topped with a thin layer of milk foam, creating a smooth and creamy texture with a balanced coffee flavour.'),
('D0020', 'SALTED CARAMEL MACCHIATO', 'COFFEE SERIES', 'OUT OF STOCK', 8.90, 'Salted Caramel Macchiato , made with espresso, fresh milk and sweet salted caramel syrup. It is topped with a layer of milk foam and caramel drizzle, creating a balance of sweet, creamy and slightly salty flavours.'),
('D0021', 'CAPPUCINO', 'COFFEE SERIES', 'AVAILABLE', 8.90, 'Cappuccino A coffee made with equal parts espresso, steamed milk and milk foam. It has a strong coffee aroma with a creamy texture and a smooth, slightly bitter taste.');

-- --------------------------------------------------------

--
-- Table structure for table `order`
--

CREATE TABLE `order` (
  `order_id` varchar(11) NOT NULL,
  `customer_id` varchar(11) NOT NULL,
  `order_date` date NOT NULL,
  `order_time` time NOT NULL,
  `order_type` varchar(10) NOT NULL,
  `table_number` int(11) DEFAULT NULL,
  `order_status` text NOT NULL,
  `dishes_id` varchar(255) NOT NULL,
  `staff_id` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order`
--

INSERT INTO `order` (`order_id`, `customer_id`, `order_date`, `order_time`, `order_type`, `table_number`, `order_status`, `dishes_id`, `staff_id`) VALUES
('A0001', 'CD000001', '2026-11-23', '16:41:00', 'DINE IN', 10001, 'COMPLETED', 'D0001', 'STF001'),
('A0002', 'CD000002', '2026-12-11', '08:30:00', 'TAKE AWAY', NULL, 'COMPLETED', 'D0011', 'STF002'),
('A0003', 'CD000003', '2026-11-30', '08:45:00', 'TAKE AWAY', NULL, 'COMPLETED', 'D0012', 'STF003'),
('A0004', 'CD000004', '2026-11-30', '09:06:00', 'DINE IN', 10006, 'COMPLETED', 'D0014', 'STF004'),
('A0005', 'CD000006', '2026-12-05', '08:15:00', 'DINE IN', 10002, '', 'D0011', 'STF009'),
('A0006', 'CD000010', '2026-12-05', '08:20:00', 'DINE IN', 10009, '', 'D0005', 'STF015'),
('A0007', 'CD000006', '2026-12-05', '08:26:00', 'DINE IN', 10008, 'COMPLETED', 'D0007', 'STF018'),
('A0008', 'CD000003', '2026-12-05', '09:16:00', 'TAKE AWAY', NULL, 'COMPLETED', 'D0002', 'STF004'),
('A0009', 'CD000016', '2026-12-05', '09:30:00', 'TAKE AWAY', NULL, 'COMPLETED', 'D0006', 'STF011'),
('A0010', 'CD000017', '2026-12-05', '09:45:00', 'DINE IN', 10007, 'PREPARING', 'D0014', 'STF019'),
('A0011', 'CD000020', '2026-12-05', '10:05:00', 'DINE IN', 10001, 'PREPARING', 'D0021', 'STF013'),
('A0012', 'CD000016', '2026-12-05', '11:13:00', 'TAKE AWAY', NULL, 'COMPLETED', 'D0009', 'STF007'),
('A0013', 'CD000008', '2026-12-06', '08:15:00', 'TAKE AWAY', NULL, 'PREPARING', 'D0019', 'STF002'),
('A0014', 'CD000003', '2026-12-06', '08:23:00', 'TAKE AWAY', NULL, 'CANCELLED', 'D0018', 'STF008'),
('A0015', 'CD000016', '2026-12-12', '09:20:00', 'DINE IN', 10004, 'PREPARING', 'D0012', 'STF010'),
('A0016', 'CD000015', '2026-12-12', '09:30:00', 'DINE IN', 10006, 'PREPARING', 'D0019', 'STF004'),
('A0017', 'CD000003', '2026-12-12', '10:11:00', 'TAKE AWAY', NULL, 'PREPARING', 'D0014', 'STF016'),
('A0018', 'CD000016', '2026-12-12', '10:30:00', 'DELIVERY', NULL, 'CANCELLED', 'D0016', 'STF003'),
('A0019', 'CD000018', '2026-12-12', '11:20:00', 'DELIVERY', NULL, 'COMPLETED', 'D0007', 'STF015'),
('A0020', 'CD000006', '2026-12-12', '11:35:00', 'DELIVERY', 10007, 'COMPLETED', 'D0016', 'STF018');

-- --------------------------------------------------------

--
-- Table structure for table `review`
--

CREATE TABLE `review` (
  `review_id` varchar(10) NOT NULL,
  `customer_id` varchar(11) NOT NULL,
  `order_id` varchar(11) NOT NULL,
  `rating` int(1) NOT NULL,
  `comment` varchar(255) NOT NULL,
  `review_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `review`
--

INSERT INTO `review` (`review_id`, `customer_id`, `order_id`, `rating`, `comment`, `review_date`) VALUES
('R0001', 'CD000001', 'A0001', 4, 'The matcha latte was good and the staff were friendly', '2026-11-23'),
('R0002', 'CD000002', 'A0002', 5, 'The latte was good and the cats were so cute. Will come again!', '2026-10-12'),
('R0003', 'CD000003', 'A0003', 4, 'Nice cozy place and friendly staff and the cake was a little too sweet.', '2026-10-14'),
('R0004', 'CD000004', 'A0004', 5, 'Fast service and the pasta was good.', '2026-11-10'),
('R0005', 'CD000005', 'A0005', 3, 'Food was good but we waited about 25 minutes for our order', '2026-11-17'),
('R0006', 'CD000006', 'A0006', 4, 'Great atmosphere and the iced coffee was refreshing', '2026-11-24'),
('R0007', 'CD000007', 'A0007', 4, 'Best latte matcha I have tried. Staff were very polite', '2026-11-27');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `staff_id` varchar(11) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `job_title` text NOT NULL,
  `status` text NOT NULL,
  `phone` int(10) NOT NULL,
  `email` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`staff_id`, `full_name`, `job_title`, `status`, `phone`, `email`) VALUES
('STF001', 'Alaric Rowan', 'Delivery Driver', 'ON SHIFT', 16004814, 'AlaricRown@gmail.com'),
('STF002', 'Muhammad Imran Bin Ma’ruf Mua\'lim	 ', 'Delivery Driver', 'ON SHIFT', 138912045, '1mran.A\'lim@gmail.com'),
('STF003', 'Maura  Ölvir', 'Server', 'INACTIVE', 145628810, 'maOmaOliv@yahoo.com'),
('STF004', 'Elmira Rodriguez', 'Cat Care Specialist', 'ON SHIFT', 127842391, '3lmRodrz@outlook.com'),
('STF005', 'Luitger D\'Arcy', 'Cashier', 'ON SHIFT', 169031124, 'luiTger.DC07@gmail.com'),
('STF006', 'Ahmad Ammar Bin Siddiq\'', 'Barista', 'INACTIVE', 174415678, 'ammar.sid@outlook.com'),
('STF007', 'Muhammad Hafiz bin Abdullah', 'Delivery Driver', 'OFF DUTY', 198820193, 'hafz.abd@yahoo.com'),
('STF008', 'Wáng Xiǎomíng ', 'Server', 'ON SHIFT', 112345678, 'xiaowang@outlook.com'),
('STF009', 'Azharul Qalbi Bin Badr', 'Cashier', 'ON LEAVE', 126657789, 'azharqal@yahoo.com'),
('STF010', 'Lǐ Měilíng ', 'Cat Care Specialist', 'ON SHIFT', 137768890, 'meili@outlook.com'),
('STF011', 'Nurul Aisyah binti Zulkifli ', 'Server', 'INACTIVE', 148879901, 'nurul.zul@yahoo.com'),
('STF012', 'Asma\' Sumayyah Binti Syahid', 'Cashier', 'ON SHIFT', 169980012, 'asma.5yahd8@outlook.com'),
('STF013', 'Hirashi Yamamoto ', 'Barista', 'ON SHIFT', 171091123, 'ashi.Ymm0t0@outlook.com'),
('STF014', 'Nguyễn Thị Lan ', 'Cashier', 'OFF DUTY', 192109534, 'lan.nguyen@outlook.com'),
('STF015', 'Ānand Kumār a/l Vihaan', 'Delivery Driver', 'ON SHIFT', 124324456, 'anandkum@yahoo.com'),
('STF016', 'Liam O\'Connor', 'Delivery Driver', 'OFF DUTY', 135435567, 'L0.cnn0r@outlook.com'),
('STF017', 'Ryosuke Takahashi', 'Server', 'ON SHIFT', 146546678, 'Ryo5Taka@outlook.com'),
('STF018', 'Alden Onyx Bellwether', 'Delivery Driver', 'ON LEAVE', 167657789, 'AldenOnyx.xnight@outlook.com'),
('STF019', 'Nur Sufi Hidayah Binti Tengku Rayyan', 'Cat Care Specialist', 'OFF DUTY', 178768890, 'n.sufiyah_RaYyan@gmail.com'),
('STF020', 'Yaqzhan Taufiq Bin Dzulfaqar', 'Server', 'ON LEAVE', 144319857, 'dZzul_Taufiq20@gmail.com');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bill`
--
ALTER TABLE `bill`
  ADD PRIMARY KEY (`bill_id`),
  ADD KEY `customer_id` (`customer_id`,`order_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`customer_id`);

--
-- Indexes for table `dining table`
--
ALTER TABLE `dining table`
  ADD PRIMARY KEY (`table_number`);

--
-- Indexes for table `dishes`
--
ALTER TABLE `dishes`
  ADD PRIMARY KEY (`dishes_id`);

--
-- Indexes for table `order`
--
ALTER TABLE `order`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `customer_id` (`customer_id`,`table_number`,`dishes_id`,`staff_id`),
  ADD KEY `staff_id` (`staff_id`),
  ADD KEY `dishes_id` (`dishes_id`),
  ADD KEY `table_number` (`table_number`);

--
-- Indexes for table `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `customer_id` (`customer_id`,`order_id`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`staff_id`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bill`
--
ALTER TABLE `bill`
  ADD CONSTRAINT `bill_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `order` (`order_id`);

--
-- Constraints for table `order`
--
ALTER TABLE `order`
  ADD CONSTRAINT `order_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  ADD CONSTRAINT `order_ibfk_2` FOREIGN KEY (`staff_id`) REFERENCES `staff` (`staff_id`),
  ADD CONSTRAINT `order_ibfk_3` FOREIGN KEY (`dishes_id`) REFERENCES `dishes` (`dishes_id`),
  ADD CONSTRAINT `order_ibfk_4` FOREIGN KEY (`table_number`) REFERENCES `dining table` (`table_number`);

--
-- Constraints for table `review`
--
ALTER TABLE `review`
  ADD CONSTRAINT `review_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
