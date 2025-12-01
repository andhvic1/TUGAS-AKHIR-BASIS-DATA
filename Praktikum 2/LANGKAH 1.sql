-- Lihat semua user
SELECT User, Host FROM mysql.user;

-- Privilege mahasiswa
SHOW GRANTS FOR 'mahasiswa'@'localhost';
 -- Privilege dosen
SHOW GRANTS FOR 'dosen'@'localhost';

-- Cek user dengan privilege berbahaya (Super_Priv)
SELECT User, Host FROM mysql.user WHERE Super_priv = 'Y';
-- Cek user dengan privilege berbahaya (Grant_Priv)
SELECT User, Host FROM mysql.user WHERE Grant_priv = 'Y';