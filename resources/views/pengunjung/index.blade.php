@extends('layouts.pengunjung')

@section('title', $kategoriAktif ? $kategoriAktif->nama_kategori . ' — Blog Kami' : 'Blog Kami')

@section('content')
<div class="page-wrapper">
    <div class="row g-4">

        {{-- ── Kolom Artikel (kiri) ── --}}
        <div class="col-lg-8">

            @forelse($artikel as $item)
            <div class="artikel-card">
                {{-- Gambar sampul --}}
                <img
                    src="{{ asset('storage/gambar/' . $item->gambar) }}"
                    alt="{{ $item->judul }}"
                    class="cover-img">

                <div class="card-body-inner">
                    {{-- Badge kategori --}}
                    <a href="{{ route('pengunjung.index', ['kategori' => $item->kategori->nama_kategori]) }}"
                       class="kategori-badge" style="text-decoration:none;">
                        {{ $item->kategori->nama_kategori }}
                    </a>

                    {{-- Judul --}}
                    <h2 class="artikel-title">
                        <a href="{{ route('pengunjung.show', $item->id) }}">
                            {{ $item->judul }}
                        </a>
                    </h2>

                    {{-- Author & tanggal --}}
                    <div class="author-row">
                        <div class="author-avatar">
                            {{ strtoupper(substr($item->penulis->nama_depan, 0, 1)) }}
                        </div>
                        <span class="author-name">{{ $item->penulis->nama_depan }} {{ $item->penulis->nama_belakang }}</span>
                        <span class="dot-sep">•</span>
                        <span class="author-date">{{ $item->hari_tanggal }}</span>
                    </div>

                    {{-- Kutipan isi --}}
                    <p class="artikel-excerpt">
                        {{ Str::limit(strip_tags($item->isi), 180) }}
                    </p>

                    {{-- Tombol baca selengkapnya --}}
                    <a href="{{ route('pengunjung.show', $item->id) }}" class="btn-baca">
                        Baca Selengkapnya &rarr;
                    </a>
                </div>
            </div>
            @empty
            <div class="empty-state">
                <p>Belum ada artikel yang tersedia
                    @if($kategoriAktif) dalam kategori <strong>{{ $kategoriAktif->nama_kategori }}</strong>@endif.
                </p>
            </div>
            @endforelse

        </div>

        {{-- ── Sidebar kanan ── --}}
        <div class="col-lg-4">
            <div class="sidebar-card">
                <div class="card-heading">Kategori Artikel</div>

                {{-- Semua Artikel --}}
                <a href="{{ route('pengunjung.index') }}"
                   class="kategori-item {{ !$kategoriAktif ? 'active' : '' }}">
                    <span>Semua Artikel</span>
                    <span class="kategori-count">{{ $totalArtikel }}</span>
                </a>

                {{-- Per kategori --}}
                @foreach($kategoriList as $kat)
                <a href="{{ route('pengunjung.index', ['kategori' => $kat->nama_kategori]) }}"
                   class="kategori-item {{ $kategoriAktif && $kategoriAktif->id === $kat->id ? 'active' : '' }}">
                    <span>{{ $kat->nama_kategori }}</span>
                    <span class="kategori-count">{{ $kat->artikel_count }}</span>
                </a>
                @endforeach
            </div>
        </div>

    </div>
</div>
@endsection