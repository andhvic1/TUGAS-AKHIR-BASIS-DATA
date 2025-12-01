-- Tambah kolom untuk data terenkripsi
ALTER TABLE mahasiswa ADD COLUMN email_encrypted VARBINARY(255);

-- Enkripsi data email
UPDATE mahasiswa
SET email_encrypted = AES_ENCRYPT(email, 'kunci_rahasia_123');

-- Membaca data terenkripsi
SELECT nim, nama,
       AES_DECRYPT(email_encrypted, 'kunci_rahasia_123') as email_decrypted
FROM mahasiswa;