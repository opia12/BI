CREATE TABLE nelayan (
    id_nelayan int(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nama_nelayan VARCHAR(100) NOT NULL,
    alamat VARCHAR(255) NOT NULL
);

SELECT * FROM nelayan

CREATE TABLE  kapal (
    id_kapal INT(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nama_kapal VARCHAR(100) NOT NULL,
    kapasitas_kapal DECIMAL(10,2) NOT NULL,
    id_nelayan INT(11) NOT NULL,
    CONSTRAINT fk_nelayan FOREIGN KEY (id_nelayan) REFERENCES nelayan(id_nelayan)
);

SELECT * FROM kapal

CREATE TABLE daerah_tangkap (
    id_daerah INT(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nama_daerah   VARCHAR(100) NOT NULL,
    koordinat VARCHAR(100) NOT NULL
);

SELECT * FROM daerah_tangkap

CREATE TABLE jenis_ikan (
    id_jenis_ikan INT(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nama_ikan VARCHAR(100) NOT NULL,
    kategori_ikan VARCHAR(50) NOT NULL
);

SELECT * FROM jenis_ikan

CREATE Table hasil_tangkapan (
    id_tangkapan INT(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
    id_nelayan  INT(11),
    id_jenis_ikan INT(11),
    id_daerah INT(11),
    berat_tangkapan DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_ht_nelayan FOREIGN KEY (id_nelayan) REFERENCES nelayan(id_nelayan),
    CONSTRAINT fk_jenis_ikan FOREIGN KEY (id_jenis_ikan) REFERENCES jenis_ikan(id_jenis_ikan),
    CONSTRAINT fk_daerah_tangkap FOREIGN KEY (id_daerah) REFERENCES daerah_tangkap(id_daerah)
);

SELECT * FROM hasil_tangkapan 

CREATE TABLE pelabuhan (
    id_pelabuhan INT(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nama_pelabuhan VARCHAR(100) NOT NULL,
    lokasi VARCHAR(255) NOT NULL
);

SELECT * FROM pelabuhan

CREATE TABLE pendaratan_ikan (
    id_pendaratan INT(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
    id_pelabuhan INT(11),
    id_tangkapan INT(11),
    tgl_pendaratan DATE,
    CONSTRAINT fk_pelabuhan FOREIGN KEY (id_pelabuhan) REFERENCES pelabuhan(id_pelabuhan),
    CONSTRAINT fk_hasil_tangkapan FOREIGN KEY (id_tangkapan) REFERENCES hasil_tangkapan(id_tangkapan)
);

SELECT * FROM pendaratan_ikan

CREATE TABLE penjual_ikan (
    id_penjual INT(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nama_penjual VARCHAR(100) NOT NULL,
    id_pelabuhan INT(11),
    CONSTRAINT fk_pi_pelabuhan FOREIGN KEY (id_pelabuhan) REFERENCES pelabuhan(id_pelabuhan)
);

SELECT * FROM penjual_ikan

CREATE TABLE pembeli_ikan (
    id_pembeli INT(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
    nama_pembeli VARCHAR(100) NOT NULL,
    id_penjual INT(11),
    jumlah_pembelian DECIMAL(10,2) NOT NULL,
    tgl_pembelian DATE NOT NULL,
    CONSTRAINT fk_penjual_ikan FOREIGN KEY (id_penjual) REFERENCES  penjual_ikan(id_penjual)
);

SELECT * FROM pembeli_ikan

CREATE TABLE harga_ikan (
    id_harga INT(11) PRIMARY KEY NOT NULL AUTO_INCREMENT,
    id_jenis_ikan INT(11),
    id_pelabuhan INT(11),
    harga_per_kg DECIMAL(10,2),
    CONSTRAINT fk_hi_jenis_ikan FOREIGN KEY (id_jenis_ikan) REFERENCES jenis_ikan(id_jenis_ikan),
    CONSTRAINT fk_hi_pelabuhan FOREIGN KEY (id_pelabuhan) REFERENCES pelabuhan(id_pelabuhan)
);

SELECT * FROM harga_ikan

INSERT INTO nelayan
VALUES
("", "Budi", "Jalan Laut 10"),
("", "Slamet", "Jalan Samudra 20"),
("", "Joko", "Jalan Bahari 5"),
("", "Hasan", "Jalan Pelabuhan 15"),
("", "Hendra", "Jalan Karang 30"),
("", "Rahmat", "Jalan Laut Selatan 12"),
("", "Dewi", "Jalan Samudra Kecil 18"),
("", "Fajar", "Jalan Ikan Patin 9"),
("", "Rizal", "Jalan Pantai Timur 27"),
("", "Andi", "Jalan Karang Laut 5");

SELECT * FROM nelayan

INSERT INTO kapal
VALUES
("101", "Sumber Laut", "100", "1"),
("102", "Makmur Jaya", "120", "2"),
("103", "Bahari Indah", "150", "3"),
("104", "laut Sejahtera", "200", "4"),
("105", "Nusantara Indah", "180", "5"),
("106", "Nusantara", "130", "6"),
("107", "Samudra Perkasa", "150", "7"),
("108", "Angin Laut", "110", "8"),
("109", "Bintang Laut", "140", "9"),
("110", "Bahari Sejahtera", "120", "10");

SELECT * FROM kapal

INSERT INTO jenis_ikan
VALUES
("", "Tongkol", "Pelagis Kecil"),
("", "Tenggiri", "Pelagis Besar"),
("", "Cakalang", "Pelagis Kecil"),
("", "Layur", "Demersal"),
("", "Kakap Merah", "Karang"),
("", "Tuna", "Pelagis Besar"),
("", "Barakuda", "Pelagis Besar"),
("", "Ikan Kembung", "Pelagis Kecil"),
("", "Layang", "Pelagis Kecil"),
("", "Kakap", "Karang");

SELECT * FROM jenis_ikan

INSERT INTO daerah_tangkap
VALUES
("301", "Laut Jawa", "-6.112, 110.419"),
("302", "Samudra Hindia", "-9.412, 112.873"),
("303", "Selat Makassar", "-2.205, 117.461"),
("304", "Laut Banda", "-4.523, 129.289"),
("305", "Selat Karimata", "-1.832, 108.972"),
("306", "Laut Sulawesi", "-3.945, 123.721"),
("307", "Selat Sunda", "-5.882, 105.842"),
("308", "Laut Jawa", "-6.105, 110.719"),
("309", "Laut Maluku", "-1.654, 126.451"),
("310", "Samudra Hindia", "-9.125, 112.453");

SELECT * FROM daerah_tangkap

INSERT INTO hasil_tangkapan
VALUES
("5001", "1", "1", "301", "500"),
("5002", "2", "2", "302", "400"),
("5003", "3", "3", "303", "350"),
("5004", "4", "4", "304", "450"),
("5005", "5", "5", "305", "600"),
("5006", "6", "6", "306", "520"),
("5007", "7", "7", "307", "480"),
("5008", "8", "8", "308", "360"),
("5009", "9", "9", "309", "420"),
("5010", "10", "10", "310", "530"),
("5011", "1", "1", "301", "200"),
("5012", "2", "2", "302", "150"),
("5013", "3", "3", "303", "300"),
("5014", "4", "4", "304", "250"),
("5015", "5", "5", "305", "220"),
("5016", "6", "6", "306", "180"),
("5017", "2", "2", "302", "160"),
("5018", "4", "4", "304", "210"),
("5019", "6", "6", "306", "190"),
("5020", "7", "7", "307", "230"),
("5021", "8", "8", "308", "400");

SELECT * FROM hasil_tangkapan

INSERT INTO pelabuhan
VALUES
("", "Pelabuhan Perikanan Samudra Jakarta", "Jakarta"),
("", "Pelabuhan Perikanan Samudra Cilacap", "Cilacap"),
("", "Pelabuhan Perikanan Samudra Bitung", "Bitung"),
("", "Pelabuhan Perikanan Samudra Kendari", "Kendari"),
("", "Pelabuhan Perikanan Samudra Ambon", "Ambon"),
("", "Pelabuhan Perikanan Samudra Tual", "Tual"),
("", "Pelabuhan Perikanan Samudra Palabuhanratu", "Palabuhanratu"),
("", "Pelabuhan Perikanan Samudra Muara Angke", "Jakarta Utara"),
("", "Pelabuhan Perikanan Samudra Ternate", "Ternate"),
("", "Pelabuhan Perikanan Samudra Bali", "Bali");

SELECT * FROM pelabuhan

INSERT INTO pendaratan_ikan
VALUES
("9001", "1", "5001", "2024-09-12"),
("9002", "2", "5002", "2024-09-13"),
("9003", "3", "5003", "2024-09-14"),
("9004", "4", "5004", "2024-09-15"),
("9005", "5", "5005", "2024-09-16"),
("9006", "6", "5006", "2024-09-16"),
("9007", "7", "5007", "2024-09-17"),
("9008", "8", "5008", "2024-09-17"),
("9009", "9", "5009", "2024-09-18"),
("9010", "10", "5010", "2024-09-18"),
("9011", "1", "5011", "2024-09-19"),
("9012", "2", "5012", "2024-09-19"),
("9013", "3", "5013", "2024-09-20"),
("9014", "4", "5014", "2024-09-20"),
("9015", "5", "5015", "2024-09-21"),
("9016", "6", "5016", "2024-09-25"),
("9017", "2", "5017", "2024-09-26"),
("9018", "4", "5018", "2024-09-27"),
("9019", "6", "5019", "2024-09-28"),
("9020", "7", "5021", "2024-09-29"),
("9021", "10", "5021", "2024-09-30");

SELECT * FROM pendaratan_ikan

INSERT INTO penjual_ikan
VALUES
("101", "Pak Budi", "1"),
("102", "Pak Slamet", "2"),
("103", "Pak Joko", "3"),
("104", "Bu Siti", "4"),
("105", "Pak Yoyo", "5"),
("106", "Pak Herman", "6"),
("107", "Bu Nina", "7"),
("108", "Pak Edi", "8"),
("109", "Bu Wati", "9"),
("110", "Pak Suryo", "10");

SELECT * FROM penjual_ikan

INSERT INTO harga_ikan
VALUES
("1", "1", "1", "50000"),
("2", "2", "2", "75000"),
("3", "3", "3", "60000"),
("4", "4", "4", "40000"),
("5", "5", "5", "85000"),
("6", "6", "6", "85000"),
("7", "7", "7", "76000"),
("8", "8", "8", "35000"),
("9", "9", "9", "32000"),
("10", "10", "10", "70000");

SELECT * FROM harga_ikan

INSERT INTO pembeli_ikan
VALUES
("1001", "Pak Ahmad", "101", "50", "2024-09-12"),
("1002", "Bu Rini", "102", "100", "2024-09-13"),
("1003", "Pak Sugeng", "103", "75", "2024-09-14"),
("1004", "Bu Dian", "104", "60", "2024-09-15"),
("1005", "Pak Iwan", "106", "90", "2024-09-16"),
("1006", "Bu Ani", "107", "40", "2024-09-16"),
("1007", "Pak Hari", "108", "120", "2024-09-17"),
("1008", "Bu Nita", "109", "85", "2024-09-17"),
("1009", "Pak Danu", "110", "70", "2024-09-18"),
("10010", "Bu Sari", "101", "95", "2024-09-18"),
("10011", "Pak Ahmad", "101", "50", "2024-09-19"),
("10012", "Pak Budi", "102", "75", "2024-09-19"),
("10013", "Bu Citra", "103", "60", "2024-09-20"),
("10014", "Bu Dewi", "104", "80", "2024-09-20"),
("10015", "Pak Eko", "106", "70", "2024-09-21"),
("10016", "Pak Fahmi", "101", "55", "2024-09-25"),
("10017", "Bu Gita", "103", "62", "2024-09-26"),
("10018", "Pak Hendra", "104", "78", "2024-09-27"),
("10019", "Bu Indah", "102", "8", "2024-09-28"),
("10020", "Pak Joko", "106", "1710", "2024-09-29");

SELECT * FROM pembeli_ikan

-- 3 --
UPDATE hasil_tangkapan
SET berat_tangkapan = 550
WHERE id_tangkapan = 5001;

-- 4 --
UPDATE harga_ikan
SET harga_per_kg = 80000
WHERE id_jenis_ikan = 2
  AND id_pelabuhan = 2;

-- 5 --
UPDATE penjual_ikan
SET nama_penjual = 'Pak Joni'
WHERE nama_penjual = 'Pak Joko';

-- 6 --
UPDATE pelabuhan
SET lokasi = 'Ambon Baru'
WHERE lokasi = 'Ambon';

-- 7 --
UPDATE pendaratan_ikan
SET tgl_pendaratan = '2024-09-15'
WHERE id_pendaratan = 9003;

-- 8 --
DELETE FROM pendaratan_ikan
WHERE tgl_pendaratan < '2024-09-30';

-- 9 --
DELETE pendaratan_ikan, hasil_tangkapan
FROM pendaratan_ikan
INNER JOIN hasil_tangkapan
  ON pendaratan_ikan.id_tangkapan = hasil_tangkapan.id_tangkapan
WHERE hasil_tangkapan.id_tangkapan = 5021;

-- 10 --
-- menjumlahkan data transaksi penjual 
SELECT 
    penjual_ikan.id_penjual,
    penjual_ikan.nama_penjual,
    COUNT(pembeli_ikan.id_pembeli) AS jumlah_transaksi,
    COALESCE(SUM(pembeli_ikan.jumlah_pembelian), 0) AS total_penjualan_kg
FROM penjual_ikan
LEFT JOIN pembeli_ikan 
    ON pembeli_ikan.id_penjual = penjual_ikan.id_penjual
GROUP BY penjual_ikan.id_penjual, penjual_ikan.nama_penjual
ORDER BY total_penjualan_kg DESC;

-- Hapus data pembeli yang terhubung dengan penjual sepi
DELETE FROM pembeli_ikan
WHERE id_penjual IN (
    SELECT id_penjual FROM (
        SELECT 
            penjual_ikan.id_penjual
        FROM penjual_ikan
        LEFT JOIN pembeli_ikan 
            ON pembeli_ikan.id_penjual = penjual_ikan.id_penjual
        GROUP BY penjual_ikan.id_penjual
        HAVING COUNT(pembeli_ikan.id_pembeli) < 3 
           AND COALESCE(SUM(pembeli_ikan.jumlah_pembelian), 0) < 100
    ) AS subquery
);

-- Setelah itu baru hapus penjualnya
DELETE FROM penjual_ikan
WHERE id_penjual IN (
    SELECT id_penjual FROM (
        SELECT 
            penjual_ikan.id_penjual
        FROM penjual_ikan
        LEFT JOIN pembeli_ikan 
            ON pembeli_ikan.id_penjual = penjual_ikan.id_penjual
        GROUP BY penjual_ikan.id_penjual
        HAVING COUNT(pembeli_ikan.id_pembeli) < 3 
           AND COALESCE(SUM(pembeli_ikan.jumlah_pembelian), 0) < 100
    ) AS subquery
);

SELECT * FROM penjual_ikan

-- 11 --
SELECT nama_kapal, kapasitas_kapal
FROM kapal
WHERE kapasitas_kapal > 150;

-- 12 --
SELECT *
FROM jenis_ikan
WHERE kategori_ikan = 'Pelagis Kecil';

-- 13 --
SELECT 
    nelayan.id_nelayan,
    nelayan.nm_nelayan,
    SUM(hasil_tangkapan.berat_tangkapan) AS total_tangkapan
FROM hasil_tangkapan, nelayan
WHERE hasil_tangkapan.id_nelayan = nelayan.id_nelayan
GROUP BY nelayan.id_nelayan, nelayan.nm_nelayan;

-- 14 --
SELECT nama_pembeli, jumlah_pembelian
FROM pembeli_ikan
WHERE jumlah_pembelian > 100;

-- 15 --
SELECT 
    jenis_ikan.nama_ikan,
    harga_ikan.harga_per_kg
FROM harga_ikan, jenis_ikan
WHERE harga_ikan.id_jenis_ikan = jenis_ikan.id_jenis_ikan
AND harga_ikan.harga_per_kg > 60000;

-- 16 --
SELECT *
FROM pembeli_ikan
WHERE tgl_pembelian = '2024-09-20';

-- 17 --
SELECT 
    hasil_tangkapan.id_tangkapan,
    jenis_ikan.nama_ikan,
    hasil_tangkapan.berat_tangkapan
FROM hasil_tangkapan, jenis_ikan
WHERE hasil_tangkapan.id_jenis_ikan = jenis_ikan.id_jenis_ikan;

-- 18 --
SELECT 
    daerah_tangkap.nama_daerah,
    SUM(hasil_tangkapan.berat_tangkapan) AS total_berat_tangkapan
FROM hasil_tangkapan, daerah_tangkap
WHERE hasil_tangkapan.id_daerah = daerah_tangkap.id_daerah
GROUP BY daerah_tangkap.nama_daerah;

-- 19 --
SELECT 
    jenis_ikan.nama_ikan,
    AVG(harga_ikan.harga_per_kg) AS rata_harga
FROM harga_ikan, jenis_ikan
WHERE harga_ikan.id_jenis_ikan = jenis_ikan.id_jenis_ikan
GROUP BY jenis_ikan.nama_ikan;

-- 20 --
SELECT 
    nelayan.id_nelayan,
    nelayan.nm_nelayan,
    SUM(hasil_tangkapan.berat_tangkapan) AS total_berat_tangkapan
FROM hasil_tangkapan, nelayan
WHERE hasil_tangkapan.id_nelayan = nelayan.id_nelayan
GROUP BY nelayan.id_nelayan, nelayan.nm_nelayan;

-- 21 --
SELECT 
    penjual_ikan.id_penjual,
    penjual_ikan.nama_penjual,
    COUNT(pembeli_ikan.id_pembeli) AS total_pembeli
FROM pembeli_ikan, penjual_ikan
WHERE pembeli_ikan.id_penjual = penjual_ikan.id_penjual
GROUP BY penjual_ikan.id_penjual, penjual_ikan.nama_penjual;

-- 22 --
SELECT 
    jenis_ikan.nama_ikan,
    SUM(hasil_tangkapan.berat_tangkapan) AS total_berat_tangkapan
FROM hasil_tangkapan, jenis_ikan
WHERE hasil_tangkapan.id_jenis_ikan = jenis_ikan.id_jenis_ikan
GROUP BY jenis_ikan.nama_ikan
ORDER BY total_berat_tangkapan DESC
LIMIT 1;

-- 23 --
SELECT 
    nelayan.id_nelayan,
    nelayan.nm_nelayan,
    jenis_ikan.id_jenis_ikan,
    jenis_ikan.nama_ikan,
    SUM(hasil_tangkapan.berat_tangkapan) AS total_berat_tangkapan
FROM hasil_tangkapan, nelayan, jenis_ikan
WHERE hasil_tangkapan.id_nelayan = nelayan.id_nelayan
AND hasil_tangkapan.id_jenis_ikan = jenis_ikan.id_jenis_ikan
GROUP BY nelayan.id_nelayan, nelayan.nm_nelayan, jenis_ikan.id_jenis_ikan, jenis_ikan.nama_ikan
ORDER BY nelayan.nm_nelayan ASC, jenis_ikan.nama_ikan ASC;

-- 24 --
SELECT 
    pelabuhan.id_pelabuhan,
    pelabuhan.nama_pelabuhan,
    (SELECT AVG(harga_ikan.harga_per_kg)
     FROM harga_ikan
     WHERE harga_ikan.id_pelabuhan = pelabuhan.id_pelabuhan) AS rata_rata_harga
FROM pelabuhan
ORDER BY pelabuhan.nama_pelabuhan ASC;

-- 25 --
SELECT 
    pembeli_ikan.id_pembeli,
    pembeli_ikan.nama_pembeli,
    (pembeli_ikan.jumlah_pembelian * harga_ikan.harga_per_kg) AS total_pembelian
FROM pembeli_ikan
JOIN penjual_ikan ON pembeli_ikan.id_penjual = penjual_ikan.id_penjual
JOIN pelabuhan ON penjual_ikan.id_pelabuhan = pelabuhan.id_pelabuhan
JOIN harga_ikan ON harga_ikan.id_pelabuhan = pelabuhan.id_pelabuhan
WHERE (pembeli_ikan.jumlah_pembelian * harga_ikan.harga_per_kg) > 5000
ORDER BY total_pembelian DESC;

-- Shofia Nabila (2310000) --
