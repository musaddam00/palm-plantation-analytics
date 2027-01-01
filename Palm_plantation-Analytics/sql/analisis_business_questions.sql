-- ANALISIS BUSINESS QUESTION

-- 1. BERAPA TOTAL PRODUKSI TBS DARI SELEURUH PERKEBUNAN SELAMA THN 2025
SELECT 
	SUM(produksi_tbs_ton) AS total_produksi_tbs
FROM produksi;

-- 2. PRODUKSI SETIAP PERKEBUNAN
-- kebun mana yg menghasilkan TBS paling tinggi?
SELECT
	k.nama_kebun,
	SUM(p.produksi_tbs_ton) as total_produksi
from produksi p
join kebun k
	on p.estate_id = k.estate_id
group by k.nama_kebun
order by total_produksi desc;

-- 3. TREN PRODUKSI BULANAN
-- bagaimana perkembangan produksi TBS dari Januari-Desember 2025?
SELECT
	TO_CHAR(bulan, 'Month') AS nama_bulan,
	SUM(produksi_tbs_ton) AS total_produksi
FROM produksi
GROUP BY bulan
ORDER BY bulan;

-- 4. ANALISIS PRODUKTIVITAS PERKEBUNAN
-- apakah kebun dengan produksi terbesar juga merupakan kebun yg paling produktif?
select
	k.nama_kebun,
	k.luas_ha,
	sum(p.produksi_tbs_ton) as total_produksi,
	round(
		sum(p.produksi_tbs_ton) / k.luas_ha,
		2	
	) as produktivitas_ton_per_ha
from kebun k	
join produksi p 
	on k.estate_id = p.estate_id
group by 
	k.estate_id,
	k.nama_kebun,
	k.luas_ha
order by produktivitas_ton_per_ha desc;
-- INSIGHT AWAL -> kebuh bukit hijau bukan cuman menghasilkan produksi terbesar, tapi juga 
-- punya produktivitas tertinggi. sebaliknya kebun karya bersama perlu dianalisis lebih lanjut
-- untuk mengetahui faktor yg mempengaruhi produktivitasnya

-- 5. ANALISIS BIAYA OPERASIONAL
-- berapa biaya operasional tiap kategori selama 2025, dan kateogri mana yg paling banyak menghabiskan biaya?
select
	jenis_biaya,
	sum(jumlah_biaya_rp) as total_biaya
from biaya_operasional
group by jenis_biaya
order by total_biaya desc;
-- insight -> tenaga kerja & pupuk adalah 2 komponen biaya yg paling besar. Namun, biaya besar 
-- belum tentu berarti tidak efisien. kita perlu bandingin dengan produksi masing2 kebun.

-- 6. BIAYA SETIAP KEBUN
-- kebun mana yg mengeluarkan biaya operasional paling besar?
SELECT
	k.nama_kebun,
	sum(b.jumlah_biaya_rp) as total_biaya
FROM biaya_operasional b
JOIN kebun k
	ON b.estate_id = k.estate_id
GROUP BY k.estate_id, k.nama_kebun
order by total_biaya desc;
-- insight -> Bukit hijau biaya operasional baling gede & karya bersama punya biaya yg kecil
-- biaya besar bisa sejalan dengan skala produksi yg besar

-- 7. MENGHITUNG BIAYA OPERASIONAL PER TON TBS
-- Berapa rupiah biaya operasinoal yg dikeluarin untuk menghasilkan setiap 1 ton TBS dimasing2 kebun?
with total_produksi as (
	select
		estate_id,
		sum(produksi_tbs_ton) as total_produksi
	from produksi
	group by estate_id
),
total_biaya as (
	select
		estate_id,
		sum(jumlah_biaya_rp) as total_biaya
	from biaya_operasional
	group by estate_id
)

select
	k.nama_kebun,
	tp.total_produksi,
	tb.total_biaya,
	round(
		tb.total_biaya::NUMERIC / tp.total_produksi,
		0
	) as biaya_per_ton
from kebun k
join total_produksi tp
	on k.estate_id = tp.estate_id
join total_biaya tb
	on k.estate_id = tb.estate_id
order by biaya_per_ton asc;

