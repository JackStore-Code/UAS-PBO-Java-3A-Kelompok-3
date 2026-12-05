-- =====================================================================
-- Bening Laundry - Skema & Data Awal (SQLite)
-- UAS Pemrograman Berorientasi Objek (SYS61516) - Kelas A - Kelompok 3
-- Fajar Raihan Hanafi (2510631250031) & Muhamad Irfan Zainudin (2510631250070)
-- =====================================================================

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS pesanan;

CREATE TABLE pesanan (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    nama            TEXT    NOT NULL,
    telepon         TEXT    NOT NULL,
    jenis           TEXT    NOT NULL,
    item            TEXT    NOT NULL,
    jumlah          REAL    NOT NULL,
    total           REAL    NOT NULL,
    status          TEXT    NOT NULL,
    tanggal         TEXT    NOT NULL,
    tarif           REAL    DEFAULT 0,
    estimasi_hari   INTEGER DEFAULT 0,
    tanggal_selesai TEXT
);

CREATE INDEX idx_pesanan_nama   ON pesanan (nama);
CREATE INDEX idx_pesanan_status ON pesanan (status);

-- ---------------------------------------------------------------
-- Data awal (dummy data) untuk keperluan pengujian
-- ---------------------------------------------------------------
INSERT INTO pesanan (id, nama, telepon, jenis, item, jumlah, tarif, total, status, tanggal, estimasi_hari, tanggal_selesai) VALUES
  (3, 'fiska', '098765443211', 'Kiloan', 'Pakaian', 3.0, 7000.0, 21000.0, 'Proses', '2026-10-29', 1, '2026-10-30'),
  (4, 'risma', '09876543', 'Satuan', 'Sepatu', 2.0, 25000.0, 50000.0, 'Proses', '2026-10-29', 2, '2026-10-31'),
  (5, 'mamang', '098767832', 'Kiloan', 'Pakaian', 9.0, 7000.0, 63000.0, 'Selesai', '2026-10-29', 1, '2026-10-30'),
  (6, 'herlambang', '09878765321', 'Satuan', 'Jaket', 5.0, 15000.0, 75000.0, 'Proses', '2026-10-29', 2, '2026-10-31'),
  (12, 'Auzila Cantika', '085133052875', 'Kiloan', 'Pakaian', 4.0, 7000.0, 28000.0, 'Selesai', '2026-11-25', 1, '2026-11-26'),
  (15, 'irfan bakdim', '085173388967', 'Kiloan', 'Pakaian', 4.0, 7000.0, 28000.0, 'Selesai', '2026-11-25', 1, '2026-11-26'),
  (16, 'rehan botak', '0895387574984', 'Kiloan', 'Pakaian', 7.0, 7000.0, 49000.0, 'Selesai', '2026-11-25', 1, '2026-11-26'),
  (17, 'fajar', '081936672038', 'Satuan', 'Sepatu', 1.0, 25000.0, 25000.0, 'Selesai', '2026-11-25', 1, '2026-11-26'),
  (18, 'askar', '085891161810', 'Kiloan', 'Pakaian', 10.0, 7000.0, 70000.0, 'Selesai', '2026-11-26', 3, '2026-11-30'),
  (19, 'fajar', '081936672038', 'Kiloan', 'Pakaian', 5.0, 7000.0, 35000.0, 'Selesai', '2026-11-26', 2, '2026-11-28'),
  (20, 'pak taufik', '085774650670', 'Kiloan', 'Pakaian', 4.0, 7000.0, 28000.0, 'Selesai', '2026-11-26', 2, '2026-11-28'),
  (21, 'kang nanda', '0895619830691', 'Kiloan', 'Pakaian', 5.0, 7000.0, 35000.0, 'Selesai', '2026-11-28', 1, '2026-11-30'),
  (22, 'arief', '087720713689', 'Kiloan', 'Pakaian', 3.0, 7000.0, 21000.0, 'Selesai', '2026-12-01', 1, '2026-12-02');

-- Selesai. Jalankan:  sqlite3 db_laundry.db < database/laundry.sql
