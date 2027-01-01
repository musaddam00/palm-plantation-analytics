# SQL Analysis & Business Insights

## Palm Plantation Analytics

**Periode:** Januari–Desember 2025

**Catatan:** Seluruh data dalam proyek ini merupakan data simulasi untuk keperluan portofolio, bukan data aktual PTPN IV.

### 1. Total Produksi TBS

**Business Question:** Berapa total produksi TBS dari seluruh kebun selama 2025?

**SQL Query:**

```sql
SELECT SUM(produksi_tbs_ton) AS total_produksi_tbs
FROM produksi;
```

**Result:** 85.670,47 ton.

**Insight:** Total produksi TBS dari lima kebun dalam dataset simulasi mencapai 85.670,47 ton selama 2025.

### 2. Produksi Berdasarkan Kebun

**Business Question:** Kebun mana yang menghasilkan produksi TBS paling besar?

**Result:**

| Kebun           | Produksi (ton) |
| --------------- | -------------: |
| Bukit Hijau     |      22.276,15 |
| Suka Makmur     |      18.160,96 |
| Mekar Sari      |      17.051,26 |
| Tanjung Harapan |      14.862,18 |
| Karya Bersama   |      13.319,92 |

**Insight:** Kebun Bukit Hijau memiliki total produksi tertinggi, sedangkan Kebun Karya Bersama memiliki produksi terendah.

### 3. Produksi Berdasarkan Bulan

**Business Question:** Bagaimana perubahan produksi TBS setiap bulan?

**Insight:**

- Produksi tertinggi terjadi pada Desember sebesar 7.863,29 ton.
- Produksi terendah terjadi pada September sebesar 6.135,93 ton.
- Produksi mengalami penurunan pada Agustus–Oktober, kemudian meningkat kembali pada November–Desember.

### 4. Produktivitas Berdasarkan Luas Lahan

**Business Question:** Kebun mana yang memiliki produktivitas tertinggi berdasarkan luas lahan?

**Result:**

| Kebun           | Luas (ha) | Produktivitas (ton/ha) |
| --------------- | --------: | ---------------------: |
| Bukit Hijau     |     1.200 |                  18,56 |
| Suka Makmur     |     1.000 |                  18,16 |
| Mekar Sari      |       950 |                  17,95 |
| Tanjung Harapan |       850 |                  17,48 |
| Karya Bersama   |       780 |                  17,08 |

**Insight:** Kebun Bukit Hijau memiliki produktivitas tertinggi sebesar 18,56 ton/ha, sedangkan Kebun Karya Bersama memiliki produktivitas terendah sebesar 17,08 ton/ha.

### 5. Biaya Operasional Berdasarkan Jenis

**Business Question:** Komponen biaya operasional apa yang paling besar?

**Result:**

| Jenis Biaya  |     Total Biaya |
| ------------ | --------------: |
| Tenaga Kerja | Rp7.137.952.000 |
| Pupuk        | Rp6.332.012.000 |
| Transportasi | Rp3.811.766.000 |
| Pemeliharaan | Rp2.775.980.000 |

**Insight:** Tenaga kerja merupakan komponen biaya terbesar, diikuti oleh pupuk. Kedua komponen tersebut menjadi bagian utama dari total biaya operasional.

### 6. Biaya Operasional Berdasarkan Kebun

**Business Question:** Kebun mana yang memiliki total biaya operasional terbesar?

**Result:**

| Kebun           |     Total Biaya |
| --------------- | --------------: |
| Bukit Hijau     | Rp5.153.902.000 |
| Suka Makmur     | Rp4.157.481.000 |
| Mekar Sari      | Rp4.013.419.000 |
| Tanjung Harapan | Rp3.527.592.000 |
| Karya Bersama   | Rp3.205.316.000 |

**Insight:** Kebun Bukit Hijau memiliki biaya operasional terbesar. Namun, kebun tersebut juga menghasilkan produksi TBS paling tinggi.

### 7. Biaya Operasional per Ton TBS

**Business Question:** Berapa biaya operasional yang dibutuhkan untuk menghasilkan satu ton TBS di setiap kebun?

**Result:**

| Kebun           | Biaya per Ton |
| --------------- | ------------: |
| Suka Makmur     |     Rp228.924 |
| Bukit Hijau     |     Rp231.364 |
| Mekar Sari      |     Rp235.374 |
| Tanjung Harapan |     Rp237.354 |
| Karya Bersama   |     Rp240.641 |

**Insight:**

- Kebun Suka Makmur memiliki biaya operasional per ton terendah.
- Kebun Karya Bersama memiliki biaya operasional per ton tertinggi.
- Selisih biaya keduanya sekitar Rp11.717 per ton.

Indikator ini memberikan gambaran awal mengenai efisiensi biaya operasional setiap kebun.

---

_Analisis selanjutnya: pencapaian target produksi TBS._

## 8. Pencapaian Target Produksi

### Business Question

Apakah setiap kebun berhasil mencapai target produksi TBS selama tahun 2025?

### SQL Query

