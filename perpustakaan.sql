CREATE Table anggota (
    id_anggota int (3) PRIMARY KEY NOT NULL,
    nm_anggota VARCHAR (32) NOT NULL,
    alamat TEXT NOT NULL,
    ttl_anggota text NOT NULL,
    status_anggota VARCHAR (1) -- misal 'V" = Aktif 'X' = Tidak Aktif
);

CREATE Table buku (
    kd_buku INT(3) PRIMARY KEY NOT NULL,
    judul_buku VARCHAR(32) NOT NULL,
    pengarang VARCHAR(32) NOT NULL,
    jenis_buku VARCHAR(32) NOT NULL,
    penerbit varchar(32) NOT NULL
);

CREATE Table meminjam (
    id_pinjam int(3) PRIMARY KEY NOT NULL ,
    id_anggota int (3),
    kd_buku INT(3),
    tgl_pinjam date NOT NULL,
    jumlah_pinjam int(2) NOT NULL,
    tgl_kembali date not NULL,
    kembali INT(1), -- misal '1" = Sudah Kembali '2' = Belum Kembali
    CONSTRAINT fk_anggota FOREIGN KEY (id_anggota) REFERENCES anggota(id_anggota),
    CONSTRAINT fk_buku FOREIGN KEY (kd_buku) REFERENCES buku(kd_buku)
);

SELECT * FROM anggota

SELECT * FROM buku

SELECT * FROM meminjam

INSERT INTO anggota
VALUES 
("001", "Shofia", "Solok, Sumatera Barat", "Solok, 2004-12-16", "V" ),
("002", "Akil", "Bandung, Jawa Barat", "jakarta, 2004-03-17", "V" ),
("003", "Bintang", "Sukabumi, Jawa Barat", "Sukabumi, 2004-04-20", "V" ),
("004", "Zaki", "Cilacap, Jawa Barat", "Cilacap, 2005-01-22", "V" ),
("005", "Faiq", "Jakarta, Jakarta", "Jakart, 2005-05-04", "V" ),
("006", "Ghania", "jakarta, Jakarta", "Jakarta, 2006-10-12", "V" ),
("007", "Ali", "Losantos, Bogor", "Losangeles, 2006-05-31", "V" );

INSERT INTO buku
VALUES 
(1, 'Laut dan Kehidupan', 'Rina Pramudita', 'Sains', 'Pustaka Samudra'),
(2, 'Jejak di Pasir Pantai', 'Ahmad Fadli', 'Novel', 'Lentera Nusantara'),
(3, 'Dasar-Dasar Ekologi Laut', 'Dwi Ananta', 'Pendidikan', 'Bumi Ilmu'),
(4, 'Rahasia Hutan Mangrove', 'Siti Nursiah', 'Anak-Anak', 'Pelangi Press'),
(5, 'Hidup Sehat dari Laut', 'Budi Santosa', 'Kesehatan', 'Cakrawala Media'),
(6, 'Teknologi Penangkapan Ikan', 'Farhan Yusuf', 'Teknologi', 'Maritim Cerdas'),
(7, 'Cinta di Bawah Ombak', 'Laila Nuraini', 'Roman', 'Seruni Publisher'),
(8, 'Statistik Perikanan Modern', 'Denny Kurniawan', 'Akademik', 'Ilmiah Mandiri'),
(9, 'Mitigasi Perubahan Iklim Laut', 'Andi Rahman', 'Lingkungan', 'Hijau Lestari'),
(10, 'Peta Terumbu Karang Indonesia', 'Nanda Rachma', 'Geografi', 'Atlas Bahari');

SELECT * FROM buku

INSERT INTO meminjam
VALUES 
("1", "1", "2", "2025-10-01", "1", "2025-10-04","1"),
("2", "3", "1", "2025-10-01", "2", "2025-10-04","1"),
("3", "4", "3", "2025-10-03", "1", "2025-10-07","1"),
("4", "6", "4", "2025-10-03", "2", "2025-10-07","1"),
("5", "4", "6", "2025-10-03", "1", "2025-10-07","1"),
("6", "5", "5", "2025-10-04", "1", "2025-10-08","1"),
("7", "1", "10", "2025-10-06", "2", "2025-10-09","2"),
("8", "6", "9", "2025-10-07", "1", "2025-10-10","2"),
("9", "3", "8", "2025-10-07", "2", "2025-10-10","2"),
("10", "2", "7", "2025-10-08", "2", "2025-10-11","2"),
("11", "3", "2", "2025-10-08", "1", "2025-10-11","2"),
("12", "1", "7", "2025-10-08", "2", "2025-10-11","2");

SELECT * FROM meminjam

SELECT anggota.id_anggota, meminjam.id_pinjam, anggota.nm_anggota
FROM anggota, meminjam
WHERE anggota.id_anggota = meminjam.id_anggota;

SELECT * FROM anggota
WHERE id_anggota NOT IN (SELECT id_anggota FROM meminjam);

SELECT  anggota.nm_anggota, meminjam.*
FROM anggota, meminjam
WHERE anggota.id_anggota = meminjam.kd_buku
AND meminjam.tgl_pinjam = "2025-10-08"

SELECT 
    anggota.id_anggota, 
    anggota.nm_anggota,
    SUM(meminjam.jumlah_pinjam) AS total_buku_dipinjam
FROM anggota, meminjam
WHERE anggota.id_anggota = meminjam.id_anggota
GROUP BY anggota.id_anggota, anggota.nm_anggota
HAVING SUM(meminjam.jumlah_pinjam) > 3;

INSERT INTO meminjam
VALUES 
("13", "1", "2", "2025-10-01", "1", "2025-10-04","2"),
("14", "3", "1", "2025-10-01", "2", "2025-10-04","2"),
("15", "4", "3", "2025-10-03", "1", "2025-10-07","2"),
("16", "6", "4", "2025-10-03", "2", "2025-10-07","2");

SELECT 
    buku.kd_buku,
    buku.judul_buku,
    buku.pengarang,
    buku.penerbit,
    meminjam.id_anggota,
    meminjam.tgl_pinjam,
    meminjam.tgl_kembali,
    meminjam.kembali
FROM buku, meminjam
WHERE buku.kd_buku = meminjam.kd_buku
AND meminjam.kembali <> 1
AND meminjam.tgl_kembali < CURDATE();

UPDATE anggota
SET status_anggota = 'X'    
WHERE id_anggota NOT IN (
    SELECT id_anggota FROM meminjam
);

SELECT * FROM anggota

ALTER TABLE meminjam
MODIFY kembali CHAR(1);

UPDATE meminjam
SET kembali = 'S'
WHERE kembali = '1';

UPDATE meminjam
SET kembali = 'B'
WHERE kembali = '2';

SELECT * FROM meminjam

