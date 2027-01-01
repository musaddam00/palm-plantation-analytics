# Palm Plantation Analytics

Isi laporan nanti akan terdiri dari:

- Project Overview
- Key Business Findings
- Production Analysis
- Operational Cost Analysis
- Target Achievement Analysis
- Recommendations
- Limitations

## 1. Gambaran Umum Proyek

Palm Plantation Analytics merupakan proyek analisis data yang berfokus pada evaluasi kinerja operasional perkebunan kelapa sawit di wilayah Jambi, Indonesia.

Proyek ini bertujuan untuk menganalisis kinerja produksi, produktivitas lahan, biaya operasional, serta pencapaian target produksi pada lima perkebunan fiktif selama periode Januari–Desember 2025.

Analisis dilakukan menggunakan SQL (PostgreSQL) untuk mengolah data dan menemukan informasi bisnis. Selanjutnya, Power BI digunakan untuk membangun dashboard interaktif yang memudahkan pemantauan kinerja perkebunan.

### Tujuan Proyek

1. Menganalisis total produksi Tandan Buah Segar (TBS) pada setiap kebun.
2. Mengevaluasi produktivitas berdasarkan luas lahan.
3. Menganalisis biaya operasional berdasarkan kategori dan kebun.
4. Menghitung biaya operasional per ton produksi.
5. Mengevaluasi pencapaian produksi aktual terhadap target bulanan dan tahunan.
6. Mengidentifikasi tren produksi serta area yang membutuhkan evaluasi lebih lanjut.

### Tools yang Digunakan

- **PostgreSQL:** Menyimpan data dan melakukan analisis menggunakan SQL.
- **SQL:** Mengolah data, melakukan perhitungan, dan menjawab pertanyaan bisnis.
- **Power BI:** Membuat dashboard interaktif dan visualisasi data.

### Informasi Dataset

- Lokasi: Jambi, Indonesia.
- Periode: Januari–Desember 2025.
- Jumlah kebun: 5 kebun.
- Data produksi: 60 catatan.
- Data biaya operasional: 240 catatan.
- Data target produksi: 60 catatan.

**Catatan:** Seluruh data dalam proyek ini merupakan data simulasi yang dibuat untuk keperluan pembelajaran dan portofolio. Data ini bukan data operasional aktual milik PTPN IV maupun perusahaan perkebunan lainnya.

## 2. Temuan Utama Bisnis

Berdasarkan hasil analisis terhadap data produksi dan biaya operasional selama periode Januari–Desember 2025, ditemukan beberapa hal penting:

### 2.1 Kinerja Produksi

- Total produksi TBS dari lima kebun mencapai **85.670,47 ton**.
- Kebun Bukit Hijau menghasilkan produksi tertinggi sebesar **22.276,15 ton**.
- Kebun Karya Bersama memiliki total produksi terendah sebesar **13.319,92 ton**.
- Produksi mengalami penurunan selama Agustus hingga Oktober, kemudian kembali meningkat pada November dan Desember.

### 2.2 Produktivitas Kebun

- Kebun Bukit Hijau memiliki produktivitas tertinggi sebesar **18,56 ton/ha**.
- Kebun Karya Bersama memiliki produktivitas terendah sebesar **17,08 ton/ha**.
- Selisih produktivitas antara kebun tertinggi dan terendah adalah **1,48 ton/ha**.

### 2.3 Biaya Operasional

- Total biaya operasional mencapai **Rp20.057.710.000**.
- Biaya tenaga kerja merupakan kategori biaya terbesar, yaitu **Rp7.137.952.000**.
- Biaya pupuk menempati urutan kedua sebesar **Rp6.332.012.000**.
- Kebun Bukit Hijau memiliki total biaya operasional tertinggi, sedangkan Kebun Karya Bersama memiliki total biaya terendah.

### 2.4 Efisiensi Biaya Produksi

