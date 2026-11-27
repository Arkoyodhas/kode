<?php

/** Penyerahan surat digital: file pribadi 24 jam, link unduh rahasia via WA, kode verifikasi TTE. */
class LetterDelivery {
    public const TTL_HOURS = 24;
    public const MAX_BYTES = 15728640;
    private const MIMES = ['application/pdf' => 'pdf', 'image/jpeg' => 'jpg', 'image/png' => 'png'];

    public static function ensureSchema(): void {
        static $done = false;
        if ($done) return;
        $done = true;
        if (Cache::get('schema:letter_delivery') === true) return;
        try {
            $cols = array_column(db_all("SELECT COLUMN_NAME FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'service_requests'"), 'COLUMN_NAME');
            $add = [
                'delivery_mode' => "ADD COLUMN `delivery_mode` VARCHAR(10) NULL",
                'letter_file' => "ADD COLUMN `letter_file` VARCHAR(255) NULL",
                'letter_mime' => "ADD COLUMN `letter_mime` VARCHAR(40) NULL",
                'letter_token_hash' => "ADD COLUMN `letter_token_hash` CHAR(64) NULL",
                'letter_expires_at' => "ADD COLUMN `letter_expires_at` DATETIME NULL",
                'letter_downloads' => "ADD COLUMN `letter_downloads` INT NOT NULL DEFAULT 0",
                'letter_sent_at' => "ADD COLUMN `letter_sent_at` DATETIME NULL",
                'verify_code' => "ADD COLUMN `verify_code` VARCHAR(24) NULL",
                'tte_signed' => "ADD COLUMN `tte_signed` TINYINT(1) NOT NULL DEFAULT 0",
            ];
            $missing = array_diff_key($add, array_flip($cols));
            if ($missing) db_exec("ALTER TABLE `service_requests` " . implode(', ', $missing));
            $idx = (bool) db_val("SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME='service_requests' AND INDEX_NAME='idx_letter_token' LIMIT 1");
            if (!$idx) db_exec("ALTER TABLE `service_requests` ADD INDEX `idx_letter_token` (`letter_token_hash`), ADD INDEX `idx_verify_code` (`verify_code`)");
            Cache::put('schema:letter_delivery', true, 86400);
        } catch (Throwable $e) {
            error_log('Skema surat digital: ' . $e->getMessage());
        }
    }

    public static function dir(): string {
        $dir = BASE_PATH . '/storage/letters';
        if (!is_dir($dir)) @mkdir($dir, 0755, true);
        if (!is_file($dir . '/.htaccess')) @file_put_contents($dir . '/.htaccess', "Require all denied\nDeny from all\n");
        if (!is_file($dir . '/index.html')) @file_put_contents($dir . '/index.html', '');
        return $dir;
    }

    /** Simpan file surat ke folder privat. Return [name, mime] atau ['error'=>...]. */
    public static function store(array $file): array {
        if (($file['error'] ?? UPLOAD_ERR_NO_FILE) !== UPLOAD_ERR_OK || empty($file['tmp_name']) || !is_uploaded_file($file['tmp_name'])) {
            return ['error' => 'File surat gagal diunggah. Coba lagi.'];
        }
        if ((int) $file['size'] > self::MAX_BYTES) return ['error' => 'Ukuran file surat maksimal 15 MB.'];
        $head = (string) file_get_contents($file['tmp_name'], false, null, 0, 8);
        $mime = match (true) {
            str_starts_with($head, '%PDF-') => 'application/pdf',
            str_starts_with($head, "\xFF\xD8\xFF") => 'image/jpeg',
            str_starts_with($head, "\x89PNG") => 'image/png',
            default => '',
        };
        if (!isset(self::MIMES[$mime])) return ['error' => 'Format surat harus PDF, JPG, atau PNG.'];
        $name = bin2hex(random_bytes(20)) . '.' . self::MIMES[$mime];
        if (!move_uploaded_file($file['tmp_name'], self::dir() . '/' . $name)) return ['error' => 'Gagal menyimpan file surat. Periksa izin folder storage.'];
        @chmod(self::dir() . '/' . $name, 0640);
        return ['name' => $name, 'mime' => $mime];
    }

