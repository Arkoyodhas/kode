<?php
$stamp = setting('tte_stamp_image');
$signerTitle = setting('tte_signer_title') ?: 'Kepala ' . setting('village_name');
$signerName = setting('tte_signer_name') ?: setting('kepala_desa_nama');
$isDone = $r['status'] === 'selesai';
?>
<div class="ap-page" data-testid="permohonan-detail-page">
  <header class="ap-head">
    <div>
      <a class="ap-back" href="<?= url('admin/permohonan') ?>" data-testid="permohonan-back"><i class="bi bi-chevron-left"></i> Permohonan</a>
      <h1 class="ap-title"><?= e($r['service_name']) ?></h1>
      <p class="ap-sub"><span class="font-monospace"><?= e($r['ticket']) ?></span> · <?= status_badge($r['status']) ?></p>
    </div>
    <?php if ($isDone): ?>
    <div class="d-flex gap-2 flex-wrap">
      <a class="btn btn-light" href="<?= url('admin/permohonan/cetak/' . $r['id']) ?>" target="_blank" data-testid="cetak-surat-btn"><i class="bi bi-printer me-1"></i>Cetak</a>
      <a class="btn btn-light" href="<?= url('admin/permohonan/cetak/' . $r['id'] . '?tte=1') ?>" target="_blank" data-testid="cetak-surat-tte-btn"><i class="bi bi-patch-check me-1"></i>Cetak + Cap TTE</a>
    </div>
    <?php endif; ?>
  </header>

  <?php if ($oneTime): ?>
  <div class="ap-callout" data-testid="letter-link-callout">
    <div class="ap-callout-ic"><i class="bi bi-link-45deg"></i></div>
    <div class="flex-grow-1 min-w-0">
      <strong>Link unduh pribadi untuk pemohon</strong>
      <p class="mb-2 small text-muted">Link ini hanya ditampilkan sekali. Berlaku 24 jam dan hanya bisa dibuka lewat tautan ini.</p>
      <div class="input-group input-group-sm">
        <input class="form-control font-monospace" readonly value="<?= e($oneTime['link']) ?>" id="letterLinkInput" data-testid="letter-link-input">
        <button class="btn btn-light" type="button" onclick="navigator.clipboard.writeText(document.getElementById('letterLinkInput').value);this.innerHTML='<i class=&quot;bi bi-check2&quot;></i> Tersalin'" data-testid="letter-link-copy"><i class="bi bi-clipboard"></i> Salin</button>
      </div>
    </div>
    <a class="btn btn-success" href="<?= e($oneTime['wa']) ?>" target="_blank" rel="noopener" data-testid="letter-wa-manual"><i class="bi bi-whatsapp me-1"></i>Kirim manual via WhatsApp</a>
  </div>
  <?php endif; ?>

  <div class="row g-4">
    <div class="col-lg-7">
      <section class="acard">
        <div class="acard-head"><h6 class="mb-0">Data Pemohon</h6></div>
        <div class="acard-body">
          <dl class="ap-dl">
            <dt>Nama</dt><dd><strong data-testid="permohonan-nama"><?= e($r['nama']) ?></strong></dd>
            <dt>NIK</dt><dd class="font-monospace"><?= e($r['nik']) ?></dd>
            <dt>WhatsApp</dt><dd><?= e($r['no_hp'] ?: '-') ?></dd>
            <dt>Alamat</dt><dd><?= e($r['alamat'] ?: '-') ?></dd>
            <dt>Keperluan</dt><dd><?= nl2br(e($r['keperluan'])) ?></dd>
            <dt>Diajukan</dt><dd><?= tgl_id($r['created_at'], true) ?></dd>
            <?php if ($r['letter_number']): ?><dt>Nomor Surat</dt><dd class="font-monospace"><?= e($r['letter_number']) ?></dd><?php endif; ?>
            <?php if ($r['attachment']): ?><dt>Lampiran</dt><dd><a href="<?= e(upload_url($r['attachment'])) ?>" target="_blank"><i class="bi bi-paperclip"></i> Lihat lampiran</a></dd><?php endif; ?>
          </dl>
        </div>
      </section>

      <?php if ($isDone && $r['delivery_mode'] === 'wa'): ?>
      <section class="acard mt-4" data-testid="letter-digital-card">
        <div class="acard-head"><h6 class="mb-0"><i class="bi bi-file-earmark-lock2 me-2"></i>Surat Digital</h6>
          <?php if ($r['tte_signed']): ?><span class="badge text-bg-success"><i class="bi bi-patch-check-fill me-1"></i>Cap TTE</span><?php endif; ?></div>
        <div class="acard-body">
          <?php if ($fileAvailable): ?>
          <div class="ap-file">
            <i class="bi bi-file-earmark-pdf"></i>
            <div class="flex-grow-1">
              <strong>File tersedia</strong>
              <div class="small text-muted">Terhapus otomatis <span data-testid="letter-expires"><?= tgl_id($r['letter_expires_at'], true) ?></span> · Diunduh <?= (int) $r['letter_downloads'] ?>×</div>
            </div>
          </div>
          <div class="d-flex flex-wrap gap-2 mt-3">
            <form method="post" action="<?= url('admin/permohonan/resend/' . $r['id']) ?>"><?= csrf_field() ?>
              <button class="btn btn-sm btn-primary" data-testid="letter-resend-btn"><i class="bi bi-whatsapp me-1"></i>Kirim ulang link</button></form>
            <form method="post" action="<?= url('admin/permohonan/hapus_file/' . $r['id']) ?>" data-confirm="Hapus file surat sekarang? Link unduh tidak akan berlaku lagi."><?= csrf_field() ?>
              <button class="btn btn-sm btn-outline-danger" data-testid="letter-delete-file-btn"><i class="bi bi-trash3 me-1"></i>Hapus file</button></form>
          </div>
          <p class="small text-muted mt-2 mb-0">Kirim ulang membuat link baru; link lama langsung tidak berlaku.</p>
          <?php else: ?>
          <div class="ap-file is-gone" data-testid="letter-file-gone"><i class="bi bi-hourglass-bottom"></i><div><strong>File sudah dihapus</strong><div class="small text-muted">Masa simpan 24 jam berakhir. Unggah ulang bila pemohon membutuhkannya.</div></div></div>
          <?php endif; ?>
          <a class="small d-inline-block mt-3" href="<?= e($verifyUrl) ?>" target="_blank" data-testid="letter-verify-link"><i class="bi bi-qr-code me-1"></i>Halaman verifikasi keaslian surat</a>
        </div>
      </section>
      <?php endif; ?>
    </div>

    <div class="col-lg-5">
      <section class="acard">
        <div class="acard-head"><h6 class="mb-0">Proses Permohonan</h6></div>
        <div class="acard-body">
          <form method="post" action="<?= url('admin/permohonan/status/' . $r['id']) ?>" enctype="multipart/form-data" id="letterForm" data-testid="permohonan-form">
            <?= csrf_field() ?>
            <input type="hidden" name="tte_applied" value="0" id="tteApplied">
            <label class="form-label">Status</label>
            <div class="ap-seg mb-3" role="radiogroup">
              <?php foreach (['baru' => 'Baru', 'diproses' => 'Diproses', 'selesai' => 'Selesai', 'ditolak' => 'Ditolak'] as $sv => $sl): ?>
              <label><input type="radio" name="status" value="<?= $sv ?>" <?= $r['status'] === $sv ? 'checked' : '' ?> data-testid="permohonan-status-<?= $sv ?>"><span><?= $sl ?></span></label>
              <?php endforeach; ?>
            </div>

            <div id="doneBox" class="ap-reveal" <?= $isDone ? '' : 'hidden' ?>>
              <label class="form-label">Saat selesai, surat diserahkan dengan cara</label>
              <div class="ap-choice mb-3">
                <label class="ap-choice-item"><input type="radio" name="delivery_mode" value="wa" <?= ($r['delivery_mode'] ?? '') === 'wa' ? 'checked' : '' ?> data-testid="delivery-mode-wa">
                  <span><i class="bi bi-whatsapp"></i><strong>Kirim file lewat WhatsApp</strong><small>Pemohon menerima link unduh pribadi, berlaku 24 jam</small></span></label>
                <label class="ap-choice-item"><input type="radio" name="delivery_mode" value="notif" <?= ($r['delivery_mode'] ?? '') !== 'wa' ? 'checked' : '' ?> data-testid="delivery-mode-notif">
                  <span><i class="bi bi-bell"></i><strong>Hanya notifikasi selesai</strong><small>Pemohon diberi tahu untuk mengambil di kantor desa</small></span></label>
              </div>

              <div id="waBox" class="ap-reveal" hidden>
                <label class="form-label" for="letterFile">File surat <span class="text-muted fw-normal">(PDF, JPG, PNG · maks 15 MB)</span></label>
                <input class="form-control mb-2" type="file" name="letter_file" id="letterFile" accept="application/pdf,image/jpeg,image/png" data-testid="letter-file-input">
                <div class="form-check form-switch mb-2">
                  <input class="form-check-input" type="checkbox" id="tteToggle" data-testid="tte-toggle">
                  <label class="form-check-label" for="tteToggle"><strong>Bubuhkan cap TTE</strong> + QR verifikasi</label>
                </div>
                <div id="tteBox" class="ap-reveal ap-tte" hidden>
                  <canvas id="ttePreview" width="1200" height="360" data-testid="tte-preview"></canvas>
                  <div class="row g-2 mt-1">
                    <div class="col-6"><label class="form-label small">Posisi</label>
                      <select class="form-select form-select-sm" id="ttePos" data-testid="tte-position">
                        <option value="right">Kanan bawah</option><option value="center">Tengah bawah</option><option value="left">Kiri bawah</option>
                      </select></div>
                    <div class="col-6"><label class="form-label small">Halaman</label>
                      <select class="form-select form-select-sm" id="ttePage" data-testid="tte-page">
                        <option value="last">Halaman terakhir</option><option value="first">Halaman pertama</option><option value="all">Semua halaman</option>
                      </select></div>
                  </div>
                  <p class="small text-muted mt-2 mb-0">Cap ditempel langsung ke file sebelum diunggah. File JPG/PNG otomatis diubah menjadi PDF.</p>
                </div>
              </div>
            </div>

            <label class="form-label mt-1">Nomor Surat</label>
            <input class="form-control mb-3" name="letter_number" value="<?= e($r['letter_number']) ?>" placeholder="Otomatis saat selesai jika kosong" data-testid="permohonan-letter-number">
            <label class="form-label">Catatan untuk pemohon</label>
            <textarea class="form-control mb-3" name="admin_note" rows="3" placeholder="Tampil saat warga cek status tiket" data-testid="permohonan-note"><?= e($r['admin_note']) ?></textarea>
            <button class="btn btn-primary w-100" id="letterSubmit" data-testid="permohonan-save"><i class="bi bi-check-lg me-1"></i>Simpan Perubahan</button>
          </form>
        </div>
      </section>

      <details class="acard ap-details mt-4" data-testid="tte-settings">
        <summary class="acard-head"><h6 class="mb-0"><i class="bi bi-patch-check me-2"></i>Pengaturan Cap TTE</h6><i class="bi bi-chevron-down"></i></summary>
        <div class="acard-body">
          <form method="post" action="<?= url('admin/permohonan/tte_settings') ?>" enctype="multipart/form-data">
            <?= csrf_field() ?><input type="hidden" name="back" value="<?= (int) $r['id'] ?>">
            <label class="form-label small">Jabatan penandatangan</label>
            <input class="form-control form-control-sm mb-2" name="tte_signer_title" value="<?= e(setting('tte_signer_title')) ?>" placeholder="<?= e('Kepala ' . setting('village_name')) ?>" data-testid="tte-signer-title">
            <label class="form-label small">Nama penandatangan</label>
            <input class="form-control form-control-sm mb-2" name="tte_signer_name" value="<?= e(setting('tte_signer_name')) ?>" placeholder="<?= e(setting('kepala_desa_nama')) ?>" data-testid="tte-signer-name">
            <label class="form-label small">Gambar cap / tanda tangan (PNG transparan, opsional)</label>
            <input class="form-control form-control-sm mb-2" type="file" name="tte_stamp_image" accept="image/png" data-testid="tte-stamp-input">
            <?php if ($stamp): ?><div class="d-flex align-items-center gap-2 mb-2"><img src="<?= e(upload_url($stamp)) ?>" alt="" style="height:48px"><label class="small"><input type="checkbox" name="remove_stamp"> Hapus, pakai cap bawaan</label></div><?php endif; ?>
            <button class="btn btn-sm btn-light w-100" data-testid="tte-settings-save">Simpan Pengaturan</button>
          </form>
        </div>
      </details>
    </div>
  </div>
</div>
<script>
window.LETTER_TTE = <?= json_encode([
    'verifyUrl' => $verifyUrl, 'code' => $verifyCode,
    'village' => strtoupper('Pemerintah ' . setting('village_name')),
    'region' => strtoupper(trim('Kab. ' . setting('kabupaten'))),
    'title' => $signerTitle, 'name' => $signerName,
    'stamp' => $stamp ? upload_url($stamp) : '',
    'number' => $r['letter_number'] ?: '',
], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES) ?>;
</script>
<script src="<?= asset('vendor/qrcode/qrcode.js') ?>"></script>
<script src="<?= asset('vendor/pdflib/pdf-lib.min.js') ?>" defer></script>
<script src="<?= asset('js/letter-tte.js') ?>" defer></script>