- Kebun Suka Makmur memiliki biaya operasional per ton terendah, yaitu sekitar **Rp228.924/ton**.
- Kebun Karya Bersama memiliki biaya operasional per ton tertinggi, yaitu sekitar **Rp240.641/ton**.
- Perbedaan tersebut menunjukkan adanya variasi biaya operasional per ton antar-kebun yang dapat dievaluasi lebih lanjut.

### 2.5 Pencapaian Target Produksi

- Total produksi aktual mencapai sekitar **97,27%** dari target tahunan.
- Tidak ada satu pun dari lima kebun yang mencapai target produksi tahunan.
- Kebun Tanjung Harapan memiliki persentase pencapaian target tertinggi sebesar **98,29%**.
- Kebun Bukit Hijau memiliki pencapaian target terendah sebesar **95,33%** dan selisih produksi terbesar terhadap target, yaitu **1.090,73 ton**.

### 2.6 Penurunan Produksi

- Penurunan produksi paling terlihat selama periode Agustus–Oktober.
- September menjadi bulan dengan pencapaian target terendah, yaitu **83,74%**.
- Kebun Bukit Hijau mengalami penurunan produksi paling besar dari Juli ke September, yaitu sekitar **29,65%**.

Temuan-temuan tersebut menunjukkan bahwa tingginya total produksi suatu kebun tidak selalu berarti kebun tersebut memiliki pencapaian target terbaik atau biaya operasional per ton terendah.

## 3. Analisis Produksi

### 3.1 Tren Produksi Bulanan

Berdasarkan hasil analisis produksi bulanan, total produksi TBS selama tahun 2025 mencapai 85.670,47 ton.

Produksi mengalami fluktuasi sepanjang tahun. Pada awal tahun, produksi relatif stabil, kemudian mengalami penurunan selama periode Agustus hingga Oktober.

September menjadi bulan dengan produksi terendah, yaitu **6.135,93 ton**. Setelah itu, produksi mulai mengalami pemulihan pada November dan mencapai produksi tertinggi pada Desember sebesar **7.863,29 ton**.

Kondisi ini menunjukkan adanya periode penurunan produksi yang perlu mendapat perhatian lebih lanjut, khususnya selama Agustus hingga Oktober.

### 3.2 Perbandingan Produksi Antar-Kebun

Hasil analisis menunjukkan adanya perbedaan jumlah produksi antara lima kebun yang menjadi objek penelitian.

Kebun Bukit Hijau menghasilkan produksi tertinggi sebesar **22.276,15 ton**, sedangkan Kebun Karya Bersama menghasilkan produksi terendah sebesar **13.319,92 ton**.

Perbedaan jumlah produksi tersebut perlu dilihat bersama luas lahan masing-masing kebun agar evaluasi kinerja tidak hanya didasarkan pada total produksi.

### 3.3 Analisis Produktivitas

Produktivitas dihitung dengan membandingkan total produksi TBS terhadap luas lahan masing-masing kebun.

Hasil perhitungan menunjukkan:

| Nama Kebun            | Produktivitas (ton/ha) |
| --------------------- | ---------------------: |
| Kebun Bukit Hijau     |                  18,56 |
| Kebun Suka Makmur     |                  18,16 |
| Kebun Mekar Sari      |                  17,95 |
| Kebun Tanjung Harapan |                  17,48 |
| Kebun Karya Bersama   |                  17,08 |

Kebun Bukit Hijau memiliki produktivitas tertinggi, sementara Kebun Karya Bersama memiliki produktivitas terendah.

Selisih produktivitas antara keduanya sebesar 1,48 ton/ha. Perbedaan ini dapat menjadi dasar untuk evaluasi lebih lanjut terhadap pengelolaan dan kinerja masing-masing kebun.

### 3.4 Evaluasi Penurunan Produksi

Untuk mengetahui kebun yang paling terdampak penurunan produksi, dilakukan perbandingan antara produksi Juli dan September 2025.

Hasil analisis menunjukkan bahwa Kebun Bukit Hijau mengalami penurunan terbesar, yaitu **29,65%**.

