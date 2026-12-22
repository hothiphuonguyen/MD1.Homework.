-- tao CSDL
CREATE DATABASE IF NOT EXISTS QuanLyLop;
USE QuanLyLop;
-- Tao bang,khong them du lieu
CREATE TABLE students (
    stu_id VARCHAR(10) PRIMARY KEY,
    stu_name VARCHAR(100) NOT NULL,
    birth DATE,
    gender VARCHAR(10)
);
