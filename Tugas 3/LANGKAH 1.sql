DELIMITER //

CREATE PROCEDURE ubah_password_user(
    IN p_username VARCHAR(50),
    IN p_password_baru VARCHAR(255)
)
BEGIN
    -- Validasi panjang minimal 8 karakter
    IF LENGTH(p_password_baru) < 8 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Password minimal 8 karakter';
    END IF;

    -- Validasi harus ada huruf besar
    IF p_password_baru NOT REGEXP '[A-Z]' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Password harus memiliki huruf kapital';
    END IF;

    -- Validasi harus ada angka
    IF p_password_baru NOT REGEXP '[0-9]' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Password harus memiliki angka';
    END IF;

    -- Validasi harus ada simbol
    IF p_password_baru NOT REGEXP '[@#$%^&*!?]' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Password harus memiliki simbol';
    END IF;

    UPDATE users
    SET password = p_password_baru
    WHERE username = p_username;

END//

DELIMITER ;
