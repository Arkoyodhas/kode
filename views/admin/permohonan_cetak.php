<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Cetak Surat - <?= e($r['ticket']) ?></title>
<style>
body{font-family:'Times New Roman',serif;font-size:13pt;max-width:800px;margin:30px auto;padding:0 30px;color:#000}
.kop{display:flex;align-items:center;gap:16px;border-bottom:4px double #000;padding-bottom:10px;margin-bottom:24px;text-align:center}
.kop img{height:80px}
.kop .teks{flex:1}
.kop h4,.kop h3{margin:0;text-transform:uppercase}
.kop small{font-size:10pt}
.isi{white-space:pre-wrap;line-height:1.7;text-align:justify}
.ttd{margin-top:50px;width:280px;margin-left:auto;text-align:center}
.ttd .nama{margin-top:80px;font-weight:bold;text-decoration:underline}
.no-print{margin:16px 0}
.tte{margin-top:40px;margin-left:auto;width:430px;display:flex;gap:12px;align-items:center;border:1px solid #1f3a93;border-radius:8px;padding:10px;font-family:Arial,sans-serif;font-size:9.5pt;color:#111}
.tte img{display:block}.tte .stamp{height:92px}.tte b{font-size:11pt}.tte small{color:#444}
@media print{.no-print{display:none}}
</style>
</head>
<body>
<div class="no-print"><button onclick="window.print()">🖨️ Cetak / Simpan sebagai PDF</button></div>
<div class="kop">
  <?php if (setting('logo')): ?><img src="<?= e(upload_url(setting('logo'))) ?>" alt="Logo"><?php endif; ?>
  <div class="teks">
    <h4>PEMERINTAH <?= e(strtoupper(setting('kabupaten'))) ?></h4>
    <h4><?= e(strtoupper(setting('kecamatan'))) ?></h4>
    <h3><?= e(strtoupper(setting('village_name'))) ?></h3>
    <small><?= e(setting('address')) ?> · Telp: <?= e(setting('phone')) ?> · Email: <?= e(setting('email')) ?></small>
  </div>
</div>
<div class="isi"><?= nl2br(e($isi)) ?></div>
<?php if (!empty($tte)): ?>
<div class="tte" data-testid="cetak-tte">
  <?php if (setting('tte_stamp_image')): ?><img class="stamp" src="<?= e(upload_url(setting('tte_stamp_image'))) ?>" alt="Cap"><?php endif; ?>
  <div id="tteQr"></div>
  <div>Ditandatangani secara elektronik oleh:<br><b><?= e(setting('tte_signer_title') ?: 'Kepala ' . setting('village_name')) ?></b><br><b><?= e(setting('tte_signer_name') ?: setting('kepala_desa_nama')) ?></b><br><small>Kode verifikasi: <?= e($r['verify_code'] ?? '') ?><br>Pindai QR untuk cek keaslian</small></div>
</div>
<script src="<?= asset('vendor/qrcode/qrcode.js') ?>"></script>
<script>(function(){var q=qrcode(0,'M');q.addData(<?= json_encode($verifyUrl) ?>);q.make();document.getElementById('tteQr').innerHTML=q.createImgTag(3,4);})();</script>
<?php else: ?>
<div class="ttd">
  Kepala <?= e(setting('village_name')) ?>,
  <div class="nama"><?= e(setting('kepala_desa_nama')) ?></div>
</div>
<?php endif; ?>
</body>
</html>