Sementara itu, penurunan pada kebun lainnya adalah:

- Kebun Tanjung Harapan: 11,64%.
- Kebun Suka Makmur: 8,80%.
- Kebun Karya Bersama: 7,70%.
- Kebun Mekar Sari: 5,76%.

Berdasarkan hasil tersebut, Kebun Bukit Hijau menjadi prioritas untuk dilakukan pemeriksaan lebih lanjut guna mengetahui faktor yang berkontribusi terhadap penurunan produksi.

## 4. Analisis Biaya Operasional

### 4.1 Distribusi Biaya Berdasarkan Kategori

Berdasarkan hasil analisis, total biaya operasional selama tahun 2025 mencapai **Rp20.057.710.000**.

Rincian biaya berdasarkan kategori adalah sebagai berikut:

| Kategori Biaya |          Total Biaya |
| -------------- | -------------------: |
| Tenaga Kerja   |      Rp7.137.952.000 |
| Pupuk          |      Rp6.332.012.000 |
| Transportasi   |      Rp3.811.766.000 |
| Pemeliharaan   |      Rp2.775.980.000 |
| **Total**      | **Rp20.057.710.000** |

Biaya tenaga kerja merupakan komponen pengeluaran terbesar, diikuti oleh biaya pupuk. Kedua kategori tersebut menyumbang sebagian besar dari total biaya operasional.

Hal ini menunjukkan bahwa pengelolaan biaya tenaga kerja dan pupuk menjadi salah satu aspek penting dalam evaluasi pengeluaran operasional perkebunan.

### 4.2 Perbandingan Biaya Antar-Kebun

Hasil analisis menunjukkan bahwa biaya operasional setiap kebun berbeda-beda.

| Nama Kebun            |     Total Biaya |
| --------------------- | --------------: |
| Kebun Bukit Hijau     | Rp5.153.902.000 |
| Kebun Suka Makmur     | Rp4.157.481.000 |
| Kebun Mekar Sari      | Rp4.013.419.000 |
| Kebun Tanjung Harapan | Rp3.527.592.000 |
| Kebun Karya Bersama   | Rp3.205.316.000 |

Kebun Bukit Hijau memiliki total biaya operasional tertinggi, sedangkan Kebun Karya Bersama memiliki total biaya terendah.

Namun, besarnya total biaya tidak dapat langsung digunakan untuk menentukan efisiensi kebun karena setiap kebun memiliki luas lahan dan jumlah produksi yang berbeda.

### 4.3 Analisis Biaya Operasional per Ton

Untuk memperoleh gambaran yang lebih adil mengenai biaya produksi, dilakukan perhitungan biaya operasional per ton TBS.

Perhitungan dilakukan dengan membagi total biaya operasional dengan total produksi masing-masing kebun.

| Nama Kebun            | Biaya per Ton |
| --------------------- | ------------: |
| Kebun Suka Makmur     |     Rp228.924 |
| Kebun Bukit Hijau     |     Rp231.364 |
| Kebun Mekar Sari      |     Rp235.374 |
| Kebun Tanjung Harapan |     Rp237.354 |
| Kebun Karya Bersama   |     Rp240.641 |

Hasil analisis menunjukkan bahwa Kebun Suka Makmur memiliki biaya operasional per ton terendah, sedangkan Kebun Karya Bersama memiliki biaya per ton tertinggi.

Perbedaan ini dapat menjadi dasar untuk mengevaluasi penggunaan sumber daya dan pengeluaran operasional antar-kebun.

Perlu diperhatikan bahwa biaya per ton dalam analisis ini merupakan indikator sederhana berdasarkan total biaya operasional dan total produksi TBS. Angka tersebut belum mencakup analisis biaya secara lebih rinci, seperti biaya per aktivitas, kualitas hasil panen, maupun pendapatan yang diperoleh.

## 5. Analisis Pencapaian Target Produksi

### 5.1 Pencapaian Target Secara Keseluruhan

