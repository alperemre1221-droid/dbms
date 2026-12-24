SELECT k.ad AS kitap, y.ad AS yazar FROM kitap k JOIN yazar y ON y.id=k.yazar_id;
SELECT u.ad AS uye, k.ad AS kitap, o.alis FROM odunc o JOIN uye u ON u.id=o.uye_id JOIN kitap k ON k.id=o.kitap_id WHERE o.iade IS NULL;
SELECT u.ad, COUNT(o.id) AS odunc_sayisi FROM uye u LEFT JOIN odunc o ON o.uye_id=u.id GROUP BY u.id;
