-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3308
-- Waktu pembuatan: 07 Jun 2026 pada 12.21
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_blog`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `artikel`
--

CREATE TABLE `artikel` (
  `id` int(11) NOT NULL,
  `id_penulis` int(11) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `isi` text NOT NULL,
  `gambar` varchar(255) NOT NULL,
  `hari_tanggal` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `artikel`
--

INSERT INTO `artikel` (`id`, `id_penulis`, `id_kategori`, `judul`, `isi`, `gambar`, `hari_tanggal`) VALUES
(9, 2, 1, 'Pengenalan PHP 8', 'Mengenal PHP lebih dalam...', '6a200e804a45e.png', 'Rabu, 29 April 2026 | 10:57'),
(10, 11, 8, 'Mengenal Laravel: Framework PHP Terpopuler Saat Ini', 'Laravel adalah framework PHP open source yang dirancang untuk memudahkan pengembangan aplikasi web modern. Diciptakan oleh Taylor Otwell pada tahun 2011, Laravel kini menjadi salah satu framework paling banyak digunakan di seluruh dunia.\r\n\r\nKeunggulan utama Laravel terletak pada sintaksnya yang ekspresif dan elegan. Dengan Laravel, developer dapat menulis kode yang lebih bersih, lebih mudah dibaca, dan lebih mudah dipelihara dibandingkan menggunakan PHP murni.\r\n\r\nLaravel menyediakan berbagai fitur bawaan yang sangat membantu proses pengembangan. Fitur Eloquent ORM memudahkan interaksi dengan database tanpa perlu menulis query SQL secara manual. Blade Template Engine memudahkan pembuatan tampilan yang dinamis dan terstruktur. Artisan CLI menyediakan puluhan perintah siap pakai untuk mempercepat pekerjaan developer.\r\n\r\nSelain itu, Laravel memiliki ekosistem yang sangat kaya. Terdapat Laravel Breeze dan Jetstream untuk autentikasi, Laravel Sanctum dan Passport untuk API authentication, serta Laravel Horizon untuk manajemen queue. Semua tersedia dan dapat dipasang dengan mudah menggunakan Composer.\r\n\r\nKomunitas Laravel juga sangat aktif dan besar. Tersedia dokumentasi resmi yang lengkap di laravel.com, ribuan paket tambahan di Packagist, serta forum dan grup diskusi yang siap membantu ketika developer menemui kendala.\r\n\r\nBagi siapa saja yang ingin memulai pengembangan web berbasis PHP secara profesional, Laravel adalah pilihan yang sangat tepat untuk dipelajari.', '6a253daae174d.png', 'Minggu, 7 Juni 2026 | 16:45'),
(11, 11, 1, 'Apa Itu Git dan Mengapa Setiap Developer Wajib Menguasainya', 'Git adalah sistem version control terdistribusi yang digunakan untuk melacak perubahan pada kode sumber selama proses pengembangan perangkat lunak. Git diciptakan oleh Linus Torvalds pada tahun 2005 dan kini menjadi standar industri yang digunakan oleh hampir semua tim pengembang perangkat lunak di seluruh dunia.\r\n\r\nDengan Git, setiap perubahan yang dilakukan pada kode akan tercatat secara lengkap beserta informasi siapa yang melakukan perubahan, kapan perubahan dilakukan, dan apa yang berubah. Riwayat ini memungkinkan developer untuk kembali ke versi sebelumnya kapan saja jika terjadi kesalahan.\r\n\r\nSalah satu fitur terpenting Git adalah branching. Developer dapat membuat cabang (branch) terpisah untuk mengembangkan fitur baru tanpa mengganggu kode utama. Setelah fitur selesai dan telah diuji, cabang tersebut dapat digabungkan kembali ke cabang utama melalui proses yang disebut merging.\r\n\r\nGit juga memudahkan kolaborasi antar developer dalam satu tim. Setiap anggota tim dapat bekerja secara bersamaan pada bagian kode yang berbeda tanpa saling mengganggu. Konflik yang terjadi ketika dua orang mengubah baris kode yang sama dapat diselesaikan dengan mudah menggunakan fitur conflict resolution yang disediakan Git.\r\n\r\nPlatform seperti GitHub, GitLab, dan Bitbucket dibangun di atas Git dan menyediakan antarmuka berbasis web untuk mengelola repositori, melakukan code review, dan berkolaborasi dengan tim secara lebih efisien.\r\n\r\nMenguasai Git adalah keterampilan dasar yang wajib dimiliki oleh setiap developer profesional, terlepas dari bahasa pemrograman atau framework yang digunakan.', '6a253e5b54187.jpg', 'Minggu, 7 Juni 2026 | 16:48'),
(12, 11, 1, 'CSS Flexbox: Cara Mudah Mengatur Layout Halaman Web', 'CSS Flexbox adalah model tata letak satu dimensi yang memudahkan pengaturan posisi dan ukuran elemen di dalam sebuah kontainer. Dengan Flexbox, membuat layout yang responsif dan kompleks menjadi jauh lebih mudah dibandingkan menggunakan teknik tradisional seperti float atau positioning.\r\n\r\nUntuk menggunakan Flexbox, cukup tambahkan properti display: flex pada elemen kontainer. Setelah itu, semua elemen anak di dalamnya secara otomatis menjadi flex item yang dapat diatur posisinya secara fleksibel.\r\n\r\nProperti justify-content mengatur penempatan flex item secara horizontal. Nilai flex-start menempatkan semua item di sisi kiri, flex-end di sisi kanan, center di tengah, space-between memberikan jarak yang rata di antara item, dan space-around memberikan jarak yang rata di sekeliling setiap item.\r\n\r\nProperti align-items mengatur penempatan flex item secara vertikal di dalam kontainer. Nilai stretch meregangkan item untuk mengisi tinggi kontainer, center menempatkan item di tengah secara vertikal, dan flex-start serta flex-end menempatkan item di bagian atas atau bawah kontainer.\r\n\r\nProperti flex-direction menentukan arah susunan flex item. Nilai default row menyusun item secara horizontal dari kiri ke kanan, sedangkan column menyusun item secara vertikal dari atas ke bawah.\r\n\r\nDengan memahami properti-properti dasar Flexbox ini, developer dapat membuat berbagai jenis layout halaman web dengan lebih cepat, lebih bersih, dan lebih mudah dipelihara.', '6a253ec0e8bb2.jpg', 'Minggu, 7 Juni 2026 | 16:49'),
(13, 11, 2, 'Mengenal MySQL: Database Relasional yang Wajib Dipahami Developer Web', 'MySQL adalah sistem manajemen basis data relasional open source yang paling banyak digunakan di dunia. MySQL menggunakan bahasa SQL (Structured Query Language) sebagai antarmuka untuk menyimpan, mengambil, dan mengelola data secara terstruktur di dalam tabel-tabel yang saling berelasi.\r\n\r\nData dalam MySQL disimpan di dalam tabel yang terdiri dari baris dan kolom. Setiap tabel merepresentasikan satu jenis entitas, misalnya tabel pelanggan menyimpan data pelanggan, tabel produk menyimpan data produk, dan tabel pesanan menyimpan data transaksi pembelian.\r\n\r\nRelasi antar tabel dibentuk menggunakan foreign key. Misalnya, tabel pesanan menyimpan kolom id_pelanggan yang merujuk ke kolom id di tabel pelanggan. Dengan relasi ini, data dari dua tabel atau lebih dapat digabungkan menggunakan perintah JOIN untuk menghasilkan informasi yang lebih lengkap.\r\n\r\nMySQL menyediakan empat operasi data dasar yang dikenal sebagai CRUD. CREATE digunakan untuk menyimpan data baru menggunakan perintah INSERT. READ digunakan untuk mengambil data menggunakan perintah SELECT. UPDATE digunakan untuk memperbarui data yang sudah ada. DELETE digunakan untuk menghapus data yang tidak diperlukan lagi.\r\n\r\nKeunggulan MySQL terletak pada kecepatannya, keandalannya, dan kemudahan penggunaannya. MySQL tersedia secara gratis, didukung oleh komunitas yang besar, dan kompatibel dengan hampir semua bahasa pemrograman dan framework web yang populer.\r\n\r\nBagi developer web, memahami MySQL adalah fondasi yang sangat penting sebelum mempelajari ORM seperti Eloquent di Laravel atau Sequelize di Node.js.', '6a253f02703a2.png', 'Minggu, 7 Juni 2026 | 16:50'),
(14, 12, 9, 'Tips Menulis Kode yang Bersih dan Mudah Dipahami', 'Menulis kode yang bersih bukan hanya soal membuat program yang berjalan dengan benar. Kode yang bersih adalah kode yang mudah dibaca, mudah dipahami, dan mudah dipelihara oleh siapa saja, termasuk oleh diri sendiri di masa mendatang.\r\n\r\nGunakan nama variabel dan fungsi yang deskriptif. Nama seperti $jumlahPesanan jauh lebih informatif dibandingkan $jp atau $x. Pembaca kode tidak perlu menebak-nebak apa yang dimaksud oleh sebuah variabel jika namanya sudah menjelaskan tujuannya dengan jelas.\r\n\r\nSatu fungsi sebaiknya hanya melakukan satu hal. Prinsip ini dikenal sebagai Single Responsibility Principle. Fungsi yang terlalu panjang dan mengerjakan banyak hal sekaligus sulit untuk diuji, sulit untuk di-debug, dan sulit untuk digunakan kembali di bagian lain program.\r\n\r\nHindari komentar yang hanya mengulang apa yang sudah jelas terlihat dari kode. Komentar yang baik menjelaskan mengapa sebuah keputusan diambil, bukan apa yang sedang dilakukan kode tersebut. Kode yang baik seharusnya sudah cukup menjelaskan dirinya sendiri.\r\n\r\nKonsistensi adalah kunci. Pilih satu gaya penulisan kode dan terapkan secara konsisten di seluruh proyek. Gunakan tools seperti PHP CS Fixer untuk PHP atau Prettier untuk JavaScript agar format kode selalu rapi secara otomatis.\r\n\r\nJangan biarkan kode yang tidak terpakai menumpuk di dalam proyek. Hapus variabel, fungsi, dan file yang sudah tidak digunakan. Kode yang mati hanya membuat proyek menjadi lebih berat dan lebih membingungkan bagi developer lain.', '6a253fb832053.jpg', 'Minggu, 7 Juni 2026 | 16:54'),
(15, 3, 10, 'Memahami HTTP Request dan Response dalam Pengembangan Web', 'HTTP atau HyperText Transfer Protocol adalah protokol komunikasi yang menjadi fondasi pertukaran data di internet. Setiap kali pengguna membuka halaman web, browser mengirimkan HTTP request ke server, dan server merespons dengan HTTP response yang berisi data halaman yang diminta.\r\n\r\nHTTP request terdiri dari beberapa bagian utama. Method menentukan jenis aksi yang diminta, GET digunakan untuk mengambil data, POST untuk mengirim data baru, PUT atau PATCH untuk memperbarui data, dan DELETE untuk menghapus data. URL menentukan alamat sumber daya yang dituju. Header berisi informasi tambahan seperti tipe konten dan kredensial autentikasi. Body berisi data yang dikirim, biasanya pada request POST dan PUT.\r\n\r\nHTTP response yang dikirim server juga terdiri dari beberapa bagian. Status code adalah kode tiga digit yang menunjukkan hasil dari request. Kode 200 berarti berhasil, 201 berarti data berhasil dibuat, 404 berarti halaman tidak ditemukan, 401 berarti tidak terotorisasi, dan 500 berarti terjadi kesalahan di sisi server. Header response berisi informasi seperti tipe konten dan pengaturan cache. Body response berisi data yang dikirim server, bisa berupa HTML, JSON, atau format lainnya.\r\n\r\nDalam pengembangan aplikasi web modern, pemahaman tentang HTTP sangat penting. Framework seperti Laravel secara otomatis menangani banyak aspek HTTP, namun developer yang memahami cara kerja protokol ini di balik layar akan jauh lebih mampu dalam men-debug masalah, merancang API yang baik, dan mengoptimalkan performa aplikasi.\r\n\r\nMemahami HTTP adalah langkah fundamental dalam perjalanan menjadi seorang developer web yang kompeten dan profesional.', '6a2540374b3d9.jpg', 'Minggu, 7 Juni 2026 | 16:56');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori_artikel`
--

