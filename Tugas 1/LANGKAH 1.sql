-- User 4: Staff Admin (Read , Insert & Update)
CREATE USER 'staff_admin'@'localhost' IDENTIFIED BY 'Staff@123';
GRANT SELECT, INSERT, UPDATE ON praktikum_security.* TO 'staff_admin'@'localhost';

FLUSH PRIVILEGES;