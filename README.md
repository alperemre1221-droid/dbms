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
`cat 0*.sql | sqlite3 -header -column kutuphane.db` (tekrar çalıştırmadan önce kutuphane.db dosyasını silin)

## Ekip üyeleri
- Alper Emre Cesur
