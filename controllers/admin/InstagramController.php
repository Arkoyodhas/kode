<?php

class InstagramController extends Controller {

    public array $actions = ['index', 'koneksi', 'putus', 'publish', 'check', 'berita', 'comments', 'reply', 'insights', 'refresh'];

    public function __construct() {
        Auth::requirePermission('kelola_berita');
        Instagram::ensureSchema();
    }

    public function index(): void {
        $tab = in_array($_GET['tab'] ?? '', ['ringkasan', 'konten', 'posting', 'riwayat', 'koneksi'], true) ? $_GET['tab'] : 'ringkasan';
        $ok = Instagram::configured();
        if (!$ok && in_array($tab, ['ringkasan', 'konten'], true)) $tab = 'koneksi';
        $dash = ['account' => null, 'insights' => [], 'media' => [], 'errors' => []];
        if ($ok && in_array($tab, ['ringkasan', 'konten'], true)) {
            $dash = Cache::get('ig:dash');
            if (!is_array($dash)) {
                $dash = ['account' => null, 'insights' => [], 'media' => [], 'errors' => []];
                foreach (['account' => fn() => Instagram::account(), 'insights' => fn() => Instagram::accountInsights(), 'media' => fn() => Instagram::media(18)] as $k => $fn) {
                    try { $dash[$k] = $fn(); } catch (Throwable $e) { $dash['errors'][$k] = $e->getMessage(); }
                }
                if (!$dash['errors']) Cache::put('ig:dash', $dash, 300);
            }
        }
        $pending = db_all("SELECT id FROM instagram_posts WHERE status='processing' ORDER BY id DESC LIMIT 10");
        $this->adminView('instagram', [
            'pageTitle' => 'Instagram', 'tab' => $tab, 'configured' => $ok, 'dash' => $dash,
            'posts' => db_all("SELECT p.*, n.title AS news_title FROM instagram_posts p LEFT JOIN news n ON n.id=p.news_id ORDER BY p.id DESC LIMIT 40"),
            'newsList' => db_all("SELECT n.id, n.title, n.thumbnail, n.published_at,
                (SELECT status FROM instagram_posts p WHERE p.news_id=n.id ORDER BY p.id DESC LIMIT 1) AS ig_status
                FROM news n WHERE n.deleted_at IS NULL AND n.status='published' ORDER BY n.published_at DESC LIMIT 30"),
            'pendingIds' => array_map('intval', array_column($pending, 'id')),
            'selectedNews' => (int) ($_GET['news'] ?? 0),
        ]);
    }

    public function koneksi(): void {
        verify_csrf();
        $token = trim((string) ($_POST['ig_access_token'] ?? ''));
        $igId = preg_replace('/\D/', '', (string) ($_POST['ig_user_id'] ?? ''));
        if ($token !== '') set_setting('ig_access_token', $token);
        set_setting('ig_user_id', $igId);
        set_setting('ig_autopost', isset($_POST['ig_autopost']) ? '1' : '0');
        set_setting('ig_caption_template', mb_substr(trim((string) ($_POST['ig_caption_template'] ?? '')), 0, 1500));
        Cache::forget('ig:dash');
        log_activity('edit', 'instagram', 'Ubah koneksi Instagram');
        if (Instagram::configured()) {
            try {
                $a = Instagram::account();
                flash('success', 'Terhubung ke Instagram <strong>@' . e($a['username'] ?? '') . '</strong>.');
                redirect('admin/instagram?tab=ringkasan');
            } catch (Throwable $e) {
                flash('danger', 'Pengaturan disimpan, tetapi koneksi gagal: ' . e($e->getMessage()));
            }
        } else {
            flash('warning', 'Pengaturan disimpan. Lengkapi Access Token dan Instagram Business ID untuk menghubungkan akun.');
        }
        redirect('admin/instagram?tab=koneksi');
    }

    public function putus(): void {
        verify_csrf();
        set_setting('ig_access_token', '');
        set_setting('ig_autopost', '0');
        Cache::forget('ig:dash');
        log_activity('edit', 'instagram', 'Putuskan koneksi Instagram');
        flash('success', 'Koneksi Instagram diputus dan token dihapus dari server.');
        redirect('admin/instagram?tab=koneksi');
    }

    public function refresh(): void {
        verify_csrf();
        Cache::forget('ig:dash');
        redirect('admin/instagram?tab=' . (($_POST['tab'] ?? '') === 'konten' ? 'konten' : 'ringkasan'));
    }

    public function publish(): void {
        verify_csrf();
        $back = 'admin/instagram?tab=posting';
        if (!Instagram::configured()) { flash('danger', 'Hubungkan akun Instagram terlebih dahulu.'); redirect('admin/instagram?tab=koneksi'); }
        $type = ($_POST['media_type'] ?? 'IMAGE') === 'REELS' ? 'REELS' : 'IMAGE';
        $caption = mb_substr(trim((string) ($_POST['caption'] ?? '')), 0, 2200);
        $newsId = (int) ($_POST['news_id'] ?? 0);
        if ($newsId && $type === 'IMAGE' && empty($_FILES['media']['name'])) {
            $n = db_row("SELECT * FROM news WHERE id = ? AND deleted_at IS NULL", [$newsId]);
            if (!$n) { flash('danger', 'Berita tidak ditemukan.'); redirect($back); }
            if (empty($n['thumbnail'])) { flash('danger', 'Berita belum memiliki gambar utama.'); redirect($back); }
            try { $path = Instagram::prepareImage((string) $n['thumbnail']); } catch (Throwable $e) { flash('danger', e($e->getMessage())); redirect($back); }
            $p = Instagram::createPost('IMAGE', $path, $caption !== '' ? $caption : Instagram::newsCaption($n), $newsId);
        } else {
            if (empty($_FILES['media']['name'])) { flash('danger', $type === 'REELS' ? 'Pilih video Reels (MP4).' : 'Pilih foto atau berita sebagai sumber gambar.'); redirect($back); }
            if ($type === 'REELS') {
                $res = Upload::video($_FILES['media'], 'instagram');
                if (is_array($res)) { flash('danger', e($res['error'])); redirect($back); }
                if (!str_ends_with(strtolower($res), '.mp4')) { Upload::delete($res); flash('danger', 'Reels harus berformat MP4.'); redirect($back); }
                $path = $res;
            } else {
                $res = Upload::image($_FILES['media'], 'instagram', 1440);
                if (is_array($res)) { flash('danger', e($res['error'])); redirect($back); }
                try { $path = Instagram::prepareImage($res); } catch (Throwable $e) { flash('danger', e($e->getMessage())); redirect($back); }
                if ($path !== $res) Upload::delete($res);
            }
            $p = Instagram::createPost($type, $path, $caption, $newsId ?: null);
        }
        log_activity('tambah', 'instagram', 'Publikasi ' . ($type === 'REELS' ? 'Reels' : 'foto') . ' ke Instagram: ' . ($p['status'] ?? '-'));
        $this->flashPost($p);
        redirect('admin/instagram?tab=riwayat');
    }

    private function flashPost(array $p): void {
        match ($p['status'] ?? 'error') {
            'published' => flash('success', 'Berhasil dipublikasikan ke Instagram.' . (!empty($p['permalink']) ? ' <a href="' . e($p['permalink']) . '" target="_blank" rel="noopener">Lihat postingan</a>' : '')),
            'processing' => flash('info', 'Instagram sedang memproses media. Status diperbarui otomatis di halaman ini (Reels bisa memakan waktu beberapa menit).'),
            default => flash('danger', 'Gagal mempublikasikan: ' . e((string) ($p['error'] ?? 'kesalahan tidak diketahui'))),
        };
    }

    public function check(): void {
        verify_csrf();
        $p = Instagram::check((int) ($_POST['id'] ?? 0));
        $this->json(['ok' => (bool) $p, 'status' => $p['status'] ?? 'error', 'permalink' => $p['permalink'] ?? null, 'error' => $p['error'] ?? null]);
    }

    public function berita($id = null): void {
        verify_csrf();
        $n = db_row("SELECT * FROM news WHERE id = ? AND deleted_at IS NULL", [(int) $id]);
        if (!$n) { flash('danger', 'Berita tidak ditemukan.'); redirect('admin/berita'); }
        if (!Instagram::configured()) { flash('warning', 'Hubungkan akun Instagram terlebih dahulu di menu Instagram → Koneksi.'); redirect('admin/berita'); }
        $p = Instagram::postNews($n);
        log_activity('tambah', 'instagram', 'Kirim berita ke Instagram: ' . $n['title'] . ' (' . ($p['status'] ?? '-') . ')');
        $this->flashPost($p);
        redirect('admin/berita');
    }

    private function mediaId(string $key): string {
        $id = (string) ($_REQUEST[$key] ?? '');
        if (!preg_match('/^\d{5,30}$/', $id)) $this->json(['ok' => false, 'error' => 'ID tidak valid.']);
        return $id;
    }

    public function comments(): void {
        $id = $this->mediaId('media');
        try { $this->json(['ok' => true, 'comments' => Instagram::comments($id)]); }
        catch (Throwable $e) { $this->json(['ok' => false, 'error' => $e->getMessage()]); }
    }

    public function insights(): void {
        $id = $this->mediaId('media');
        try { $this->json(['ok' => true, 'insights' => Instagram::mediaInsights($id)]); }
        catch (Throwable $e) { $this->json(['ok' => false, 'error' => $e->getMessage()]); }
    }

    public function reply(): void {
        verify_csrf();
        $id = $this->mediaId('comment');
        $msg = trim((string) ($_POST['message'] ?? ''));
        if ($msg === '' || mb_strlen($msg) > 2200) $this->json(['ok' => false, 'error' => 'Balasan wajib diisi (maks 2200 karakter).']);
        if (!Security::rateLimitPersistent('ig:reply', 30, 600)) $this->json(['ok' => false, 'error' => 'Terlalu banyak balasan. Coba lagi beberapa menit lagi.']);
        try {
            $r = Instagram::reply($id, $msg);
            log_activity('tambah', 'instagram', 'Balas komentar Instagram');
            $this->json(['ok' => true, 'id' => $r['id'] ?? null]);
        } catch (Throwable $e) {
            $this->json(['ok' => false, 'error' => $e->getMessage()]);
        }
    }
}