```sql
SELECT
    k.nama_kebun,
    SUM(p.produksi_tbs_ton) AS produksi_aktual,
    SUM(t.target_tbs_ton) AS target_produksi,

    ROUND(
        SUM(p.produksi_tbs_ton) /
        SUM(t.target_tbs_ton) * 100, 2
    ) AS pencapaian_target_persen,

    ROUND(
        SUM(p.produksi_tbs_ton) -
        SUM(t.target_tbs_ton), 2
    ) AS selisih_produksi

FROM produksi p
JOIN target_produksi t
    ON p.estate_id = t.estate_id
    AND p.bulan = t.bulan
JOIN kebun k
    ON p.estate_id = k.estate_id

GROUP BY k.estate_id, k.nama_kebun
ORDER BY pencapaian_target_persen DESC;
```

### Result

| Kebun           | Produksi Aktual | Target Produksi | Pencapaian |
| --------------- | --------------: | --------------: | ---------: |
| Tanjung Harapan |       14.862,18 |       15.121,16 |     98,29% |
| Mekar Sari      |       17.051,26 |       17.356,88 |     98,24% |
| Karya Bersama   |       13.319,92 |       13.594,62 |     97,98% |
| Suka Makmur     |       18.160,96 |       18.631,00 |     97,48% |
| Bukit Hijau     |       22.276,15 |       23.366,88 |     95,33% |

### Business Insight

- Tidak ada kebun yang berhasil mencapai target produksi 100%.
- Kebun Tanjung Harapan memiliki pencapaian target tertinggi sebesar 98,29%.
- Kebun Bukit Hijau memiliki pencapaian target terendah sebesar 95,33%.
- Kebun Bukit Hijau juga memiliki kekurangan produksi terbesar, yaitu 1.090,73 ton.

### Kesimpulan

Secara keseluruhan, seluruh kebun belum memenuhi target produksi tahunan. Kebun Bukit Hijau perlu mendapat perhatian lebih lanjut karena memiliki selisih terbesar antara target dan produksi aktual.

## 9. Pencapaian Target Produksi Bulanan

### Business Question

Bagaimana pencapaian target produksi TBS setiap bulan selama tahun 2025?

### SQL Query

```sql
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
```

### Result

| Bulan     | Aktual (ton) | Target (ton) | Pencapaian |
| --------- | -----------: | -----------: | ---------: |
| Januari   |     7.485,18 |        7.327 |    102,16% |
| Februari  |     7.256,47 |        7.327 |     99,04% |
| Maret     |     7.690,06 |     7.400,27 |    103,92% |
| April     |     7.645,62 |        7.327 |    104,35% |
| Mei       |     7.317,81 |        7.327 |     99,87% |
| Juni      |     7.113,08 |        7.327 |     97,08% |
| Juli      |     7.167,44 |        7.327 |     97,82% |
| Agustus   |     6.333,45 |        7.327 |     86,44% |
| September |     6.135,93 |        7.327 |     83,74% |
| Oktober   |     6.406,34 |        7.327 |     87,43% |
| November  |     7.255,80 |     7.400,27 |     98,05% |
| Desember  |     7.863,29 |        7.327 |    107,32% |

### Business Insight

- Desember memiliki pencapaian tertinggi sebesar 107,32%.
- September memiliki pencapaian terendah sebesar 83,74%.
- Periode Agustus–Oktober menunjukkan penurunan produksi yang signifikan.
- Produksi mulai pulih pada November dan melampaui target pada Desember.
- Empat bulan berhasil melampaui target: Januari, Maret, April, dan Desember.

### Kesimpulan

Terdapat pola penurunan produksi selama Agustus–Oktober 2025, diikuti pemulihan pada November–Desember. Periode penurunan tersebut perlu dianalisis lebih lanjut untuk mengetahui kebun dan faktor operasional yang berkontribusi terhadap penurunan produksi.

## 10. Analisis Penurunan Produksi per Kebun

### Business Question

Kebun mana yang mengalami penurunan produksi paling signifikan dari Juli hingga September 2025?

### SQL Query

```sql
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
```

### Result

| Kebun           | Produksi Juli | Produksi September | Perubahan |
| --------------- | ------------: | -----------------: | --------: |
| Bukit Hijau     |      2.006,13 |           1.411,24 |   -29,65% |
| Tanjung Harapan |      1.244,81 |           1.099,88 |   -11,64% |
| Suka Makmur     |      1.494,66 |           1.363,20 |    -8,80% |
| Karya Bersama   |      1.067,89 |             985,70 |    -7,70% |
| Mekar Sari      |      1.353,95 |           1.275,91 |    -5,76% |

### Business Insight

- Kebun Bukit Hijau mengalami penurunan produksi terbesar, yaitu 29,65%.
- Kebun Mekar Sari mengalami penurunan terkecil, yaitu 5,76%.
- Penurunan produksi tidak merata di semua kebun.
- Bukit Hijau menjadi prioritas untuk investigasi lebih lanjut karena memiliki penurunan produksi paling signifikan, sekaligus pencapaian target tahunan terendah.

