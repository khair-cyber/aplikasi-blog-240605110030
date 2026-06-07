<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Artikel;
use App\Models\KategoriArtikel;

class PengunjungController extends Controller
{
    /**
     * Halaman utama pengunjung.
     * Menampilkan 5 artikel terbaru, bisa disaring berdasarkan kategori.
     */
    public function index(Request $request)
    {
        $kategoriList = KategoriArtikel::withCount('artikel')
            ->orderBy('nama_kategori', 'asc')
            ->get();

        $totalArtikel = Artikel::count();

        $query = Artikel::with('penulis', 'kategori')
            ->orderBy('id', 'desc');

        $kategoriAktif = null;

        if ($request->has('kategori') && $request->kategori !== '') {
            $kategoriAktif = KategoriArtikel::where('nama_kategori', $request->kategori)
                ->first();

            if ($kategoriAktif) {
                $query->where('id_kategori', $kategoriAktif->id);
            }
        }

        $artikel = $query->take(5)->get();

        return view('pengunjung.index', compact(
            'artikel',
            'kategoriList',
            'totalArtikel',
            'kategoriAktif'
        ));
    }

    /**
     * Halaman detail artikel.
     * Menampilkan isi lengkap artikel dan 5 artikel terkait dari kategori yang sama.
     */
    public function show($id)
    {
        $artikel = Artikel::with('penulis', 'kategori')->findOrFail($id);

        $artikelTerkait = Artikel::with('penulis', 'kategori')
            ->where('id_kategori', $artikel->id_kategori)
            ->where('id', '!=', $artikel->id)
            ->orderBy('id', 'desc')
            ->take(5)
            ->get();

        return view('pengunjung.show', compact('artikel', 'artikelTerkait'));
    }
}