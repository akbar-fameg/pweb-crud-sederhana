# CRUD Sederhana + Login (PHP Native + MySQLi)

Project ini adalah aplikasi CRUD data siswa dengan sistem login sederhana,
mirip dengan struktur `crud-siswa` pada repo referensi. Dibuat dengan
PHP native (mysqli, procedural) dan Bootstrap 5 untuk tampilan.

## Struktur File

```
crud-siswa/
├── config/
│   ├── koneksi.php     # Koneksi ke database (mysqli)
│   └── cek_login.php   # Guard: cek session, redirect ke login jika belum login
├── login.php           # Halaman login
├── logout.php          # Logout & hapus session
├── index.php           # Halaman utama, menampilkan semua data siswa (Read)
├── tambah.php           # Form + proses tambah data siswa (Create)
├── edit.php             # Form + proses edit data siswa (Update)
├── hapus.php             # Proses hapus data siswa (Delete)
└── database.sql        # Struktur & data awal database
```

## Cara Menjalankan (XAMPP / Laragon)

1. Salin folder `crud-siswa` ke dalam `htdocs` (XAMPP) atau `www` (Laragon).
2. Buka phpMyAdmin, lalu import file `database.sql`
   (ini akan otomatis membuat database `crud_login` beserta tabel `users` dan `siswa`).
3. Jika kredensial database berbeda (bukan `root` tanpa password),
   sesuaikan di `config/koneksi.php`.
4. Jalankan Apache & MySQL, lalu buka di browser:
   `http://localhost/crud-siswa/login.php`
5. Login dengan akun default:
   - **Username:** admin
   - **Password:** admin123

## Fitur

- Login & Logout dengan session PHP
- Halaman ter-proteksi (tidak bisa diakses tanpa login)
- Tambah data siswa (NIS, Nama, Jurusan)
- Lihat daftar data siswa
- Edit data siswa
- Hapus data siswa (dengan konfirmasi)

## Catatan

- Password pada tabel `users` disimpan dalam bentuk **plain text** agar
  sesuai dengan pendekatan tutorial dasar/pemula. Untuk penggunaan di
  lingkungan produksi, sangat disarankan menggunakan `password_hash()`
  dan `password_verify()` agar password ter-enkripsi dengan aman.
- Koneksi database menggunakan **mysqli** secara prosedural (bukan OOP/PDO).
