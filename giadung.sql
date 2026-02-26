-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 14, 2025 at 03:50 AM
-- Server version: 10.4.27-MariaDB
-- PHP Version: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `giadung`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(250) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`) VALUES
(1, 'Đồ dùng nhà bếp'),
(2, 'Đồ gia dụng điện'),
(3, 'Đồ dùng vệ sinh');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `code` varchar(50) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `fullname` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `note` text DEFAULT NULL,
  `order_date` datetime DEFAULT current_timestamp(),
  `status` int(11) DEFAULT 1,
  `total_money` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `code`, `user_id`, `fullname`, `email`, `phone`, `address`, `note`, `order_date`, `status`, `total_money`) VALUES
(1, NULL, 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-11 21:22:05', 0, 1080000),
(2, 'ORD-27JMLE', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-12 08:59:55', 1, 130000),
(3, 'ORD-SIM5BB', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-12 10:33:42', 3, 11180000),
(4, 'ORD-G3G7W2', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-12 11:10:09', 1, 1810000),
(5, 'ORD-2X3HL7', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-12 14:51:33', 3, 350000),
(6, 'ORD-JBSY9S', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-13 14:30:23', 3, 180000),
(7, 'ORD-7GRBBP', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-13 15:13:39', 3, 350000),
(8, 'ORD-B91XHT', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-14 07:50:34', 1, 980000),
(9, 'ORD-PB9QM0', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-14 07:54:00', 1, 1090000),
(10, 'ORD-O1DHTS', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-14 07:54:22', 1, 980000),
(11, 'ORD-IZBGA1', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-14 07:58:23', 0, 180000),
(12, 'ORD-20BBBJ', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-14 08:07:05', 0, 180000),
(13, 'ORD-RHIUS1', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-14 08:10:10', 0, 140000),
(14, 'ORD-MXJ91B', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-14 08:10:48', 0, 480000),
(15, 'ORD-80OMT3', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-14 08:11:30', 0, 180000),
(16, 'ORD-3KBM6M', 4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân, Thành Phố Huế', '', '2025-12-14 09:11:06', 2, 4530000);

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `total` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `order_id`, `product_id`, `product_name`, `price`, `quantity`, `total`) VALUES
(1, 1, 4, 'Bộ dao bếp Nhật cao cấp 6 món', 950000, 1, 950000),
(2, 1, 3, 'Thớt gỗ nghiến kháng khuẩn', 150000, 1, 150000),
(3, 2, 3, 'Thớt gỗ nghiến kháng khuẩn', 150000, 1, 150000),
(4, 3, 3, 'Thớt gỗ nghiến kháng khuẩn', 150000, 5, 750000),
(5, 3, 4, 'Bộ dao bếp Nhật cao cấp 6 món', 950000, 11, 10450000),
(6, 4, 6, 'Giá đựng bát đĩa 2 tầng', 450000, 3, 1350000),
(7, 4, 8, 'Cây lau nhà tự vắt 360 độ', 480000, 1, 480000),
(8, 5, 2, 'Chảo chống dính size 28cm', 320000, 1, 320000),
(9, 6, 3, 'Thớt gỗ nghiến kháng khuẩn', 150000, 1, 150000),
(10, 7, 2, 'Chảo chống dính size 28cm', 320000, 1, 320000),
(11, 8, 4, 'Bộ dao bếp Nhật cao cấp 6 món', 950000, 1, 950000),
(12, 9, 4, 'Bộ dao bếp Nhật cao cấp 6 món', 950000, 1, 950000),
(13, 9, 7, 'Hộp đựng gia vị 4 ngăn', 110000, 1, 110000),
(14, 10, 4, 'Bộ dao bếp Nhật cao cấp 6 món', 950000, 1, 950000),
(15, 11, 3, 'Thớt gỗ nghiến kháng khuẩn', 150000, 1, 150000),
(16, 12, 3, 'Thớt gỗ nghiến kháng khuẩn', 150000, 1, 150000),
(17, 13, 7, 'Hộp đựng gia vị 4 ngăn', 110000, 1, 110000),
(18, 14, 6, 'Giá đựng bát đĩa 2 tầng', 450000, 1, 450000),
(19, 15, 3, 'Thớt gỗ nghiến kháng khuẩn', 150000, 1, 150000),
(20, 16, 10, 'Bếp từ đôi Kangaroo', 4500000, 1, 4500000);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(250) NOT NULL,
  `image` varchar(250) NOT NULL,
  `price` double NOT NULL DEFAULT 0,
  `quantity` int(6) NOT NULL DEFAULT 0,
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `id_category` int(11) DEFAULT NULL,
  `description` mediumtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `image`, `price`, `quantity`, `status`, `id_category`, `description`) VALUES
(2, 'Chảo chống dính size 28cm', 'chao-chong-dinh-28.jpg', 320000, 120, 1, 1, 'Chảo sâu lòng 28cm, lớp chống dính Whitford (Mỹ) bền bỉ, không PFOA. Dùng ít dầu mỡ, dễ vệ sinh, chiên xào ngon hơn.'),
(3, 'Thớt gỗ nghiến kháng khuẩn', 'thot-go-nghien.jpg', 150000, 85, 1, 1, 'Thớt gỗ nghiến nguyên khối, không mùn, kháng khuẩn tự nhiên. Bề mặt cứng cáp, không làm cùn dao, an toàn tuyệt đối.'),
(4, 'Bộ dao bếp Nhật cao cấp 6 món', 'bo-dao-nhat.jpg', 950000, 35, 1, 1, 'Bộ dao bếp Nhật cao cấp 6 món, lưỡi thép không gỉ nguyên khối, siêu sắc bén. Đa năng đáp ứng mọi nhu cầu sơ chế, có hộp đựng sang trọng.'),
(5, 'Bình đựng dầu ăn thủy tinh', 'binh-dau-thuy-tinh.jpg', 80000, 200, 1, 1, 'Bình thủy tinh cao cấp, dung tích 500ml, có vòi rót thông minh chống rò rỉ. Giúp kiểm soát lượng dầu, giữ dầu ăn sạch sẽ.'),
(6, 'Giá đựng bát đĩa 2 tầng', 'gia-bat-dia.jpg', 450000, 60, 1, 1, 'Giá inox 2 tầng, chống gỉ sét, thiết kế thoát nước nhanh. Giúp không gian bếp gọn gàng, bát đĩa luôn khô ráo.'),
(7, 'Hộp đựng gia vị 4 ngăn', 'hop-gia-vi.jpg', 110000, 150, 1, 1, 'Hộp đựng gia vị bằng nhựa PP cao cấp, thiết kế 4 ngăn riêng biệt. Kèm thìa nhỏ, giúp bảo quản gia vị tránh ẩm mốc.'),
(8, 'Cây lau nhà tự vắt 360 độ', 'cay-lau-nha-360.jpg', 480000, 75, 1, 1, 'Cây lau nhà tự vắt ly tâm 360 độ, không cần dùng tay. Thân inox chắc chắn, bông lau siêu thấm hút, làm sạch mọi ngóc ngách.'),
(9, 'Máy rửa chén độc lập Bosch', 'may-rua-chen-bosch.jpg', 18990000, 15, 1, 2, 'Máy rửa chén độc lập 12 bộ, công nghệ ActiveWater tiết kiệm nước. 6 chương trình rửa, sấy khô hiệu quả, vận hành siêu êm ái.'),
(10, 'Bếp từ đôi Kangaroo', 'bep-tu-kangaroo.jpg', 4500000, 40, 1, 2, 'Bếp từ đôi mặt kính Ceramic chịu nhiệt, công nghệ Inverter tiết kiệm điện. 2 vùng nấu cảm ứng độc lập, an toàn và dễ sử dụng.'),
(11, 'Lò vi sóng Sharp 20L', 'lo-vi-song-sharp.jpg', 1850000, 55, 1, 2, 'Lò vi sóng dung tích 20L, công suất 800W, tích hợp 5 mức công suất. Chức năng rã đông nhanh, hâm nóng tiện lợi, thiết kế hiện đại.'),
(12, 'Nồi cơm điện tử Toshiba 1.8L', 'noi-com-toshiba.jpg', 1150000, 90, 1, 2, 'Nồi cơm điện tử cao tần (IH), dung tích 1.8L. Công nghệ nấu 3D giữ nhiệt, cơm chín đều, dẻo thơm. Có chức năng hẹn giờ nấu.'),
(13, 'Máy xay sinh tố đa năng Philips', 'may-xay-philips.jpg', 750000, 110, 1, 2, 'Máy xay sinh tố đa năng Philips, công suất 600W, lưỡi dao 4 cánh bằng thép không gỉ. Kèm 2 cối xay, xay nhuyễn đá và thực phẩm cứng dễ dàng.'),
(14, 'Máy lọc không khí Xiaomi', 'may-loc-khong-khi-xiaomi.jpg', 3500000, 30, 1, 2, 'Máy lọc không khí Xiaomi lọc sạch không khí, loại bỏ bụi mịn PM2.5, khử mùi hôi hiệu quả. Điều khiển qua ứng dụng, phù hợp phòng 40-50m².'),
(15, 'Quạt điều hòa Sunhouse', 'quat-dieu-hoa.jpg', 2990000, 25, 1, 2, 'Quạt làm mát không khí bằng hơi nước, giảm nhiệt độ nhanh chóng. Tiết kiệm điện hơn điều hòa, có chức năng tạo ion âm.'),
(16, 'Bàn là hơi nước đứng Tefal', 'ban-la-tefal.jpg', 1500000, 65, 1, 2, 'Bàn là hơi nước đứng công suất 1800W, làm phẳng quần áo nhanh chóng. Dùng cho cả các loại vải khó ủi như lụa, vest.'),
(17, 'Máy hút bụi cầm tay Deerma', 'may-hut-bui-deerma.jpg', 990000, 80, 1, 2, 'Máy hút bụi cầm tay không dây, lực hút mạnh 15.000Pa. Thiết kế nhỏ gọn, dễ dàng vệ sinh xe hơi, sofa và các góc nhỏ.'),
(18, 'Ấm siêu tốc Lock&Lock 1.7L', 'am-sieu-toc-lock.jpg', 400000, 180, 1, 2, 'Ấm đun nước siêu tốc, thân bình Inox 304, đun sôi 1.7L trong 5 phút. Tự ngắt điện an toàn khi nước cạn, bảo vệ quá nhiệt.'),
(19, 'Máy ép trái cây tốc độ chậm', 'may-ep-cham.jpg', 2200000, 20, 1, 2, 'Máy ép chậm giữ trọn vitamin và hương vị tự nhiên của trái cây. Bã khô, không gây tiếng ồn lớn, dễ tháo lắp và rửa sạch.'),
(20, 'Máy làm sữa hạt Olivo', 'may-lam-sua-hat.jpg', 1950000, 45, 1, 2, 'Máy làm sữa hạt tự động, đa chức năng: nấu cháo, súp, xay sinh tố. Lưỡi dao 8 cánh, làm nóng nhanh, an toàn cho sức khỏe.'),
(21, 'Bàn chải điện Oral-B', 'ban-chai-dien-oralb.jpg', 1200000, 70, 1, 3, 'Bàn chải điện công nghệ sóng âm, làm sạch sâu từng kẽ răng. Loại bỏ mảng bám tốt hơn 100% so với bàn chải thường.'),
(22, 'Nước rửa chén Sunlight chanh', 'nuoc-rua-chen-sunlight.jpg', 55000, 300, 1, 3, 'Nước rửa chén Sunlight công thức đậm đặc, sức mạnh 100 chanh tươi, đánh bay dầu mỡ cứng đầu. Mùi hương dịu nhẹ, không làm khô da tay.'),
(23, 'Nước giặt OMO Matic cửa trên', 'nuoc-giat-omo.jpg', 180000, 250, 1, 3, 'Nước giặt máy OMO Matic cửa trước/trên, công nghệ làm sạch xoáy sâu, đánh tan vết bẩn. Hương Comfort thơm lâu, giữ quần áo luôn mới.'),
(24, 'Giấy vệ sinh cuộn lớn Posy', 'giay-ve-sinh-posy.jpg', 75000, 400, 1, 3, 'Giấy vệ sinh 3 lớp mềm mịn, dai, không bụi, tan nhanh trong nước. Sản xuất từ bột giấy nguyên sinh, an toàn cho da nhạy cảm.'),
(25, 'Dung dịch lau sàn gỗ Lix', 'lau-san-go-lix.jpg', 65000, 190, 1, 3, 'Nước lau sàn chuyên dụng cho sàn gỗ, công thức bảo vệ bề mặt, không gây trơn trượt. Hương hoa tự nhiên, giúp sàn nhà sạch bóng và thơm mát.'),
(26, 'Tẩy bồn cầu Vim diệt khuẩn', 'tay-bon-cau-vim.jpg', 45000, 220, 1, 3, 'Tẩy siêu sạch mọi vi khuẩn'),
(27, 'Khăn lau đa năng microfiber', 'khan-lau-microfiber.jpg', 35000, 350, 1, 3, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(250) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `email` varchar(250) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `phone` varchar(15) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `password` varchar(250) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `role` varchar(5) NOT NULL,
  `gender` enum('Nam','Nữ','Khác') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `birthday` date DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password`, `role`, `gender`, `birthday`, `avatar`, `created_at`) VALUES
