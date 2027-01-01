# 🌴 Palm Plantation Analytics
<img width="1382" height="793" alt="Screenshot_3199" src="https://github.com/user-attachments/assets/b4c51052-2b00-418e-af2e-30fe0b46c58b" />



**Analisis Data Produksi dan Biaya Operasional Perkebunan Kelapa Sawit Menggunakan PostgreSQL dan Power BI**

## 📌 Tentang Proyek

Palm Plantation Analytics merupakan proyek analisis data yang bertujuan mengevaluasi kinerja operasional perkebunan kelapa sawit melalui analisis produksi, produktivitas lahan, biaya operasional, dan pencapaian target produksi.

Proyek ini menggunakan data simulasi dari lima kebun fiktif di wilayah Jambi selama periode Januari–Desember 2025.

Analisis dilakukan menggunakan PostgreSQL untuk pengolahan dan analisis data, serta Power BI untuk membangun dashboard interaktif.

## 🎯 Tujuan Proyek

- Menganalisis total produksi Tandan Buah Segar (TBS).
- Membandingkan produktivitas antar-kebun.
- Menganalisis distribusi biaya operasional.
- Menghitung biaya operasional per ton produksi.
- Mengevaluasi pencapaian produksi aktual terhadap target.
- Mengidentifikasi tren produksi dan area yang membutuhkan evaluasi lebih lanjut.

## 🛠️ Tools yang Digunakan

| Tools | Kegunaan |
|---|---|
| PostgreSQL | Penyimpanan dan pengolahan data |
| SQL | Analisis data dan menjawab pertanyaan bisnis |
| Power BI | Visualisasi data dan dashboard interaktif |

## 📂 Struktur Proyek

```text
PALM-PLANTATION-ANALYTICS/
│
├── dataset/
│   ├── kebun.csv
│   ├── produksi.csv
│   ├── biaya_operasional.csv
│   ├── target_produksi.csv
│   ├── data_source.md
│   └── data_dictionary.md
│
├── sql/
│   └── [File query SQL]
│
├── powerbi/
│   └── Palm_Plantation_Analytics.pbix
│
├── documentation/
│   ├── data_source.md
│   ├── data_dictionary.md
│   ├── sql_analysis_and_insights.md
│   └── business_analysis_report.md
│
└── README.md
```

## 📊 Hasil Analisis

Berikut beberapa temuan utama dari analisis data:

| Indikator | Hasil |
|---|---:|
| Total Produksi TBS | 85.670,47 ton |
| Total Biaya Operasional | Rp20.057.710.000 |
| Total Target Produksi | 88.070,54 ton |
| Pencapaian Target | 97,27% |
| Produktivitas Rata-rata | 17,92 ton/ha |
| Biaya Operasional per Ton | Rp234.105 |

### Temuan Utama

1. Kebun Bukit Hijau memiliki total produksi tertinggi sebesar 22.276,15 ton.
2. Kebun Bukit Hijau juga memiliki produktivitas tertinggi sebesar 18,56 ton/ha.
3. Kebun Suka Makmur memiliki biaya operasional per ton terendah, sekitar Rp228.924.
4. Kebun Karya Bersama memiliki biaya operasional per ton tertinggi, sekitar Rp240.641.
5. Pencapaian target produksi keseluruhan mencapai 97,27%.
6. Produksi mengalami penurunan selama Agustus–Oktober, dengan pencapaian target terendah pada September sebesar 83,74%.

## 📈 Dashboard Power BI

Dashboard dikembangkan untuk memantau:

- Total produksi dan biaya operasional.
- Tren produksi bulanan.
- Perbandingan produksi antar-kebun.
- Distribusi biaya operasional.
- Pencapaian target produksi.
- Biaya operasional per ton.
- Perbandingan produksi aktual dan target.
- Tren biaya operasional bulanan.

## 💡 Rekomendasi Bisnis

Berdasarkan hasil analisis, beberapa rekomendasi yang dapat dipertimbangkan adalah:

- Melakukan evaluasi lebih lanjut terhadap penurunan produksi Kebun Bukit Hijau.
- Mengevaluasi perbedaan biaya operasional per ton antar-kebun.
- Memeriksa efektivitas penggunaan pupuk.
- Meningkatkan pemantauan produksi bulanan terhadap target.
- Menggunakan dashboard sebagai alat bantu pemantauan kinerja operasional.

## ⚠️ Catatan dan Keterbatasan

Dataset dalam proyek ini merupakan data simulasi yang dibuat untuk keperluan pembelajaran dan portofolio. Data tidak merepresentasikan kondisi operasional aktual PTPN IV atau perusahaan perkebunan lainnya.

Analisis hanya mencakup periode Januari–Desember 2025 dan menggunakan variabel yang terbatas. Oleh karena itu, hasil analisis tidak dapat digunakan untuk membuktikan hubungan sebab-akibat atau menggambarkan seluruh faktor yang memengaruhi kinerja perkebunan.

## 👤 Tentang Pengembang

Proyek ini dikembangkan sebagai bagian dari portofolio pembelajaran Data Analytics dengan fokus pada pengolahan data, analisis menggunakan SQL, visualisasi menggunakan Power BI, dan penerjemahan hasil analisis menjadi rekomendasi bisnis.

**Fokus keahlian:** SQL, PostgreSQL, Power BI, Data Analysis.

---

*Dikembangkan untuk tujuan pembelajaran dan portofolio.*