### Kesimpulan

Penurunan produksi gabungan pada periode tersebut terutama perlu ditelusuri melalui kondisi produksi Kebun Bukit Hijau. Data yang tersedia belum cukup untuk menentukan penyebab penurunannya.

## 11. Analisis Hubungan Biaya Pupuk dan Produksi TBS

### Business Question

Apakah terdapat hubungan antara biaya pupuk dan produksi TBS pada setiap kebun?

### SQL Query

```sql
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
```

### Result

| Kebun           | Korelasi |
| --------------- | -------: |
| Mekar Sari      |    0,405 |
| Karya Bersama   |    0,098 |
| Suka Makmur     |   -0,063 |
| Tanjung Harapan |   -0,470 |
| Bukit Hijau     |   -0,800 |

### Business Insight

- Kebun Bukit Hijau menunjukkan hubungan negatif paling kuat antara biaya pupuk dan produksi TBS (-0,800).
- Kebun Tanjung Harapan menunjukkan hubungan negatif sedang (-0,470).
- Kebun Mekar Sari menunjukkan hubungan positif sedang (0,405).
- Kebun Suka Makmur dan Karya Bersama menunjukkan hubungan linear yang sangat lemah.

### Kesimpulan

Hubungan antara biaya pupuk dan produksi TBS berbeda pada setiap kebun. Hasil korelasi menunjukkan pola hubungan, tetapi tidak membuktikan hubungan sebab-akibat.

Diperlukan variabel tambahan seperti volume pupuk, waktu pemupukan, kondisi tanaman, dan cuaca untuk melakukan analisis lebih mendalam.

# 12. Kesimpulan dan Rekomendasi Bisnis

## Executive Summary

Berdasarkan analisis data produksi, produktivitas, biaya operasional, dan pencapaian target selama Januari–Desember 2025, ditemukan beberapa pola penting dalam performa lima kebun pada dataset simulasi ini.

## Key Findings

### 1. Performa Produksi

Kebun Bukit Hijau memiliki produksi tertinggi sebesar 22.276,15 ton dan produktivitas tertinggi sebesar 18,56 ton/ha.

Namun, kebun ini juga memiliki pencapaian target terendah sebesar 95,33%.

### 2. Efisiensi Biaya

Kebun Suka Makmur memiliki biaya operasional per ton terendah sebesar Rp228.924, sedangkan Kebun Karya Bersama memiliki biaya per ton tertinggi sebesar Rp240.641.

### 3. Pencapaian Target

Tidak ada kebun yang mencapai target produksi tahunan sebesar 100%.

Kebun Tanjung Harapan memiliki pencapaian tertinggi sebesar 98,29%, sedangkan Bukit Hijau memiliki pencapaian terendah sebesar 95,33%.

### 4. Tren Produksi

Produksi gabungan lima kebun mengalami penurunan pada Agustus–Oktober 2025. Produksi terendah terjadi pada September sebesar 6.135,93 ton.

Produksi kemudian mengalami pemulihan pada November dan Desember.

### 5. Hubungan Biaya Pupuk dan Produksi

Kebun Bukit Hijau menunjukkan korelasi negatif paling kuat antara biaya pupuk dan produksi, yaitu -0,800.

Namun, korelasi ini tidak membuktikan hubungan sebab-akibat.

## Business Recommendations

1. **Evaluasi Kebun Bukit Hijau:** Investigasi lebih lanjut terhadap penurunan produksi dan pencapaian target.
2. **Evaluasi Efisiensi Biaya:** Pelajari perbedaan biaya operasional per ton antarperkebunan.
3. **Evaluasi Periode Penurunan Produksi:** Telusuri faktor yang memengaruhi produksi pada Agustus–Oktober.
4. **Evaluasi Penggunaan Pupuk:** Tinjau volume, dosis, waktu, dan efektivitas pemupukan.
5. **Monitoring Target Produksi:** Terapkan pemantauan produksi aktual dibandingkan target secara berkala.

## Limitations

- Dataset merupakan data simulasi, bukan data aktual perusahaan.
- Data hanya mencakup lima kebun selama 12 bulan.
- Tidak tersedia variabel cuaca, umur tanaman, kualitas tanah, volume pupuk, dan kondisi tanaman.
- Korelasi tidak dapat digunakan untuk membuktikan hubungan sebab-akibat.

## Final Conclusion

Analisis menunjukkan bahwa performa setiap kebun berbeda dari sisi produksi, produktivitas, efisiensi biaya, dan pencapaian target.

Kebun Bukit Hijau menjadi prioritas investigasi karena memiliki produksi terbesar tetapi juga pencapaian target terendah dan penurunan produksi paling signifikan.

Sementara itu, Kebun Suka Makmur menunjukkan efisiensi biaya terbaik berdasarkan indikator biaya operasional per ton TBS.

Hasil analisis ini dapat menjadi dasar untuk membangun dashboard monitoring performa perkebunan yang membantu manajemen memantau produksi, biaya, produktivitas, dan pencapaian target.
