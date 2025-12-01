-- User 1: Admin (Full Access)
CREATE USER 'admin_db'@'localhost' IDENTIFIED BY 'Admin@123';
GRANT ALL PRIVILEGES ON praktikum_security.* TO 'admin_db'@'localhost';

-- User 2: Dosen (Read & Update nilai)
CREATE USER 'dosen'@'localhost' IDENTIFIED BY 'Dosen@123';
GRANT SELECT ON praktikum_security.* TO 'dosen'@'localhost';
GRANT UPDATE ON praktikum_security.nilai TO 'dosen'@'localhost';

-- User 3: Mahasiswa (Read Only)
CREATE USER 'mahasiswa'@'localhost' IDENTIFIED BY 'Mhs@123';
GRANT SELECT ON praktikum_security.mahasiswa TO 'mahasiswa'@'localhost';
GRANT SELECT ON praktikum_security.nilai TO 'mahasiswa'@'localhost';

FLUSH PRIVILEGES;