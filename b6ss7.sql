-- 1. Tính tổng thời gian đọc của mỗi người dùng
SELECT 
    id_nguoi_dung, 
    SUM(thoi_gian_doc_giay) AS tong_thoi_gian_doc
FROM nhat_ky_nguoi_dung
GROUP BY id_nguoi_dung
ORDER BY tong_thoi_gian_doc DESC;

-- 2. Đếm số lượt đọc cho mỗi chuyên mục
SELECT 
    chuyen_muc, 
    COUNT(*) AS so_luot_doc
FROM nhat_ky_nguoi_dung
GROUP BY chuyen_muc;

-- 3. Tìm những bài viết được đọc bởi nhiều hơn 1 người dùng
SELECT 
    id_bai_viet
FROM nhat_ky_nguoi_dung
GROUP BY id_bai_viet
HAVING COUNT(DISTINCT id_nguoi_dung) > 1;

-- 4. Liệt kê những người dùng có thời gian đọc trung bình cho mỗi bài viết lớn hơn 350 giây
SELECT 
    id_nguoi_dung, 
    AVG(thoi_gian_doc_giay) AS thoi_gian_trung_binh
FROM nhat_ky_nguoi_dung
GROUP BY id_nguoi_dung
HAVING AVG(thoi_gian_doc_giay) > 350;
