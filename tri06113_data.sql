-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost:3306
-- Thời gian đã tạo: Th12 30, 2026 lúc 12:36 AM
-- Phiên bản máy phục vụ: 10.6.28-MariaDB-cll-lve
-- Phiên bản PHP: 8.4.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `tri06113_data`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hd_articles`
--

CREATE TABLE `hd_articles` (
  `ID_AR` int(11) NOT NULL,
  `ID_MODULE` varchar(255) DEFAULT NULL,
  `NAME_AR` varchar(255) DEFAULT NULL,
  `DESC_AR` longtext DEFAULT NULL,
  `CONTENT_AR` longtext DEFAULT NULL,
  `IMAGE_AR` longtext DEFAULT NULL,
  `GROUP_ID` int(11) DEFAULT NULL,
  `SORT_INDEX` int(11) DEFAULT NULL,
  `VISIBLE_AR` tinyint(1) DEFAULT NULL,
  `DATE_CREATED` datetime DEFAULT NULL,
  `USER_CREATED` varchar(255) DEFAULT NULL,
  `DATE_MODIFIED` datetime DEFAULT NULL,
  `USER_MODIFIED` varchar(255) DEFAULT NULL,
  `LANGUAGE` varchar(255) DEFAULT 'Vi-VN',
  `PRIORITY` int(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `hd_articles`
--

INSERT INTO `hd_articles` (`ID_AR`, `ID_MODULE`, `NAME_AR`, `DESC_AR`, `CONTENT_AR`, `IMAGE_AR`, `GROUP_ID`, `SORT_INDEX`, `VISIBLE_AR`, `DATE_CREATED`, `USER_CREATED`, `DATE_MODIFIED`, `USER_MODIFIED`, `LANGUAGE`, `PRIORITY`) VALUES
(1, 'tuyendung', 'Apollo 11 was the spaceflight that landed', 'Apollo 11 was the spaceflight that landed the first humans, Americans Neil Armstrong and Buzz Aldrin, on the Moon on July 20th, 1969, at 20:18 UTC. Armstrong became the first to step onto the lunar surface 6 hours later on July 21st at 02:56 UTC.', 'Apollo 11 was the spaceflight that landed the first humans, Americans Neil Armstrong and Buzz Aldrin, on the Moon on July 20th, 1969, at 20:18 UTC. Armstrong became the first to step onto the lunar surface 6 hours later on July 21st at 02:56 UTC.', 'imagesUpload/hoi-nghi-quan-triet-cac-van-ban-quy-pham-phap-luat-moi-ve-xay-dung20180930011951.png', NULL, 1, 1, '2024-09-14 00:05:17', 'duyhh', '2024-09-14 00:05:23', 'duyhh', 'Vi-VN', 1),
(2, 'gioithieu', 'Về Triều Tiến', 'Lời đầu tiên Lãnh đạo công ty Cổ phần Xây dựng Triều Tiến xin gửi lời chào trân trọng và lời cảm ơn tới quý khách hàng, đối tác đã đồng hành, hợp tác, ủng hộ\r\nCông ty trong thời gian qua.', '<p>Thương hiệu x&acirc;y dựng: C&ocirc;ng ty cổ phần x&acirc;y dựng Triều Tiến (Triều Tiến) đ&atilde; được th&agrave;nh lập bởi c&aacute;c th&agrave;nh vi&ecirc;n ưu t&uacute; nhất, c&oacute; năng lực chuy&ecirc;n m&ocirc;n cao v&agrave; bề d&agrave;y kinh nghiệm về thi c&ocirc;ng x&acirc;y dựng. Ch&uacute;ng t&ocirc;i đ&atilde; v&agrave; đang thi c&ocirc;ng nhiều c&aacute;c c&ocirc;ng tr&igrave;nh kh&aacute;ch sạn, văn ph&ograve;ng l&agrave;m việc, hạ tầng c&oacute; quy m&ocirc; lớn, đ&aacute;p ứng y&ecirc;u cầu cao về kỹ thuật, mỹ thuật, chất lượng của Chủ đầu tư. Một số c&ocirc;ng tr&igrave;nh điển h&igrave;nh như: Nh&agrave; cao tầng, nh&agrave; h&agrave;ng, kh&aacute;ch sạn, c&ocirc;ng tr&igrave;nh c&ocirc;ng cộng điển h&igrave;nh:</p>\r\n', 'imagesUpload/ve-trieu-tien20240915014510.jpg', NULL, 1, 1, '2024-09-14 00:05:17', 'duyhh', '2024-09-15 01:45:10', 'Duy Hoàng(justeendh)', 'Vi-VN', 1),
(3, 'dichvucongty', 'Thi công xây dựng', 'Dịch vụ xây nhà trọn gói của Triều Tiến sẽ giúp bạn giải quyết các vấn đề của 1 công trình xây dựng như thủ tục cấp phép, thiết kế, giám sát, thi công.', NULL, 'imagesUpload/xay-dung-120240915002537.jpg', NULL, 0, 1, '2024-09-14 00:05:17', 'duyhh', '2024-09-15 00:38:32', 'Duy Hoàng(justeendh)', 'Vi-VN', 1),
(4, 'dichvucongty', 'Tư vấn thiết', 'Xây một ngôi nhà – không chỉ là việc sắp xếp bố cục – màu sắc, mà là nghệ thuật tạo ra không gian sống & làm việc giúp con người ở trong không gian đó đạt đến sự bình an.', NULL, 'imagesUpload/tu-van-thiet20240915002731.jpg', NULL, 1, 1, '2024-09-14 00:05:17', 'duyhh', '2024-09-15 00:30:13', 'Duy Hoàng(justeendh)', 'Vi-VN', 1),
(5, 'dichvucongty', 'Giám sát công trình', 'Triều Tiến sẽ giải đáp cho bạn tầm quan trọng của việc giám sát thi công và dịch vụ tư vấn giám sát thi công chuyên nghiệp mà Triều Tiến đem lại cho khách hàng.', NULL, 'imagesUpload/giam-sat-cong-trinh20240915003429.jpg', NULL, 2, 1, '2024-09-14 00:05:17', 'duyhh', '2024-09-15 00:34:29', 'Duy Hoàng(justeendh)', 'Vi-VN', 1),
(7, 'tintuc', 'Apollo 11 was the spaceflight that landed', 'Apollo 11 was the spaceflight that landed the first humans, Americans Neil Armstrong and Buzz Aldrin, on the Moon on July 20th, 1969, at 20:18 UTC.', 'Apollo 11 was the spaceflight that landed the first humans, Americans Neil Armstrong and Buzz Aldrin, on the Moon on July 20th, 1969, at 20:18 UTC. Armstrong became the first to step onto the lunar surface 6 hours later on July 21st at 02:56 UTC.', 'imagesUpload/hoi-nghi-quan-triet-cac-van-ban-quy-pham-phap-luat-moi-ve-xay-dung20180930011951.png', NULL, 1, 1, '2024-09-14 00:05:17', 'duyhh', '2024-09-14 00:05:23', 'duyhh', 'Vi-VN', 1),
(8, 'tintuc', 'Apollo 11 was the spaceflight that landed', 'Apollo 11 was the spaceflight that landed the first humans, Americans Neil Armstrong and Buzz Aldrin, on the Moon on July 20th, 1969, at 20:18 UTC.', 'Apollo 11 was the spaceflight that landed the first humans, Americans Neil Armstrong and Buzz Aldrin, on the Moon on July 20th, 1969, at 20:18 UTC. Armstrong became the first to step onto the lunar surface 6 hours later on July 21st at 02:56 UTC.', 'imagesUpload/hoi-nghi-quan-triet-cac-van-ban-quy-pham-phap-luat-moi-ve-xay-dung20180930011951.png', NULL, 1, 1, '2024-09-14 00:05:17', 'duyhh', '2024-09-14 00:05:23', 'duyhh', 'Vi-VN', 1),
(9, 'tintuc', 'Apollo 11 was the spaceflight that landed', 'Apollo 11 was the spaceflight that landed the first humans, Americans Neil Armstrong and Buzz Aldrin, on the Moon on July 20th, 1969, at 20:18 UTC.', 'Apollo 11 was the spaceflight that landed the first humans, Americans Neil Armstrong and Buzz Aldrin, on the Moon on July 20th, 1969, at 20:18 UTC. Armstrong became the first to step onto the lunar surface 6 hours later on July 21st at 02:56 UTC.', 'imagesUpload/hoi-nghi-quan-triet-cac-van-ban-quy-pham-phap-luat-moi-ve-xay-dung20180930011951.png', NULL, 1, 1, '2024-09-14 00:05:17', 'duyhh', '2024-09-14 00:05:23', 'duyhh', 'Vi-VN', 1),
(10, 'tintuc', 'Apollo 11 was the spaceflight that landed', 'Apollo 11 was the spaceflight that landed the first humans, Americans Neil Armstrong and Buzz Aldrin, on the Moon on July 20th, 1969, at 20:18 UTC.', 'Apollo 11 was the spaceflight that landed the first humans, Americans Neil Armstrong and Buzz Aldrin, on the Moon on July 20th, 1969, at 20:18 UTC. Armstrong became the first to step onto the lunar surface 6 hours later on July 21st at 02:56 UTC.', 'imagesUpload/hoi-nghi-quan-triet-cac-van-ban-quy-pham-phap-luat-moi-ve-xay-dung20180930011951.png', NULL, 1, 1, '2024-09-14 00:05:17', 'duyhh', '2024-09-14 00:05:23', 'duyhh', 'Vi-VN', 1),
(11, 'dichvucongty', 'Construction', 'Trieu Tien\'s full-package house construction service will help you solve problems of a construction project such as licensing procedures, design, supervision, and construction.', NULL, 'imagesUpload/xay-dung-120240915002537.jpg', NULL, 0, 1, '2024-09-14 00:05:17', 'duyhh', '2024-09-15 00:38:32', 'Duy Hoàng(justeendh)', 'En-US', 1),
(12, 'dichvucongty', 'Design consulting', 'Building a house is not just about arranging the layout and colors, but the art of creating a living and working space that helps people in that space achieve peace.', NULL, 'imagesUpload/tu-van-thiet20240915002731.jpg', NULL, 1, 1, '2024-09-14 00:05:17', 'duyhh', '2024-09-15 00:30:13', 'Duy Hoàng(justeendh)', 'En-US', 1),
(13, 'dichvucongty', 'Construction supervision', 'Trieu Tien will explain to you the importance of construction supervision and the professional construction supervision consulting service that Trieu Tien brings to customers.', NULL, 'imagesUpload/giam-sat-cong-trinh20240915003429.jpg', NULL, 2, 1, '2024-09-14 00:05:17', 'duyhh', '2024-09-15 00:34:29', 'Duy Hoàng(justeendh)', 'En-US', 1),
(14, 'gioithieu', 'About us', 'First of all, the leaders of Trieu Tien Construction Joint Stock Company would like to send our sincere greetings and thanks to our customers and partners who have accompanied, cooperated and supported the Company in the past time.', '<p>Construction brand: Trieu Tien Construction Joint Stock Company (Trieu Tien) was established by the most elite members, with high professional capacity and extensive experience in construction. We have been constructing many large-scale hotels, offices, and infrastructure projects, meeting the high technical, aesthetic, and quality requirements of the Investor. Some typical projects such as: High-rise buildings, restaurants, hotels, typical public works:</p>\r\n', 'imagesUpload/about-us20240915014537.jpg', NULL, 0, 1, '2024-09-15 01:44:05', 'Duy Hoàng(justeendh)', '2024-09-15 01:45:37', 'Duy Hoàng(justeendh)', 'En-US', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hd_contacts`
--

