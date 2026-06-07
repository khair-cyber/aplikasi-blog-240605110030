@extends('layouts.pengunjung')

@section('title', $artikel->judul . ' — Blog Kami')

@section('content')
<div class="page-wrapper">
    <div class="row g-4">

        {{-- ── Konten utama artikel (kiri) ── --}}
        <div class="col-lg-8">

            {{-- Breadcrumb --}}
            <div class="breadcrumb-blog">
                <a href="{{ route('pengunjung.index') }}">Beranda</a>
                <span class="breadcrumb-sep">/</span>
                <a href="{{ route('pengunjung.index', ['kategori' => $artikel->kategori->nama_kategori]) }}">
                    {{ $artikel->kategori->nama_kategori }}
                </a>
                <span class="breadcrumb-sep">/</span>
                <span>{{ Str::limit($artikel->judul, 50) }}</span>
            </div>

            <div class="detail-wrapper">
                {{-- Gambar sampul --}}
                <img
                    src="{{ asset('storage/gambar/' . $artikel->gambar) }}"
                    alt="{{ $artikel->judul }}"
                    class="detail-header-img">

                {{-- Badge kategori --}}
                <a href="{{ route('pengunjung.index', ['kategori' => $artikel->kategori->nama_kategori]) }}"
                   class="kategori-badge" style="text-decoration:none;">
                    {{ $artikel->kategori->nama_kategori }}
                </a>

                {{-- Judul --}}
                <h1 class="detail-title">{{ $artikel->judul }}</h1>

                {{-- Meta author & tanggal --}}
                <div class="detail-meta">
                    <div class="author-avatar-lg">
                        {{ strtoupper(substr($artikel->penulis->nama_depan, 0, 1)) }}
                    </div>
                    <div>
                        <div class="detail-author-name">
                            {{ $artikel->penulis->nama_depan }} {{ $artikel->penulis->nama_belakang }}
                        </div>
                        <div class="detail-author-date">{{ $artikel->hari_tanggal }}</div>
                    </div>
                </div>

                {{-- Isi artikel --}}
                <div class="detail-body">
                    {!! nl2br(e($artikel->isi)) !!}
                </div>

                {{-- Tombol kembali --}}
                <div class="mt-4 pt-3" style="border-top: 1px solid var(--border);">
                    <a href="{{ route('pengunjung.index') }}"
                       style="font-size:13.5px; color: var(--accent); text-decoration:none; font-weight:600;">
                        &larr; Kembali ke Beranda
                    </a>
                </div>
            </div>

        </div>

        {{-- ── Sidebar: Artikel Terkait ── --}}
        <div class="col-lg-4">
            <div class="sidebar-card">
                <div class="card-heading">Artikel Terkait</div>

                @forelse($artikelTerkait as $item)
                <a href="{{ route('pengunjung.show', $item->id) }}" class="terkait-item">
                    <img
                        src="{{ asset('storage/gambar/' . $item->gambar) }}"
                        alt="{{ $item->judul }}"
                        class="terkait-thumb">
                    <div>
                        <div class="terkait-title">{{ Str::limit($item->judul, 60) }}</div>
                        <div class="terkait-date">{{ $item->hari_tanggal }}</div>
                    </div>
                </a>
                @empty
                <p style="font-size:13px; color: var(--muted); margin:0;">
                    Belum ada artikel terkait dalam kategori ini.
                </p>
                @endforelse
            </div>
        </div>

    </div>
</div>
@endsection