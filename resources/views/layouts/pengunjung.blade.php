<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>@yield('title', 'Blog Kami')</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Lora:ital,wght@0,400;0,600;1,400&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary:   #2C3E50;
            --accent:    #27AE60;
            --accent-light: #e8f5e9;
            --muted:     #6c757d;
            --border:    #e9ecef;
            --bg:        #f8f9fa;
            --white:     #ffffff;
            --text:      #212529;
            --text-soft: #555555;
        }

        * { box-sizing: border-box; }

        body {
            font-family: 'DM Sans', sans-serif;
            background-color: var(--bg);
            color: var(--text);
            font-size: 15px;
            line-height: 1.7;
        }

        /* ── Navbar ── */
        .nav-blog {
            background-color: var(--primary);
            padding: 14px 0;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 2px 8px rgba(0,0,0,.18);
        }
        .nav-blog .brand-title {
            font-family: 'Lora', serif;
            font-weight: 600;
            font-size: 1.25rem;
            color: #fff;
            text-decoration: none;
            letter-spacing: -.01em;
        }
        .nav-blog .brand-sub {
            font-size: 11px;
            color: #aaaaaa;
            display: block;
            margin-top: -2px;
        }
        .nav-blog .nav-links a {
            color: rgba(255,255,255,.8);
            text-decoration: none;
            font-size: 13.5px;
            font-weight: 500;
            margin-left: 24px;
            transition: color .2s;
        }
        .nav-blog .nav-links a:hover,
        .nav-blog .nav-links a.active {
            color: #fff;
        }
        .btn-login {
            display: inline-block;
            margin-left: 24px;
            background: var(--accent);
            color: #fff !important;
            font-size: 13px;
            font-weight: 600;
            padding: 6px 16px;
            border-radius: 6px;
            text-decoration: none;
            transition: background .2s, transform .15s;
            border: none;
        }
        .btn-login:hover {
            background: #219150;
            color: #fff !important;
            transform: translateY(-1px);
        }
        .btn-keluar {
            display: inline-block;
            margin-left: 24px;
            background: transparent;
            color: rgba(255,255,255,.8) !important;
            font-size: 13px;
            font-weight: 500;
            padding: 6px 14px;
            border-radius: 6px;
            border: 1px solid rgba(255,255,255,.25);
            cursor: pointer;
            transition: border-color .2s, color .2s;
        }
        .btn-keluar:hover {
            border-color: rgba(255,255,255,.7);
            color: #fff !important;
        }

        /* ── Main wrapper ── */
        .page-wrapper {
            max-width: 1100px;
            margin: 0 auto;
            padding: 40px 20px 60px;
        }

        /* ── Sidebar ── */
        .sidebar-card {
            background: var(--white);
            border-radius: 10px;
            border: 1px solid var(--border);
            padding: 20px;
            margin-bottom: 24px;
        }
        .sidebar-card .card-heading {
            font-family: 'Lora', serif;
            font-size: 15px;
            font-weight: 600;
            color: var(--primary);
            margin-bottom: 16px;
            padding-bottom: 10px;
            border-bottom: 2px solid var(--accent-light);
        }

        /* ── Kategori widget ── */
        .kategori-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 8px 10px;
            border-radius: 6px;
            text-decoration: none;
            color: var(--text-soft);
            font-size: 13.5px;
            transition: background .15s, color .15s;
            margin-bottom: 4px;
        }
        .kategori-item:hover {
            background: var(--bg);
            color: var(--text);
        }
        .kategori-item.active {
            background: var(--accent-light);
            color: var(--accent);
            font-weight: 600;
        }
        .kategori-count {
            background: var(--border);
            color: var(--muted);
            font-size: 11px;
            font-weight: 600;
            padding: 1px 7px;
            border-radius: 20px;
            min-width: 24px;
            text-align: center;
        }
        .kategori-item.active .kategori-count {
            background: var(--accent);
            color: #fff;
        }

        /* ── Artikel card (index) ── */
        .artikel-card {
            background: var(--white);
            border-radius: 10px;
            border: 1px solid var(--border);
            overflow: hidden;
            margin-bottom: 28px;
            transition: box-shadow .2s;
        }
        .artikel-card:hover {
            box-shadow: 0 4px 20px rgba(0,0,0,.08);
        }
        .artikel-card .cover-img {
            width: 100%;
            height: 220px;
            object-fit: cover;
            display: block;
        }
        .artikel-card .card-body-inner {
            padding: 20px 22px 22px;
        }
        .kategori-badge {
            display: inline-block;
            background: var(--accent-light);
            color: var(--accent);
            font-size: 11px;
            font-weight: 600;
            padding: 3px 10px;
            border-radius: 20px;
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: .04em;
        }
        .artikel-card .artikel-title {
            font-family: 'Lora', serif;
            font-size: 1.15rem;
            font-weight: 600;
            color: var(--primary);
            margin-bottom: 10px;
            line-height: 1.4;
        }
        .artikel-card .artikel-title a {
            text-decoration: none;
            color: inherit;
            transition: color .2s;
        }
        .artikel-card .artikel-title a:hover { color: var(--accent); }

        .author-row {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 12px;
        }
        .author-avatar {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            background: var(--accent);
            color: #fff;
            font-size: 12px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            text-transform: uppercase;
        }
        .author-name {
            font-size: 12.5px;
            color: var(--text-soft);
            font-weight: 500;
        }
        .author-date {
            font-size: 12px;
            color: var(--muted);
        }
        .dot-sep { color: var(--muted); font-size: 12px; }

        .artikel-excerpt {
            font-size: 13.5px;
            color: var(--text-soft);
            margin-bottom: 16px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        .btn-baca {
            display: inline-block;
            background: var(--accent);
            color: #fff;
            font-size: 12.5px;
            font-weight: 600;
            padding: 7px 18px;
            border-radius: 6px;
            text-decoration: none;
            transition: background .2s, transform .15s;
        }
        .btn-baca:hover {
            background: #219150;
            color: #fff;
            transform: translateY(-1px);
        }

        /* ── Artikel terkait (sidebar detail) ── */
        .terkait-item {
            display: flex;
            gap: 12px;
            align-items: flex-start;
            padding: 10px 0;
            border-bottom: 1px solid var(--border);
            text-decoration: none;
            color: inherit;
            transition: opacity .15s;
        }
        .terkait-item:last-child { border-bottom: none; padding-bottom: 0; }
        .terkait-item:hover { opacity: .8; }
        .terkait-thumb {
            width: 56px;
            height: 44px;
            border-radius: 6px;
            object-fit: cover;
            flex-shrink: 0;
        }
        .terkait-title {
            font-size: 13px;
            font-weight: 500;
            color: var(--text);
            line-height: 1.4;
            margin-bottom: 3px;
        }
        .terkait-date { font-size: 11.5px; color: var(--muted); }

        /* ── Detail halaman ── */
        .detail-header-img {
            width: 100%;
            max-height: 380px;
            object-fit: cover;
            border-radius: 10px;
            margin-bottom: 18px;
        }
        .breadcrumb-blog {
            font-size: 12.5px;
            margin-bottom: 16px;
            color: var(--muted);
        }
        .breadcrumb-blog a {
            color: var(--accent);
            text-decoration: none;
            font-weight: 500;
        }
        .breadcrumb-blog a:hover { text-decoration: underline; }
        .breadcrumb-sep { margin: 0 6px; color: var(--muted); }

        .detail-title {
            font-family: 'Lora', serif;
            font-size: 1.7rem;
            font-weight: 600;
            color: var(--primary);
            line-height: 1.35;
            margin-bottom: 14px;
        }
        .detail-meta {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 22px;
            flex-wrap: wrap;
        }
        .author-avatar-lg {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: var(--accent);
            color: #fff;
            font-size: 14px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            text-transform: uppercase;
            flex-shrink: 0;
        }
        .detail-author-name {
            font-size: 13.5px;
            font-weight: 600;
            color: var(--text);
        }
        .detail-author-date {
            font-size: 12px;
            color: var(--muted);
        }
        .detail-body {
            font-size: 15.5px;
            line-height: 1.85;
            color: #333;
        }
        .detail-body p { margin-bottom: 1.2em; }

        .detail-wrapper {
            background: var(--white);
            border-radius: 10px;
            border: 1px solid var(--border);
            padding: 28px 30px 32px;
        }

        /* ── Footer ── */
        .footer-blog {
            background: var(--primary);
            color: rgba(255,255,255,.7);
            text-align: center;
            padding: 20px;
            font-size: 13px;
            margin-top: 20px;
        }

        /* ── Empty state ── */
        .empty-state {
            background: var(--white);
            border: 1px solid var(--border);
            border-radius: 10px;
            padding: 48px 24px;
            text-align: center;
            color: var(--muted);
        }
        .empty-state p { margin: 0; font-size: 14px; }
    </style>
</head>
<body>

    {{-- ── Navbar ── --}}
    <nav class="nav-blog">
        <div class="container-fluid px-4">
            <div class="d-flex align-items-center justify-content-between">
                <a href="{{ route('pengunjung.index') }}" class="brand-title">
                    Blog Kami
                    <span class="brand-sub">Artikel terbaru seputar teknologi dan pemrograman</span>
                </a>
                <div class="nav-links d-flex align-items-center">
                    <a href="{{ route('pengunjung.index') }}"
                       class="{{ request()->routeIs('pengunjung.index') ? 'active' : '' }}">
                        Beranda
                    </a>
                    <a href="{{ route('pengunjung.index') }}">Artikel</a>
                    <a href="{{ route('pengunjung.index') }}">Kategori</a>
                    <a href="#">Tentang</a>

                    @auth
                        {{-- Sudah login: tampilkan link ke dashboard & tombol keluar --}}
                        <a href="{{ route('dashboard') }}"
                           style="color:rgba(255,255,255,.8); font-size:13.5px; font-weight:500;
                                  margin-left:24px; text-decoration:none; transition:color .2s;"
                           onmouseover="this.style.color='#fff'"
                           onmouseout="this.style.color='rgba(255,255,255,.8)'">
                            Dashboard
                        </a>
                        <form action="{{ route('logout') }}" method="POST" style="display:inline; margin:0;">
                            @csrf
                            <button type="submit" class="btn-keluar">Keluar</button>
                        </form>
                    @else
                        {{-- Belum login: tampilkan tombol Masuk --}}
                        <a href="{{ route('login') }}" class="btn-login">Masuk</a>
                    @endauth
                </div>
            </div>
        </div>
    </nav>

    {{-- ── Konten halaman ── --}}
    @yield('content')

    {{-- ── Footer ── --}}
    <footer class="footer-blog">
        &copy; 2026 Blog Kami. Seluruh hak cipta dilindungi.
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>