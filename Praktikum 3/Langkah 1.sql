-- Buat view yang menyembunyikan data sensitif
CREATE VIEW mahasiswa_public AS
SELECT nim, nama, jurusan
FROM mahasiswa;
-- Email dan IPK disembunyikan

-- Buat user yang hanya bisa akses view
CREATE USER 'public_user'@'localhost' IDENTIFIED BY 'Public@123';
GRANT SELECT ON praktikum_security.mahasiswa_public TO 'public_user'@'localhost';

FLUSH PRIVILEGES;