CREATE TABLE `hd_contacts` (
  `ID` int(11) NOT NULL,
  `TITLE_CONTACT` varchar(255) DEFAULT NULL,
  `NAME_CONTACT` varchar(255) DEFAULT NULL,
  `STATUS_CONTACT` int(11) DEFAULT NULL,
  `DATE_CREATED` datetime DEFAULT NULL,
  `EMAIL_CONTACT` varchar(255) DEFAULT NULL,
  `PHONE_CONTACT` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hd_groups`
--

CREATE TABLE `hd_groups` (
  `ID_MODULE` varchar(255) DEFAULT NULL,
  `ID_GR` int(255) NOT NULL,
  `NAME_GR` varchar(255) DEFAULT NULL,
  `DESC_GR` longtext DEFAULT NULL,
  `SORT_INDEX` int(255) DEFAULT NULL,
  `VISIBLE_GR` tinyint(1) DEFAULT NULL,
  `LANGUAGE` varchar(255) DEFAULT 'Vi-VN'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `hd_groups`
--

INSERT INTO `hd_groups` (`ID_MODULE`, `ID_GR`, `NAME_GR`, `DESC_GR`, `SORT_INDEX`, `VISIBLE_GR`, `LANGUAGE`) VALUES
('duan', 1, 'NHÀ Ở GIA ĐÌNH', 'Dự án Nhà ở gia đình', 1, 1, 'Vi-VN'),
('duan', 2, 'KHÁCH SẠN & NGHỈ DƯỠNG', 'DỰ ÁN KHÁCH SẠN VÀ KHU NGHỈ DƯỠNG', 0, 1, 'Vi-VN'),
('duan', 4, 'KHU CÔNG NGHIỆP - NHÀ XƯỞNG', 'Dự án Khu công nghiệp - Nhà xưởng', 0, 1, 'Vi-VN'),
('duan', 5, 'CĂN HỘ - VĂN PHÒNG CHO THUÊ', 'Dự án văn phòng cho thuê, dịch vụ lưu trú', 0, 1, 'Vi-VN'),
('duan', 7, 'HOTEL & RESORTS', '', 0, 1, 'En-US'),
('duan', 10, 'INDUSTRIAL PARK - FACTORY', '', 0, 1, 'En-US');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hd_images`
--

CREATE TABLE `hd_images` (
  `ID` int(11) NOT NULL,
  `ID_MODULE` varchar(255) DEFAULT NULL,
  `NAME_IMG` varchar(255) DEFAULT NULL,
  `REF_ID` varchar(255) DEFAULT NULL,
  `IMAGE_URL` longtext DEFAULT NULL,
  `GROUP_ID` int(11) DEFAULT NULL,
  `URL_LINK_IMG` longtext DEFAULT NULL,
  `VISIBLE_IMG` tinyint(1) DEFAULT NULL,
  `SORT_INDEX` int(11) DEFAULT NULL,
  `INFO_1` longtext DEFAULT NULL,
  `INFO_2` longtext DEFAULT NULL,
  `INFO_3` longtext DEFAULT NULL,
  `DATE_CREATED` datetime DEFAULT NULL,
  `USER_CREATED` varchar(255) DEFAULT NULL,
  `DATE_MODIFIED` datetime DEFAULT NULL,
  `USER_MODIFIED` varchar(255) DEFAULT NULL,
  `LANGUAGE` varchar(255) DEFAULT 'Vi-VN'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `hd_images`
--

INSERT INTO `hd_images` (`ID`, `ID_MODULE`, `NAME_IMG`, `REF_ID`, `IMAGE_URL`, `GROUP_ID`, `URL_LINK_IMG`, `VISIBLE_IMG`, `SORT_INDEX`, `INFO_1`, `INFO_2`, `INFO_3`, `DATE_CREATED`, `USER_CREATED`, `DATE_MODIFIED`, `USER_MODIFIED`, `LANGUAGE`) VALUES
(6, 'homeslide', 'Công ty Cổ Phần Xây Dựng Triều Tiến', '', 'imagesUpload/cong-ty-co-phan-xay-dung-trieu-tien20240914234145.jpg', NULL, '', 1, 1, '', '', '', '2024-09-14 00:15:53', 'duyhh', '2024-09-14 23:41:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(8, 'homeslide', 'Công ty Cổ Phần Xây Dựng Triều Tiến', '', 'imagesUpload/cong-ty-co-phan-xay-dung-trieu-tien20240914234220.jpg', NULL, '', 1, 1, '', '', '', '2024-09-14 00:15:53', 'duyhh', '2024-09-14 23:42:48', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(21, 'homeslide', 'Công ty Cổ Phần Xây Dựng Triều Tiến', '', 'imagesUpload/cong-ty-co-phan-xay-dung-trieu-tien20240915001320.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 00:13:20', 'Duy Hoàng(justeendh)', '2024-09-15 00:13:20', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(22, 'homeslide', 'Trieu Tien Construction Joint Stock Company', '', 'imagesUpload/trieu-tien-construction-joint-stock-company20240915001407.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 00:14:07', 'Duy Hoàng(justeendh)', '2024-09-15 00:14:07', 'Duy Hoàng(justeendh)', 'En-US'),
(23, 'homeslide', 'Trieu Tien Construction Joint Stock Company', '', 'imagesUpload/trieu-tien-construction-joint-stock-company20240915001424.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 00:14:24', 'Duy Hoàng(justeendh)', '2024-09-15 00:14:24', 'Duy Hoàng(justeendh)', 'En-US'),
(24, 'homeslide', 'Trieu Tien Construction Joint Stock Company', '', 'imagesUpload/trieu-tien-construction-joint-stock-company20240915001436.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 00:14:36', 'Duy Hoàng(justeendh)', '2024-09-15 00:14:36', 'Duy Hoàng(justeendh)', 'En-US'),
(25, 'hinhanh', 'Trieu Tien Construction Joint Stock Company', '', 'imagesUpload/trieu-tien-construction-joint-stock-company20240915004707.jpg', NULL, '', 1, 0, '', '', '', '2024-09-15 00:39:59', 'Duy Hoàng(justeendh)', '2024-09-15 00:47:07', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(26, 'hinhanh_ref_25', '', '25', 'imagesUpload/ActivitiesPhotos/1726336038-1538587788-GREENERY.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-09-15 00:47:18', 'Duy Hoàng(justeendh)', NULL, NULL, NULL),
(27, 'hinhanh_ref_25', '', '25', 'imagesUpload/ActivitiesPhotos/1726336038-1538587832-DRAGON.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-09-15 00:47:18', 'Duy Hoàng(justeendh)', NULL, NULL, NULL),
(28, 'hinhanh_ref_25', '', '25', 'imagesUpload/ActivitiesPhotos/1726336038-1538587852-KS-HAYDEN.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-09-15 00:47:18', 'Duy Hoàng(justeendh)', NULL, NULL, NULL),
(29, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/ho-so-nang-luc20240915005523.jpg', NULL, '', 1, 0, '', '', '', '2024-09-15 00:54:04', 'Duy Hoàng(justeendh)', '2024-09-15 00:55:23', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(31, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/ho-so-nang-luc20240915005714.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 00:57:14', 'Duy Hoàng(justeendh)', '2024-09-15 00:57:14', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(32, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/ho-so-nang-luc20240915011150.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(33, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/2120181014194458.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(34, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/2220181014194519.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(35, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/2320181015095310.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(36, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/2420181015095331.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(37, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/2520181015095356.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(38, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/2620181015095419.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(39, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/2720181015095441.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(40, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/2720200330010652.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(41, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/2820181015095503.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(42, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/2920181015095521.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(43, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/3020181015095541.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(44, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/3120181015095600.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(45, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/3220181015095617.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(46, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/3320181015095635.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(47, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/3420181015095654.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(48, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/3520181015095711.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(49, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/3620181015095735.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(50, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/3720181015095754.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(51, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/3820181015095811.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(52, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/420181014192733.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(53, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/520181014192750.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(54, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/620181019152915.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(55, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/720181019152941.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(56, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/820181019153010.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(57, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/920181019153041.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(58, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/1020181019153109.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(59, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/1120181019153129.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(60, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/1220181019153243.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(61, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/1320181019153307.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(62, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/1420181019153334.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(63, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/1520181019153417.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(64, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/1620181014194235.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(65, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/1620181014194257.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(66, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/1820181014194348.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(67, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/1920181014194418.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(68, 'hosonangluc', 'Hồ sơ năng lực', '', 'imagesUpload/2020181014194440.jpg', NULL, NULL, 1, 0, '', '', '', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', '2024-09-15 01:11:50', 'Duy Hoàng(justeendh)', 'Vi-VN'),
(69, 'duan_ref_6', '', '6', 'imagesUpload/ActivitiesPhotos/1726469639-LÊ ĐÌNH LÝ.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-09-16 13:53:59', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(70, 'duan_ref_7', '', '7', 'imagesUpload/ActivitiesPhotos/1726469809-nguyên gia.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-09-16 13:56:49', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(71, 'duan_ref_8', '', '8', 'imagesUpload/ActivitiesPhotos/1726470002-MONA LISA.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-09-16 14:00:02', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(72, 'duan_ref_9', '', '9', 'imagesUpload/ActivitiesPhotos/1729578807-xvnt.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 13:33:27', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(73, 'duan_ref_6', '', '6', 'imagesUpload/ActivitiesPhotos/1729578896-lê đình lý.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 13:34:56', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(74, 'duan_ref_8', '', '8', 'imagesUpload/ActivitiesPhotos/1729579323-mona lisa.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 13:42:03', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(75, 'duan_ref_10', '', '10', 'imagesUpload/ActivitiesPhotos/1729580009-green.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 13:53:29', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(76, 'duan_ref_10', '', '10', 'imagesUpload/ActivitiesPhotos/1729580022-nery.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 13:53:42', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(77, 'duan_ref_11', '', '11', 'imagesUpload/ActivitiesPhotos/1729580786-ks hà nội.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 14:06:26', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(78, 'duan_ref_12', '', '12', 'imagesUpload/ActivitiesPhotos/1729580944-ks seashore.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 14:09:04', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(79, 'duan_ref_13', '', '13', 'imagesUpload/ActivitiesPhotos/1729581233-nha chi hien.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 14:13:53', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(80, 'duan_ref_14', '', '14', 'imagesUpload/ActivitiesPhotos/1729581335-nhà anh nam.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 14:15:35', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(81, 'duan_ref_15', '', '15', 'imagesUpload/ActivitiesPhotos/1729581735-30.4.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 14:22:15', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(82, 'duan_ref_16', '', '16', 'imagesUpload/ActivitiesPhotos/1729581869-mr khiem.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 14:24:29', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(83, 'duan_ref_17', '', '17', 'imagesUpload/ActivitiesPhotos/1729582037-kho lanh.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 14:27:17', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(84, 'duan_ref_18', '', '18', 'imagesUpload/ActivitiesPhotos/1729582321-huynh hoa.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-10-22 14:32:01', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(85, 'doitac', 'NGÂN HÀNG TMCP HÀNG HẢI VIỆT NAM', '', 'imagesUpload/ngan-hang-tmcp-hang-hai-viet-nam20241022161044.jpg', NULL, 'https://www.msb.com.vn/vi/', 1, 0, '', '', '', '2024-10-22 14:51:10', 'Admin(trieutien_admin)', '2024-10-22 16:10:44', 'Admin(trieutien_admin)', 'Vi-VN'),
(86, 'doitac', 'TAIYO GROUP', '', 'imagesUpload/taiyo-group20241022150306.jpg', NULL, 'https://taiyogroup.vn/', 1, 0, '', '', '', '2024-10-22 15:03:06', 'Admin(trieutien_admin)', '2024-10-22 15:03:15', 'Admin(trieutien_admin)', 'Vi-VN'),
(87, 'doitac', 'GFDI GROUP', '', 'imagesUpload/gfdi-group20241022150507.jpg', NULL, NULL, 1, 0, '', '', '', '2024-10-22 15:05:07', 'Admin(trieutien_admin)', '2024-10-22 15:05:07', 'Admin(trieutien_admin)', 'Vi-VN'),
(88, 'duan_ref_19', '', '19', 'imagesUpload/ActivitiesPhotos/1733542171-atm1.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 10:29:31', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(89, 'duan_ref_19', '', '19', 'imagesUpload/ActivitiesPhotos/1733542178-atm2.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 10:29:38', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(90, 'duan_ref_19', '', '19', 'imagesUpload/ActivitiesPhotos/1733542182-atm3.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 10:29:42', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(91, 'duan_ref_19', '', '19', 'imagesUpload/ActivitiesPhotos/1733542187-atm4.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 10:29:47', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(92, 'duan_ref_19', '', '19', 'imagesUpload/ActivitiesPhotos/1733542205-z5194349584514_30fa2297f42453bd1e692bf2e7b150f7.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 10:30:05', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(93, 'duan_ref_20', '', '20', 'imagesUpload/ActivitiesPhotos/1733542263-cortex.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 10:31:03', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(94, 'duan_ref_20', '', '20', 'imagesUpload/ActivitiesPhotos/1733542270-crt2.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 10:31:10', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(96, 'duan_ref_20', '', '20', 'imagesUpload/ActivitiesPhotos/1733542315-crt1.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 10:31:55', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(97, 'duan_ref_20', '', '20', 'imagesUpload/ActivitiesPhotos/1733542356-crt3.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 10:32:36', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(98, 'duan_ref_6', '', '6', 'imagesUpload/ActivitiesPhotos/1733542490-phối cảnh.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 10:34:50', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(99, 'duan_ref_24', '', '24', 'imagesUpload/ActivitiesPhotos/1733543413-NVA2.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 10:50:13', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(100, 'duan_ref_24', '', '24', 'imagesUpload/ActivitiesPhotos/1733543441-NVA1.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 10:50:41', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(101, 'duan_ref_25', '', '25', 'imagesUpload/ActivitiesPhotos/1733545328-DANA CITI.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:22:08', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(102, 'duan_ref_25', '', '25', 'imagesUpload/ActivitiesPhotos/1733545333-DN CITI 2.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:22:13', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(103, 'duan_ref_26', '', '26', 'imagesUpload/ActivitiesPhotos/1733545703-RISE MOUT.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:28:23', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(105, 'duan_ref_10', '', '10', 'imagesUpload/ActivitiesPhotos/1733545777-GREEN 2.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:29:37', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(106, 'duan_ref_10', '', '10', 'imagesUpload/ActivitiesPhotos/1733545789-GREEN 1.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:29:49', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(107, 'duan_ref_27', '', '27', 'imagesUpload/ActivitiesPhotos/1733545963-HTC2.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:32:43', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(108, 'duan_ref_27', '', '27', 'imagesUpload/ActivitiesPhotos/1733545972-HTC.png', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:32:52', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(109, 'duan_ref_28', '', '28', 'imagesUpload/ActivitiesPhotos/1733546137-NQ1.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:35:37', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(110, 'duan_ref_28', '', '28', 'imagesUpload/ActivitiesPhotos/1733546146-NQ2.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:35:46', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(111, 'duan_ref_28', '', '28', 'imagesUpload/ActivitiesPhotos/1733546153-NQ3.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:35:53', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(112, 'duan_ref_29', '', '29', 'imagesUpload/ActivitiesPhotos/1733546433-MARINA.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:40:33', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(113, 'duan_ref_29', '', '29', 'imagesUpload/ActivitiesPhotos/1733546439-MRN1.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:40:39', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(114, 'duan_ref_29', '', '29', 'imagesUpload/ActivitiesPhotos/1733546443-MRN2.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-07 11:40:43', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(115, 'doitac', 'Vicoland Group', '', 'imagesUpload/vicoland-group20241207114702.jpg', NULL, '', 1, 0, '', '', '', '2024-12-07 11:47:02', 'Admin(trieutien_admin)', '2024-12-07 11:47:51', 'Admin(trieutien_admin)', 'Vi-VN'),
(116, 'doitac', 'ĐẤT XANH MIỀN TRUNG', '', 'imagesUpload/dat-xanh-mien-trung20241207114917.jpg', NULL, '', 1, 0, '', '', '', '2024-12-07 11:49:17', 'Admin(trieutien_admin)', '2024-12-07 11:49:20', 'Admin(trieutien_admin)', 'Vi-VN'),
(117, 'duan_ref_21', '', '21', 'imagesUpload/ActivitiesPhotos/1744443648-z6024572649947_12bfb93a0f5c7245074443f1cd6f59b6.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-12 14:40:48', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(118, 'duan_ref_21', '', '21', 'imagesUpload/ActivitiesPhotos/1744443653-z6180126301234_07ced344db0dc0caef72cd4d5301e812.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-04-12 14:40:53', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(119, 'duan_ref_21', '', '21', 'imagesUpload/ActivitiesPhotos/1748229396-z6581412780736_8904f5b9b5ed329581862533cd56e88f.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-26 10:16:36', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(120, 'duan_ref_21', '', '21', 'imagesUpload/ActivitiesPhotos/1748229401-z6639436503620_3db43c764926fa705c700466e09ea72c.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-26 10:16:41', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(121, 'duan_ref_21', '', '21', 'imagesUpload/ActivitiesPhotos/1748229406-z6639436520450_cf4930fc9c494c98ad2cec426ad2bfdd.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-26 10:16:46', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(122, 'duan_ref_18', '', '18', 'imagesUpload/ActivitiesPhotos/1748229469-pvđ2.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-26 10:17:49', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(123, 'duan_ref_18', '', '18', 'imagesUpload/ActivitiesPhotos/1748229478-pvđ3.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-26 10:17:58', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(124, 'duan_ref_18', '', '18', 'imagesUpload/ActivitiesPhotos/1748229478-pvđ4.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-26 10:17:58', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(125, 'duan_ref_18', '', '18', 'imagesUpload/ActivitiesPhotos/1748229483-phạm văn đồng huỳnh hoà.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-05-26 10:18:03', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(126, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006376-z6776865221437_5bff2a8068a16ebd27b4da65577aba1e.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:06:16', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(127, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006382-z6776865226483_8ca671856456124319caf2f66930f15f.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:06:22', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(128, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006389-z6776865228024_626b7b973f928d68a12457ebf8b0709e.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:06:29', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(129, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006397-z6776865231865_5e2f90a18bc372681c1fac7a38962b4f.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:06:37', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(130, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006403-z6776865239999_acf0a13dcf599ea9ff07958ebf0c29d8.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:06:43', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(131, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006408-z6783068706792_39456d48d2660cf4c1281b074907099d.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:06:48', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(132, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006420-z6879282771663_6f9fd0ddf44fcf74e88d125a5c1e7a5f.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:07:00', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(133, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006429-z6879282790936_0f41cbe76bf7dcfd0bf7c1f99fa39b87.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:07:09', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(134, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006438-z6879282799225_187d1c424dad977efbecebee2cbc7286.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:07:18', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(135, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006444-z7017069124351_97cb14205c8cb1f629d1da6c40315d5a.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:07:24', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(136, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006450-z7017069126094_6e42aac58bd7df9c1d5f35a02bc23e11.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:07:30', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(137, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006467-z7017069143816_d8aa841d91166f3222752f5af2c425eb.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:07:47', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(138, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006477-z7017069144888_2c8aa27027d39684a855bd0fb7d27058.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:07:57', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(139, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006484-z7017069145344_4c73e446c19e88d0bc7825a47d06dc0d.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:08:04', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(140, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006484-z7017069153782_6d84ff1f609fa5abf62b240b865d53a9.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:08:04', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(141, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006484-z7017069155540_8b1940967b93261b1515df275f2239b2.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:08:04', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(142, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1758006484-z7017069162432_1fc1b2d4f352352713e9d4e435146498.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:08:04', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(143, 'duan_ref_31', '', '31', 'imagesUpload/ActivitiesPhotos/1758006769-z6855125802179_3fbccb6af028f0f0f63abb66b9aec3de.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:12:49', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(144, 'duan_ref_31', '', '31', 'imagesUpload/ActivitiesPhotos/1758006776-z6872107624656_82e1b4dba87cbbb5ab6729085350da8e.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-16 14:12:56', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(146, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1798277494-1798277353554_1791268633565401151_3034978271336622074_e72dbfef9834d786ebf8d41e500e2368.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-26 16:31:34', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(147, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1798277501-1798277353580_1791268633565401151_3034978271336622074_054fd401842208ebfa6cc96dfaaa9f03.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-26 16:31:41', 'Admin(trieutien_admin)', NULL, NULL, NULL),
(148, 'duan_ref_30', '', '30', 'imagesUpload/ActivitiesPhotos/1798277507-1798277353597_1791268633565401151_3034978271336622074_e030131d11350289dfb47b3d88c3c0ae.jpg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-12-26 16:31:47', 'Admin(trieutien_admin)', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hd_infomations`
--

CREATE TABLE `hd_infomations` (
  `KEY_INFO` varchar(255) NOT NULL,
  `VAL_INFO` longtext DEFAULT NULL,
  `LANGUAGE` varchar(255) NOT NULL,
  `SORT_INDEX` int(255) DEFAULT NULL,
  `TYPE_INFO` varchar(255) DEFAULT NULL,
  `VISIBLE_EDIT` tinyint(1) DEFAULT NULL,
  `NAME_INFO` varchar(255) DEFAULT 'Vi-VN'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `hd_infomations`
--

INSERT INTO `hd_infomations` (`KEY_INFO`, `VAL_INFO`, `LANGUAGE`, `SORT_INDEX`, `TYPE_INFO`, `VISIBLE_EDIT`, `NAME_INFO`) VALUES
('companyfullname', 'Công ty Cổ Phần Xây Dựng Triều Tiến', 'En-US', 1, '1', 1, 'Tên Công ty'),
('companyfullname', 'Công ty Cổ Phần Xây Dựng Triều Tiến', 'Vi-VN', 1, '1', 1, 'Tên Công ty'),
('contactformintro', '<p>If upon making changes to your .htaccess file your website breaks, you can also check the Apache error log for additional debugging information. The Apache error log file is typically located in the</p>\r\n', 'En-US', 9, NULL, 1, 'Thông tin liên hệ'),
('contactformintro', '<p>If upon making changes to your .htaccess file your website breaks, you can also check the Apache error log for additional debugging information. The Apache error log file is typically located in the</p>\r\n', 'Vi-VN', 9, NULL, 1, 'Thông tin liên hệ'),
('email', 'info@trieutien.vn', 'En-US', 2, '1', 1, 'Email'),
('email', 'trieutien.jsc@gmail.com', 'Vi-VN', 2, '1', 1, 'Email'),
('fulladdress', '20-22 Nguyễn Khoa Chiêm, Phường Hoà Thọ Đông, Quận Cẩm Lệ, Đà Nẵng', 'En-US', 2, '1', 1, 'Địa chỉ'),
('fulladdress', '20-22 Nguyễn Khoa Chiêm, Phường Hoà Thọ Đông, Quận Cẩm Lệ, Đà Nẵng', 'Vi-VN', 2, '1', 1, 'Địa chỉ'),
('homeintro', '<p>First of all, the leaders of Trieu Tien Construction Joint Stock Company would like to send our sincere greetings and thanks to our customers and partners who have accompanied, cooperated and supported the Company in the past time.</p>\r\n', 'En-US', 6, NULL, 1, 'Giới thiệu trang chủ'),
('homeintro', '<p>Lời đầu ti&ecirc;n L&atilde;nh đạo C&ocirc;ng ty Cổ phần X&acirc;y dựng Triều Tiến xin gửi lời ch&agrave;o tr&acirc;n trọng v&agrave; lời cảm ơn tới qu&yacute; kh&aacute;ch h&agrave;ng, đối t&aacute;c đ&atilde; đồng h&agrave;nh, hợp t&aacute;c, ủng hộ C&ocirc;ng ty ch&uacute;ng t&ocirc;i&nbsp;trong thời gian qua.</p>\r\n', 'Vi-VN', 6, NULL, 1, 'Giới thiệu trang chủ'),
('homevideopopup', '', 'En-US', 7, '3', 1, 'Popup video'),
('homevideopopup', '', 'Vi-VN', 7, '3', 1, 'Popup video'),
('hsnl_download', 'https://www.youtube.com/watch?v=EIoMa9D2UyE', 'ALL', 8, '4', 1, 'Link tải HSNL'),
('mobile', '02363551286', 'En-US', 3, '1', 1, 'Di động'),
('mobile', '0905672000', 'Vi-VN', 3, '1', 1, 'Di động'),
('phone', '02363551286', 'En-US', 4, '1', 1, 'Số Bàn'),
('phone', '0903522448', 'Vi-VN', 4, '1', 1, 'Số Bàn'),
('shortaddress', '20-22 Nguyễn Khoa Chiêm, Hoà Thọ Đông, Cẩm Lệ, Đà Nẵng', 'En-US', 5, '1', 1, 'Địa chỉ ngắn'),
('shortaddress', '20-22 Nguyễn Khoa Chiêm, Hoà Thọ Đông, Cẩm Lệ, Đà Nẵng', 'Vi-VN', 5, '1', 1, 'Địa chỉ ngắn'),
('stopwebsite', '1', 'ALL', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hd_modules`
--

CREATE TABLE `hd_modules` (
  `ID_MODULE` varchar(255) NOT NULL,
  `NAME_MD` varchar(255) DEFAULT NULL,
  `TYPE_MD` int(255) DEFAULT NULL,
  `ALLOW_ACTION` varchar(255) DEFAULT NULL,
  `Vi_VN` varchar(255) DEFAULT NULL,
  `En_US` varchar(255) DEFAULT NULL,
  `SORT_INDEX` int(11) DEFAULT NULL,
  `IMAGE_WIDTH` int(11) DEFAULT NULL,
  `IMAGE_HEIGHT` int(11) DEFAULT NULL,
  `IMAGE_RATIO` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `hd_modules`
--

INSERT INTO `hd_modules` (`ID_MODULE`, `NAME_MD`, `TYPE_MD`, `ALLOW_ACTION`, `Vi_VN`, `En_US`, `SORT_INDEX`, `IMAGE_WIDTH`, `IMAGE_HEIGHT`, `IMAGE_RATIO`) VALUES
('dichvucongty', 'Dịch vụ công ty', 0, 'ADD,MODIFY,DELETE', 'Dịch vụ công ty', 'Our Services', 1, 64, 64, 1),
('doitac', 'Đối tác', 4, 'ADD,MODIFY,DELETE', 'Đối tác', 'Partners', 4, 715, 420, 1),
('duan', 'Dự án', 2, 'MANAGE_GROUP,MODIFY,ADD,DELETE,EDIT_CONTENT,DELETE', 'Dự án', 'Project', 3, 1035, 690, 1),
('gioithieu', 'Giới thiệu', 0, 'ADD,MODIFY,EDIT_CONTENT,DELETE', 'Giới thiệu', 'About us', 1, 1346, 690, 1),
('hinhanh', 'Hình ảnh', 3, 'ADD,MODIFY,DELETE', 'Hình ảnh', 'Photos', 3, NULL, NULL, NULL),
('homeslide', 'Hình ảnh', 4, 'ADD,MODIFY,DELETE', 'Sliders', 'Sliders', 4, 1346, 518, 1),
('hosonangluc', 'Hồ sơ năng lực', 4, 'ADD,MODIFY,EDIT_CONTENT,DELETE', 'Hồ sơ năng lực', 'Profile', 2, NULL, NULL, NULL),
('tintuc', 'Tin tức', 1, 'MANAGE_GROUP,ADD,DELETE', 'Tin tức', 'News', 5, 1035, 690, 1),
('tuyendung', 'Tuyển Dụng', 1, 'ADD,MODIFY,DELETE', 'Tuyển Dụng', 'Recruitment', 6, 1035, 690, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hd_projects`
--

CREATE TABLE `hd_projects` (
  `ID_PRJ` int(11) NOT NULL,
  `ID_MODULE` varchar(255) DEFAULT NULL,
  `GROUP_ID` int(11) DEFAULT NULL,
  `IMAGE_PRJ` longtext DEFAULT NULL,
  `NAME_PRJ` varchar(255) DEFAULT NULL,
  `VISIBLE_PRJ` tinyint(1) DEFAULT NULL,
  `DESC_PRJ` longtext DEFAULT NULL,
  `CONTENT_PRJ` longtext DEFAULT NULL,
  `HOST_PRJ` varchar(255) DEFAULT NULL,
  `LOCATION_PRJ` varchar(255) DEFAULT NULL,
  `YEAR_PRJ` int(11) DEFAULT NULL,
  `DATE_CREATED` datetime DEFAULT NULL,
  `USER_CREATED` varchar(255) DEFAULT NULL,
  `DATE_MODIFIED` datetime DEFAULT NULL,
  `USER_MODIFIED` varchar(255) DEFAULT NULL,
  `PRIORITY` int(255) DEFAULT NULL,
  `LANGUAGE` varchar(255) DEFAULT 'Vi-VN'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `hd_projects`
--

INSERT INTO `hd_projects` (`ID_PRJ`, `ID_MODULE`, `GROUP_ID`, `IMAGE_PRJ`, `NAME_PRJ`, `VISIBLE_PRJ`, `DESC_PRJ`, `CONTENT_PRJ`, `HOST_PRJ`, `LOCATION_PRJ`, `YEAR_PRJ`, `DATE_CREATED`, `USER_CREATED`, `DATE_MODIFIED`, `USER_MODIFIED`, `PRIORITY`, `LANGUAGE`) VALUES
(1, 'duan', 1, 'imagesUpload/ProjectsPhotos/biet-thu-tran-van-dung20240916091551.jpg', 'BIỆT THỰ ', 1, '', '', 'Trần Văn Dũng', 'Đường Bùi Tá Hán, Ngũ Hành Sơn, Đà Nẵng', 2022, '2024-09-14 00:33:10', 'duyhh', '2024-09-16 09:18:30', 'Admin(trieutien_admin)', 1, 'Vi-VN'),
(2, 'duan', 2, 'imagesUpload/ProjectsPhotos/khach-san-nghi-duong20240916090332.jpg', 'KHÁCH SẠN TÂN PHƯƠNG NAM', 1, '', '', 'CÔNG TY TNHH ĐẦU TƯ TỔNG HỢP TÂN PHƯƠNG NAM', 'Số 180 Bạch Đằng, Hải Châu, Đà Nẵng', 2022, '2024-09-16 09:03:32', 'Admin(trieutien_admin)', '2024-09-16 14:01:16', 'Admin(trieutien_admin)', 2, 'Vi-VN'),
(3, 'duan', 5, 'imagesUpload/ProjectsPhotos/toa-can-ho-taiyo-apartment20240916091045.jpg', 'TOÀ CĂN HỘ TAIYO APARTMENT', 1, '', '', 'TAIYO GROUP', 'Đường An Thượng 31, Ngũ Hành Sơn, Đà Nẵng', 2022, '2024-09-16 09:10:45', 'Admin(trieutien_admin)', '2024-09-16 09:18:34', 'Admin(trieutien_admin)', 1, 'Vi-VN'),
(4, 'duan', 5, 'imagesUpload/ProjectsPhotos/van-phong-cho-thue20240916091148.jpg', 'VĂN PHÒNG CHO THUÊ', 1, '', '', 'TẬP ĐOÀN GFDI', 'Đường 29/3, Hoà Xuân, Cẩm Lệ, Đà Nẵng', 2022, '2024-09-16 09:11:48', 'Admin(trieutien_admin)', '2024-09-16 09:14:13', 'Admin(trieutien_admin)', 2, 'Vi-VN'),
(5, 'duan', 5, 'imagesUpload/ProjectsPhotos/nha-o-ket-hop-van-phong-cho-thue20240916134600.jpg', 'NHÀ Ở KẾT HỢP VĂN PHÒNG CHO THUÊ', 1, '', '', 'BÀ NGUYỄN THỊ TOẠI', '28-30 NGUYỄN CHÍ THANH, HẢI CHÂU, ĐÀ NẴNG', 2022, '2024-09-16 13:46:00', 'Admin(trieutien_admin)', '2024-09-16 13:46:02', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(6, 'duan', 5, 'imagesUpload/ProjectsPhotos/nha-o-ket-hop-van-phong-lam-viec20241022133549.jpg', 'NHÀ Ở KẾT HỢP VĂN PHÒNG LÀM VIỆC', 1, '', '', 'CÔNG TY TNHH GIÁO DỤC ACADEMY AEC', '98 LÊ ĐÌNH LÝ, VĨNH TRUNG, THANH KHÊ, ĐÀ NẴNG', 2020, '2024-09-16 13:53:41', 'Admin(trieutien_admin)', '2024-12-07 10:35:02', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(7, 'duan', 2, 'imagesUpload/ProjectsPhotos/khach-san-nguyen-gia20240916135645.jpg', 'KHÁCH SẠN NGUYÊN GIA', 1, '', '', 'CÔNG TY TNHH MTV NGUYÊN LÊ GIA', 'ĐƯỜNG VÕ NGUYÊN GIÁP, THỌ QUANG, SƠN TRÀ, ĐÀ NẴNG', 2018, '2024-09-16 13:56:45', 'Admin(trieutien_admin)', '2024-09-16 13:57:01', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(8, 'duan', 2, 'imagesUpload/ProjectsPhotos/khach-san-mona-lisa20241022134227.jpg', 'KHÁCH SẠN MONA LISA', 1, '', '', 'CÔNG TY TNHH XD TM VÀ DV MTV MONA LISA VIỆT NAM', '18-20-22-24 PHAN TÔN, NGŨ HÀNH SƠN, ĐÀ NẴNG', 2019, '2024-09-16 13:59:56', 'Admin(trieutien_admin)', '2024-10-22 13:42:27', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(9, 'duan', 5, 'imagesUpload/ProjectsPhotos/nha-o-ket-hop-van-phong-cho-thue20241022133355.jpg', 'NHÀ Ở KẾT HỢP VĂN PHÒNG CHO THUÊ', 1, '', '', 'ÔNG NGUYỄN ĐỨC THỊNH', '73-79 Xô Viết Nghệ Tĩnh, P. Khuê Trung, Q. Cẩm Lệ, TP. Đà Nẵng', 2021, '2024-10-22 13:32:57', 'Admin(trieutien_admin)', '2024-10-22 13:33:55', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(10, 'duan', 2, 'imagesUpload/ProjectsPhotos/khach-san-greenery20241022135322.jpg', 'KHÁCH SẠN GREENERY', 1, '', '', 'CÔNG TY TNHH THƯƠNG MẠI DỊCH VỤ HXCB', '76 Hà Bổng, Phường Phước Mỹ, Quận Sơn Trà, TP. Đà Nẵng', 2016, '2024-10-22 13:53:22', 'Admin(trieutien_admin)', '2024-12-07 11:30:04', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(11, 'duan', 2, 'imagesUpload/ProjectsPhotos/khach-san-ha-noi20241022140618.jpg', 'KHÁCH SẠN HÀ NỘI', 1, '', '', 'CÔNG TY TNHH HƯNG NGỌC PHÚ', 'Đường Hà Kỳ Ngộ, P. Mân Thái, Q. Sơn Trà, TP. Đà Nẵng', 2016, '2024-10-22 14:06:18', 'Admin(trieutien_admin)', '2024-10-22 14:06:29', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(12, 'duan', 2, 'imagesUpload/ProjectsPhotos/khach-san-seashore20241022140852.jpg', 'KHÁCH SẠN SEASHORE', 1, '', '', 'CÔNG TY TNHH THƯƠNG MẠI VÀ DỊCH VỤ CHINVIN', 'Đường Hoàng Sa, Phường Mân Thái, Quận Sơn Trà, TP. Đà Nẵng', 2017, '2024-10-22 14:08:52', 'Admin(trieutien_admin)', '2024-10-22 14:09:06', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(13, 'duan', 5, 'imagesUpload/ProjectsPhotos/nha-o-gia-dinh-ket-hop-dich-vu-kinh-doanh-luu-tru-van-phong20241022141345.jpg', 'NHÀ Ở GIA ĐÌNH KẾT HỢP DỊCH VỤ KINH DOANH LƯU TRÚ, VĂN PHÒNG', 1, '', '', 'ÔNG NGUYỄN VĂN THỊNH - BÀ VÕ THỊ MINH HIỀN', 'Đường Trần Hưng Đạo, Phường An Hải Tây, Quận Sơn Trà, TP. Đà Nẵng', 2019, '2024-10-22 14:13:45', 'Admin(trieutien_admin)', '2024-10-22 14:13:56', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(14, 'duan', 5, 'imagesUpload/ProjectsPhotos/nha-o-gia-dinh-ket-hop-dich-vu-luu-tru20241022141524.jpg', 'NHÀ Ở GIA ĐÌNH KẾT HỢP DỊCH VỤ LƯU TRÚ', 1, '', '', 'ÔNG ĐẶNG VĂN NAM', 'Đường Bình Minh 1, Phường Bình Thuận, Quận Hải Châu, TP. Đà Nẵng', 2019, '2024-10-22 14:15:24', 'Admin(trieutien_admin)', '2024-10-22 14:15:38', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(15, 'duan', 5, 'imagesUpload/ProjectsPhotos/nha-o-nhan-vien-ket-hop-van-phong-lam-viec20241022142210.jpg', 'NHÀ Ở NHÂN VIÊN KẾT HỢP VĂN PHÒNG LÀM VIỆC', 1, '', '', 'CÔNG TY TNHH AN VIỆT TRẦN', '28-30 Đường 30/4, Phường Hoà Cường Bắc, Quận Hải Châu, TP. Đà Nẵng', 2020, '2024-10-22 14:22:10', 'Admin(trieutien_admin)', '2024-10-22 14:22:18', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(16, 'duan', 5, 'imagesUpload/ProjectsPhotos/nha-o-ket-hop-dich-vu-luu-tru20241022142422.jpg', 'NHÀ Ở KẾT HỢP DỊCH VỤ LƯU TRÚ', 1, '', '', 'Ông Đỗ Đức Khiêm', 'Đường An Thượng 29, Phường Mỹ An, Quận Ngũ Hành Sơn, TP. Đà Nẵng', 2020, '2024-10-22 14:24:22', 'Admin(trieutien_admin)', '2024-10-22 14:24:32', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(17, 'duan', 5, 'imagesUpload/ProjectsPhotos/kho-lanh20241022142708.jpg', 'KHO LẠNH', 1, '', '', 'Ông Nguyễn Quốc Sang', '426 Cách Mạng Tháng 8, P. Hoà Thọ Đông, Q. Cẩm Lệ, TP. Đà Nẵng', 2021, '2024-10-22 14:27:08', 'Admin(trieutien_admin)', '2024-12-07 10:33:37', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(18, 'duan', 1, 'imagesUpload/ProjectsPhotos/nha-o-gia-dinh20241022143154.jpg', 'NHÀ Ở GIA ĐÌNH', 1, '', '', 'Ông Huỳnh Hoà', '10 Phạm Văn Đồng, P. An Hải Bắc, Q. Sơn Trà, TP. Đà Nẵng', 2024, '2024-10-22 14:31:54', 'Admin(trieutien_admin)', '2025-05-26 10:18:23', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(19, 'duan', 4, 'imagesUpload/ProjectsPhotos/khu-trung-bay-hoi-thao-va-lam-viec-cong-cong20241207102914.jpg', 'KHU TRƯNG BÀY, HỘI THẢO VÀ LÀM VIỆC CÔNG CỘNG', 1, '', '', 'CÔNG TY TNHH MTV CÔNG NGHỆ ATOMA', 'KHU CÔNG NGHỆ CAO, XÃ HOÀ LIÊN, HUYỆN HOÀ VANG, TP ĐÀ NẮNG', 2022, '2024-10-22 14:42:19', 'Admin(trieutien_admin)', '2024-12-07 10:30:18', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(20, 'duan', 4, 'imagesUpload/ProjectsPhotos/nha-may-may-mac-cortex-viet-nam20241207103055.jpg', 'NHÀ MÁY MAY MẶC CORTEX VIỆT NAM', 1, '', '', 'CÔNG TY CỔ PHẦN XÂY DỰNG 105', 'KCN Liên Chiểu, Quận Liên Chiểu, TP. Đà Nẵng', 2020, '2024-10-22 14:43:52', 'Admin(trieutien_admin)', '2024-12-07 10:32:40', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(21, 'duan', 4, '', 'NHÀ XƯỞNG ĐỂ CHO THUÊ LẠI', 1, '', '', 'CÔNG TY CỔ PHẦN HELLO QUỐC TẾ VIỆT NAM', 'KCN Tứ Hạ, Hương Trà, Thừa Thiên Huế', 2024, '2024-10-22 14:45:06', 'Admin(trieutien_admin)', '2025-05-26 10:16:50', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(22, 'duan', 1, '', 'NHÀ Ở GIA ĐÌNH', 1, '', '', 'Ông Thái Văn Anh', '130-132 Đỗ Bá, Q. Ngũ Hành Sơn, TP. Đà Nẵng', 2024, '2024-10-22 14:46:25', 'Admin(trieutien_admin)', '2024-10-22 14:46:25', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(23, 'duan', 1, '', 'NHÀ Ở GIA ĐÌNH', 1, '', '', 'CÔNG TY TNHH ĐẦU TƯ TỔNG HỢP TÂN PHƯƠNG NAM', '8 Khuê Mỹ Đông 12, Quận Ngũ Hành Sơn, TP. Đà Nẵng', 2024, '2024-10-22 14:47:11', 'Admin(trieutien_admin)', '2024-10-22 14:47:11', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(24, 'duan', 5, 'imagesUpload/ProjectsPhotos/can-ho-van-phong-cho-thue20241207104959.jpg', 'VĂN PHÒNG NAM VIỆT Á', 1, '', '', 'CÔNG TY CP ĐẦU TƯ XÂY DỰNG VÀ PHÁT TRIỂN HẠ TẦNG NAM VIỆT Á', 'KHU A1-2 - ĐƯỜNG CHƯƠNG DƯƠNG - QUẬN NGŨ HÀNH SƠN - TP ĐÀ NẴNG', 2017, '2024-12-07 10:49:59', 'Admin(trieutien_admin)', '2024-12-07 11:22:37', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(25, 'duan', 2, 'imagesUpload/ProjectsPhotos/khach-san-dana-citi20241207112204.jpg', 'KHÁCH SẠN DANA CITI', 1, '', '', 'ÔNG TRƯƠNG ĐỨC HỒNG', 'ĐƯỜNG ĐÔNG KINH NGHĨA THỤC, QUẬN SƠN TRÀM TP ĐÀ NẴNG', 2015, '2024-12-07 11:22:04', 'Admin(trieutien_admin)', '2024-12-07 11:22:16', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(26, 'duan', 2, 'imagesUpload/ProjectsPhotos/resort-risemout20241207112454.jpg', 'RESORT RISEMOUT', 1, '', '', 'TẬP ĐOÀN VICOLAND', '120 ĐƯỜNG NGUYỄN VĂN THOẠI, QUẬN SƠN TRÀ, TP ĐÀ NẴNG', 2015, '2024-12-07 11:24:54', 'Admin(trieutien_admin)', '2024-12-07 11:44:41', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(27, 'duan', 5, 'imagesUpload/ProjectsPhotos/nha-lam-viec-htc-tai-mien-trung20241207113238.jpg', 'NHÀ LÀM VIỆC HTC TẠI MIỀN TRUNG', 1, '', '', 'CÔNG TY CP HTC ĐẦU TƯ PHÁT TRIỂN', 'KHU TÁI ĐỊNH CƯ HOÀ MINH 2, QUẬN LIÊN CHIỂU, TP ĐÀ NẴNG', 2014, '2024-12-07 11:32:38', 'Admin(trieutien_admin)', '2024-12-07 11:33:00', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(28, 'duan', 2, 'imagesUpload/ProjectsPhotos/day-nha-pho-thong-minh-ngo-quyen-shopping-street20241207113532.jpg', 'DÃY NHÀ PHỐ THÔNG MINH NGO QUYEN SHOPPING STREET', 1, '', '', 'CÔNG TY CỔ PHẦN ĐẤT XANH MIỀN TRUNG', 'ĐƯỜNG NGÔ QUYỀN, PHƯỜNG THỌ QUANG, QUẬN SƠN TRÀ, TP ĐÀ NẴNG', 2016, '2024-12-07 11:35:32', 'Admin(trieutien_admin)', '2024-12-07 11:36:09', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(29, 'duan', 2, 'imagesUpload/ProjectsPhotos/day-nha-pho-thong-minh-du-an-marina-complex20241207114027.jpg', 'DÃY NHÀ PHỐ THÔNG MINH DỰ ÁN MARINA COMPLEX', 1, '', '', 'CÔNG TY CỔ PHẦN ĐẤT XANH MIỀN TRUNG', 'ĐƯỜNG PHẠM HUY THÔNG, QUẬN SƠN TRÀ, TP ĐÀ NẴNG', 2016, '2024-12-07 11:40:27', 'Admin(trieutien_admin)', '2024-12-07 11:40:48', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(30, 'duan', 4, 'imagesUpload/ProjectsPhotos/trung-tam-thiet-ke-san-xuat-va-gia-cong-may-mac20250916140609.jpg', 'TRUNG TÂM THIẾT KẾ, SẢN XUẤT VÀ GIA CÔNG MAY MẶC', 1, '', '', 'CÔNG TY TNHH TEXWAY (VIỆT NAM)', 'KCN Tứ Hạ, Thị xã Hương Trà, Thành phố Huế', 3, '2025-09-16 14:06:09', 'Admin(trieutien_admin)', '2026-12-26 16:31:56', 'Admin(trieutien_admin)', NULL, 'Vi-VN'),
(31, 'duan', 4, 'imagesUpload/ProjectsPhotos/trung-tam-dieu-hanh-gia-cong-san-xuat-kinh-doanh-vat-lieu-xay-dung20250916141236.jpg', 'TRUNG TÂM ĐIỀU HÀNH GIA CÔNG, SẢN XUẤT, KINH DOANH VẬT LIỆU XÂY DỰNG', 1, '', '', 'CÔNG TY TNHH TẬP ĐOÀN RITA VÕ', 'Thửa 162 tờ bản đồ số 16, Quốc lộ 1A, phường Hòa Xuân, Tp Đà Nẵng ', 2, '2025-09-16 14:10:47', 'Admin(trieutien_admin)', '2025-09-16 14:13:26', 'Admin(trieutien_admin)', NULL, 'Vi-VN');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hd_userbybrowserlogs`
--

CREATE TABLE `hd_userbybrowserlogs` (
  `KEY__LOGS` varchar(50) NOT NULL,
  `TYPE_LOGS` varchar(255) DEFAULT NULL,
  `NAME_LOGS` varchar(255) DEFAULT NULL,
  `COUNTER` bigint(255) DEFAULT 0,
  `SHORT_NAME` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `hd_userbybrowserlogs`
--

INSERT INTO `hd_userbybrowserlogs` (`KEY__LOGS`, `TYPE_LOGS`, `NAME_LOGS`, `COUNTER`, `SHORT_NAME`) VALUES
('android', 'os', 'Android', 6281, 'Android'),
('apple', 'os', 'Apple OS', 1650, 'Apple OS'),
('chrome', 'browser', 'Google Chrome', 18817, 'Chrome'),
('crom', 'browser', 'Cốc cốc', 166, 'Cốc cốc'),
('edge', 'browser', 'Microsoft Edge', 12, 'Edge'),
('firefox', 'browser', 'Mozila Firefox', 2062, 'Firefox'),
('othersBrowser', 'browser', 'Others browsers', 35327, 'Others'),
('othersOs', 'os', 'Others', 47120, 'Others'),
('safari', 'browser', 'Apple Safari', 6358, 'Safari'),
('windows', 'os', 'Windows', 1882, 'Windows'),
('windows10', 'os', 'Windows 10', 5811, 'Windows 10');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hd_userbydatelogs`
--

CREATE TABLE `hd_userbydatelogs` (
  `DATE_ACCESS` varchar(40) NOT NULL,
  `COUNTER` bigint(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `hd_userbydatelogs`
--

INSERT INTO `hd_userbydatelogs` (`DATE_ACCESS`, `COUNTER`) VALUES
('2025-12-30', 57),
('2025-12-31', 72),
('2026-01-01', 83),
('2026-01-02', 63),
('2026-01-03', 58),
('2026-01-04', 79),
('2026-01-05', 56),
('2026-01-06', 52),
('2026-01-07', 51),
('2026-01-08', 86),
('2026-01-09', 73),
('2026-01-10', 59),
('2026-01-11', 71),
('2026-01-12', 51),
('2026-01-13', 121),
('2026-01-14', 56),
('2026-01-15', 60),
('2026-01-16', 43),
('2026-01-17', 42),
('2026-01-18', 55),
('2026-01-19', 40),
('2026-01-20', 43),
('2026-01-21', 113),
('2026-01-22', 63),
('2026-01-23', 91),
('2026-01-24', 112),
('2026-01-25', 112),
('2026-01-26', 85),
('2026-01-27', 118),
('2026-01-28', 61),
('2026-01-29', 119),
('2026-01-30', 138),
('2026-01-31', 87),
('2026-02-01', 82),
('2026-02-02', 75),
('2026-02-03', 84),
('2026-02-04', 158),
('2026-02-05', 95),
('2026-02-06', 137),
('2026-02-07', 95),
('2026-02-08', 33),
('2026-02-09', 69),
('2026-02-10', 168),
('2026-02-11', 82),
('2026-02-12', 55),
('2026-02-13', 72),
('2026-02-14', 78),
('2026-02-15', 131),
('2026-02-16', 78),
('2026-02-17', 133),
('2026-02-18', 81),
('2026-02-19', 58),
('2026-02-20', 76),
('2026-02-21', 74),
('2026-02-22', 72),
('2026-02-23', 92),
('2026-02-24', 132),
('2026-02-25', 81),
('2026-02-26', 82),
('2026-02-27', 101),
('2026-02-28', 108),
('2026-03-01', 91),
('2026-03-02', 165),
('2026-03-03', 167),
('2026-03-04', 100),
('2026-03-05', 120),
('2026-03-06', 164),
('2026-03-07', 106),
('2026-03-08', 92),
('2026-03-09', 141),
('2026-03-10', 127),
('2026-03-11', 102),
('2026-03-12', 80),
('2026-03-13', 114),
('2026-03-14', 91),
('2026-03-15', 110),
('2026-03-16', 137),
('2026-03-17', 106),
('2026-03-18', 110),
('2026-03-19', 111),
('2026-03-20', 93),
('2026-03-21', 95),
('2026-03-22', 103),
('2026-03-23', 96),
('2026-03-24', 111),
('2026-03-25', 146),
('2026-03-26', 100),
('2026-03-27', 102),
('2026-03-28', 119),
('2026-03-29', 96),
('2026-03-30', 137),
('2026-03-31', 125),
('2026-04-01', 139),
('2026-04-02', 167),
('2026-04-03', 172),
('2026-04-04', 130),
('2026-04-05', 102),
('2026-04-06', 129),
('2026-04-07', 150),
('2026-04-08', 99),
('2026-04-09', 114),
('2026-04-10', 104),
('2026-04-11', 118),
('2026-04-12', 83),
('2026-04-13', 117),
('2026-04-14', 107),
('2026-04-15', 118),
('2026-04-16', 101),
('2026-04-17', 89),
('2026-04-18', 89),
('2026-04-19', 128),
('2026-04-20', 95),
('2026-04-21', 136),
('2026-04-22', 130),
('2026-04-23', 100),
('2026-04-24', 156),
('2026-04-25', 75),
('2026-04-26', 72),
('2026-04-27', 77),
('2026-04-28', 93),
('2026-04-29', 101),
('2026-04-30', 113),
('2026-05-01', 66),
('2026-05-02', 57),
('2026-05-03', 65),
('2026-05-04', 105),
('2026-05-05', 71),
('2026-05-06', 136),
('2026-05-07', 71),
('2026-05-08', 55),
('2026-05-09', 56),
('2026-05-10', 59),
('2026-05-11', 48),
('2026-08-25', 168),
('2026-08-26', 110),
('2026-08-27', 145),
('2026-08-28', 71),
('2026-08-29', 131),
('2026-08-30', 63),
('2026-08-31', 36),
('2026-09-01', 59),
('2026-09-02', 78),
('2026-09-03', 77),
('2026-09-04', 56),
('2026-09-05', 68),
('2026-09-06', 69),
('2026-09-07', 56),
('2026-09-08', 83),
('2026-09-09', 80),
('2026-09-10', 95),
('2026-09-11', 74),
('2026-09-12', 77),
('2026-09-13', 41),
('2026-09-14', 40),
('2026-09-15', 69),
('2026-09-16', 59),
('2026-09-17', 75),
('2026-09-18', 68),
('2026-09-19', 59),
('2026-09-20', 39),
('2026-09-21', 49),
('2026-09-22', 103),
('2026-09-23', 71),
('2026-09-24', 94),
('2026-09-25', 52),
('2026-09-26', 95),
('2026-09-27', 49),
('2026-09-28', 176),
('2026-09-29', 108),
('2026-09-30', 121),
('2026-10-01', 59),
('2026-10-02', 99),
('2026-10-03', 63),
('2026-10-04', 52),
('2026-10-05', 108),
('2026-10-06', 166),
('2026-10-07', 62),
('2026-10-08', 142),
('2026-10-09', 132),
('2026-10-10', 82),
('2026-10-11', 115),
('2026-10-12', 152),
('2026-10-13', 102),
('2026-10-14', 77),
('2026-10-15', 72),
('2026-10-16', 68),
('2026-10-17', 84),
('2026-10-18', 49),
('2026-10-19', 61),
('2026-10-20', 155),
('2026-10-21', 76),
('2026-10-22', 69),
('2026-10-23', 57),
('2026-10-24', 54),
('2026-10-25', 50),
('2026-10-26', 63),
('2026-10-27', 91),
('2026-10-28', 86),
('2026-10-29', 108),
('2026-10-30', 123),
('2026-10-31', 63),
('2026-11-01', 55),
('2026-11-02', 41),
('2026-11-03', 81),
('2026-11-04', 93),
('2026-11-05', 86),
('2026-11-06', 70),
('2026-11-07', 58),
('2026-11-08', 56),
('2026-11-09', 97),
('2026-11-10', 163),
('2026-11-11', 87),
('2026-11-12', 81),
('2026-11-13', 146),
('2026-11-14', 64),
('2026-11-15', 66),
('2026-11-16', 59),
('2026-11-17', 172),
('2026-11-18', 85),
('2026-11-19', 90),
('2026-11-20', 175),
('2026-11-21', 59),
('2026-11-22', 134),
('2026-11-23', 81),
('2026-11-24', 47),
('2026-11-25', 128),
('2026-11-26', 62),
('2026-11-27', 67),
('2026-11-28', 95),
('2026-11-29', 31),
('2026-11-30', 47),
('2026-12-01', 114),
('2026-12-02', 65),
('2026-12-03', 73),
('2026-12-04', 85),
('2026-12-05', 59),
('2026-12-06', 47),
('2026-12-07', 76),
('2026-12-08', 99),
('2026-12-09', 137),
('2026-12-10', 116),
('2026-12-11', 79),
('2026-12-12', 154),
('2026-12-13', 112),
('2026-12-14', 98),
('2026-12-15', 151),
('2026-12-16', 173),
('2026-12-17', 192),
('2026-12-18', 105),
('2026-12-19', 133),
('2026-12-20', 86),
('2026-12-21', 87),
('2026-12-22', 76),
('2026-12-23', 129),
('2026-12-24', 141),
('2026-12-25', 130),
('2026-12-26', 84),
('2026-12-27', 71),
('2026-12-28', 96),
('2026-12-29', 178),
('2026-12-30', 7);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hd_users`
--

CREATE TABLE `hd_users` (
  `ID` int(11) NOT NULL,
  `USERNAME` varchar(255) DEFAULT NULL,
  `FULL_NAME` varchar(255) DEFAULT NULL,
  `LAST_LOGIN` datetime DEFAULT NULL,
  `PASSWORD` varchar(255) DEFAULT NULL,
  `IS_ADMIN` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci ROW_FORMAT=DYNAMIC;

--
-- Đang đổ dữ liệu cho bảng `hd_users`
--

INSERT INTO `hd_users` (`ID`, `USERNAME`, `FULL_NAME`, `LAST_LOGIN`, `PASSWORD`, `IS_ADMIN`) VALUES
(1, 'justeendh', 'Duy Hoàng', '2024-09-14 02:48:50', '77cca2edb9b78ceaebb9f8dec2dc44ef', 1),
(2, 'trieutien_admin', 'Admin', '2024-09-14 02:48:50', '1fd58ea0fd1a06dd3efe847bd9abdebd', 1);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `hd_articles`
--
ALTER TABLE `hd_articles`
  ADD PRIMARY KEY (`ID_AR`) USING BTREE;

--
-- Chỉ mục cho bảng `hd_contacts`
--
ALTER TABLE `hd_contacts`
  ADD PRIMARY KEY (`ID`) USING BTREE;

--
-- Chỉ mục cho bảng `hd_groups`
--
ALTER TABLE `hd_groups`
  ADD PRIMARY KEY (`ID_GR`) USING BTREE;

--
-- Chỉ mục cho bảng `hd_images`
--
ALTER TABLE `hd_images`
  ADD PRIMARY KEY (`ID`) USING BTREE;

--
-- Chỉ mục cho bảng `hd_infomations`
--
ALTER TABLE `hd_infomations`
  ADD PRIMARY KEY (`KEY_INFO`,`LANGUAGE`) USING BTREE;

--
-- Chỉ mục cho bảng `hd_modules`
--
ALTER TABLE `hd_modules`
  ADD PRIMARY KEY (`ID_MODULE`) USING BTREE;

--
-- Chỉ mục cho bảng `hd_projects`
--
ALTER TABLE `hd_projects`
  ADD PRIMARY KEY (`ID_PRJ`) USING BTREE;

--
-- Chỉ mục cho bảng `hd_userbybrowserlogs`
--
ALTER TABLE `hd_userbybrowserlogs`
  ADD PRIMARY KEY (`KEY__LOGS`) USING BTREE;

--
-- Chỉ mục cho bảng `hd_userbydatelogs`
--
ALTER TABLE `hd_userbydatelogs`
  ADD PRIMARY KEY (`DATE_ACCESS`) USING BTREE;

--
-- Chỉ mục cho bảng `hd_users`
--
ALTER TABLE `hd_users`
  ADD PRIMARY KEY (`ID`) USING BTREE;

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `hd_articles`
--
ALTER TABLE `hd_articles`
  MODIFY `ID_AR` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT cho bảng `hd_groups`
--
ALTER TABLE `hd_groups`
  MODIFY `ID_GR` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `hd_images`
--
ALTER TABLE `hd_images`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=149;

--
-- AUTO_INCREMENT cho bảng `hd_projects`
--
ALTER TABLE `hd_projects`
  MODIFY `ID_PRJ` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT cho bảng `hd_users`
--
ALTER TABLE `hd_users`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
