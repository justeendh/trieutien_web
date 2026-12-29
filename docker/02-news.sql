-- Replaces the four placeholder "Apollo 11" news items (ID 7-10) with real industry news.
-- Runs after tri06113_data.sql on first start; can also be imported by hand on the live site.
SET NAMES utf8mb4;

UPDATE hd_articles SET
  NAME_AR = 'Giá cát, đá, thép và xi măng cùng tăng dịp cuối năm 2026',
  DESC_AR = 'Tháng 11/2026, cát bê tông tại TP.HCM tăng 11,15% so với tháng trước. Nhiều hãng xi măng và thép cũng điều chỉnh giá bán trong tháng 12.',
  CONTENT_AR = '<p>Thị trường vật liệu xây dựng bước vào mùa cao điểm cuối năm với mặt bằng giá mới, theo Báo Xây dựng ngày 21/12/2026.</p>
<h3>Cát, đá tăng mạnh nhất</h3>
<p>Công bố giá tháng 11/2026 của Sở Xây dựng TP.HCM (chưa gồm VAT) ghi nhận:</p>
<ul>
<li>Cát bê tông: 549.615 đồng/m³, tăng 11,15% so với tháng trước.</li>
<li>Đá 1x2: 805.250 đồng/m³, tăng 10,93%.</li>
<li>Cát san lấp: 406.767 đồng/m³, tăng 8,39%.</li>
<li>Cát xây tô: 493.647 đồng/m³, tăng 6,59%.</li>
</ul>
<h3>Xi măng và thép điều chỉnh từ đầu tháng 12</h3>
<p>Xi măng Hà Tiên tăng 50.000 đồng/tấn từ ngày 1/12. FICO-YTL áp dụng mức tương tự cho một số dòng từ 15/12. Với thép, Vinasteel tăng tổng cộng 300.000 đồng/tấn thép cuộn D6, D8 sau hai đợt ngày 1/12 và 7/12.</p>
<p>Theo VICEM, 9 tháng năm 2026 tiêu thụ xi măng nội địa đạt 17,701 triệu tấn, tăng 18,7% so với cùng kỳ.</p>
<p>Ông Lê Nam Hải (VIBCA) dự báo giá xi măng cuối năm có thể tăng 1-3%, cát và đá tăng khoảng 3-8%. Chủ nhà chuẩn bị khởi công nên cập nhật báo giá tại địa phương trước khi chốt dự toán.</p>
<p><em>Nguồn: <a href="https://baoxaydung.vn/thi-truong-vat-lieu-xay-dung-cuoi-nam-suc-mua-tang-gia-ca-bien-dong-ra-sao-192261221150252657.htm" target="_blank" rel="noopener">Báo Xây dựng, 21/12/2026</a>. Ảnh minh hoạ: Triều Tiến.</em></p>',
  IMAGE_AR = 'imagesUpload/tin-vat-lieu-xay-dung.jpg',
  SORT_INDEX = 1, DATE_CREATED = '2026-12-30 08:04:00', DATE_MODIFIED = '2026-12-30 08:04:00', USER_CREATED = 'Admin', USER_MODIFIED = 'Admin'
WHERE ID_AR = 7 AND ID_MODULE = 'tintuc';

UPDATE hd_articles SET
  NAME_AR = 'Việt Nam có 910 công trình đạt chứng nhận xanh',
  DESC_AR = 'Tổng diện tích sàn đạt chứng nhận vượt 23,29 triệu m² tính đến quý III/2026. Quy chuẩn mới về sử dụng năng lượng có hiệu lực từ 1/2/2027.',
  CONTENT_AR = '<p>Số liệu do IFC tổng hợp đến quý III/2026 cho thấy cả nước có 910 công trình đạt chứng nhận xanh, với tổng diện tích sàn hơn 23,29 triệu m².</p>
