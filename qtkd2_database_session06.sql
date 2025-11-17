-- Tạo CSDL
create database QuanLyThuVien;
-- Sử dụng CSDL
use QuanLyThuVien;
-- Tạo bảng tác giả
create table TacGia(
    MaTacGia int primary key auto_increment,
    TenTacGia varchar(100) not null,
    QuocTich varchar(50)
);
-- Tạo bảng độc giả
create table DocGia(
    MaDocGia int primary key auto_increment,
    TenDocGia varchar(100) not null,
    DiaChi varchar(255),
    SoDienThoai varchar(15) unique
);
-- Thêm mới dữ liệu bảng tác giả
-- Thêm đầy đủ dữ liệu vào các cột của bảng bao gồm mã tác giả, tên, quốc tịch
insert into TacGia(tentacgia,quoctich)
values('Nguyễn Nhật Ánh','Việt Nam'),
('J.K. Rowling', 'Anh'),
('Haruki Murakami', 'Nhật Bản'),
('Dale Carnegie', 'Mỹ');
-- Thêm mới dữ liệu bảng độc giả
insert into DocGia(TenDocGia,DiaChi,SoDienThoai)
values('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');
/*Bài 3*/
-- 1. Lấy danh sách tất cả các tác giả có quốc tịch "Việt Nam"
SELECT *
FROM TacGia
WHERE QuocTich like 'Việt Nam';

-- 2. Lấy danh sách các độc giả có địa chỉ ở "Hà Nội"
SELECT *
FROM DocGia
WHERE DiaChi LIKE '%Hà Nội%';

-- 3. Hiển thị TenDocGia và SDT của tất cả độc giả
SELECT TenDocGia, SoDienThoai
FROM DocGia;
/*BÀI 4*/
-- update độc giả có mã là 2 thành địa chỉ 200 đường XYZ, TP.Thủ đức
update docgia
set diachi = '200 đường XYZ, Tp.Thủ Đức'
where madocgia = 2;
-- Xóa tác giả có mã là 3
delete from tacgia
where matacgia = 3;
/*BÀI 5*/
-- 1. Tạo bản sách
CREATE TABLE Sach (
    MaSach INT PRIMARY KEY AUTO_INCREMENT,
    TenSach VARCHAR(200) NOT NULL,
    NamXuatBan INT,
    MaTacGia INT,
    FOREIGN KEY (MaTacGia) REFERENCES TacGia(MaTacGia)
);
-- 2. Thêm dữ liệu cho bảng sách
INSERT INTO Sach (TenSach, NamXuatBan, MaTacGia)
VALUES('Cho tôi xin một vé đi tuổi thơ', 2008, 1),
('Mắt biếc', 1990, 1),
('Harry Potter và Hòn đá Phù thủy', 1997, 2),
('Harry Potter và Phòng chứa Bí mật', 1998, 2),
('Đắc nhân tâm', 1936, 4);
/*Bài 6*/
-- 1. Liệt kê các sách có năm xuất bản từ 1990 đến 2000
SELECT * 
FROM Sach
WHERE NamXuatBan between 1990 and 2000;
-- 2. Liệt kê các sách có tên sách là Harry Potter và Hòn đá Phù thủy hoặc Harry Potter và Phòng chứa Bí mật
SELECT * 
FROM Sach
WHERE TenSach in ('Harry Potter và Hòn đá Phù thủy','Harry Potter và Phòng chứa Bí mật');
-- Liệt kê các sách được viết bởi tác giả có mã là 1 và năm suất bản sau năm 2000
SELECT * 
FROM Sach
WHERE MaTacGia = 1 AND NamXuatBan > 2000;
/*BÀI 7*/
-- 1. Lấy tất cả sách được sắp xếp theo năm xuất bản giảm dần
select * from Sach 
	order by Namxuatban DESC;
-- 2. Lấy ra các sách được sắp xếp theo tên độc giả tăng dần
select * from Sach
	order by Tendocgia;
-- Tạo bảng Phiếu mượn
-- Ngày trả >= ngày mượn
create table Phieumuon(
	Maphieumuon int primary key auto_increment,
    Ngaymuon date,
    Ngaytra date null,
    Madocgia int,
    foreign key (Madocgia) references Docgia(Madocgia),
	foreign key (Masach) references Sach(Masach)
);
/*BÀI 8*/
-- 1. Thêm 1 cột trạng thái có kiểu dữ liệu là varchar(50)
ALTER TABLE Sach
ADD COLUMN Trangthai VARCHAR(50);
-- 2. Cập nhật sách thành trạng thái còn hàng với các sách xuất bản trước năm 2000
update Sach 
SET Trangthai = 'Còn hàng'
WHERE namxuatban < 2000;
-- 3. Cập nhật trạng thái sách thành mới nhập với các sách xuất bản sau năm 2000
update Sach
SET Trangthai = 'Mới nhập' 
WHERE namxuatban >= 2000;
/*BÀI 9*/
-- 1. Thêm dữ liệu cho bảng phiếu mượn
INSERT INTO PhieuMuon (MaDocGia, MaSach, NgayMuon, NgayTra)
VALUES
(1, 1, '2024-01-10', '2024-01-25'),
(2, 3, '2024-02-15', NULL),
(1, 2, '2024-03-01', '2024-03-15'),
(3, 4, '2024-03-05', NULL),
(5, 5, '2024-04-20', '2024-05-01');
-- 2. Lấy tất cả các phiếu mượn có mã độc giả là 1
SELECT *
FROM PhieuMuon
WHERE MaDocGia = 1;
-- 3. Lấy tất cả phiếu mượn có ngày trả là null
SELECT *
FROM PhieuMuon
WHERE NgayTra IS NULL;
/*BÀI 10*/
-- 1. KIỂM TRA: Độc giả MaDocGia = 1 có đang mượn sách chưa trả không?
SELECT *
FROM PhieuMuon
WHERE MaDocGia = 1
AND NgayTra IS NULL;
-- 2. XÓA LỊCH SỬ MƯỢN của độc giả MaDocGia = 1
DELETE FROM PhieuMuon
WHERE MaDocGia = 1;
-- 3. XA ĐỘC GIẢ có mã là 1 khỏi bảng DocGia
DELETE FROM DocGia
WHERE MaDocGia = 1;
  