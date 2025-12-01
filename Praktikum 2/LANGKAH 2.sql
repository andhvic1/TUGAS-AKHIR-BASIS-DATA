-- Cek apakah SSL aktif
SHOW VARIABLES LIKE '%ssl%';

-- Cek log audit
SHOW VARIABLES LIKE '%log%';

-- Cek konfigurasi network (alamat IP)
SHOW VARIABLES LIKE 'bind_address';
-- Cek konfigurasi network (alamat IP)
SHOW VARIABLES LIKE 'port';