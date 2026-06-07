<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\LoginController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\ArtikelController;
use App\Http\Controllers\PenulisController;
use App\Http\Controllers\KategoriArtikelController;
use App\Http\Controllers\PengunjungController;

// ─── Redirect root ke halaman utama pengunjung ───────────────────────────────
Route::get('/', function () {
    return redirect()->route('pengunjung.index');
});

// ─── Halaman Pengunjung (publik, tanpa login) ─────────────────────────────────
Route::get('/beranda', [PengunjungController::class, 'index'])->name('pengunjung.index');
Route::get('/baca/{id}', [PengunjungController::class, 'show'])->name('pengunjung.show');

// ─── Autentikasi ──────────────────────────────────────────────────────────────
Route::get('/login', [LoginController::class, 'index'])->name('login')->middleware('guest');
Route::post('/login', [LoginController::class, 'proses'])->name('login.proses')->middleware('guest');
Route::post('/logout', [LoginController::class, 'logout'])->name('logout')->middleware('auth');

// ─── Halaman CMS (hanya bisa diakses setelah login) ──────────────────────────
Route::middleware('auth')->group(function () {
    Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');
    Route::resource('artikel', ArtikelController::class)->except(['show']);
    Route::resource('penulis', PenulisController::class)->except(['show']);
    Route::resource('kategori', KategoriArtikelController::class)->except(['show']);
});