Berdasarkan hasil analisis, total produksi aktual selama tahun 2025 mencapai **85.670,47 ton**, sedangkan total target produksi sebesar **88.070,54 ton**.

Dengan demikian, tingkat pencapaian target produksi secara keseluruhan adalah **97,27%**.

Terdapat selisih sebesar **2.400,07 ton** antara target dan produksi aktual.

Hasil ini menunjukkan bahwa secara keseluruhan produksi belum mencapai target yang telah ditetapkan.

### 5.2 Pencapaian Target Berdasarkan Kebun

Berikut merupakan perbandingan pencapaian target produksi pada masing-masing kebun:

| Nama Kebun            | Pencapaian Target |
| --------------------- | ----------------: |
| Kebun Tanjung Harapan |            98,29% |
| Kebun Mekar Sari      |            98,24% |
| Kebun Karya Bersama   |            97,98% |
| Kebun Suka Makmur     |            97,48% |
| Kebun Bukit Hijau     |            95,33% |

Kebun Tanjung Harapan memiliki persentase pencapaian target tertinggi sebesar 98,29%.

Sebaliknya, Kebun Bukit Hijau memiliki persentase pencapaian terendah sebesar 95,33%, dengan kekurangan produksi sebesar 1.090,73 ton dari target tahunan.

Meskipun Kebun Bukit Hijau memiliki total produksi dan produktivitas tertinggi, kebun tersebut justru memiliki pencapaian target terendah. Hal ini menunjukkan bahwa penilaian kinerja perlu mempertimbangkan target yang ditetapkan, bukan hanya jumlah produksi aktual.

### 5.3 Pencapaian Target Berdasarkan Bulan

Hasil analisis bulanan menunjukkan bahwa pencapaian target produksi mengalami perubahan sepanjang tahun.

Beberapa bulan berhasil melampaui target, yaitu:

- Januari: 102,16%.
- Maret: 103,92%.
- April: 104,35%.
- Desember: 107,32%.

Sementara itu, September menjadi bulan dengan pencapaian target terendah, yaitu **83,74%**.

Pada periode Agustus hingga Oktober, pencapaian target berada di bawah 90%. Kondisi ini sejalan dengan tren penurunan produksi yang telah dibahas pada bagian sebelumnya.

### 5.4 Evaluasi Pencapaian Target

Berdasarkan hasil analisis, terdapat dua hal yang perlu mendapat perhatian:

1. Seluruh kebun belum berhasil mencapai target produksi tahunan.
2. Penurunan produksi selama Agustus hingga Oktober berkontribusi terhadap rendahnya pencapaian target pada periode tersebut.

Oleh karena itu, evaluasi target produksi perlu dilakukan dengan memperhatikan kinerja setiap kebun dan pola produksi bulanan.

## 6. Analisis Hubungan Biaya Pupuk dan Produksi

### 6.1 Perbandingan Biaya Pupuk dan Produksi

Analisis dilakukan dengan membandingkan biaya pupuk bulanan dan jumlah produksi TBS pada masing-masing kebun.

Salah satu temuan yang menarik terlihat pada Kebun Bukit Hijau.

Pada Juli 2025, produksi TBS tercatat sebesar 2.006,13 ton dengan biaya pupuk sebesar Rp132.679.000.

Pada September 2025, produksi turun menjadi 1.411,24 ton, sedangkan biaya pupuk meningkat menjadi Rp189.088.000.

Jika dibandingkan dengan Juli, produksi mengalami penurunan sekitar 29,65%, sementara biaya pupuk meningkat sekitar 42,5%.

Pola tersebut menunjukkan adanya perubahan yang berlawanan antara biaya pupuk dan produksi pada periode tersebut. Namun, kondisi ini belum cukup untuk menyimpulkan bahwa peningkatan biaya pupuk menyebabkan penurunan produksi.

### 6.2 Analisis Korelasi