<h3>Quy chuẩn bắt buộc từ tháng 2/2027</h3>
<p>QCVN 04-3:2026/BXD có hiệu lực từ ngày 1/2/2027. Quy chuẩn áp dụng bắt buộc khi thiết kế, xây mới và cải tạo công trình từ 2.500 m² sàn trở lên, trong đó có văn phòng. Các yêu cầu tập trung vào vỏ công trình, điều hoà không khí, chiếu sáng và sử dụng năng lượng.</p>
<h3>Văn phòng xanh có lợi thế khi cho thuê</h3>
<p>Nghiên cứu của Savills công bố tháng 11/2026 trên hơn 2.000 toà văn phòng quốc tế ghi nhận giá thuê văn phòng xanh có thể cao hơn văn phòng thường 23% tại Hong Kong và 11% tại khu City of London. Nghiên cứu này không đưa ra con số cho Việt Nam.</p>
<p>Savills Hà Nội cũng lưu ý chứng nhận xanh không phải yếu tố duy nhất. Vị trí, chất lượng công trình và chi phí vận hành vẫn là tiêu chí nền tảng.</p>
<p><em>Nguồn: <a href="https://doanhnghieptiepthi.vn/viet-nam-da-co-910-cong-trinh-dat-chung-nhan-xanh-161261125153048042.htm" target="_blank" rel="noopener">Doanh nghiệp và Tiếp thị, 25/11/2026</a>. Ảnh minh hoạ: Triều Tiến.</em></p>',
  IMAGE_AR = 'imagesUpload/tin-cong-trinh-xanh.jpg',
  SORT_INDEX = 2, DATE_CREATED = '2026-12-30 08:03:00', DATE_MODIFIED = '2026-12-30 08:03:00', USER_CREATED = 'Admin', USER_MODIFIED = 'Admin'
WHERE ID_AR = 8 AND ID_MODULE = 'tintuc';

UPDATE hd_articles SET
  NAME_AR = 'Nhà ở dưới 7 tầng được miễn giấy phép xây dựng khi nào?',
  DESC_AR = 'Luật Xây dựng 2025 có hiệu lực từ 1/7/2026, mở rộng diện miễn giấy phép cho nhà ở riêng lẻ dưới 7 tầng, dưới 500 m² sàn, kèm điều kiện về khu vực.',
  CONTENT_AR = '<p>Luật Xây dựng 2025 có hiệu lực từ ngày 1/7/2026, thay thế Luật Xây dựng 2014. Khoản 2 Điều 43 nêu 8 nhóm công trình được miễn giấy phép xây dựng.</p>
<h3>Điều kiện với nhà ở riêng lẻ</h3>
<ul>
<li>Công trình cấp IV hoặc nhà ở riêng lẻ dưới 7 tầng, tổng diện tích sàn dưới 500 m².</li>
<li>Không nằm trong khu chức năng, khu phát triển đô thị theo quy hoạch chung, khu kinh tế hay khu du lịch quốc gia.</li>
<li>Không thuộc khu vực đã có quy chế quản lý kiến trúc.</li>
</ul>
<h3>Sửa chữa, cải tạo</h3>
<p>Việc sửa chữa bên trong, hoặc mặt ngoài không tiếp giáp đường đô thị có yêu cầu quản lý kiến trúc, cũng được miễn phép. Điều kiện là không đổi công năng, không ảnh hưởng kết cấu chịu lực và bảo đảm phòng cháy, môi trường, kết nối hạ tầng.</p>
<h3>Được miễn phép vẫn phải thông báo khởi công</h3>
<p>Trừ một số trường hợp đặc thù, chủ đầu tư vẫn phải gửi thông báo khởi công kèm hồ sơ trước khi thi công. Chủ nhà nên hỏi cơ quan quản lý xây dựng tại địa phương để biết thửa đất của mình có thuộc diện miễn hay không.</p>
<p><em>Nguồn: <a href="https://nhandan.vn/mo-rong-dien-mien-giay-phep-xay-dung-tu-ngay-172026-post962147.html" target="_blank" rel="noopener">Báo Nhân Dân, 14/5/2026</a>. Ảnh minh hoạ: Triều Tiến.</em></p>',
  IMAGE_AR = 'imagesUpload/tin-mien-giay-phep-xay-dung.jpg',
  SORT_INDEX = 3, DATE_CREATED = '2026-12-30 08:02:00', DATE_MODIFIED = '2026-12-30 08:02:00', USER_CREATED = 'Admin', USER_MODIFIED = 'Admin'
WHERE ID_AR = 9 AND ID_MODULE = 'tintuc';

UPDATE hd_articles SET
  NAME_AR = 'Đà Nẵng: loạt dự án giao thông trong kế hoạch khởi công năm 2026',
  DESC_AR = 'Nút giao đường dẫn lên cầu Hoà Xuân có vốn hơn 1.378 tỷ đồng. Dự án phát triển tích hợp thích ứng tỉnh Quảng Nam hơn 2.722 tỷ đồng.',
  CONTENT_AR = '<p>Đà Nẵng đưa nhiều công trình giao thông vào danh sách dự kiến khởi công trong năm 2026, theo Báo Đà Nẵng ngày 18/3/2026. Các mốc dưới đây là kế hoạch tại thời điểm đó.</p>
