-- (1) VALIDASI JUMLAH DATA

SELECT 'kebun' AS nama_tabel, COUNT(*) AS jumlah_baris
FROM kebun

UNION ALL

SELECT 'produksi', COUNT(*)
FROM produksi

UNION ALL

SELECT 'biaya_operasional', COUNT(*)
FROM biaya_operasional

UNION ALL

SELECT 'target_produksi', COUNT(*)
FROM target_produksi;

-- (2) PAHAMI ISI DATASET
-- Melihat data perkebunan
SELECT * FROM kebun;

-- Melihat data produksi
SELECT * FROM produksi
LIMIT 10;

-- Melihat data biaya operasional
SELECT * FROM biaya_operasional
LIMIT 10;

-- Melihat data target produksi
SELECT * FROM target_produksi
LIMIT 10;

-- (3) MEMERIKSA KUALITAS DATA
SELECT
    COUNT(*) FILTER (WHERE estate_id IS NULL) AS estate_id_kosong,
    COUNT(*) FILTER (WHERE bulan IS NULL) AS bulan_kosong,
    COUNT(*) FILTER (WHERE produksi_tbs_ton IS NULL) AS produksi_kosong
FROM produksi;


