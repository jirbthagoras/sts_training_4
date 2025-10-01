
-- 4.1 Master Produk
CREATE TABLE master_produk (
    kode VARCHAR(10) PRIMARY KEY,
    nama_produk VARCHAR(100),
    kategori VARCHAR(50),
    brand VARCHAR(50)
);

-- 4.2 Master Harga Jual
CREATE TABLE master_harga_jual (
    id SERIAL PRIMARY KEY,
    kode_produk VARCHAR(10) REFERENCES master_produk(kode),
    harga NUMERIC(18,2),
    level_pelanggan VARCHAR(20),
    periode_awal DATE,
    periode_akhir DATE
);

-- 4.3 Master Pelanggan
CREATE TABLE master_pelanggan (
    kode VARCHAR(10) PRIMARY KEY,
    nama VARCHAR(100),
    level_pelanggan VARCHAR(20),
    asal_kota VARCHAR(50)
);

-- 4.4 Transaksi Penjualan
CREATE TABLE transaksi_penjualan (
    nomor_penjualan VARCHAR(10) PRIMARY KEY,
    tanggal DATE,
    customer VARCHAR(10) REFERENCES master_pelanggan(kode),
    nama_kasir VARCHAR(50),
    status_penjualan VARCHAR(10) DEFAULT 'DONE'
);

-- 4.5 Detail Transaksi Penjualan
CREATE TABLE detail_transaksi_penjualan (
    nomor_penjualan VARCHAR(10) REFERENCES transaksi_penjualan(nomor_penjualan),
    urut_item INT,
    kode_produk VARCHAR(10) REFERENCES master_produk(kode),
    qty INT,
    harga NUMERIC(18,2),
    diskon NUMERIC(18,2),
    total_nilai NUMERIC(18,2),
    PRIMARY KEY (nomor_penjualan, urut_item)
);