<ul>
<li><strong>Cụm nút giao Lê Thanh Nghị - Cách mạng Tháng Tám - Thăng Long - đường dẫn lên cầu Hoà Xuân:</strong> dự án thành phần 2 được phê duyệt ngày 12/3/2026, vốn hơn 1.378 tỷ đồng từ ngân sách thành phố, thực hiện giai đoạn 2026-2029.</li>
<li><strong>Phát triển tích hợp thích ứng tỉnh Quảng Nam:</strong> tổng mức đầu tư hơn 2.722 tỷ đồng, có vốn vay Ngân hàng Thế giới. Dự án gồm nạo vét 60 km sông Trường Giang, kè chống sạt lở và 6 cầu mới.</li>
<li><strong>Cầu Phong Thử trên tuyến ĐT609:</strong> vốn 125 tỷ đồng, xây thêm một đơn nguyên bên trái cầu cũ, mở phần xe chạy lên 18,9 m.</li>
</ul>
<p>Danh sách còn có đường Hùng Vương (Tam Kỳ), cầu Duy Phước và cầu Nghĩa Tự.</p>
<p><em>Nguồn: <a href="https://baodanang.vn/trien-khai-nhieu-du-an-ha-tang-giao-thong-3328512.html" target="_blank" rel="noopener">Báo Đà Nẵng, 18/3/2026</a>. Ảnh minh hoạ: Triều Tiến.</em></p>',
  IMAGE_AR = 'imagesUpload/tin-ha-tang-da-nang.jpg',
  SORT_INDEX = 4, DATE_CREATED = '2026-12-30 08:01:00', DATE_MODIFIED = '2026-12-30 08:01:00', USER_CREATED = 'Admin', USER_MODIFIED = 'Admin'
WHERE ID_AR = 10 AND ID_MODULE = 'tintuc';

-- Additional news. Each one is only added if no article has the same title yet.

INSERT INTO hd_articles (ID_MODULE, NAME_AR, DESC_AR, CONTENT_AR, IMAGE_AR, SORT_INDEX, VISIBLE_AR, DATE_CREATED, USER_CREATED, DATE_MODIFIED, USER_MODIFIED, LANGUAGE)
SELECT 'tintuc', '6 xu hướng phòng khách được dự báo cho năm 2027', 'Ti vi không còn là tâm điểm, xanh lá lên ngôi và gỗ tối màu trở lại. Đây là những điểm chính trong dự báo của tạp chí Ideal Home.', '<p>Tạp chí Ideal Home đưa ra 6 xu hướng thiết kế phòng khách cho năm 2027, được VTC News giới thiệu ngày 22/12/2026.</p>
<ul>
<li><strong>Ưu tiên trò chuyện:</strong> ghế quay về phía nhau, ti vi có thể giấu sau tranh, gương hoặc đặt trong hốc tường.</li>
<li><strong>Góc nhỏ không màn hình:</strong> chỗ đọc sách hoặc làm đồ thủ công.</li>
<li><strong>Màu xanh lá:</strong> xuất hiện từ sơn tường đến vải bọc sofa.</li>
<li><strong>Vẻ đẹp sưu tầm:</strong> pha trộn nhiều thời kỳ thay vì theo đúng một phong cách.</li>
<li><strong>Gỗ nguyên khối tối màu:</strong> gỗ gụ và gỗ óc chó nổi bật hơn.</li>
<li><strong>Nội thất đa năng:</strong> mỗi món phải có lý do để có mặt trong phòng.</li>
</ul>
<h3>Lưu ý khi áp dụng</h3>
<p>Muốn giấu ti vi trong hốc tường, gia chủ nên chốt vị trí ổ điện và đường dây ngay từ bản vẽ điện. Làm sau khi hoàn thiện sẽ phải đục tường.</p>
<p><em>Nguồn: <a href="https://vtcnews.vn/6-xu-huong-thiet-ke-phong-khach-du-bao-len-ngoi-nam-2027-ar1058922.html" target="_blank" rel="noopener">VTC News, 22/12/2026</a>. Ảnh minh hoạ: Triều Tiến.</em></p>', 'imagesUpload/tin-phong-khach-2027.jpg', 5, 1, '2026-12-30 07:59:00', 'Admin', '2026-12-30 07:59:00', 'Admin', 'Vi-VN' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM hd_articles WHERE NAME_AR = '6 xu hướng phòng khách được dự báo cho năm 2027');

