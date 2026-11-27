<?php

class PermohonanController extends Controller {

    public array $actions = ['index', 'detail', 'status', 'cetak', 'export', 'delete', 'resend', 'hapus_file', 'tte_settings'];

    public function __construct() {
        Auth::requirePermission('kelola_layanan');
        LetterDelivery::ensureSchema();
        LetterDelivery::cleanup();
    }

    public function index(): void {
        $where = ['r.deleted_at IS NULL']; $params = [];
        $q = trim($_GET['q'] ?? '');
        if ($q !== '') { $where[] = "(r.ticket LIKE ? OR r.nama LIKE ? OR r.nik LIKE ?)"; array_push($params, "%$q%", "%$q%", "%$q%"); }
        if (!empty($_GET['status'])) { $where[] = "r.status = ?"; $params[] = $_GET['status']; }
        $sql = "SELECT r.*, s.name AS service_name FROM service_requests r JOIN services s ON s.id=r.service_id
            WHERE " . implode(' AND ', $where) . " ORDER BY r.id DESC";
        $pg = paginate($sql, $params, 20);
        $this->adminView('permohonan_list', ['pageTitle' => 'Permohonan Layanan', 'pg' => $pg]);
    }

    private function find($id): ?array {
        $r = db_row("SELECT r.*, s.name AS service_name, s.template FROM service_requests r
            JOIN services s ON s.id=r.service_id WHERE r.id = ? AND r.deleted_at IS NULL", [(int) $id]);
        return $r ?: null;
    }

    public function detail($id = null): void {
        $r = $this->find($id);
        if (!$r) redirect('admin/permohonan');
        $code = LetterDelivery::verifyCode($r);
        $oneTime = $_SESSION['letter_link_' . $r['id']] ?? null;
        unset($_SESSION['letter_link_' . $r['id']]);
        $this->adminView('permohonan_detail', [
            'pageTitle' => 'Detail Permohonan ' . $r['ticket'], 'r' => $r,
            'verifyUrl' => LetterDelivery::verifyUrl($code), 'verifyCode' => $code,
            'fileAvailable' => LetterDelivery::isAvailable($r), 'oneTime' => $oneTime,
        ]);
    }

    public function status($id = null): void {
        verify_csrf();
        $r = $this->find($id);
        if (!$r) redirect('admin/permohonan');
        $back = 'admin/permohonan/detail/' . $r['id'];
        $status = in_array($_POST['status'] ?? '', ['baru', 'diproses', 'selesai', 'ditolak'], true) ? $_POST['status'] : $r['status'];
        $mode = ($_POST['delivery_mode'] ?? 'notif') === 'wa' ? 'wa' : 'notif';
        $hasUpload = !empty($_FILES['letter_file']['name']);
        $data = [
            'status' => $status,
            'admin_note' => mb_substr(trim($_POST['admin_note'] ?? ''), 0, 1000) ?: null,
            'letter_number' => trim($_POST['letter_number'] ?? '') ?: null,
            'processed_by' => auth_user()['id'],
            'updated_at' => date('Y-m-d H:i:s'),
        ];
        if ($status === 'selesai') $data['delivery_mode'] = $mode;
        if ($status === 'selesai' && $mode === 'wa' && !$hasUpload && !LetterDelivery::isAvailable($r)) {
            flash('danger', 'Pilih file surat (PDF/JPG/PNG) untuk dikirim lewat WhatsApp.');
            redirect($back);
        }
        if ($status === 'selesai' && $mode === 'wa' && !$r['no_hp']) {
            flash('danger', 'Pemohon tidak mencantumkan nomor WhatsApp. Pilih "Hanya notifikasi selesai" atau hubungi pemohon.');
            redirect($back);
        }
        if ($status === 'selesai' && !$data['letter_number']) {
            $count = (int) db_val("SELECT COUNT(*) FROM service_requests WHERE letter_number IS NOT NULL AND YEAR(updated_at) = YEAR(NOW())") + 1;
            $data['letter_number'] = sprintf('%03d/DS/%s/%d', $count, date('m'), date('Y'));
        }

        $token = null;
        if ($status === 'selesai' && $mode === 'wa' && $hasUpload) {
            $saved = LetterDelivery::store($_FILES['letter_file']);
            if (isset($saved['error'])) { flash('danger', $saved['error']); redirect($back); }
            if (!empty($r['letter_file'])) @unlink(LetterDelivery::dir() . '/' . basename((string) $r['letter_file']));
            $token = LetterDelivery::newToken();
            $data += [
                'letter_file' => $saved['name'], 'letter_mime' => $saved['mime'],
                'letter_token_hash' => LetterDelivery::hash($token),
                'letter_expires_at' => date('Y-m-d H:i:s', time() + LetterDelivery::TTL_HOURS * 3600),
                'letter_downloads' => 0, 'letter_sent_at' => date('Y-m-d H:i:s'),
                'tte_signed' => ($_POST['tte_applied'] ?? '') === '1' ? 1 : 0,
            ];
        }
        if (!$token && $status === 'selesai' && $mode === 'wa' && $r['status'] !== 'selesai' && LetterDelivery::isAvailable($r)) {
            $token = LetterDelivery::newToken();
            $data += ['letter_token_hash' => LetterDelivery::hash($token), 'letter_sent_at' => date('Y-m-d H:i:s')];
        }
        db_update('service_requests', $data, 'id = ?', [$r['id']]);
        $fresh = $this->find($r['id']);

        if ($token) {
            $this->deliver($fresh, $token);
        } elseif ($status !== $r['status'] && $r['no_hp']) {
            $statusLabel = ['baru' => 'Baru', 'diproses' => 'Sedang Diproses', 'selesai' => 'Selesai ✅', 'ditolak' => 'Ditolak'][$status] ?? $status;
            $extra = $status === 'selesai' ? "\nNomor Surat: " . ($data['letter_number'] ?: '-') . "\nSilakan ambil surat di kantor desa dengan membawa KTP." : '';
            if ($data['admin_note']) $extra .= "\nCatatan: {$data['admin_note']}";
            Fonnte::notify($r['no_hp'], "Halo {$r['nama']}, status permohonan Anda diperbarui. 📋\n\nTiket: *{$r['ticket']}*\nStatus: *{$statusLabel}*{$extra}\n\n- Pemerintah " . setting('village_name'), '', 'surat');
            flash('success', 'Status permohonan diperbarui' . (Fonnte::enabled() ? ' dan notifikasi WhatsApp dikirim ke pemohon.' : '.'));
        } else {
            flash('success', 'Status permohonan diperbarui.');
        }
        log_activity('edit', 'layanan', "Update status permohonan {$r['ticket']} menjadi $status" . ($token ? ' + kirim file surat via WA' : ''));
        redirect($back);
    }

    /** Kirim link unduh ke WA pemohon; simpan link sekali tampil untuk admin. */
    private function deliver(array $r, string $token): void {
        $link = LetterDelivery::link($token);
        $msg = LetterDelivery::waMessage($r, $link);
        $_SESSION['letter_link_' . $r['id']] = ['link' => $link, 'wa' => LetterDelivery::waMeLink((string) $r['no_hp'], $msg)];
        if (Fonnte::enabled()) {
            $res = Fonnte::send((string) $r['no_hp'], $msg);
            log_activity('wa', 'notifikasi', 'Kirim link surat ' . $r['ticket'] . ': ' . ($res['ok'] ? 'terkirim' : 'gagal - ' . $res['error']));
            if ($res['ok']) { flash('success', 'Surat tersimpan & link unduh otomatis terkirim ke WhatsApp pemohon.'); return; }
            flash('warning', 'Surat tersimpan, tetapi WhatsApp otomatis gagal: ' . e((string) $res['error']) . '. Gunakan tombol "Kirim manual via WhatsApp".');
            return;
        }
        flash('warning', 'Surat tersimpan. WhatsApp otomatis (Fonnte) belum aktif — gunakan tombol "Kirim manual via WhatsApp" di bawah.');
    }

    public function resend($id = null): void {
        verify_csrf();
        $r = $this->find($id);
        if (!$r) redirect('admin/permohonan');
        if (!LetterDelivery::isAvailable($r)) { flash('danger', 'File surat sudah tidak tersedia (lewat 24 jam / dihapus). Unggah ulang file surat.'); redirect('admin/permohonan/detail/' . $r['id']); }
        $token = LetterDelivery::newToken();
        db_update('service_requests', ['letter_token_hash' => LetterDelivery::hash($token), 'letter_sent_at' => date('Y-m-d H:i:s')], 'id = ?', [$r['id']]);
        $this->deliver($r, $token);
        log_activity('wa', 'layanan', "Kirim ulang link surat {$r['ticket']} (link lama tidak berlaku)");
        redirect('admin/permohonan/detail/' . $r['id']);
    }

    public function hapus_file($id = null): void {
        verify_csrf();
        $r = $this->find($id);
        if ($r) {
            LetterDelivery::removeFile($r);
            log_activity('hapus', 'layanan', "Hapus file surat digital {$r['ticket']}");
            flash('success', 'File surat dihapus. Link unduh tidak berlaku lagi.');
        }
        redirect('admin/permohonan/detail/' . (int) $id);
    }

    public function tte_settings(): void {
        verify_csrf();
        set_setting('tte_signer_name', mb_substr(trim((string) ($_POST['tte_signer_name'] ?? '')), 0, 120));
        set_setting('tte_signer_title', mb_substr(trim((string) ($_POST['tte_signer_title'] ?? '')), 0, 120));
        if (!empty($_FILES['tte_stamp_image']['name'])) {
            $res = Upload::logo($_FILES['tte_stamp_image'], 'branding');
            if (is_array($res)) { flash('danger', $res['error']); redirect('admin/permohonan/detail/' . (int) ($_POST['back'] ?? 0)); }
            $old = setting('tte_stamp_image');
            set_setting('tte_stamp_image', $res);
            if ($old && $old !== $res) Upload::delete($old);
        }
        if (isset($_POST['remove_stamp']) && setting('tte_stamp_image')) {
            Upload::delete(setting('tte_stamp_image'));
            set_setting('tte_stamp_image', '');
        }
        log_activity('edit', 'layanan', 'Ubah pengaturan cap TTE');
        flash('success', 'Pengaturan cap TTE disimpan.');
        redirect('admin/permohonan/detail/' . (int) ($_POST['back'] ?? 0));
    }

    public function cetak($id = null): void {
        $r = db_row("SELECT r.*, s.name AS service_name, s.template FROM service_requests r
            JOIN services s ON s.id=r.service_id WHERE r.id = ?", [(int) $id]);
        if (!$r) redirect('admin/permohonan');
        $r['verify_code'] = LetterDelivery::verifyCode($r);
        $template = $r['template'] ?: "SURAT KETERANGAN\n\nYang bertanda tangan di bawah ini Kepala Desa, menerangkan bahwa:\n\nNama : {nama}\nNIK : {nik}\nAlamat : {alamat}\n\nSurat ini dibuat untuk keperluan: {keperluan}.\n\nNomor Surat: {nomor_surat}\nTanggal: {tanggal}";
        $isi = strtr($template, [
            '{nama}' => $r['nama'], '{nik}' => $r['nik'], '{alamat}' => $r['alamat'] ?: '-',
            '{keperluan}' => $r['keperluan'] ?: '-', '{nomor_surat}' => $r['letter_number'] ?: '.../DS/.../' . date('Y'),
            '{tanggal}' => tgl_id(date('Y-m-d')),
        ]);
        $this->raw('admin/permohonan_cetak', [
            'r' => $r, 'isi' => $isi, 'pageTitle' => 'Cetak Surat',
            'tte' => ($_GET['tte'] ?? '') === '1', 'verifyUrl' => LetterDelivery::verifyUrl($r['verify_code']),
        ]);
    }

    public function export(): void {
        $rows = db_all("SELECT r.ticket, s.name, r.nik, r.nama, r.no_hp, r.keperluan, r.status, r.letter_number, r.created_at
            FROM service_requests r JOIN services s ON s.id=r.service_id WHERE r.deleted_at IS NULL ORDER BY r.id DESC");
        log_activity('export', 'layanan', 'Export laporan permohonan layanan');
        XLSXWriter::download('laporan-layanan-' . date('Ymd') . '.xlsx',
            ['TIKET', 'LAYANAN', 'NIK', 'NAMA', 'NO HP', 'KEPERLUAN', 'STATUS', 'NO SURAT', 'TANGGAL'],
            array_map('array_values', $rows));
    }

    public function delete($id = null): void {
        verify_csrf();
        $r = db_row("SELECT id, letter_file FROM service_requests WHERE id = ?", [(int) $id]);
        if ($r) LetterDelivery::removeFile($r);
        db_update('service_requests', ['deleted_at' => date('Y-m-d H:i:s')], 'id = ?', [(int) $id]);
        flash('success', 'Permohonan dihapus.');
        redirect('admin/permohonan');
    }
}
