SELECT COUNT(*) AS cesit, SUM(stok) AS toplam, AVG(stok) AS ortalama, MIN(stok) AS en_az, MAX(stok) AS en_cok FROM kitap;
SELECT yazar_id, COUNT(*) AS kitap_sayisi FROM kitap GROUP BY yazar_id HAVING COUNT(*)>1;