INSERT INTO hd_articles (ID_MODULE, NAME_AR, DESC_AR, CONTENT_AR, IMAGE_AR, SORT_INDEX, VISIBLE_AR, DATE_CREATED, USER_CREATED, DATE_MODIFIED, USER_MODIFIED, LANGUAGE)
SELECT 'tintuc', 'Đà Nẵng chốt 113 khu đất làm nhà ở xã hội', 'Danh mục rộng khoảng 390 ha. Thành phố cần phát triển 26.279 căn, trong đó có 5.910 căn cho thuê.', '<p>Đà Nẵng đã phê duyệt danh mục 113 khu đất làm nhà ở xã hội, tổng diện tích khoảng 390 ha. Số liệu do Sở Xây dựng thành phố cung cấp, CafeF đăng ngày 11/11/2026.</p>
<h3>Chỉ tiêu được giao</h3>
<p>Theo Nghị quyết 303/NQ-CP, thành phố phải phát triển 26.279 căn, gồm 20.369 căn để bán và 5.910 căn cho thuê.</p>
<h3>Kết quả từ đầu năm 2026</h3>
<ul>
<li>Chấp thuận chủ trương 10 dự án, khoảng 9.916 căn.</li>
<li>Khởi công 4 dự án, khoảng 2.232 căn.</li>
<li>Mở bán 4 dự án với 2.685 căn.</li>
<li>Dự kiến hoàn thành khoảng 2.370 căn trong cả năm.</li>
</ul>
<p>Sở Xây dựng cho biết nhiều dự án vẫn ở giai đoạn chuẩn bị đầu tư. Tiến độ còn phụ thuộc quy hoạch, giải phóng mặt bằng và hạ tầng. Nguồn cung nhà cho thuê cũng đang thiếu.</p>
<p><em>Nguồn: <a href="https://cafef.vn/da-nang-chot-113-khu-dat-lam-nha-o-xa-hoi-188261111200430276.chn" target="_blank" rel="noopener">CafeF (theo Tiền Phong), 11/11/2026</a>. Ảnh minh hoạ: Triều Tiến.</em></p>', 'imagesUpload/tin-nha-o-xa-hoi-da-nang.jpg', 6, 1, '2026-12-30 07:58:00', 'Admin', '2026-12-30 07:58:00', 'Admin', 'Vi-VN' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM hd_articles WHERE NAME_AR = 'Đà Nẵng chốt 113 khu đất làm nhà ở xã hội');

INSERT INTO hd_articles (ID_MODULE, NAME_AR, DESC_AR, CONTENT_AR, IMAGE_AR, SORT_INDEX, VISIBLE_AR, DATE_CREATED, USER_CREATED, DATE_MODIFIED, USER_MODIFIED, LANGUAGE)
SELECT 'tintuc', 'Công trình chưa đạt chuẩn PCCC phải hoàn tất giải pháp trước 1/7/2028', 'Quyết định 1074/QĐ-BXD đưa ra giải pháp kỹ thuật nâng cao an toàn cháy cho công trình trong danh sách do UBND cấp tỉnh công bố.', '<p>Bộ Xây dựng ban hành Quyết định 1074/QĐ-BXD ngày 29/6/2026 về giải pháp kỹ thuật nâng cao an toàn phòng cháy, chữa cháy. Văn bản có hiệu lực từ ngày ký. Các giải pháp phải hoàn thành chậm nhất ngày 1/7/2028.</p>
<h3>Công trình nào thuộc diện áp dụng?</h3>
<p>Công trình phải đáp ứng đồng thời ba điều kiện:</p>
<ul>
<li>Có trong danh sách do UBND cấp tỉnh phân loại, lập và công bố.</li>
<li>Thuộc thẩm quyền quản lý của Bộ Xây dựng.</li>
<li>Thuộc diện quản lý về PCCC theo Phụ lục I Nghị định 105/2025/NĐ-CP.</li>
</ul>
<h3>Ba yêu cầu an toàn tối thiểu</h3>
<ul>
<li>Nhà giữ được ổn định tổng thể trong thời gian đủ để thoát nạn.</li>
<li>Người bên trong đến được nơi an toàn.</li>
<li>Đám cháy không lan sang nhà bên cạnh.</li>
</ul>
<p>Bài viết chỉ tóm tắt một phần văn bản. Chủ công trình nên đọc toàn văn và hỏi cơ quan quản lý tại địa phương trước khi cải tạo.</p>
<p><em>Nguồn: <a href="https://hethongphapluat.com/quyet-dinh-1074-qd-bxd-45ebb5ddb4fe801bba44922471a220da.html" target="_blank" rel="noopener">Quyết định 1074/QĐ-BXD, Hệ thống pháp luật Việt Nam</a>. Ảnh minh hoạ: Triều Tiến.</em></p>', 'imagesUpload/tin-an-toan-pccc.jpg', 7, 1, '2026-12-30 07:57:00', 'Admin', '2026-12-30 07:57:00', 'Admin', 'Vi-VN' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM hd_articles WHERE NAME_AR = 'Công trình chưa đạt chuẩn PCCC phải hoàn tất giải pháp trước 1/7/2028');

