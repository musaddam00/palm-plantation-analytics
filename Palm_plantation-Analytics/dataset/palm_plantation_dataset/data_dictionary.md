# Data Dictionary

All data is simulated. `estate_id` is the shared key connecting the tables.

## kebun.csv
- `estate_id`: Unique estate identifier (primary key).
- `nama_kebun`: Fictional estate name.
- `kabupaten`: Simulated district/location label in Jambi.
- `luas_ha`: Estate area in hectares.

## produksi.csv
- `production_id`: Unique monthly production record ID (primary key).
- `bulan`: Month represented by the first day of the month (YYYY-MM-DD).
- `estate_id`: Estate identifier (foreign key to `kebun.estate_id`).
- `produksi_tbs_ton`: Monthly fresh fruit bunch (TBS) production in tonnes.

## biaya_operasional.csv
- `cost_id`: Unique cost record ID (primary key).
- `bulan`: Month represented by the first day of the month (YYYY-MM-DD).
- `estate_id`: Estate identifier (foreign key to `kebun.estate_id`).
- `jenis_biaya`: Expense category: Pupuk, Tenaga Kerja, Transportasi, or Pemeliharaan.
- `jumlah_biaya_rp`: Monthly cost amount in Indonesian rupiah (IDR).

## target_produksi.csv
- `target_id`: Unique monthly target record ID (primary key).
- `bulan`: Month represented by the first day of the month (YYYY-MM-DD).
- `estate_id`: Estate identifier (foreign key to `kebun.estate_id`).
- `target_tbs_ton`: Monthly TBS production target in tonnes.

## Dataset size
- `kebun.csv`: 5 rows
- `produksi.csv`: 60 rows (5 estates × 12 months)
- `biaya_operasional.csv`: 240 rows (5 estates × 12 months × 4 cost categories)
- `target_produksi.csv`: 60 rows (5 estates × 12 months)
