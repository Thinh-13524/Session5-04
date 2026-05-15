1. Giải pháp 1 Dùng nhiều dấu = kết hợp OR
SELECT *
FROM orders
WHERE cancel_reason = 'KHACH_HUY'
   OR cancel_reason = 'QUAN_DONG_CUA'
   OR cancel_reason = 'KHONG_CO_TAI_XE'
   OR cancel_reason = 'BOM_HANG';
Phân tích
SQL Engine sẽ kiểm tra từng điều kiện một.
Phù hợp khi số lượng điều kiện ít.
Khi danh sách nguyên nhân tăng lên, câu SQL sẽ dài và khó bảo trì.
2. Giải pháp 2 Dùng toán tử IN
SELECT *
FROM orders
WHERE cancel_reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
);

Phân tích
IN được xem như cách viết rút gọn của nhiều điều kiện OR
Code ngắn gọn và dễ đọc hơn
Rất phù hợp khi hệ thống truyền vào một List/Array động
3. Bảng so sánh 2 giải pháp
Tiêu chí	                                          Dùng OR	                             Dùng IN
Độ sạch của code	                           Dài, lặp lại nhiều	                         Ngắn gọn, dễ đọc
Khả năng mở rộng	                   Khó bảo trì khi tăng nhiều điều kiện	                 Mở rộng rất tốt
Hiệu năng biên dịch SQL Engine	         SQL Engine phải parse nhiều biểu thức OR       	 SQL Engine tối ưu tốt hơn với tập hợp
Phù hợp danh sách động	                             Không tối ưu	                         Rất phù hợp
Khả năng viết sai	                                Cao do copy/paste	                     Thấp hơn
4. Bẫy NULL trong IN (...)
Ví dụ:
SELECT *
FROM orders
WHERE cancel_reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    NULL
);

Kết quả: Không lấy được các dòng có cancel_reason IS NULL
Tại sao?
Trong SQL: NULL = NULL
không trả về TRUE, mà trả về: UNKNOWN
Toán tử IN (...) thực chất được SQL chuyển thành:
cancel_reason = 'KHACH_HUY'
OR cancel_reason = 'QUAN_DONG_CUA'
OR cancel_reason = NULL
Mà: cancel_reason = NULL luôn là UNKNOWN
Trong mệnh đề WHERE, chỉ những điều kiện trả về TRUE mới được lấy.
=> Vì vậy các dòng NULL sẽ bị bỏ qu
5. Cách xử lý đúng với NULL

Phải tách riêng điều kiện: IS NULL
Câu truy vấn tối ưu nhất
SELECT *
FROM orders
WHERE cancel_reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
)
OR cancel_reason IS NULL;
- Kết luận
Giải pháp tốt nhất là:
Dùng IN (...) cho các giá trị xác định.
Kết hợp thêm OR ... IS NULL để xử lý dữ liệu thiếu.
Code sạch hơn, dễ mở rộng và dễ tối ưu hơn khi số lượng nguyên nhân tăng lớn.