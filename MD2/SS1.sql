-- Tao csdl quan ly sinh vien
CREATE DATABASE IF NOT EXISTS QuanLySinhVien;
USE QuanLySinhVien;
-- Sinh viên có mã sinh viên, họ tên, ngày sinh, giới tính
CREATE TABLE SinhVien(
MaSV VARCHAR(10) PRIMARY KEY,
HoTen NVARCHAR(100) NOT NULL,
NgaySinh DATE,
GioiTinh VARCHAR(10)
);
-- Môn học có mã môn, tên môn, số tín chỉ
CREATE TABLE MonHoc(
MaMH VARCHAR(10) PRIMARY KEY,
TenMH VARCHAR(100) NOT NULL,
SoTinChi INT
);
-- Tao bang trung gian:bang ky
CREATE TABLE DangKy(
MaSV VARCHAR(10),
MaMH VARCHAR(10),
NgayDangKy DATE,
DiemSo FLOAT,
PRIMARY KEY(MaSV,MaMH),
FOREIGN KEY(MaSV) REFERENCES SinhVien(MaSV),
FOREIGN KEY(MaMH) REFERENCES MonHoc(MaMH)
);
-- Chen du lieu mau
INSERT INTO SinhVien VALUES
('SV0001','NGUYEN VAN A','2000-01-10','NAM'),
('SV0002','NGUYEN THI B','2005-10-10','NU'),
('SV0003','NGUYEN THI C','2006-06-06','NU');

INSERT INTO MonHoc VALUES
('MH001','Toan',3),
('MH002','Ly',3),
('MH003','Hoa',2);
INSERT INTO DangKy VALUES
('SV0001','MH002','2026-12-01',8.5),
('SV0002','MH002','2026-12-10',8),
('SV0001','MH003','2026-12-12',5),
('SV0003','MH001','2026-12-15',9);
-- Kiem tra
SELECT 
SV.HoTen,
MH.TenMH,
DK.NgaydangKy,
DK.DiemSo 
FROM SinhVien SV
JOIN DangKy DK ON SV.MaSV=DK.MaSV
JOIN MonHoc MH ON DK.MaMH=MH.MaMH;


