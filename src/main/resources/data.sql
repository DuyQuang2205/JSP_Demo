INSERT INTO authors (name) VALUES
('Paulo Coelho'),
('Tô Hoài'),
('Rosie Nguyễn'),
('Yuval Noah Harari'),
('James Clear'),
('Adam Khoo'),
('Dale Carnegie');

INSERT INTO categories (name) VALUES
('Kỹ năng'),
('Văn học'),
('Kinh doanh'),
('Khoa học');

INSERT INTO books (title, author_id, category_id, price, stock, rating, cover_url, description) VALUES
('Nhà Giả Kim', 1, 2, 89000, 120, 4.8, 'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=400&q=60', 'Câu chuyện truyền cảm hứng về hành trình theo đuổi ước mơ.'),
('Dế Mèn Phiêu Lưu Ký', 2, 2, 65000, 90, 4.7, 'https://images.unsplash.com/photo-1521587760476-6c12a4b040da?auto=format&fit=crop&w=400&q=60', 'Tác phẩm thiếu nhi kinh điển của văn học Việt Nam.'),
('Tuổi Trẻ Đáng Giá Bao Nhiêu', 3, 1, 99000, 80, 4.6, 'https://images.unsplash.com/photo-1512820790803-83ca734da794?auto=format&fit=crop&w=400&q=60', 'Lời khuyên dành cho tuổi trẻ về định hướng và phát triển bản thân.'),
('Sapiens', 4, 4, 179000, 70, 4.9, 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?auto=format&fit=crop&w=400&q=60', 'Lược sử loài người qua góc nhìn khoa học.'),
('Atomic Habits', 5, 1, 199000, 60, 4.9, 'https://images.unsplash.com/photo-1455885666463-128f7d0d6f54?auto=format&fit=crop&w=400&q=60', 'Xây dựng thói quen tốt và bền vững.'),
('Tôi Tài Giỏi, Bạn Cũng Thế', 6, 1, 125000, 50, 4.5, 'https://images.unsplash.com/photo-1473862170182-6fcd0d9f6c7e?auto=format&fit=crop&w=400&q=60', 'Phương pháp học tập và tư duy tích cực.'),
('Đắc Nhân Tâm', 7, 1, 98000, 100, 4.8, 'https://images.unsplash.com/photo-1476275466078-4007374efbbe?auto=format&fit=crop&w=400&q=60', 'Nghệ thuật giao tiếp và đối nhân xử thế.');

INSERT INTO users (full_name, email, password_hash, role)
VALUES ('Admin', 'admin@hieusach.vn', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'admin')
ON DUPLICATE KEY UPDATE role = 'admin';
