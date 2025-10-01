-- 3.1 Customer yang tidak berbelanja pada rentang tanggal tertentu
SELECT p.kode, p.nama
FROM master_pelanggan p
WHERE p.kode NOT IN (
    SELECT DISTINCT customer
    FROM transaksi_penjualan
    WHERE tanggal BETWEEN '2024-01-15' AND '2024-01-20'
);

-- 3.2 Summary Quantity per Brand
SELECT mp.brand, SUM(dtp.qty) AS total_qty
FROM detail_transaksi_penjualan dtp
JOIN master_produk mp ON dtp.kode_produk = mp.kode
GROUP BY mp.brand
ORDER BY total_qty DESC;

-- Tambahkan kolom status_penjualan dan update random
UPDATE transaksi_penjualan
SET status_penjualan = 'CANCEL'
WHERE nomor_penjualan IN (
    SELECT nomor_penjualan FROM transaksi_penjualan
    ORDER BY RANDOM()
    LIMIT 5
);

-- Sisanya DONE (jika mau reset)
UPDATE transaksi_penjualan
SET status_penjualan = 'DONE'
WHERE status_penjualan IS NULL;
