/* Cap TTE visual + QR verifikasi, ditempel ke PDF di browser (pdf-lib). */
(function () {
  'use strict';
  var cfg = window.LETTER_TTE || {};
  var form = document.getElementById('letterForm');
  if (!form) return;
  var doneBox = document.getElementById('doneBox'), waBox = document.getElementById('waBox'),
      tteBox = document.getElementById('tteBox'), tteToggle = document.getElementById('tteToggle'),
      fileInput = document.getElementById('letterFile'), canvas = document.getElementById('ttePreview'),
      submit = document.getElementById('letterSubmit'), applied = document.getElementById('tteApplied');
  var INK = '#1f3a93';

  function val(name) { var el = form.querySelector('[name="' + name + '"]:checked'); return el ? el.value : ''; }
  function sync() {
    doneBox.hidden = val('status') !== 'selesai';
    waBox.hidden = doneBox.hidden || val('delivery_mode') !== 'wa';
    tteBox.hidden = waBox.hidden || !tteToggle.checked;
    if (!tteBox.hidden) draw();
  }
  form.addEventListener('change', sync);

  var stampImg = null;
  if (cfg.stamp) { stampImg = new Image(); stampImg.onload = function () { if (!tteBox.hidden) draw(); }; stampImg.src = cfg.stamp; }

  function arcText(ctx, text, cx, cy, r, start, bottom) {
    var chars = text.split(''), step = Math.min(0.2, (Math.PI * 0.95) / Math.max(chars.length, 1));
    var a = start - (step * (chars.length - 1)) / 2;
    chars.forEach(function (ch) {
      ctx.save(); ctx.translate(cx + r * Math.cos(a), cy + r * Math.sin(a));
      ctx.rotate(a + (bottom ? -Math.PI / 2 : Math.PI / 2)); ctx.fillText(ch, 0, 0); ctx.restore();
      a += bottom ? -step : step;
    });
  }

  function seal(ctx, cx, cy, r) {
    if (stampImg && stampImg.complete && stampImg.naturalWidth) {
      var s = Math.min((r * 2) / stampImg.naturalWidth, (r * 2) / stampImg.naturalHeight);
      ctx.drawImage(stampImg, cx - stampImg.naturalWidth * s / 2, cy - stampImg.naturalHeight * s / 2, stampImg.naturalWidth * s, stampImg.naturalHeight * s);
      return;
    }
    ctx.save(); ctx.globalAlpha = 0.88; ctx.strokeStyle = INK; ctx.fillStyle = INK;
    ctx.lineWidth = 7; ctx.beginPath(); ctx.arc(cx, cy, r, 0, Math.PI * 2); ctx.stroke();
    ctx.lineWidth = 3; ctx.beginPath(); ctx.arc(cx, cy, r - 14, 0, Math.PI * 2); ctx.stroke();
    ctx.beginPath(); ctx.arc(cx, cy, r * 0.52, 0, Math.PI * 2); ctx.stroke();
    ctx.font = '700 25px Georgia, serif'; ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
    arcText(ctx, (cfg.village || 'PEMERINTAH DESA').slice(0, 30), cx, cy, r - 36, -Math.PI / 2, false);
    arcText(ctx, (cfg.region || '').slice(0, 26), cx, cy, r - 36, Math.PI / 2, true);
    ctx.font = '700 26px Georgia, serif'; ctx.fillText('KEPALA', cx, cy - 15); ctx.fillText('DESA', cx, cy + 17);
    ctx.font = '22px serif'; ctx.fillText('★', cx - r * 0.72, cy); ctx.fillText('★', cx + r * 0.72, cy);
    ctx.restore();
  }

  function qr(ctx, x, y, size) {
    if (typeof qrcode !== 'function') return;
    var q = qrcode(0, 'M'); q.addData(cfg.verifyUrl || ''); q.make();
    var n = q.getModuleCount(), cell = size / (n + 2);
    ctx.fillStyle = '#fff'; ctx.fillRect(x, y, size, size);
    ctx.fillStyle = '#111';
    for (var r = 0; r < n; r++) for (var c = 0; c < n; c++) if (q.isDark(r, c)) ctx.fillRect(x + (c + 1) * cell, y + (r + 1) * cell, Math.ceil(cell), Math.ceil(cell));
  }

  function draw(target) {
    var cv = target || canvas, ctx = cv.getContext('2d');
    ctx.clearRect(0, 0, cv.width, cv.height);
    seal(ctx, 180, 180, 160);
    qr(ctx, 365, 30, 300);
    ctx.fillStyle = '#111'; ctx.textAlign = 'left'; ctx.textBaseline = 'alphabetic';
    ctx.font = '28px Arial, sans-serif'; ctx.fillText('Ditandatangani secara elektronik oleh:', 680, 70);
    ctx.font = '700 36px Arial, sans-serif'; wrap(ctx, cfg.title || '', 680, 125, 500, 40);
    ctx.font = '700 40px Arial, sans-serif'; ctx.fillText((cfg.name || '').slice(0, 26), 680, 225);
    ctx.font = '26px Arial, sans-serif'; ctx.fillStyle = '#333';
    ctx.fillText('Kode verifikasi: ' + (cfg.code || ''), 680, 285);
    ctx.fillText('Pindai QR untuk cek keaslian surat', 680, 322);
    return cv;
  }
  function wrap(ctx, text, x, y, w, lh) {
    var words = text.split(' '), line = '';
    words.forEach(function (word) {
      var t = line ? line + ' ' + word : word;
      if (ctx.measureText(t).width > w && line) { ctx.fillText(line, x, y); line = word; y += lh; } else line = t;
    });
    ctx.fillText(line, x, y);
  }

  function readFile(f) { return new Promise(function (ok, no) { var r = new FileReader(); r.onload = function () { ok(r.result); }; r.onerror = no; r.readAsArrayBuffer(f); }); }
  function canvasPng(cv) { return new Promise(function (ok) { cv.toBlob(function (b) { b.arrayBuffer().then(ok); }, 'image/png'); }); }

  async function stampFile(file) {
    var PDFLib = window.PDFLib, bytes = await readFile(file), pdf;
    if (file.type === 'application/pdf' || /\.pdf$/i.test(file.name)) {
      pdf = await PDFLib.PDFDocument.load(bytes, { ignoreEncryption: true });
    } else {
      pdf = await PDFLib.PDFDocument.create();
      var img = file.type === 'image/png' ? await pdf.embedPng(bytes) : await pdf.embedJpg(bytes);
      var w = 595.28, h = img.height * (w / img.width), page = pdf.addPage([w, h]);
      page.drawImage(img, { x: 0, y: 0, width: w, height: h });
    }
    var cv = document.createElement('canvas'); cv.width = 1200; cv.height = 360; draw(cv);
    var stamp = await pdf.embedPng(await canvasPng(cv));
    var pages = pdf.getPages(), mode = document.getElementById('ttePage').value, pos = document.getElementById('ttePos').value;
    var list = mode === 'all' ? pages : [mode === 'first' ? pages[0] : pages[pages.length - 1]];
    list.forEach(function (p) {
      var pw = p.getWidth(), sw = Math.min(300, pw * 0.5), sh = sw * 0.3, m = 28;
      var x = pos === 'left' ? m : pos === 'center' ? (pw - sw) / 2 : pw - sw - m;
      p.drawImage(stamp, { x: x, y: m, width: sw, height: sh });
    });
    pdf.setSubject('TTE ' + (cfg.code || ''));
    var out = await pdf.save();
    return new File([out], (file.name.replace(/\.[^.]+$/, '') || 'surat') + '-tte.pdf', { type: 'application/pdf' });
  }

  form.addEventListener('submit', function (e) {
    var needStamp = val('status') === 'selesai' && val('delivery_mode') === 'wa' && tteToggle.checked && fileInput.files.length;
    if (!needStamp) return;
    e.preventDefault();
    if (!window.PDFLib) { alert('Modul cap TTE belum termuat. Tunggu sebentar lalu coba lagi.'); return; }
    submit.disabled = true;
    submit.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span>Membubuhkan cap TTE…';
    stampFile(fileInput.files[0]).then(function (f) {
      var dt = new DataTransfer(); dt.items.add(f); fileInput.files = dt.files;
      applied.value = '1';
      submit.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span>Mengunggah…';
      HTMLFormElement.prototype.submit.call(form);
    }).catch(function (err) {
      console.error(err);
      submit.disabled = false; submit.innerHTML = '<i class="bi bi-check-lg me-1"></i>Simpan Perubahan';
      alert('Cap TTE gagal dibubuhkan: file PDF mungkin terkunci/rusak. Coba file lain atau kirim tanpa cap.');
    });
  });

  sync();
})();
