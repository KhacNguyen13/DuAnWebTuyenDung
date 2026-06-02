-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 11, 2025 lúc 06:48 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `tuyendung`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `applications`
--

CREATE TABLE `applications` (
  `application_id` int(11) NOT NULL,
  `job_id` int(11) DEFAULT NULL,
  `seeker_id` int(11) DEFAULT NULL,
  `resume_id` int(11) DEFAULT NULL,
  `cv_id` int(11) DEFAULT NULL,
  `cover_letter` text DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `applied_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

--
-- Đang đổ dữ liệu cho bảng `applications`
--

INSERT INTO `applications` (`application_id`, `job_id`, `seeker_id`, `resume_id`, `cv_id`, `cover_letter`, `status`, `applied_at`) VALUES
(2, 2, 1, NULL, NULL, 'Tôi có thể đảm nhiệm cả frontend và backend.', 'reviewed', '2025-04-03 09:30:00'),
(3, 3, 2, NULL, NULL, 'Mong muốn hợp tác lâu dài trong Marketing.', 'accepted', '2025-04-06 10:00:00'),
(4, 4, 4, NULL, NULL, 'Tôi đam mê thiết kế sáng tạo.', 'pending', '2025-04-08 11:00:00'),
(5, 6, 3, NULL, NULL, 'Ứng tuyển vị trí QA/QC.', 'reviewed', '2025-04-12 12:00:00');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `article_categories`
--

CREATE TABLE `article_categories` (
  `category_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `article_category_map`
--

CREATE TABLE `article_category_map` (
  `article_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `article_tags`
--

CREATE TABLE `article_tags` (
  `tag_id` int(11) NOT NULL,
  `name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `article_tag_map`
--

CREATE TABLE `article_tag_map` (
  `article_id` int(11) NOT NULL,
  `tag_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `career_articles`
--

CREATE TABLE `career_articles` (
  `article_id` int(11) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `author_id` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cv_uploads`
--

CREATE TABLE `cv_uploads` (
  `cv_id` int(11) NOT NULL,
  `seeker_id` int(11) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `file_type` varchar(255) DEFAULT NULL,
  `uploaded_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `employers`
--

CREATE TABLE `employers` (
  `employer_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `company_name` varchar(100) DEFAULT NULL,
  `company_website` varchar(255) DEFAULT NULL,
  `company_size` varchar(50) DEFAULT NULL,
  `industry_id` int(11) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

--
-- Đang đổ dữ liệu cho bảng `employers`
--

INSERT INTO `employers` (`employer_id`, `user_id`, `company_name`, `company_website`, `company_size`, `industry_id`, `phone`, `address`, `description`, `logo`) VALUES
(1, 5, 'Công ty Cổ phần VNGROUP', 'https://vngroup.vn', '1000+', 1, '0281234567', 'TP. HCM', 'Doanh nghiệp công nghệ hàng đầu Việt Nam.', NULL),
(2, 6, 'Công ty TNHH ABC Media', 'https://abcmedia.vn', '200-500', 3, '02422334455', 'Hà Nội', 'Cung cấp giải pháp truyền thông và marketing online.', NULL),
(3, 7, 'FPT Software', 'https://fptsoftware.com', '5000+', 1, '0241112233', 'Đà Nẵng', 'Công ty phần mềm lớn nhất Việt Nam.', '/public/uploads/job_9_1765024249_693421f942aa6.png'),
(5, 10, 'Công ty Công nghệ và kinh tế', '', NULL, NULL, '', 'nghi lộc', NULL, '/public/logos/1765272017_6937e9d19af6f.png');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `employer_reviews`
--

CREATE TABLE `employer_reviews` (
  `review_id` int(11) NOT NULL,
  `seeker_id` int(11) DEFAULT NULL,
  `employer_id` int(11) DEFAULT NULL,
  `rating` tinyint(4) DEFAULT NULL,
  `comment` varchar(300) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `industry`
--

CREATE TABLE `industry` (
  `industry_id` int(11) NOT NULL,
  `name_industry` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

--
-- Đang đổ dữ liệu cho bảng `industry`
--

INSERT INTO `industry` (`industry_id`, `name_industry`) VALUES
(1, 'Công nghệ thông tin'),
(2, 'Kế toán - Kiểm toán'),
(3, 'Marketing - Truyền thông'),
(4, 'Nhân sự - Hành chính'),
(5, 'Thiết kế - Đồ họa'),
(6, 'Bán hàng - Kinh doanh');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `job_categories`
--

CREATE TABLE `job_categories` (
  `category_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

--
-- Đang đổ dữ liệu cho bảng `job_categories`
--

INSERT INTO `job_categories` (`category_id`, `name`, `description`) VALUES
(1, 'Lập trình viên', 'Công việc phát triển phần mềm'),
(2, 'Kế toán', 'Kế toán và kiểm toán doanh nghiệp'),
(3, 'Marketing', 'Truyền thông và tiếp thị'),
(4, 'Thiết kế', 'Thiết kế đồ họa và sáng tạo'),
(5, 'Nhân sự', 'Quản lý và tuyển dụng nhân sự');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `job_posts`
--

CREATE TABLE `job_posts` (
  `job_id` int(11) NOT NULL,
  `employer_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `salary_range` varchar(255) DEFAULT NULL,
  `job_type` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `level` varchar(100) DEFAULT NULL COMMENT 'Cấp bậc (VD: Nhân viên, Trưởng nhóm, Quản lý)',
  `education` varchar(100) DEFAULT NULL COMMENT 'Học vấn yêu cầu (VD: Trung cấp trở lên)',
  `quantity` int(11) DEFAULT NULL COMMENT 'Số lượng tuyển',
  `work_form` varchar(100) DEFAULT NULL COMMENT 'Hình thức làm việc (VD: Toàn thời gian, Bán thời gian)',
  `images` text DEFAULT NULL COMMENT 'JSON array chứa đường dẫn ảnh'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

--
-- Đang đổ dữ liệu cho bảng `job_posts`
--

INSERT INTO `job_posts` (`job_id`, `employer_id`, `category_id`, `title`, `description`, `requirements`, `salary_range`, `job_type`, `location`, `status`, `created_at`, `updated_at`, `level`, `education`, `quantity`, `work_form`, `images`) VALUES
(2, 1, NULL, 'Frontend Developer (ReactJS)', 'Phát triển giao diện website', 'Thành thạo React, HTML, CSS, JavaScript', '15-25 triệu', 'Full-time', 'Hà Nội', 'active', '2025-04-03 10:00:00', NULL, NULL, NULL, NULL, NULL, NULL),
(3, 2, NULL, 'Chuyên viên Marketing Online', 'Chạy quảng cáo Facebook, Google Ads, Tiktok', 'Kinh nghiệm Digital Marketing 1 năm', '12-20 triệu', 'Full-time', 'Hà Nội', 'active', '2025-04-05 10:30:00', NULL, NULL, NULL, NULL, NULL, NULL),
(4, 2, NULL, 'Nhân viên Thiết kế đồ họa', 'Thiết kế banner, video ngắn', 'Biết Photoshop, AI, After Effect', '10-18 triệu', 'Full-time', 'Hà Nội', 'active', '2025-04-07 11:00:00', NULL, NULL, NULL, NULL, NULL, NULL),
(5, 3, NULL, 'Kỹ sư Phần mềm Java', 'Phát triển ứng dụng Java Spring', 'Tối thiểu 2 năm kinh nghiệm', '25-40 triệu', 'Full-time', 'Đà Nẵng', 'active', '2025-04-09 11:30:00', NULL, NULL, NULL, NULL, NULL, NULL),
(6, 3, NULL, 'Nhân viên QA/QC phần mềm', 'Kiểm thử phần mềm và viết tài liệu test', 'Hiểu quy trình kiểm thử, biết Postman', '15-22 triệu', 'Full-time', 'Đà Nẵng', 'active', '2025-04-11 12:00:00', NULL, NULL, NULL, NULL, NULL, NULL),
(7, 1, NULL, 'Nhân viên ReactJS', 'Phát triển website bằng React.', 'Có kinh nghiệm 6 tháng.', '15-25 triệu', 'Full time', 'Hồ Chí Minh', 'active', '2025-11-01 04:18:56', '2025-11-01 04:18:56', NULL, NULL, NULL, NULL, NULL),
(9, 3, 1, 'Lập trình viên Backend PHP (Laravel)', 'ĐỐI TÁC\n\nĐối tác hoạt động chuyên sâu trong lĩnh vực An toàn thông tin/Cyber Security, cung cấp giải pháp bảo mật cho các hệ thống lớn trong và ngoài nước. Văn hoá làm việc đề cao tính kỷ luật, tinh gọn và hiệu suất, giúp bạn tập trung tối đa vào chất lượng kỹ thuật. Phù hợp với ứng viên Senior muốn tìm kiếm thách thức thực sự, có không gian phát huy năng lực và cơ hội đứng cùng đội ngũ kỹ sư mạnh.\n\nMÔ TẢ CÔNG VIỆC\n\nLập kế hoạch, kịch bản và thực hiện kiểm thử cho các sản phẩm Web và Mobile.\nPhân tích luồng nghiệp vụ, viết và review test case, thực hiện test và báo cáo kết quả.\nPhối hợp với đội phát triển để khắc phục lỗi, đề xuất cải tiến chất lượng sản phẩm.\nThực hiện truy vấn dữ liệu (SQL), sử dụng các công cụ hỗ trợ test (API, performance, automation).\nTham gia vào quy trình phát triển phần mềm theo Agile/Scrum.\nYêu cầu ứng viên\nTốt nghiệp Đại học chuyên ngành CNTT, Khoa học máy tính, Toán – Tin, An toàn thông tin hoặc liên quan.\nCó khả năng phân tích và phản biện về đặc tả yêu cầu phần mềm.\nTối thiểu 3 kinh nghiệm làm việc với Kiểm thử API (sử dụng các công cụ hỗ trợ test API).\nHiểu rõ quy trình phát triển phần mềm và quy trình kiểm thử phần mềm (đặc biệt là Agile, Scrum), các mức và loại kiểm thử (functional, non-functional, exploratory).\nNắm vững kỹ thuật kiểm thử hộp đen, test design techniques, có tư duy phân tích và phản biện tốt.\nCó kiến thức chuyên sâu về SQL (bao gồm: INSERT, UPDATE, DELETE, INNER JOIN, LEFT JOIN,...) và HTTP/HTTPS.\nSử dụng thành thạo các công cụ/framework test phổ biến; (Ưu tiên có kinh nghiệm test Performance, ví dụ: JMeter. Kiểm thử tự động web/mobile/api).\nTiếng Anh tương đương TOEIC 650+.\nCó khả năng hướng dẫn, review test case cho thành viên khác.\nKỹ năng & Tố chất:\nCẩn thận, tư duy logic, có khả năng làm việc nhóm và chịu áp lực tốt.\nTinh thần học hỏi, cam kết và chủ động trong công việc.\nQuyền lợi\nThu nhập cạnh tranh 350 - 400M Gross/năm, review lương định kỳ tháng 3 hàng năm.\nBảo hiểm sức khỏe MIC (hạn mức 600 triệu/năm), khám sức khỏe định kỳ.\nHỗ trợ 50–100% chi phí chứng chỉ quốc tế, tài khoản Udemy và học liệu cập nhật liên tục.\nLàm việc tại Landmark 72, môi trường hiện đại, có khu gym, café, khu giải trí.\nCác hoạt động teambuilding, happy hours, thể thao nội bộ, sinh nhật, nghỉ mát, Year End Party.\n12 ngày phép + 3 ngày nghỉ thêm, nghỉ ½ ngày cho các dịp lễ đặc biệt.', 'Kinh nghiệm Laravel 1-3 năm, biết MySQL. Làm việc nhóm tốt, trao đổi', '25-30', NULL, 'Nghệ An', 'active', '2025-12-06 13:30:49', '2025-12-06 13:30:49', 'Nhân viên', 'Đại học', 5, 'Full-time', '[\"/public/uploads/job_9_1765024249_693421f942aa6.png\",\"/public/uploads/job_9_1765024249_693421f943039.jpeg\",\"/public/uploads/job_9_1765024249_693421f9436d4.png\",\"/public/uploads/job_9_1765024249_693421f94412b.jpeg\"]'),
(10, 3, 1, 'Frontend Developer (ReactJS)', 'Tham gia sâu vào quy trình phát triển sản phẩm, từ lên ý tưởng, làm rõ yêu cầu, thiết kế giải pháp công nghệ và phát triển tính năng. Phối hợp và tư vấn giải pháp công nghệ, cùng các thành viên khác thiết kế sản phẩm hợp lý, mang lại giá trị cao về business.\n\nNhận thiết kế qua Figma và dựng UI/UX theo Designer yêu cầu. Hoặc thiết kế nháp bằng Wireframe, dựng nhanh tính năng/sản phẩm và yêu cầu Designer hoàn thiện lại và dựng UI/UX. Điều chỉnh / phản biệt lại thiết kế với UI/UX Designer nếu thiết kế bị thiếu luồng, thiếu màn hình hoặc tốn quá nhiều efforts nhưng không mang lại nhiều giá trị sản phẩm (ROI thấp)\n\nThiết kế và xây dựng Mobile app hiệu năng cao, tiết kiệm pin, tối ưu hoá dưng lượng băng thông. Đảm bảo chất lượng UI/UX trên các kiểu và kích cỡ màn hình khác nhau; trên các nền tảng khác nhau (iOS / Android)\n\nUI/UX: Sử dụng và tối ưu các thư viện và cơ chế xử lý dữ liệu realtime và trình diễn dữ liệu (data visualization) với hiệu năng cao, nâng cao trải nghiệm giao dịch Nhanh, Mượt và Chính xác cho các nền tảng đầu tư của DNSE\n\nUX: Tập trung vào tính chi tiết và bố cục hợp lý của Button, Table, Box, Tooltips... hiển thị trên sản phẩm. Tạo hiệu ứng nâng cao chất lượng tương tác tại các điểm chạm sản phẩm với người dùng.\n\nCode quality: chủ động và có trách nhiệm trong việc nâng cao chất lượng code thông qua automated testing / refactor tech debts / code reviews. Áp dụng các kỹ thuật best practice như DRY, KISS, etc. vào thực tế để có code base đẹp, dễ maintain và dễ tiếp cận với người mới. Tham gia review code của các thành viên khác / projects khác để hiểu rõ mọi hệ thống của công ty cũng như nâng cao tiêu chuẩn chất lượng code của cả team.\n\nChủ động nghiên cứu các công nghệ mới, sẵn sàng chia sẻ thông tin và kiến thức cho các thành viên khác cùng phát triển, và đưa các công nghệ mới vào ứng dụng tại các dự án của công ty.\n\nĐóng góp ý kiến, cải thiện và nâng cao hiệu quả của quy trình phát triển phần mềm theo Agile và Scrum.\n\nYêu cầu ứng viên\nCó kinh nghiệm từ 3 năm trở lên trong vai trò Frontend Developer cho nền tảng Mobile.\n\nThành thạo Flutter. Hiểu rõ các kiến thức cơ bản, nâng cao, best practices.\n\nSử dụng cơ bản một công cụ thiết kế UI/UX như Figma, Adobe XD, Adobe Ai/Photoshop, Principle, ...\n\nCó khả năng tự thiết kế (draft) và dựng nhanh sản phẩm mà không cần chờ có thiết kế.\n\nCó kiến thức nền tảng tốt về khoa học máy tính và phát triển phần mềm.\n\nKỹ năng giao tiếp tốt, có khả năng giải thích, trình bày kiến thức một cách rõ ràng, dễ hiểu.\n\nCó kiến thức về các build tools.\n\nCó kiến thức tốt về networking là lợi thế.\n\nHiểu và ứng dụng được CICD.\n\nHiểu và ứng dụng được các principles trong thiết kế, phát triển phần mềm.\n\nHiểu về frontend optimization và ứng dụng được trong dự án thực tế.\n\nĐiểm cộng:\n\nKinh nghiệm với Dart và Typescript là một lợi thế nhưng không bắt buộc\nThẩm định được tính logic và thẩm mỹ của UI/UX Design.\nCó nhiều kinh nghiệm cải thiện UX người dùng\nĐã có kinh nghiệm trên 1 năm xây dựng, tối ưu sản phẩm đáp ứng lượng truy cập lớn (- 1 triệu lượt truy cập/ngày trở lên).\nKiên trì, tỉ mỉ, trách nhiệm.\nQuyền lợi\nMôi trường đồng nghiệp giỏi, thuộc hàng ngũ top 1% trong lĩnh vực. Cởi mở, năng động, hỗ trợ đồng đội cùng phát triển.\n\nVăn hoá startup tập trung vào sản phẩm và khách hàng, song song với phát triển năng lực team và cá nhân\n\nĐược chịu trách nhiệm làm các tính năng quan trọng của sản phẩm mới (ko phải dự án maintain). Thử thách với chuỗi sản phẩm có yêu cầu UX và tính thẩm mỹ cao.\n\nCơ hội phát triển sự nghiệp rõ ràng tại một trong các startup đang phát triển nhanh nhất VN (vốn hoá công ty hiện đạt 150 triệu $)\n\nLương thưởng và đãi ngộ thuộc hàng TOP của thị trường\n\nChế độ BHYT cao cấp (PVI) do công ty chi trả; BHXH và nghỉ phép theo quy định của nhà nước', 'Thành thạo React, HTML, CSS, JavaScript, Github', '15-20', NULL, 'Nghệ An', 'active', '2025-12-06 13:53:32', '2025-12-06 13:53:32', 'Thực tập sinh', 'Đại học', 10, 'Part-time', '[\"/public/uploads/job_10_1765025612_6934274c370ab.png\",\"/public/uploads/job_10_1765025612_6934274c373ff.png\",\"/public/uploads/job_10_1765025612_6934274c3786d.png\",\"/public/uploads/job_10_1765025612_6934274c37eb0.png\",\"/public/uploads/job_10_1765025612_6934274c3852d.png\"]');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `job_post_categories`
--

CREATE TABLE `job_post_categories` (
  `job_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `job_seekers`
--

CREATE TABLE `job_seekers` (
  `seeker_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `full_name` varchar(30) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `skills` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`skills`)),
  `education_level` varchar(100) DEFAULT NULL,
  `experience_years` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

--
-- Đang đổ dữ liệu cho bảng `job_seekers`
--

INSERT INTO `job_seekers` (`seeker_id`, `user_id`, `full_name`, `date_of_birth`, `gender`, `phone`, `address`, `skills`, `education_level`, `experience_years`) VALUES
(1, 1, 'Nguyễn Minh Khoa', '1996-04-10', 'Nam', '0901123456', 'Hà Nội', '[\"PHP\",\"Laravel\",\"MySQL\",\"React\"]', 'Cử nhân CNTT', 3),
(2, 2, 'Lê Thu Trang', '1998-09-05', 'Nữ', '0902234567', 'TP. HCM', '[\"SEO\",\"Content Marketing\",\"Google Ads\"]', 'Cử nhân Marketing', 2),
(3, 3, 'Phan Anh Kiệt', '1995-01-22', 'Nam', '0903345678', 'Đà Nẵng', '[\"Excel\",\"Kế toán tổng hợp\",\"ERP\"]', 'Cử nhân Kế toán', 4),
(4, 4, 'Đỗ Mỹ Anh', '1997-07-14', 'Nữ', '0904456789', 'Hà Nội', '[\"Photoshop\",\"Illustrator\",\"UI/UX\"]', 'Cử nhân Thiết kế đồ họa', 3);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `messages`
--

CREATE TABLE `messages` (
  `message_id` int(11) NOT NULL,
  `sender_id` int(11) DEFAULT NULL,
  `receiver_id` int(11) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `resumes`
--

CREATE TABLE `resumes` (
  `resume_id` int(11) NOT NULL,
  `seeker_id` int(11) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `summary` text DEFAULT NULL,
  `experience` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`experience`)),
  `education` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`education`)),
  `skills` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`skills`)),
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `seeker_feedback`
--

CREATE TABLE `seeker_feedback` (
  `feedback_id` int(11) NOT NULL,
  `employer_id` int(11) DEFAULT NULL,
  `seeker_id` int(11) DEFAULT NULL,
  `rating` tinyint(4) DEFAULT NULL,
  `comment` varchar(300) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `service_packages`
--

CREATE TABLE `service_packages` (
  `package_id` int(11) NOT NULL,
  `name` varchar(30) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` float DEFAULT NULL,
  `duration_days` smallint(6) DEFAULT NULL,
  `features` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`features`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `transactions`
--

CREATE TABLE `transactions` (
  `transaction_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `package_id` int(11) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(30) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `avatar` varchar(500) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `account_type` enum('normal','google','facebook') DEFAULT 'normal',
  `google_id` varchar(255) DEFAULT NULL,
  `facebook_id` varchar(255) DEFAULT NULL,
  `is_verified` tinyint(1) DEFAULT 0,
  `password_hash` varchar(255) DEFAULT NULL,
  `role` enum('job_seeker','employer','admin') DEFAULT NULL,
  `status` tinyint(1) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `last_login` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_vietnamese_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `full_name`, `avatar`, `phone`, `account_type`, `google_id`, `facebook_id`, `is_verified`, `password_hash`, `role`, `status`, `created_at`, `updated_at`, `last_login`) VALUES
(1, 'Nguyễn Công Nhung', 'congnhung@gmail.com', 'Nguyễn Công Nhung', NULL, NULL, 'normal', NULL, NULL, 0, '$2y$10$QIKGDSghtMvZ2r8RcmIiMuMIMevec4pPu5VGCH0KzzPKonOAoSQqG', 'job_seeker', 1, '2025-03-10 08:00:00', NULL, NULL),
(2, 'Võ Thị Phương Thảo', 'phuongthao622@gmail.com', 'Võ Thị Phương Thảo', NULL, NULL, 'normal', NULL, NULL, 0, '$2y$10$SsDsvwY6FRN6ObLTprclyONQQq6aZvyAGfhSFHO4xuMIfIUfNWSuu', 'job_seeker', 1, '2025-03-12 09:00:00', NULL, NULL),
(3, 'Võ Văn Dũng', 'dung1996@gmail.com', 'Võ Văn Dũng', NULL, NULL, 'normal', NULL, NULL, 0, '$2y$10$3mSLaisvLBLmDf4QKwtOvOMGt9o98jqFISGcKMJ4oyJhknANVrjxa', 'job_seeker', 1, '2025-03-15 09:30:00', NULL, NULL),
(4, 'Nguyễn Thị Thu Hằng', 'thuhang1977@gmail.com', 'Nguyễn Thị Thu Hằng', NULL, NULL, 'normal', NULL, NULL, 0, '$2y$10$sFxrJtvgmVW5j3f9/efPBuH3yoqLziSzAyRT5YV3WwBJ/N05TuWP.', 'job_seeker', 1, '2025-03-20 10:00:00', NULL, NULL),
(5, 'Nguyễn Thanh hải', 'thanhhai1979@gmail.com', 'Nguyễn Thanh hải', NULL, NULL, 'normal', NULL, NULL, 0, '$2y$10$t6xx7HvHqxXnW5QDgAbQ0OomURfrnClvvJadOslcH6LXQdcQy3/PO', 'employer', 1, '2025-03-25 11:00:00', NULL, NULL),
(6, 'Nguyễn Anh Dũng', 'dunganhnguyen@gmail.com', 'Nguyễn Anh Dũng', NULL, NULL, 'normal', NULL, NULL, 0, '$2y$10$NIQawTMe/YHJkLLm/8nBee8WEVOCAn3xoLGq.10TMKcaprkCBqAUi', 'employer', 1, '2025-03-26 11:30:00', NULL, NULL),
(7, 'Nguyễn Viết Thông', 'Vietthong.pro@gmail.com', 'Nguyễn Viết Thông', NULL, NULL, 'normal', NULL, NULL, 0, '$2y$10$BcXaJJfaf61NUqQsRyZa3O55o1ktgI/hHMtosuyJ4d9F60./aOhVa', 'employer', 1, '2025-03-27 12:00:00', NULL, NULL),
(8, 'Võ Trung Nguyên', 'votrung920@gmail.com', 'Võ Trung Nguyên', NULL, NULL, 'normal', NULL, NULL, 0, '$2y$10$Hp26jHQtFPFETHZynuZWaO2dNj03l74w7FeNXIeQrJWRU6MYo2rcC', 'admin', 1, '2025-03-30 13:00:00', NULL, NULL),
(10, 'nguyendz', 'nguyen244466666@gmail.com', 'nguyendz', NULL, NULL, 'normal', NULL, NULL, 0, '$2y$10$UYLiWWbZvsh/Qge5aCF4heIR88V5rAJaMjhA1iyDQtpZdqTDimyji', 'employer', 1, '2025-12-09 16:20:17', NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user_profiles`
--

CREATE TABLE `user_profiles` (
  `profile_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `user_profiles`
--

INSERT INTO `user_profiles` (`profile_id`, `user_id`, `full_name`, `phone`, `address`, `bio`, `created_at`, `updated_at`) VALUES
(1, 1, 'Nguyễn Công Nhung', '0912345001', 'Hà Nội, Việt Nam', 'Tôi là người tìm việc có kinh nghiệm trong lĩnh vực CNTT. Mong muốn tìm được công việc phù hợp với năng lực.', '2025-12-09 15:47:15', '2025-12-09 15:47:15'),
(2, 2, 'Võ Thị Phương Thảo', '0912345002', 'TP. Hồ Chí Minh, Việt Nam', 'Sinh viên mới ra trường, nhiệt huyết và ham học hỏi. Đang tìm kiếm cơ hội việc làm đầu tiên.', '2025-12-09 15:47:15', '2025-12-09 15:47:15'),
(3, 3, 'Võ Văn Dũng', '0912345003', 'Đà Nẵng, Việt Nam', 'Có 3 năm kinh nghiệm làm việc trong lĩnh vực marketing. Tìm kiếm môi trường làm việc chuyên nghiệp.', '2025-12-09 15:47:15', '2025-12-09 15:47:15'),
(4, 4, 'Nguyễn Thị Thu Hằng', '0912345004', 'Hải Phòng, Việt Nam', 'Chuyên viên kế toán với 5 năm kinh nghiệm. Cẩn thận, tỉ mỉ trong công việc.', '2025-12-09 15:47:15', '2025-12-09 15:47:15'),
(5, 5, 'Nguyễn Thanh Hải', '0912345005', 'Hà Nội, Việt Nam', 'Nhà tuyển dụng tại công ty ABC. Chuyên tìm kiếm nhân tài cho các vị trí IT và Marketing.', '2025-12-09 15:47:15', '2025-12-09 15:47:15'),
(6, 6, 'Nguyễn Anh Dũng', '0912345006', 'TP. Hồ Chí Minh, Việt Nam', 'HR Manager với 8 năm kinh nghiệm trong lĩnh vực tuyển dụng và phát triển nguồn nhân lực.', '2025-12-09 15:47:15', '2025-12-09 15:47:15'),
(7, 7, 'Nguyễn Việt Thông', '0912345007', 'Cần Thơ, Việt Nam', 'Giám đốc nhân sự tại công ty XYZ. Đam mê xây dựng đội ngũ nhân viên chất lượng cao.', '2025-12-09 15:47:15', '2025-12-09 15:47:15'),
(8, 8, 'Võ Trung Nguyên', '0912345008', 'Hà Nội, Việt Nam', 'Quản trị viên hệ thống. Quản lý và vận hành website tuyển dụng.', '2025-12-09 15:47:15', '2025-12-09 15:47:15'),
(9, 10, 'Nguyễn Dương Zang', '0912345010', 'Bình Dương, Việt Nam', 'Nhà tuyển dụng chuyên về ngành công nghiệp sản xuất. Tìm kiếm ứng viên có tay nghề cao.', '2025-12-09 15:47:15', '2025-12-09 15:47:15');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `applications`
--
ALTER TABLE `applications`
  ADD PRIMARY KEY (`application_id`),
  ADD UNIQUE KEY `application_id` (`application_id`),
  ADD KEY `job_id` (`job_id`),
  ADD KEY `seeker_id` (`seeker_id`),
  ADD KEY `resume_id` (`resume_id`),
  ADD KEY `cv_id` (`cv_id`);

--
-- Chỉ mục cho bảng `article_categories`
--
ALTER TABLE `article_categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_id` (`category_id`);

--
-- Chỉ mục cho bảng `article_category_map`
--
ALTER TABLE `article_category_map`
  ADD PRIMARY KEY (`article_id`,`category_id`);

--
-- Chỉ mục cho bảng `article_tags`
--
ALTER TABLE `article_tags`
  ADD PRIMARY KEY (`tag_id`),
  ADD UNIQUE KEY `tag_id` (`tag_id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Chỉ mục cho bảng `article_tag_map`
--
ALTER TABLE `article_tag_map`
  ADD PRIMARY KEY (`article_id`,`tag_id`);

--
-- Chỉ mục cho bảng `career_articles`
--
ALTER TABLE `career_articles`
  ADD PRIMARY KEY (`article_id`),
  ADD UNIQUE KEY `article_id` (`article_id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Chỉ mục cho bảng `cv_uploads`
--
ALTER TABLE `cv_uploads`
  ADD PRIMARY KEY (`cv_id`),
  ADD UNIQUE KEY `cv_id` (`cv_id`),
  ADD KEY `seeker_id` (`seeker_id`);

--
-- Chỉ mục cho bảng `employers`
--
ALTER TABLE `employers`
  ADD PRIMARY KEY (`employer_id`),
  ADD UNIQUE KEY `employer_id` (`employer_id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `industry_id` (`industry_id`);

--
-- Chỉ mục cho bảng `employer_reviews`
--
ALTER TABLE `employer_reviews`
  ADD PRIMARY KEY (`review_id`),
  ADD UNIQUE KEY `review_id` (`review_id`),
  ADD KEY `seeker_id` (`seeker_id`),
  ADD KEY `employer_id` (`employer_id`);

--
-- Chỉ mục cho bảng `industry`
--
ALTER TABLE `industry`
  ADD PRIMARY KEY (`industry_id`),
  ADD UNIQUE KEY `industry_id` (`industry_id`);

--
-- Chỉ mục cho bảng `job_categories`
--
ALTER TABLE `job_categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_id` (`category_id`);

--
-- Chỉ mục cho bảng `job_posts`
--
ALTER TABLE `job_posts`
  ADD PRIMARY KEY (`job_id`),
  ADD UNIQUE KEY `job_id` (`job_id`),
  ADD KEY `employer_id` (`employer_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Chỉ mục cho bảng `job_post_categories`
--
ALTER TABLE `job_post_categories`
  ADD PRIMARY KEY (`job_id`,`category_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Chỉ mục cho bảng `job_seekers`
--
ALTER TABLE `job_seekers`
  ADD PRIMARY KEY (`seeker_id`),
  ADD UNIQUE KEY `seeker_id` (`seeker_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`message_id`),
  ADD UNIQUE KEY `message_id` (`message_id`),
  ADD KEY `receiver_id` (`receiver_id`),
  ADD KEY `sender_id` (`sender_id`);

--
-- Chỉ mục cho bảng `resumes`
--
ALTER TABLE `resumes`
  ADD PRIMARY KEY (`resume_id`),
  ADD UNIQUE KEY `resume_id` (`resume_id`),
  ADD KEY `seeker_id` (`seeker_id`);

--
-- Chỉ mục cho bảng `seeker_feedback`
--
ALTER TABLE `seeker_feedback`
  ADD PRIMARY KEY (`feedback_id`),
  ADD UNIQUE KEY `feedback_id` (`feedback_id`),
  ADD KEY `seeker_id` (`seeker_id`),
  ADD KEY `employer_id` (`employer_id`);

--
-- Chỉ mục cho bảng `service_packages`
--
ALTER TABLE `service_packages`
  ADD PRIMARY KEY (`package_id`),
  ADD UNIQUE KEY `package_id` (`package_id`);

--
-- Chỉ mục cho bảng `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`transaction_id`),
  ADD UNIQUE KEY `transaction_id` (`transaction_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `google_id` (`google_id`),
  ADD UNIQUE KEY `facebook_id` (`facebook_id`),
  ADD KEY `idx_google_id` (`google_id`),
  ADD KEY `idx_facebook_id` (`facebook_id`);

--
-- Chỉ mục cho bảng `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD PRIMARY KEY (`profile_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `applications`
--
ALTER TABLE `applications`
  MODIFY `application_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `article_categories`
--
ALTER TABLE `article_categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `article_tags`
--
ALTER TABLE `article_tags`
  MODIFY `tag_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `career_articles`
--
ALTER TABLE `career_articles`
  MODIFY `article_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `cv_uploads`
--
ALTER TABLE `cv_uploads`
  MODIFY `cv_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `employers`
--
ALTER TABLE `employers`
  MODIFY `employer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `employer_reviews`
--
ALTER TABLE `employer_reviews`
  MODIFY `review_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `industry`
--
ALTER TABLE `industry`
  MODIFY `industry_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `job_categories`
--
ALTER TABLE `job_categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `job_posts`
--
ALTER TABLE `job_posts`
  MODIFY `job_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `job_seekers`
--
ALTER TABLE `job_seekers`
  MODIFY `seeker_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `messages`
--
ALTER TABLE `messages`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `resumes`
--
ALTER TABLE `resumes`
  MODIFY `resume_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `seeker_feedback`
--
ALTER TABLE `seeker_feedback`
  MODIFY `feedback_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `service_packages`
--
ALTER TABLE `service_packages`
  MODIFY `package_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `transactions`
--
ALTER TABLE `transactions`
  MODIFY `transaction_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `user_profiles`
--
ALTER TABLE `user_profiles`
  MODIFY `profile_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `applications`
--
ALTER TABLE `applications`
  ADD CONSTRAINT `applications_ibfk_1` FOREIGN KEY (`job_id`) REFERENCES `job_posts` (`job_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `applications_ibfk_2` FOREIGN KEY (`seeker_id`) REFERENCES `job_seekers` (`seeker_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `applications_ibfk_3` FOREIGN KEY (`resume_id`) REFERENCES `resumes` (`resume_id`) ON DELETE SET NULL ON UPDATE SET NULL,
  ADD CONSTRAINT `applications_ibfk_4` FOREIGN KEY (`cv_id`) REFERENCES `cv_uploads` (`cv_id`) ON DELETE SET NULL ON UPDATE SET NULL;

--
-- Các ràng buộc cho bảng `cv_uploads`
--
ALTER TABLE `cv_uploads`
  ADD CONSTRAINT `cv_uploads_ibfk_1` FOREIGN KEY (`seeker_id`) REFERENCES `job_seekers` (`seeker_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `employers`
--
ALTER TABLE `employers`
  ADD CONSTRAINT `employers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employers_ibfk_2` FOREIGN KEY (`industry_id`) REFERENCES `industry` (`industry_id`) ON DELETE SET NULL ON UPDATE SET NULL;

--
-- Các ràng buộc cho bảng `employer_reviews`
--
ALTER TABLE `employer_reviews`
  ADD CONSTRAINT `employer_reviews_ibfk_1` FOREIGN KEY (`seeker_id`) REFERENCES `job_seekers` (`seeker_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `employer_reviews_ibfk_2` FOREIGN KEY (`employer_id`) REFERENCES `employers` (`employer_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `job_posts`
--
ALTER TABLE `job_posts`
  ADD CONSTRAINT `job_posts_category_fk` FOREIGN KEY (`category_id`) REFERENCES `job_categories` (`category_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `job_posts_ibfk_1` FOREIGN KEY (`employer_id`) REFERENCES `employers` (`employer_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `job_post_categories`
--
ALTER TABLE `job_post_categories`
  ADD CONSTRAINT `job_post_categories_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `job_categories` (`category_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `job_post_categories_ibfk_2` FOREIGN KEY (`job_id`) REFERENCES `job_posts` (`job_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `job_seekers`
--
ALTER TABLE `job_seekers`
  ADD CONSTRAINT `job_seekers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `resumes`
--
ALTER TABLE `resumes`
  ADD CONSTRAINT `resumes_ibfk_1` FOREIGN KEY (`seeker_id`) REFERENCES `job_seekers` (`seeker_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `seeker_feedback`
--
ALTER TABLE `seeker_feedback`
  ADD CONSTRAINT `seeker_feedback_ibfk_1` FOREIGN KEY (`seeker_id`) REFERENCES `job_seekers` (`seeker_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `seeker_feedback_ibfk_2` FOREIGN KEY (`employer_id`) REFERENCES `employers` (`employer_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD CONSTRAINT `user_profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