    public static function newToken(): string { return bin2hex(random_bytes(24)); }
    public static function hash(string $token): string { return hash('sha256', $token); }
    public static function link(string $token): string { return url('layanan/unduh/' . $token); }

    public static function verifyCode(array $r): string {
        if (!empty($r['verify_code'])) return (string) $r['verify_code'];
        $code = strtoupper(substr(bin2hex(random_bytes(8)), 0, 12));
        db_update('service_requests', ['verify_code' => $code], 'id = ?', [(int) $r['id']]);
        return $code;
    }

    public static function verifyUrl(string $code): string { return url('layanan/verifikasi/' . $code); }

    public static function findByToken(string $token): ?array {
        if (!preg_match('/^[a-f0-9]{48}$/', $token)) return null;
        $row = db_row("SELECT r.*, s.name AS service_name FROM service_requests r JOIN services s ON s.id=r.service_id
            WHERE r.letter_token_hash = ? AND r.deleted_at IS NULL LIMIT 1", [self::hash($token)]);
        return $row ?: null;
    }

    public static function isAvailable(array $r): bool {
        return !empty($r['letter_file']) && !empty($r['letter_expires_at'])
            && strtotime((string) $r['letter_expires_at']) > time()
            && is_file(self::dir() . '/' . basename((string) $r['letter_file']));
    }

    public static function removeFile(array $r): void {
        if (!empty($r['letter_file'])) @unlink(self::dir() . '/' . basename((string) $r['letter_file']));
        db_update('service_requests', ['letter_file' => null, 'letter_mime' => null], 'id = ?', [(int) $r['id']]);
    }

    /** Hapus file yang sudah lewat 24 jam (dijalankan berkala & ringan). */
    public static function cleanup(bool $force = false): int {
        if (!$force && Cache::get('letters:cleanup') === true) return 0;
        Cache::put('letters:cleanup', true, 300);
        self::ensureSchema();
        $n = 0;
        try {
            foreach (db_all("SELECT id, letter_file FROM service_requests WHERE letter_file IS NOT NULL AND letter_expires_at IS NOT NULL AND letter_expires_at <= NOW()") as $r) {
                self::removeFile($r);
                $n++;
            }
            $known = array_flip(array_map('basename', array_column(db_all("SELECT letter_file FROM service_requests WHERE letter_file IS NOT NULL"), 'letter_file')));
            foreach (glob(self::dir() . '/*.{pdf,jpg,png}', GLOB_BRACE) ?: [] as $f) {
                if (!isset($known[basename($f)]) && filemtime($f) < time() - self::TTL_HOURS * 3600) { @unlink($f); $n++; }
            }
        } catch (Throwable $e) {
            error_log('Cleanup surat: ' . $e->getMessage());
        }
        return $n;
    }

    public static function waMessage(array $r, string $link): string {
        $exp = tgl_id(date('Y-m-d', strtotime((string) $r['letter_expires_at'])), false) . ' pukul ' . date('H:i', strtotime((string) $r['letter_expires_at']));
        return "Halo {$r['nama']}, surat Anda sudah selesai ✅\n\nLayanan: *{$r['service_name']}*\nTiket: *{$r['ticket']}*\nNomor Surat: " . ($r['letter_number'] ?: '-')
            . "\n\nUnduh surat Anda melalui tautan pribadi berikut:\n{$link}\n\n⏳ Tautan & file berlaku sampai {$exp} (24 jam), setelah itu otomatis dihapus.\n🔒 Jangan bagikan tautan ini kepada orang lain."
            . (!empty($r['admin_note']) ? "\n\nCatatan: {$r['admin_note']}" : '')
            . "\n\n- Pemerintah " . setting('village_name');
    }

    public static function waMeLink(string $phone, string $message): string {
        return 'https://wa.me/' . Fonnte::normalize($phone) . '?text=' . rawurlencode($message);
    }
}
