# Dashboard Analisis Kinerja Perkebunan Kelapa Sawit

## 1. Gambaran Umum Proyek

Palm Plantation Performance Dashboard merupakan proyek portofolio analisis data yang bertujuan untuk menganalisis kinerja operasional perkebunan kelapa sawit menggunakan data simulasi di wilayah Jambi, Indonesia.

Proyek ini berfokus pada analisis kinerja produksi, biaya operasional, produktivitas perkebunan, serta pencapaian target produksi selama periode 12 bulan, yaitu Januari hingga Desember 2025.

## 2. Tujuan Proyek

- Menganalisis produksi bulanan Tandan Buah Segar (TBS).
- Memantau produktivitas perkebunan berdasarkan luas lahan.
- Menganalisis biaya operasional berdasarkan kategori pengeluaran.
- Membandingkan hasil produksi aktual dengan target produksi.
- Mengidentifikasi tren operasional dan potensi ketidakefisienan.
- Menghasilkan insight bisnis dan rekomendasi berdasarkan hasil analisis data.

## 3. Deskripsi Dataset

Proyek ini menggunakan dataset sintetis (data simulasi) yang dibuat khusus untuk keperluan pembelajaran dan portofolio analisis data.

Dataset terdiri dari empat tabel utama:

| Dataset | Deskripsi | Jumlah Baris |
|---|---|---:|
| kebun.csv | Data utama perkebunan | 5 |
| produksi.csv | Data produksi TBS bulanan | 60 |
| biaya_operasional.csv | Data biaya operasional bulanan berdasarkan kategori | 240 |
| target_produksi.csv | Data target produksi bulanan | 60 |

**Wilayah Studi:** Jambi, Indonesia  
**Periode:** Januari–Desember 2025  
**Jenis Data:** Data Simulasi (Synthetic Dataset)

Seluruh nama perkebunan, angka produksi, biaya operasional, dan target produksi dalam proyek ini merupakan data fiktif. Dataset ini bukan data aktual PTPN IV dan tidak merepresentasikan kinerja operasional perusahaan tersebut.

Untuk informasi lebih lanjut, silakan lihat `documentation/data_source.md` dan `documentation/data_dictionary.md`.

## 4. Tools dan Teknologi

- **PostgreSQL** – Digunakan untuk mengelola database dan menyimpan dataset.
- **SQL** – Digunakan untuk eksplorasi data, pengolahan, agregasi, dan analisis bisnis.
- **Power BI** – Digunakan untuk membuat dashboard interaktif dan visualisasi data.
- **Microsoft Excel** – Digunakan untuk membantu pemeriksaan dan validasi data.

## 5. Indikator Kinerja Utama (KPI)

Beberapa indikator yang akan dianalisis dalam proyek ini:

- **Total Produksi TBS** – Jumlah keseluruhan TBS yang dihasilkan.
- **Produktivitas Perkebunan (Ton/Ha)** – Jumlah produksi dibandingkan dengan luas lahan.
- **Total Biaya Operasional** – Keseluruhan biaya yang dikeluarkan untuk kegiatan operasional.
- **Biaya Operasional per Ton** – Biaya operasional dibandingkan dengan jumlah produksi.
- **Pencapaian Target Produksi (%)** – Persentase perbandingan antara produksi aktual dan target produksi.

## 6. Tahapan Pengerjaan Proyek

1. Menyiapkan dan memvalidasi dataset.
2. Menyimpan dan mengelola data menggunakan PostgreSQL.
3. Melakukan eksplorasi dan analisis data menggunakan SQL.
4. Membuat dashboard interaktif menggunakan Power BI.
5. Menyusun insight bisnis dan rekomendasi berdasarkan hasil analisis.
6. Mendokumentasikan proyek dan mempublikasikannya melalui GitHub.

## 7. Disclaimer (Pernyataan)

Proyek ini merupakan proyek pembelajaran dan portofolio independen. Seluruh data operasional yang digunakan merupakan data simulasi dan tidak merepresentasikan kinerja aktual, catatan internal, maupun informasi rahasia PTPN IV atau perusahaan perkebunan lainnya.