(4, 'Nguyễn Hữu Thiện', 'nguyenkiin69@gmail.com', '0375146572', '202cb962ac59075b964b07152d234b70', '', 'Nam', '2004-04-27', NULL, '2025-12-07 02:10:29'),
(6, 'admin', 'admin123@gmail.com', '1234567891', '202cb962ac59075b964b07152d234b70', 'admin', 'Nam', '2004-02-01', NULL, '2025-12-07 02:10:29'),
(7, 'Brennan MENEREY', 'levandung@company.vn', '1236567891', '202cb962ac59075b964b07152d234b70', '', 'Nữ', NULL, NULL, '2025-12-07 02:10:29'),
(9, 'nguyen thien', 'thienguyen2704.01@gmail.com', '1234567899', '202cb962ac59075b964b07152d234b70', '', 'Nam', NULL, NULL, '2025-12-07 02:33:52'),
(16, 'dat nguyen', 'dat@gmail.com', '1234567834', '202cb962ac59075b964b07152d234b70', '', 'Nam', NULL, NULL, '2025-12-11 04:41:39');

-- --------------------------------------------------------

--
-- Table structure for table `user_addresses`
--

CREATE TABLE `user_addresses` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `address_detail` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_addresses`
--

INSERT INTO `user_addresses` (`id`, `user_id`, `address_detail`, `city`) VALUES
(1, 4, 'kiệt 4,tổ dân phố Dạ Lê, phường Thuỷ Vân', 'Thành Phố Huế');

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `discount_amount` double DEFAULT 0,
  `expiry_date` date DEFAULT NULL,
  `quantity` int(11) DEFAULT 10,
  `status` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`id`, `code`, `discount_amount`, `expiry_date`, `quantity`, `status`) VALUES
(1, 'GIAM50K', 50000, '2025-12-31', 100, 1),
(3, 'FREESHIP12', 30000, '2026-12-31', 100, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_category` (`id_category`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `user_addresses`
--
ALTER TABLE `user_addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`id_category`) REFERENCES `categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD CONSTRAINT `fk_user_addr_profile` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
