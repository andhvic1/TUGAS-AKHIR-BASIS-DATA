-- Cek password policy
SHOW VARIABLES LIKE 'validate_password%';

-- Cek user dengan password lemah atau kosong
SELECT User, Host, authentication_string FROM mysql.user
WHERE authentication_string = '' OR LENGTH(authentication_string) > 20;