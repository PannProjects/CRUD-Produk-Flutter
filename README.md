# 📦 CRUD Produk Flutter

Aplikasi mobile **CRUD Produk** yang dibangun menggunakan **Flutter** sebagai frontend dan **PHP Native** sebagai backend REST API. Data disimpan di database **MySQL** menggunakan **PDO**.

> 📌 Repository ini sudah mencakup **frontend (Flutter)** dan **backend (PHP)** dalam satu project.

---

## ✨ Fitur

- 📋 **Lihat Daftar Produk** — Tampilkan semua produk dari database secara real-time
- ➕ **Tambah Produk** — Form input dengan validasi untuk menambah produk baru
- ✏️ **Edit Produk** — Ubah data produk yang sudah ada
- 🗑️ **Hapus Produk** — Hapus produk dengan konfirmasi dialog
- 🔄 **Pull to Refresh** — Tarik untuk memperbarui data
- ⚡ **Loading & Error State** — Indikator loading, pesan error, dan tampilan data kosong

---

## 🛠️ Tech Stack

| Layer | Teknologi |
|-------|-----------|
| **Frontend** | Flutter (Dart) |
| **Backend** | PHP Native (tanpa framework) |
| **Database** | MySQL |
| **Koneksi DB** | PDO |
| **HTTP Client** | `http` package (Dart) |
| **Server Lokal** | Laragon |

---

## 📁 Struktur Proyek

```
project_pertama/
│
├── lib/                          # Flutter App
│   ├── model/
│   │   └── produk_model.dart     # Data class Produk (fromJson/toJson)
│   ├── service/
│   │   └── api_service.dart      # HTTP calls ke semua endpoint API
│   ├── ui/
│   │   ├── produk_page.dart      # Halaman list produk
│   │   ├── produk_form.dart      # Form tambah & edit produk
│   │   └── produk_detail.dart    # Detail produk + edit & hapus
│   └── main.dart                 # Entry point
│
└── crudproduk/                   # PHP Backend (taruh di laragon/www/)
    ├── database.sql              # Query buat database & tabel
    ├── config/
    │   └── konekdb.php           # Koneksi PDO ke MySQL
    └── produk/
        ├── create.php            # POST — Tambah produk
        ├── read.php              # GET — Ambil semua / satu produk
        ├── update.php            # POST — Perbarui produk
        └── delete.php            # POST — Hapus produk
```

---

## 🗄️ Struktur Database

**Database:** `db_crud_produk`

**Tabel:** `products`

| Kolom | Tipe | Keterangan |
|-------|------|------------|
| `id` | INT | Primary Key, Auto Increment |
| `nama_produk` | VARCHAR(255) | Nama produk |
| `harga` | INT | Harga produk |
| `stok` | INT | Jumlah stok |
| `deskripsi` | TEXT | Deskripsi (nullable) |
| `created_at` | TIMESTAMP | Waktu pembuatan |

---

## 🚀 Cara Menjalankan

### 1. Setup Backend

Backend sudah tersedia di folder `crudproduk/` dalam repository ini.

1. Buka **Laragon** dan pastikan Apache & MySQL sudah berjalan
2. Copy folder `crudproduk/` dari repo ini ke `C:\laragon\www\crudproduk`
3. Buka **phpMyAdmin** (`http://localhost/phpmyadmin`)
4. Import atau jalankan isi file `crudproduk/database.sql` untuk membuat database dan tabel

### 2. Konfigurasi Base URL

Edit file `lib/service/api_service.dart` dan sesuaikan `baseUrl`:

```dart
// Emulator Android
static const String baseUrl = 'http://10.0.2.2/crudproduk/produk';

// Device Fisik (ganti dengan IP komputer)
// static const String baseUrl = 'http://192.168.x.x/crudproduk/produk';

// Chrome / Web
// static const String baseUrl = 'http://localhost/crudproduk/produk';
```

### 3. Jalankan Flutter

```bash
flutter pub get
flutter run
```

---

## 🔌 API Endpoints

| Operasi | Method | Endpoint | Body (JSON) |
|---------|--------|----------|-------------|
| **Create** | `POST` | `/produk/create.php` | `{ "nama_produk": "...", "harga": 10000, "stok": 5, "deskripsi": "..." }` |
| **Read All** | `GET` | `/produk/read.php` | — |
| **Read One** | `GET` | `/produk/read.php?id=1` | — |
| **Update** | `POST` | `/produk/update.php` | `{ "id": 1, "nama_produk": "...", "harga": 15000, "stok": 10 }` |
| **Delete** | `POST` | `/produk/delete.php` | `{ "id": 1 }` |

### Format Response

Semua endpoint mengembalikan response JSON dengan format konsisten:

```json
{
  "status": true,
  "message": "Pesan sukses atau error",
  "data": { }
}
```

---

## 🔒 Keamanan & Best Practices

- ✅ **CORS Headers** — `Access-Control-Allow-Origin: *` di semua endpoint
- ✅ **Prepared Statements** — PDO prepared statements untuk mencegah SQL Injection
- ✅ **Input Validation** — Pengecekan field kosong dan tipe data di backend & frontend
- ✅ **Error Handling** — Try-catch di semua operasi database dan HTTP request

---

## 📝 Lisensi

Project ini dibuat untuk keperluan pembelajaran.