Untuk melihat hubungan antara biaya pupuk dan produksi secara lebih terukur, dilakukan perhitungan korelasi menggunakan fungsi `CORR` pada PostgreSQL.

Hasil analisis menunjukkan:

| Nama Kebun            | Nilai Korelasi |
| --------------------- | -------------: |
| Kebun Mekar Sari      |          0,405 |
| Kebun Karya Bersama   |          0,098 |
| Kebun Suka Makmur     |         -0,063 |
| Kebun Tanjung Harapan |         -0,470 |
| Kebun Bukit Hijau     |         -0,800 |

Nilai korelasi memiliki rentang antara -1 hingga +1.

- Nilai positif menunjukkan hubungan linear searah.
- Nilai negatif menunjukkan hubungan linear berlawanan arah.
- Nilai yang mendekati nol menunjukkan hubungan linear yang lemah.

Kebun Bukit Hijau memiliki korelasi negatif paling kuat, yaitu -0,800. Artinya, dalam data simulasi ini, peningkatan biaya pupuk bulanan cenderung berkaitan dengan penurunan produksi pada kebun tersebut.

Sementara itu, Kebun Mekar Sari memiliki korelasi positif sebesar 0,405, yang menunjukkan kecenderungan hubungan searah.

### 6.3 Interpretasi dan Keterbatasan

Hasil korelasi menunjukkan bahwa hubungan antara biaya pupuk dan produksi berbeda pada setiap kebun.

Namun, hasil ini perlu ditafsirkan secara hati-hati karena:

1. Analisis hanya menggunakan 12 pengamatan bulanan untuk setiap kebun.
2. Biaya pupuk yang digunakan merupakan nilai pengeluaran, bukan jumlah atau dosis pupuk yang diaplikasikan.
3. Produksi dipengaruhi oleh berbagai faktor lain, seperti cuaca, kondisi tanaman, usia tanaman, dan waktu pemupukan.
4. Korelasi tidak membuktikan hubungan sebab-akibat.

Oleh karena itu, hasil analisis ini lebih tepat digunakan sebagai indikasi awal untuk menentukan area yang membutuhkan pemeriksaan lebih lanjut, bukan sebagai bukti bahwa biaya pupuk secara langsung memengaruhi produksi.

## 7. Rekomendasi Bisnis

Berdasarkan hasil analisis produksi, biaya operasional, pencapaian target, dan hubungan antara biaya pupuk dengan produksi, terdapat beberapa rekomendasi yang dapat dipertimbangkan oleh manajemen perkebunan.

### 7.1 Evaluasi Kinerja Kebun Bukit Hijau

Kebun Bukit Hijau memiliki produktivitas tertinggi, tetapi juga memiliki pencapaian target terendah dan penurunan produksi terbesar dari Juli ke September.

Manajemen perlu melakukan pemeriksaan lebih lanjut terhadap kondisi operasional kebun tersebut, terutama pada periode Agustus hingga Oktober, untuk mengidentifikasi faktor yang berkontribusi terhadap penurunan produksi.

### 7.2 Evaluasi Efisiensi Biaya Operasional

Kebun Suka Makmur memiliki biaya operasional per ton terendah, sedangkan Kebun Karya Bersama memiliki biaya per ton tertinggi.

Perbandingan proses operasional, penggunaan sumber daya, dan komposisi biaya antara kedua kebun dapat dilakukan untuk mengidentifikasi peluang peningkatan efisiensi.

### 7.3 Evaluasi Penggunaan Pupuk

Hasil analisis korelasi menunjukkan adanya hubungan negatif yang cukup kuat antara biaya pupuk dan produksi pada Kebun Bukit Hijau.

Perusahaan dapat mengevaluasi jumlah pupuk yang digunakan, jadwal pemupukan, kebutuhan tanaman, dan efektivitas penerapannya di lapangan.

Evaluasi ini diperlukan untuk memastikan pengeluaran pupuk sesuai dengan kebutuhan operasional.

### 7.4 Pemantauan Produksi Bulanan

