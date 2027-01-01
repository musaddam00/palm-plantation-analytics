CREATE TABLE kebun (
	estate_id VARCHAR(10) PRIMARY KEY,
	nama_kebun VARCHAR(100),
	kabupaten VARCHAR(100),
	luas_ha NUMERIC(10,2)
)

CREATE TABLE produksi (
    production_id VARCHAR(10) PRIMARY KEY,
    bulan DATE,
    estate_id VARCHAR(10),
    produksi_tbs_ton NUMERIC(12,2),
    FOREIGN KEY (estate_id) REFERENCES kebun(estate_id)
);

CREATE TABLE biaya_operasional (
    cost_id VARCHAR(10) PRIMARY KEY,
    bulan DATE,
    estate_id VARCHAR(10),
    jenis_biaya VARCHAR(50),
    jumlah_biaya_rp BIGINT,
    FOREIGN KEY (estate_id) REFERENCES kebun(estate_id)
);

CREATE TABLE target_produksi (
    target_id VARCHAR(10) PRIMARY KEY,
    bulan DATE,
    estate_id VARCHAR(10),
    target_tbs_ton NUMERIC(12,2),
    FOREIGN KEY (estate_id) REFERENCES kebun(estate_id)
);
-- r
select * from kebun;

select * from produksi limit 5;

select count(*) from produksi;


SELECT COUNT(*) FROM biaya_operasional;

SELECT COUNT(*) FROM target_produksi;