INSERT INTO hd_articles (ID_MODULE, NAME_AR, DESC_AR, CONTENT_AR, IMAGE_AR, SORT_INDEX, VISIBLE_AR, DATE_CREATED, USER_CREATED, DATE_MODIFIED, USER_MODIFIED, LANGUAGE)
SELECT 'tintuc', 'Resort 820 tỷ đồng do KTS Võ Trọng Nghĩa thiết kế khai trương tại Hội An', 'NHAAN Resort &amp; Spa Hội An có 174 phòng, nằm bên sông Cổ Cò, dùng bê tông thô, đá granite và cây bản địa.', '<p>NHAAN Resort &amp; Spa Hội An là dự án nghỉ dưỡng đầu tiên của Tập đoàn Đạt Phương. Công trình có 174 phòng, tổng vốn đầu tư 820 tỷ đồng, theo Báo Đầu tư ngày 4/8/2026.</p>
<h3>Thiết kế gắn với địa phương</h3>
<p>Công trình do KTS Võ Trọng Nghĩa thiết kế, nằm bên sông Cổ Cò. Tên gọi ghép từ "Nhà" và "An", mang nghĩa ngôi nhà ở Hội An.</p>
<p>Vật liệu chủ đạo là bê tông thô, đá granite và đá sa thạch. Cảnh quan dùng cây bản địa như cau, dừa, dừa nước và phong ba.</p>
<h3>Dự án tiếp theo</h3>
<p>Resort mang thương hiệu Tapestry Collection by Hilton, lần đầu có mặt tại Đông Nam Á. Tại thời điểm khai trương, chủ đầu tư dự kiến cuối năm 2026 khởi công thêm khách sạn Hilton Garden Inn 250 phòng ở Khu đô thị Đồng Nà, Hội An.</p>
<p><em>Nguồn: <a href="https://baodautu.vn/batdongsan/khai-truong-nhaan-resort--spa-hoi-an---dua-tapestry-collection-by-hilton-lan-dau-tien-den-dong-nam-a-d663233.html" target="_blank" rel="noopener">Báo Đầu tư, 4/8/2026</a>. Ảnh minh hoạ: Triều Tiến.</em></p>', 'imagesUpload/tin-resort-hoi-an.jpg', 8, 1, '2026-12-30 07:56:00', 'Admin', '2026-12-30 07:56:00', 'Admin', 'Vi-VN' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM hd_articles WHERE NAME_AR = 'Resort 820 tỷ đồng do KTS Võ Trọng Nghĩa thiết kế khai trương tại Hội An');

