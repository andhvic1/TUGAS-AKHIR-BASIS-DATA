CREATE DATABASE praktikum_security;
USE praktikum_security;

CREATE TABLE mahasiswa (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nim VARCHAR(20) NOT NULL,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    jurusan VARCHAR(50),
    ipk DECIMAL(3,2)
);

CREATE TABLE nilai (
    id INT PRIMARY KEY AUTO_INCREMENT,
    mahasiswa_id INT,
    mata_kuliah VARCHAR(50),
    nilai CHAR(2),
    semester INT,
    FOREIGN KEY (mahasiswa_id) REFERENCES mahasiswa(id)
);

INSERT INTO mahasiswa VALUES
(1, '2021001', 'Andy Ibrahimmovic', 'andy@email.com', 'Informatika', 4.00),
(2, '2021002', 'Herlina Hapsari', 'aline@email.com', 'Sistem Informasi', 3.50),
(3, '2021003', 'Max Verstappen', 'max@email.com', 'Informatika', 3.90);

INSERT INTO nilai VALUES
(1, 1, 'Basis Data', 'A', 3),
(2, 1, 'Pemrograman Web', 'B', 3),
(3, 2, 'Basis Data', 'B', 3),
(4, 3, 'Basis Data', 'A', 3);