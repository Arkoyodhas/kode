<?php

/** Instagram Graph API (Facebook Login, Business account). Token hanya di server. */
class Instagram {
    public const API = 'https://graph.facebook.com/v27.0';

    public static function configured(): bool {
        return trim(setting('ig_access_token')) !== '' && preg_match('/^\d{5,}$/', trim(setting('ig_user_id'))) === 1;
    }

    public static function igId(): string { return trim(setting('ig_user_id')); }

    public static function ensureSchema(): void {
        static $done = false;
        if ($done) return;
        $done = true;
        if (Cache::get('schema:instagram') === true) return;
        try {
            db_exec("CREATE TABLE IF NOT EXISTS `instagram_posts` (
                `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
                `news_id` INT UNSIGNED NULL,
                `media_type` VARCHAR(10) NOT NULL DEFAULT 'IMAGE',
                `media_path` VARCHAR(255) NULL,
                `caption` TEXT NULL,
                `container_id` VARCHAR(40) NULL,
                `media_id` VARCHAR(40) NULL,
                `permalink` VARCHAR(255) NULL,
                `status` VARCHAR(12) NOT NULL DEFAULT 'pending',
                `error` VARCHAR(500) NULL,
                `source` VARCHAR(10) NOT NULL DEFAULT 'manual',
                `created_by` INT UNSIGNED NULL,
                `created_at` DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
                `updated_at` DATETIME NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
                PRIMARY KEY (`id`), KEY `idx_ig_news` (`news_id`), KEY `idx_ig_status` (`status`)
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci");
            Cache::put('schema:instagram', true, 86400);
        } catch (Throwable $e) {
            error_log('Skema Instagram: ' . $e->getMessage());
        }
    }

    /** @throws RuntimeException dengan pesan aman (tanpa token). */
    public static function request(string $method, string $path, array $params = []): array {
        if (!self::configured()) throw new RuntimeException('Akun Instagram belum dihubungkan. Isi Access Token & Instagram Business ID di tab Koneksi.');
        $url = self::API . '/' . ltrim($path, '/');
        $headers = ['Accept: application/json', 'Authorization: Bearer ' . trim(setting('ig_access_token'))];
        $ch = curl_init();
        if ($method === 'GET') {
            if ($params) $url .= '?' . http_build_query($params, '', '&', PHP_QUERY_RFC3986);
        } else {
            curl_setopt($ch, CURLOPT_POSTFIELDS, http_build_query($params, '', '&', PHP_QUERY_RFC3986));
            $headers[] = 'Content-Type: application/x-www-form-urlencoded';
        }
        curl_setopt_array($ch, [
            CURLOPT_URL => $url, CURLOPT_CUSTOMREQUEST => $method, CURLOPT_HTTPHEADER => $headers,
            CURLOPT_RETURNTRANSFER => true, CURLOPT_CONNECTTIMEOUT => 10, CURLOPT_TIMEOUT => 45,
            CURLOPT_FOLLOWLOCATION => false, CURLOPT_SSL_VERIFYPEER => true, CURLOPT_SSL_VERIFYHOST => 2,
        ]);
        $body = curl_exec($ch);
        $errNo = curl_errno($ch);
        $http = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
        curl_close($ch);
        if ($errNo !== 0 || $body === false) throw new RuntimeException('Tidak dapat terhubung ke Instagram. Periksa koneksi server.');
        $json = json_decode((string) $body, true);
        if (!is_array($json)) throw new RuntimeException('Instagram mengirim respons tidak dikenal (HTTP ' . $http . ').');
        if ($http >= 400 || isset($json['error'])) {
            $msg = (string) ($json['error']['error_user_msg'] ?? $json['error']['message'] ?? ('HTTP ' . $http));
            $code = (int) ($json['error']['code'] ?? 0);
            if ($code === 190) $msg = 'Access Token tidak valid atau kedaluwarsa. Buat token baru lalu simpan di tab Koneksi.';
            throw new RuntimeException('Instagram: ' . mb_substr($msg, 0, 300));
        }
        return $json;
    }

    public static function account(): array {
        return self::request('GET', self::igId(), ['fields' => 'id,username,name,profile_picture_url,followers_count,follows_count,media_count,biography']);
    }

    public static function accountInsights(int $days = 28): array {
        $res = self::request('GET', self::igId() . '/insights', [
            'metric' => 'views,reach,accounts_engaged,total_interactions,likes,comments,saves,shares',
            'period' => 'day', 'metric_type' => 'total_value',
            'since' => time() - $days * 86400, 'until' => time(),
        ]);
        $out = [];
        foreach ($res['data'] ?? [] as $m) $out[$m['name']] = (int) ($m['total_value']['value'] ?? 0);
        return $out;
    }

    public static function media(int $limit = 12): array {
        $res = self::request('GET', self::igId() . '/media', [
            'fields' => 'id,caption,media_type,media_url,thumbnail_url,permalink,timestamp,like_count,comments_count', 'limit' => $limit,
        ]);
        return $res['data'] ?? [];
    }

    public static function mediaInsights(string $mediaId): array {
        $res = self::request('GET', $mediaId . '/insights', ['metric' => 'views,reach,likes,comments,saved,shares,total_interactions']);
        $out = [];
        foreach ($res['data'] ?? [] as $m) $out[$m['name']] = (int) ($m['values'][0]['value'] ?? $m['total_value']['value'] ?? 0);
        return $out;
    }

    public static function comments(string $mediaId): array {
        $res = self::request('GET', $mediaId . '/comments', ['fields' => 'id,text,username,timestamp,replies{id,text,username,timestamp}', 'limit' => 50]);
        return $res['data'] ?? [];
    }

    public static function reply(string $commentId, string $message): array {
        return self::request('POST', $commentId . '/replies', ['message' => $message]);
    }

    /** JPEG dengan rasio yang diterima Instagram (4:5 s.d. 1.91:1), disimpan di uploads/instagram. */
    public static function prepareImage(string $relPath): string {
        $src = BASE_PATH . '/uploads/' . ltrim($relPath, '/');
        if (!is_file($src)) throw new RuntimeException('File gambar tidak ditemukan.');
        $info = @getimagesize($src);
        if (!$info) throw new RuntimeException('Gambar tidak dapat dibaca.');
        $img = match ($info[2]) {
            IMAGETYPE_JPEG => @imagecreatefromjpeg($src),
            IMAGETYPE_PNG => @imagecreatefrompng($src),
            IMAGETYPE_WEBP => function_exists('imagecreatefromwebp') ? @imagecreatefromwebp($src) : false,
            IMAGETYPE_GIF => @imagecreatefromgif($src),
            default => false,
        };
        if (!$img) throw new RuntimeException('Format gambar tidak didukung untuk Instagram.');
        [$w, $h] = [imagesx($img), imagesy($img)];
        $ratio = $w / max(1, $h);
        [$cw, $ch, $cx, $cy] = [$w, $h, 0, 0];
        if ($ratio > 1.91) { $cw = (int) round($h * 1.91); $cx = (int) (($w - $cw) / 2); }
        elseif ($ratio < 0.8) { $ch = (int) round($w / 0.8); $cy = (int) (($h - $ch) / 2); }
        $tw = min(1440, $cw); $th = (int) round($ch * ($tw / $cw));
        $out = imagecreatetruecolor($tw, $th);
        imagefill($out, 0, 0, imagecolorallocate($out, 255, 255, 255));
        imagecopyresampled($out, $img, 0, 0, $cx, $cy, $tw, $th, $cw, $ch);
        $dir = BASE_PATH . '/uploads/instagram';
        if (!is_dir($dir)) @mkdir($dir, 0755, true);
        $name = 'instagram/' . bin2hex(random_bytes(10)) . '.jpg';
        imagejpeg($out, BASE_PATH . '/uploads/' . $name, 90);
        imagedestroy($img); imagedestroy($out);
        return $name;
    }

    public static function newsCaption(array $n): string {
        $tpl = setting('ig_caption_template') ?: "{judul}\n\n{ringkasan}\n\nBaca selengkapnya di website: {link}\n\n#{desa}";
        $sum = $n['excerpt'] ?: excerpt((string) ($n['content'] ?? ''), 300);
        return mb_substr(strtr($tpl, [
            '{judul}' => $n['title'], '{ringkasan}' => html_entity_decode(strip_tags((string) $sum), ENT_QUOTES | ENT_HTML5, 'UTF-8'),
            '{link}' => url('berita/' . $n['slug']), '{desa}' => preg_replace('/\s+/', '', (string) setting('village_name')),
        ]), 0, 2200);
    }

    /** Buat container & langsung publikasikan foto. Reels diselesaikan lewat check(). */
    public static function createPost(string $type, string $mediaPath, string $caption, ?int $newsId = null, string $source = 'manual'): array {
        self::ensureSchema();
        $id = db_insert('instagram_posts', [
            'news_id' => $newsId, 'media_type' => $type, 'media_path' => $mediaPath, 'caption' => $caption,
            'status' => 'pending', 'source' => $source, 'created_by' => (int) (auth_user()['id'] ?? 0) ?: null,
            'created_at' => date('Y-m-d H:i:s'),
        ]);
        try {
            $params = $type === 'REELS'
                ? ['media_type' => 'REELS', 'video_url' => upload_url($mediaPath), 'caption' => $caption, 'share_to_feed' => 'true']
                : ['image_url' => upload_url($mediaPath), 'caption' => $caption];
            $c = self::request('POST', self::igId() . '/media', $params);
            db_update('instagram_posts', ['container_id' => (string) $c['id'], 'status' => 'processing'], 'id = ?', [$id]);
            return self::check($id);
        } catch (Throwable $e) {
            db_update('instagram_posts', ['status' => 'error', 'error' => mb_substr($e->getMessage(), 0, 500)], 'id = ?', [$id]);
            return db_row("SELECT * FROM instagram_posts WHERE id = ?", [$id]);
        }
    }

    /** Cek status container; publikasikan saat FINISHED. Aman dipanggil berulang. */
    public static function check(int $postId): array {
        $p = db_row("SELECT * FROM instagram_posts WHERE id = ?", [$postId]);
        if (!$p || $p['status'] !== 'processing' || !$p['container_id']) return $p ?: [];
        try {
            $st = self::request('GET', (string) $p['container_id'], ['fields' => 'status_code']);
            $code = (string) ($st['status_code'] ?? '');
            if ($code === 'ERROR' || $code === 'EXPIRED') throw new RuntimeException('Instagram gagal memproses media (' . $code . '). Pastikan format & ukuran sesuai.');
            if ($code === 'FINISHED' || ($p['media_type'] === 'IMAGE' && $code === '')) {
                $pub = self::request('POST', self::igId() . '/media_publish', ['creation_id' => $p['container_id']]);
                $mediaId = (string) $pub['id'];
                $link = null;
                try { $link = self::request('GET', $mediaId, ['fields' => 'permalink'])['permalink'] ?? null; } catch (Throwable $e) { $link = null; }
                db_update('instagram_posts', ['status' => 'published', 'media_id' => $mediaId, 'permalink' => $link, 'error' => null], 'id = ?', [$postId]);
                Cache::forget('ig:dash');
            }
        } catch (Throwable $e) {
            db_update('instagram_posts', ['status' => 'error', 'error' => mb_substr($e->getMessage(), 0, 500)], 'id = ?', [$postId]);
        }
        return db_row("SELECT * FROM instagram_posts WHERE id = ?", [$postId]);
    }

    public static function postNews(array $n, string $source = 'manual'): array {
        if (empty($n['thumbnail'])) return ['status' => 'error', 'error' => 'Berita belum memiliki gambar utama (thumbnail). Instagram memerlukan foto.'];
        try {
            $jpg = self::prepareImage((string) $n['thumbnail']);
        } catch (Throwable $e) {
            return ['status' => 'error', 'error' => $e->getMessage()];
        }
        return self::createPost('IMAGE', $jpg, self::newsCaption($n), (int) $n['id'], $source);
    }

    /** Dipanggil setelah berita disimpan: unggah otomatis bila aktif & belum pernah terkirim. */
    public static function autoPostNews(int $newsId): ?array {
        if (setting('ig_autopost') !== '1' || !self::configured()) return null;
        self::ensureSchema();
        $n = db_row("SELECT * FROM news WHERE id = ? AND deleted_at IS NULL", [$newsId]);
        if (!$n || $n['status'] !== 'published' || empty($n['published_at']) || strtotime((string) $n['published_at']) > time()) return null;
        if (db_val("SELECT id FROM instagram_posts WHERE news_id = ? AND status IN ('processing','published') LIMIT 1", [$newsId])) return null;
        return self::postNews($n, 'auto');
    }
}