INSERT INTO hd_articles (ID_MODULE, NAME_AR, DESC_AR, CONTENT_AR, IMAGE_AR, SORT_INDEX, VISIBLE_AR, DATE_CREATED, USER_CREATED, DATE_MODIFIED, USER_MODIFIED, LANGUAGE)
SELECT 'tintuc', '22 đồ án sinh viên đoạt Giải thưởng Kiến trúc xanh 2026', 'Giải có ba hạng mục: quy hoạch cộng đồng, nội thất và kiến trúc. Hạng mục kiến trúc dẫn đầu với 10 đồ án.', '<p>Giải thưởng Kiến trúc xanh sinh viên 2026 vinh danh 22 đồ án tại Hà Nội ngày 8/12, theo Người Quan Sát.</p>
<h3>Cơ cấu giải</h3>
<ul>
<li>2 giải Nhất, 3 giải Nhì, 3 giải Ba và 14 giải Khuyến khích.</li>
<li>Kiến trúc: 10 đồ án.</li>
<li>Nội thất bền vững: 8 đồ án.</li>
<li>Quy hoạch cộng đồng bền vững: 4 đồ án, không có giải Nhất.</li>
</ul>
<h3>Sinh viên quan tâm điều gì?</h3>
<p>Các đồ án đề cập bảo tồn văn hoá, du lịch sinh thái, kiến trúc công nghiệp, xử lý chất thải và tái sinh nguồn nước. Một số đồ án thiết kế nội thất cho những nhóm người dùng có nhu cầu riêng.</p>
<p><em>Nguồn: <a href="https://nguoiquansat.vn/22-do-an-kien-truc-xanh-va-nhung-goc-nhin-moi-ve-phat-trien-do-thi-ben-vung-332447.html" target="_blank" rel="noopener">Người Quan Sát, 9/12/2026</a>. Ảnh minh hoạ: Triều Tiến.</em></p>', 'imagesUpload/tin-kien-truc-xanh-sinh-vien.jpg', 9, 1, '2026-12-30 07:55:00', 'Admin', '2026-12-30 07:55:00', 'Admin', 'Vi-VN' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM hd_articles WHERE NAME_AR = '22 đồ án sinh viên đoạt Giải thưởng Kiến trúc xanh 2026');

INSERT INTO hd_articles (ID_MODULE, NAME_AR, DESC_AR, CONTENT_AR, IMAGE_AR, SORT_INDEX, VISIBLE_AR, DATE_CREATED, USER_CREATED, DATE_MODIFIED, USER_MODIFIED, LANGUAGE)
SELECT 'tintuc', 'Hoà Xuân: dự án nhà ở xã hội hơn 1.300 căn, vốn 2.086 tỷ đồng', 'Dự án Nhà ở xã hội Hoà Phước gồm 4 toà cao 15 và 19 tầng trên khu đất khoảng 45.000 m².', '<p>UBND phường Hoà Xuân (Đà Nẵng) công bố thông tin dự án Nhà ở xã hội Hoà Phước ngày 25/7/2026, theo VnEconomy.</p>
<ul>
<li><strong>Diện tích khu đất:</strong> khoảng 45.000 m².</li>
<li><strong>Vốn đầu tư sơ bộ:</strong> hơn 2.086 tỷ đồng.</li>
<li><strong>Chủ đầu tư:</strong> Công ty CP Xây lắp thương mại Trường Hải.</li>
<li><strong>Nhà ở xã hội:</strong> 2 toà 15 tầng và 2 toà 19 tầng, khoảng 1.326 căn.</li>
<li><strong>Hạng mục khác:</strong> 40 căn liền kề 5 tầng và một khối dịch vụ 5 tầng.</li>
</ul>
<p>Thời gian thực hiện dự kiến 48 tháng kể từ khi có quyết định giao đất hoặc cho thuê đất. Theo kế hoạch công bố khi đó, dự án khởi công trong tháng 9/2026.</p>
<p><em>Nguồn: <a href="https://vneconomy.vn/da-nang-dau-tu-hon-2086-ty-dong-trien-khai-du-an-nha-o-xa-hoi-tai-phuong-hoa-xuan.htm" target="_blank" rel="noopener">VnEconomy, 26/7/2026</a>. Ảnh minh hoạ: Triều Tiến.</em></p>', 'imagesUpload/tin-nha-o-xa-hoi-hoa-phuoc.jpg', 10, 1, '2026-12-30 07:54:00', 'Admin', '2026-12-30 07:54:00', 'Admin', 'Vi-VN' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM hd_articles WHERE NAME_AR = 'Hoà Xuân: dự án nhà ở xã hội hơn 1.300 căn, vốn 2.086 tỷ đồng');