-- 8. analisis pencapaian target produksi
-- apakah masing2 kebun mencapai target produksi TBS selama 2025?
select
	k.nama_kebun,
	sum(p.produksi_tbs_ton) as produksi_aktual,
	sum(t.target_tbs_ton) as target_produksi,
	
	round(
		sum(p.produksi_tbs_ton)/
		sum(t.target_tbs_ton) * 100, 2
	) as pencapaian_target_persen,
	
	round(
		sum(p.produksi_tbs_ton) -
		sum(t.target_tbs_ton), 2
	) as selisih_produksi
	
from produksi p
join target_produksi t
	on p.estate_id = t.estate_id
	and p.bulan = t.bulan
join kebun k
	on p.estate_id = k.estate_id
group by k.estate_id, k.nama_kebun
order by pencapaian_target_persen desc;

-- 9. pencapaian target produksi setiap bulan. 
SELECT
    TO_CHAR(p.bulan, 'FMMonth') AS nama_bulan,
    SUM(p.produksi_tbs_ton) AS produksi_aktual,
    SUM(t.target_tbs_ton) AS target_produksi,
    ROUND(
        SUM(p.produksi_tbs_ton) /
        SUM(t.target_tbs_ton) * 100,
        2
    ) AS pencapaian_target_persen
FROM produksi p
JOIN target_produksi t
    ON p.estate_id = t.estate_id
    AND p.bulan = t.bulan
GROUP BY p.bulan
ORDER BY p.bulan;

-- 10. kebun mana yg mengangali menurunan produksi signifikan selama agustus-oktober 2025
SELECT
    k.nama_kebun,

    SUM(CASE
        WHEN EXTRACT(MONTH FROM p.bulan) = 7
        THEN p.produksi_tbs_ton
        ELSE 0
    END) AS produksi_juli,

    SUM(CASE
        WHEN EXTRACT(MONTH FROM p.bulan) = 9
        THEN p.produksi_tbs_ton
        ELSE 0
    END) AS produksi_september,

    ROUND(
        (
            SUM(CASE
                WHEN EXTRACT(MONTH FROM p.bulan) = 9
                THEN p.produksi_tbs_ton
                ELSE 0
            END)
            -
            SUM(CASE
                WHEN EXTRACT(MONTH FROM p.bulan) = 7
                THEN p.produksi_tbs_ton
                ELSE 0
            END)
        )
        /
        NULLIF(
            SUM(CASE
                WHEN EXTRACT(MONTH FROM p.bulan) = 7
                THEN p.produksi_tbs_ton
                ELSE 0
            END), 0
        ) * 100,
        2
    ) AS perubahan_persen

FROM produksi p
JOIN kebun k
    ON p.estate_id = k.estate_id

GROUP BY k.estate_id, k.nama_kebun
ORDER BY perubahan_persen ASC;

-- 11. apakah peningkatan biaya pupuk berkatian dengan perubahan produks TBS?
SELECT
    k.nama_kebun,
    TO_CHAR(p.bulan, 'FMMonth') AS nama_bulan,
    SUM(p.produksi_tbs_ton) AS produksi_tbs,

    SUM(b.jumlah_biaya_rp) AS biaya_pupuk

FROM produksi p

JOIN kebun k
    ON p.estate_id = k.estate_id

JOIN biaya_operasional b
    ON p.estate_id = b.estate_id
    AND p.bulan = b.bulan
    AND b.jenis_biaya = 'Pupuk'

GROUP BY
    k.estate_id,
    k.nama_kebun,
    p.bulan

ORDER BY
    k.nama_kebun,
    p.bulan;

-- 11.1 fungsi CORR() untuk mengihitung koerlasi antara 2 variabel
SELECT
    k.nama_kebun,

    ROUND(
        CORR(
            p.produksi_tbs_ton,
            b.jumlah_biaya_rp::NUMERIC
        )::NUMERIC,
        3
    ) AS korelasi_produksi_dan_biaya_pupuk

FROM produksi p

JOIN kebun k
    ON p.estate_id = k.estate_id

JOIN biaya_operasional b
    ON p.estate_id = b.estate_id
    AND p.bulan = b.bulan
    AND b.jenis_biaya = 'Pupuk'

GROUP BY k.estate_id, k.nama_kebun
ORDER BY korelasi_produksi_dan_biaya_pupuk DESC;