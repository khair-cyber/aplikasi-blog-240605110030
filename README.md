# Sistem Manajemen Blog (CMS)

## 👤 Identitas
- Nama Lengkap: Nor Khairina  
- NIM: 240605110030  

---

## 📖 Deskripsi Singkat
Aplikasi ini adalah **Content Management System (CMS)** berbasis Laravel untuk mengelola artikel, penulis, dan kategori.  
Database yang digunakan: `db_blog`.  
Fitur utama:
- CRUD Artikel
- CRUD Penulis
- CRUD Kategori
- Tampilan pengunjung dengan daftar artikel, detail artikel, dan kategori

---

## ⚙️ Langkah Menjalankan Aplikasi Secara Lokal
1. Clone repository:
   ```bash
   git clone https://github.com/khair-cyber/aplikasi-blog-240605110030.git
   cd aplikasi-blog-240605110030
2. Install dependency:
   ```bash
   composer install
   npm install && npm run dev
3. Buat file .env dari contoh:
   ```bash
   cp .env.example .env
   Sesuaikan konfigurasi database:
   DB_DATABASE=db_blog
   DB_USERNAME=root
   DB_PASSWORD=
4. Generate key:
   ```bash
   php artisan key:generate
5. Migrasi database:
   ```bash
   php artisan migrate --seed
   Atau import file db_blog.sql ke MySQL.
6. Jalankan server:
   ```bash
   php artisan serve

Tautan Video Demonstrasi

YouTube: Sistem Manajemen Blog-240605110030 (https://youtu.be/NIulQWS6LyU?si=M8x0VsI-pIfuIf4e)

Proyek ini dibuat untuk tujuan akademik (UAS). Bebas digunakan dan dimodifikasi.
