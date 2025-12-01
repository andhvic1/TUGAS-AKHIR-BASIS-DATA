-- Buat tabel audit log
CREATE TABLE audit_log (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(50),
    action_type VARCHAR(20),
    table_name VARCHAR(50),
    record_id INT,
    old_value TEXT,
    new_value TEXT,
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Buat trigger untuk audit INSERT
DELIMITER //
CREATE TRIGGER audit_mahasiswa_insert
AFTER INSERT ON mahasiswa
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (user_name, action_type, table_name, record_id, new_value)
    VALUES (USER(), 'INSERT', 'mahasiswa', NEW.id,
            CONCAT('NIM:', NEW.nim, ' Nama:', NEW.nama));
END//

-- Buat trigger untuk audit UPDATE
CREATE TRIGGER audit_mahasiswa_update
AFTER UPDATE ON mahasiswa
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (user_name, action_type, table_name, record_id, old_value, new_value)
    VALUES (USER(), 'UPDATE', 'mahasiswa', NEW.id,
            CONCAT('IPK:', OLD.ipk),
            CONCAT('IPK:', NEW.ipk));
END//

-- Buat trigger untuk audit DELETE
CREATE TRIGGER audit_mahasiswa_delete
BEFORE DELETE ON mahasiswa
FOR EACH ROW
BEGIN
    INSERT INTO audit_log (user_name, action_type, table_name, record_id, old_value)
    VALUES (USER(), 'DELETE', 'mahasiswa', OLD.id,
            CONCAT('NIM:', OLD.nim, ' Nama:', OLD.nama));
END//
DELIMITER ;

-- Test audit log
INSERT INTO mahasiswa (id, nim, nama, email, jurusan, ipk) VALUES  (5, '2021005', 'Doni Ahmad', 'doni@email.com', 'Informatika', 3.60);
UPDATE mahasiswa SET ipk = 3.80 WHERE id = 1;
DELETE FROM mahasiswa WHERE id = 4;

-- Lihat hasil audit
SELECT * FROM audit_log ORDER BY action_time DESC;