Penurunan produksi selama Agustus hingga Oktober menunjukkan pentingnya pemantauan kinerja produksi secara berkala.

Manajemen dapat menggunakan dashboard untuk membandingkan produksi aktual dengan target setiap bulan sehingga penurunan kinerja dapat diketahui lebih awal.

### 7.5 Evaluasi Target Produksi

Seluruh kebun belum mencapai target produksi tahunan.

Perusahaan perlu mengevaluasi kembali faktor yang memengaruhi pencapaian target, termasuk kondisi lahan, kapasitas produksi, dan perencanaan operasional.

Target produksi juga perlu disusun berdasarkan kondisi dan potensi masing-masing kebun.

### 7.6 Pemanfaatan Dashboard untuk Pengambilan Keputusan

Dashboard Power BI yang dikembangkan dalam proyek ini dapat digunakan sebagai alat bantu pemantauan kinerja operasional.

Dengan adanya visualisasi produksi, biaya, produktivitas, dan pencapaian target, pengguna dapat lebih mudah mengidentifikasi perubahan kinerja dan menentukan area yang memerlukan perhatian lebih lanjut.

Rekomendasi di atas merupakan usulan berdasarkan hasil analisis data simulasi dan perlu divalidasi menggunakan data operasional aktual sebelum diterapkan dalam pengambilan keputusan perusahaan.

## 8. Keterbatasan Analisis

Proyek ini memiliki beberapa keterbatasan yang perlu diperhatikan dalam memahami hasil analisis.

### 8.1 Data Simulasi

Seluruh dataset yang digunakan merupakan data simulasi yang dibuat untuk keperluan pembelajaran dan portofolio. Oleh karena itu, hasil analisis tidak menggambarkan kondisi operasional aktual PTPN IV atau perusahaan perkebunan lainnya.

### 8.2 Periode Pengamatan

Analisis hanya mencakup periode Januari hingga Desember 2025. Periode satu tahun belum cukup untuk menggambarkan tren produksi jangka panjang atau pola musiman yang berulang.

### 8.3 Keterbatasan Variabel

Dataset belum mencakup beberapa faktor yang dapat memengaruhi produksi dan biaya operasional, seperti:

- Usia dan kondisi tanaman.
- Kondisi cuaca dan curah hujan.
- Jumlah serta dosis pupuk yang digunakan.
- Kondisi tanah dan kualitas lahan.
- Jumlah tenaga kerja dan jam kerja.
- Kualitas hasil panen.

Ketiadaan variabel tersebut membatasi kemampuan analisis dalam menjelaskan penyebab perubahan produksi dan biaya.

### 8.4 Keterbatasan Analisis Korelasi

Analisis korelasi antara biaya pupuk dan produksi hanya menggunakan 12 pengamatan bulanan pada setiap kebun.

Selain itu, biaya pupuk yang dianalisis merupakan nilai pengeluaran, bukan jumlah pupuk yang benar-benar diaplikasikan.

Oleh karena itu, hasil korelasi hanya menunjukkan hubungan linear dalam dataset dan tidak dapat digunakan untuk membuktikan hubungan sebab-akibat.

### 8.5 Indikator Biaya per Ton

Perhitungan biaya operasional per ton menggunakan total biaya operasional dibagi total produksi TBS.

Indikator ini memberikan gambaran sederhana mengenai biaya terhadap volume produksi, tetapi belum mencakup analisis profitabilitas, pendapatan, kualitas TBS, maupun biaya produksi secara terperinci.

### 8.6 Pengembangan Analisis Selanjutnya

Untuk memperoleh hasil analisis yang lebih mendalam, proyek ini dapat dikembangkan dengan menambahkan data operasional yang lebih lengkap, memperpanjang periode pengamatan, dan menggunakan metode analisis lanjutan.

Dengan demikian, hasil analisis di masa mendatang dapat memberikan gambaran yang lebih menyeluruh mengenai kinerja dan efisiensi operasional perkebunan.