CREATE TABLE `kategori_artikel` (
  `id` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kategori_artikel`
--

INSERT INTO `kategori_artikel` (`id`, `nama_kategori`, `keterangan`) VALUES
(1, 'Tutorial', 'Artikel panduan langkah demi langkah'),
(2, 'Database', 'Artikel seputar pengelolaan database'),
(8, 'Pemrograman', NULL),
(9, 'Tips & Trick', NULL),
(10, 'Teknologi', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `penulis`
--

CREATE TABLE `penulis` (
  `id` int(11) NOT NULL,
  `nama_depan` varchar(100) NOT NULL,
  `nama_belakang` varchar(100) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `foto` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `penulis`
--

INSERT INTO `penulis` (`id`, `nama_depan`, `nama_belakang`, `user_name`, `password`, `foto`) VALUES
(2, 'Ahmad', 'Fauzi', 'Ahmad_f', '$2y$10$eH5MYuSDp54ByMDsYxyRXOGZ4PuV6UE.kK1.10zi35LeZDwD1TKh.', 'default.png'),
(3, 'Siti', 'Rahayu', 'siti_r', '$2y$12$O3zefJ2nyc8JtzOyStmHCur634eMikdFhKTgkFTBv9wbkFX.S7/mq', 'default.png'),
(11, 'Nor', 'Khairina', 'haikhai_', '$2y$12$PZ0pNSX0GqWPjC6qoxPdluHogDkNGXdCpYpFVtTOuFZJTT8ZaULSi', 'p_6a029a688d58c1.40516691.jpg'),
(12, 'Budi', 'Santoso', 'Budi_s', '$2y$12$BZ3UTRbCP5xQKdXWLlW6meuWUuIItXwf3sWBqBlyNKIDxkbIhIYEy', 'default.png');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('u7nk2oL97x3CEYwChwcfrd12NagtjrRRqcwXIe2O', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ1VKVTBDNGdiVkY5NG9Ia0c4M1RiNFh6WTA3RHJVNGRHSTZ4NDc3RyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9iZXJhbmRhIjtzOjU6InJvdXRlIjtzOjE2OiJwZW5ndW5qdW5nLmluZGV4Ijt9fQ==', 1780827402);

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `artikel`
--
ALTER TABLE `artikel`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_artikel_penulis` (`id_penulis`),
  ADD KEY `fk_artikel_kategori` (`id_kategori`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kategori_artikel`
--
ALTER TABLE `kategori_artikel`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_nama_kategori` (`nama_kategori`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `penulis`
--
ALTER TABLE `penulis`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_user_name` (`user_name`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `artikel`
--
ALTER TABLE `artikel`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kategori_artikel`
--
ALTER TABLE `kategori_artikel`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `penulis`
--
ALTER TABLE `penulis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `artikel`
--
ALTER TABLE `artikel`
  ADD CONSTRAINT `fk_artikel_kategori` FOREIGN KEY (`id_kategori`) REFERENCES `kategori_artikel` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_artikel_penulis` FOREIGN KEY (`id_penulis`) REFERENCES `penulis` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
