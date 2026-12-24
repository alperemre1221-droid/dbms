# Kütüphane Yönetim Sistemi – Veritabanı
Kitap, yazar, üye ve ödünç kayıtlarını tutar.

## ER diyagramı
```mermaid
erDiagram
 YAZAR ||--o{ KITAP : yazar
 KITAP ||--o{ ODUNC : verilir
 UYE ||--o{ ODUNC : alir
 YAZAR {
  int id PK
  string ad
 }
 KITAP {
  int id PK
  string ad
  int yazar_id FK
  int stok
 }
 UYE {
  int id PK
  string ad
 }
 ODUNC {
  int id PK
  int kitap_id FK
  int uye_id FK
  date alis
  date iade
 }
```

## Çalıştırma
`sqlite3.exe` dosyasını bu klasöre koyup şunu çalıştırın:

```
.\sqlite3.exe -header -column kutuphane.db ".read 01_tablolar.sql" ".read 02_insert.sql" ".read 03_kumeleme.sql" ".read 04_join.sql"
```

Tekrar çalıştırmadan önce `kutuphane.db` dosyasını silin.

## Ekip üyeleri
- Alper Emre Cesur