INSERT INTO hd_articles (ID_MODULE, NAME_AR, DESC_AR, CONTENT_AR, IMAGE_AR, SORT_INDEX, VISIBLE_AR, DATE_CREATED, USER_CREATED, DATE_MODIFIED, USER_MODIFIED, LANGUAGE)
SELECT 'tintuc', 'Tông trung tính và màu đất được ưa chuộng trong nội thất 2026', 'Kem, be, taupe và nâu đất dần thay thế những mảng màu rực rỡ. Màu mạnh chuyển sang gối, tranh và đồ trang trí.', '<p>Các gam màu ấm và trung tính đang thay thế phong cách trang trí rực rỡ "dopamine decor", theo VnEconomy ngày 30/1/2026.</p>
<h3>Bảng màu được nhắc đến nhiều</h3>
<ul>
<li>Trung tính: kem, taupe, màu yến mạch, màu nấm và màu cát.</li>
<li>Màu đất: terra cotta, xanh olive, nâu đất.</li>
<li>Tông đậm: xám than, dùng làm nền cho điểm nhấn màu.</li>
</ul>
<h3>Cách phối màu</h3>
<p>Nhà thiết kế Jennifer Weisberg Cohen khuyên dùng gam trung tính cho tường và nội thất lớn. Màu rực rỡ nên đặt ở gối, đồ trang trí và tranh. Cách này giúp thay đổi không gian mà không phải sơn lại.</p>
<p>Tông trung tính cũng hợp với phòng nhỏ nhờ khả năng phản xạ ánh sáng. Báo cáo của Better Homes and Gardens Real Estate cho biết 40% người mua nhà nói màu sơn ảnh hưởng lớn đến ấn tượng ban đầu.</p>
<p><em>Nguồn: <a href="https://vneconomy.vn/tong-mau-trung-tinh-duoc-ua-chuong-trong-trang-tri-noi-that.htm" target="_blank" rel="noopener">VnEconomy, 30/1/2026</a>. Ảnh minh hoạ: Triều Tiến.</em></p>', 'imagesUpload/tin-mau-trung-tinh.jpg', 11, 1, '2026-12-30 07:53:00', 'Admin', '2026-12-30 07:53:00', 'Admin', 'Vi-VN' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM hd_articles WHERE NAME_AR = 'Tông trung tính và màu đất được ưa chuộng trong nội thất 2026');

INSERT INTO hd_articles (ID_MODULE, NAME_AR, DESC_AR, CONTENT_AR, IMAGE_AR, SORT_INDEX, VISIBLE_AR, DATE_CREATED, USER_CREATED, DATE_MODIFIED, USER_MODIFIED, LANGUAGE)
SELECT 'tintuc', 'Cát nhân tạo: lời giải khi cát sông khan hiếm', 'Nhu cầu cát san lấp ở Đồng bằng sông Cửu Long vượt 80 triệu m³, trong khi trữ lượng cát sông chỉ khoảng 37 triệu m³.', '<p>Cát nghiền từ đá đang được xem là hướng thay thế cát sông trong xây dựng, theo Cổng thông tin Bộ Xây dựng ngày 27/10/2025.</p>
<h3>Thiếu cát tự nhiên</h3>
<p>Trữ lượng cát sông dùng san lấp ở Đồng bằng sông Cửu Long khoảng 37 triệu m³. Riêng 6 tuyến cao tốc giai đoạn 2022-2025 đã cần gần 50 triệu m³. Tính cả dự án của các tỉnh, nhu cầu vượt 80 triệu m³.</p>
<h3>Cát nhân tạo làm từ gì?</h3>
<p>Nguyên liệu gồm đá cát kết, granit, basalt hoặc xà bần. Một số doanh nghiệp trong nước đã dùng cát này cho bê tông thương phẩm. Tại Trung Quốc, khoảng 80% cát xây dựng là cát nhân tạo.</p>
<h3>Trở ngại về giá</h3>
<p>Chi phí sản xuất vẫn cao hơn cát tự nhiên, nên cát nhân tạo chưa được dùng nhiều để san lấp và đắp nền đường.</p>
<p><em>Nguồn: <a href="https://moc.gov.vn/vn/tin-tuc/1339/89066/cat-nhan-tao-giai-phap-thay-the-cat-tu-nhien--mo-huong-phat-trien-ben-vung.aspx" target="_blank" rel="noopener">Cổng thông tin Bộ Xây dựng, 27/10/2025</a>. Ảnh minh hoạ: Triều Tiến.</em></p>', 'imagesUpload/tin-cat-nhan-tao.jpg', 12, 1, '2026-12-30 07:52:00', 'Admin', '2026-12-30 07:52:00', 'Admin', 'Vi-VN' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM hd_articles WHERE NAME_AR = 'Cát nhân tạo: lời giải khi cát sông khan hiếm');
