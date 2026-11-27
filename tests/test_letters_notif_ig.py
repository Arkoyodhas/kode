# Regression tests: letter delivery (WA link/TTE/verify/expiry), admin notif pulse, Instagram error handling, admin pages smoke
import os, re, subprocess, time
import pytest, requests

BASE = os.environ.get('APP_URL', 'https://557f54fc-d1eb-45ba-9b05-2959c31758f0.preview.emergentagent.com').rstrip('/')
PDF = '/app/tests/sample_surat.pdf'
RID = 1


def sql(q):
    return subprocess.run(['mysql', '-uroot', 'sambimyi_desa', '-N', '-e', q], capture_output=True, text=True).stdout.strip()


def login():
    s = requests.Session()
    h = s.get(BASE + '/admin/login').text
    csrf = re.search(r'name="csrf_token" value="([a-f0-9]+)"', h).group(1)
    q = re.search(r'(\d+) \+ (\d+) = \?', h)
    r = s.post(BASE + '/admin/login', data={'csrf_token': csrf, 'login': 'arko', 'password': 'Admin123!',
                                            'captcha': int(q.group(1)) + int(q.group(2))})
    assert '/admin/login' not in r.url, 'login failed'
    return s


def csrf(s, path):
    h = s.get(BASE + path).text
    return re.search(r'name="csrf_token" value="([a-f0-9]+)"', h).group(1), h


@pytest.fixture(scope='module')
def s():
    return login()


def flash_text(h):
    m = re.findall(r'class="[^"]*alert[^"]*"[^>]*>(.*?)</div>', h, re.S)
    return ' '.join(re.sub('<[^>]+>', ' ', x) for x in m)


def send_wa(s, tte='1', with_file=True):
    tok, _ = csrf(s, f'/admin/permohonan/detail/{RID}')
    files = {'letter_file': ('sample_surat.pdf', open(PDF, 'rb'), 'application/pdf')} if with_file else None
    r = s.post(BASE + f'/admin/permohonan/status/{RID}', data={'csrf_token': tok, 'status': 'selesai', 'delivery_mode': 'wa',
               'tte_applied': tte, 'letter_number': '', 'admin_note': 'TEST_note'}, files=files)
    return r


# ---- Letter delivery
class TestLetter:
    def test_wa_mode_upload_shows_link_once(self, s):
        r = send_wa(s)
        assert r.status_code == 200
        assert 'letter-link-callout' in r.text
        assert 'Fonnte' in r.text and 'belum aktif' in r.text
        link = re.search(r'data-testid="letter-link-input"', r.text) and re.search(r'value="([^"]+/layanan/unduh/[a-f0-9]{48})"', r.text).group(1)
        assert 'wa.me/6281234567890' in r.text
        pytest.link = link
        r2 = s.get(BASE + f'/admin/permohonan/detail/{RID}')
        assert 'letter-link-callout' not in r2.text
        assert 'Cap TTE' in r2.text and 'File tersedia' in r2.text
        fn = sql(f'SELECT letter_file FROM service_requests WHERE id={RID}')
        assert re.fullmatch(r'[a-f0-9]{40}\.pdf', fn)
        assert os.path.isfile('/app/storage/letters/' + fn)

    def test_download_logged_out(self):
        link = pytest.link.replace(re.match(r'https?://[^/]+', pytest.link).group(0), BASE)
        r = requests.get(link)
        assert r.status_code == 200 and 'letter-download-page' in r.text and 'letter-download-btn' in r.text
        assert 'no-store' in r.headers.get('Cache-Control', '')
        f = requests.get(link + '/file')
        assert f.status_code == 200
        assert f.headers['Content-Type'].startswith('application/pdf')
        assert 'attachment' in f.headers.get('Content-Disposition', '')
        assert f.content[:5] == b'%PDF-'

    def test_random_token_404(self):
        r = requests.get(BASE + '/layanan/unduh/' + 'a' * 48)
        assert r.status_code == 404 and 'Tautan tidak valid' in r.text
        r = requests.get(BASE + '/layanan/unduh/' + 'a' * 48 + '/file')
        assert r.status_code == 404

    def test_resend_invalidates_old(self, s):
        old = pytest.link.replace(re.match(r'https?://[^/]+', pytest.link).group(0), BASE)
        tok, _ = csrf(s, f'/admin/permohonan/detail/{RID}')
        r = s.post(BASE + f'/admin/permohonan/resend/{RID}', data={'csrf_token': tok})
        new = re.search(r'value="([^"]+/layanan/unduh/[a-f0-9]{48})"', r.text).group(1)
        new = new.replace(re.match(r'https?://[^/]+', new).group(0), BASE)
        assert new != old
        assert requests.get(old).status_code == 404
        assert requests.get(new).status_code == 200
        pytest.link = new

    def test_verify_page(self, s):
        h = s.get(BASE + f'/admin/permohonan/detail/{RID}').text
        v = re.search(r'href="([^"]+/layanan/verifikasi/[A-Z0-9]+)"', h).group(1)
        v = v.replace(re.match(r'https?://[^/]+', v).group(0), BASE)
        r = requests.get(v)
        assert r.status_code == 200 and 'letter-verify-valid' in r.text
        assert requests.get(BASE + '/layanan/verifikasi/ZZZZZZZZZZZZ').status_code == 404

    def test_cetak_tte(self, s):
        r = s.get(BASE + f'/admin/permohonan/cetak/{RID}?tte=1')
        assert r.status_code == 200 and 'cetak-tte' in r.text

    def test_delete_file_shows_expired(self, s):
        tok, _ = csrf(s, f'/admin/permohonan/detail/{RID}')
        s.post(BASE + f'/admin/permohonan/hapus_file/{RID}', data={'csrf_token': tok})
        r = requests.get(pytest.link)
        assert 'letter-expired-title' in r.text and 'berakhir' in r.text
        assert requests.get(pytest.link + '/file').status_code == 410

    def test_wa_mode_without_file_error(self, s):
        r = send_wa(s, with_file=False)
        assert 'Pilih file surat' in r.text

    def test_wa_mode_bad_file_rejected(self, s):
        tok, _ = csrf(s, f'/admin/permohonan/detail/{RID}')
        r = s.post(BASE + f'/admin/permohonan/status/{RID}', data={'csrf_token': tok, 'status': 'selesai', 'delivery_mode': 'wa'},
                   files={'letter_file': ('x.pdf', b'<?php echo 1; ?>', 'application/pdf')})
        assert 'Format surat harus PDF' in r.text

    def test_expiry_cleanup_cli(self, s):
        r = send_wa(s)
        link = re.search(r'value="([^"]+/layanan/unduh/[a-f0-9]{48})"', r.text).group(1)
        link = link.replace(re.match(r'https?://[^/]+', link).group(0), BASE)
        fn = sql(f'SELECT letter_file FROM service_requests WHERE id={RID}')
        sql(f"UPDATE service_requests SET letter_expires_at=NOW() - INTERVAL 1 MINUTE WHERE id={RID}")
        out = subprocess.run(['php', '/app/tools/cleanup-letters.php'], capture_output=True, text=True)
        assert out.returncode == 0, out.stderr
        assert not os.path.exists('/app/storage/letters/' + fn)
        assert sql(f'SELECT IFNULL(letter_file,"NULL") FROM service_requests WHERE id={RID}') == 'NULL'
        assert 'letter-expired-title' in requests.get(link).text

    def test_notif_mode_saves_without_file(self, s):
        tok, _ = csrf(s, f'/admin/permohonan/detail/{RID}')
        r = s.post(BASE + f'/admin/permohonan/status/{RID}', data={'csrf_token': tok, 'status': 'selesai', 'delivery_mode': 'notif'})
        assert 'diperbarui' in r.text
        assert sql(f'SELECT delivery_mode FROM service_requests WHERE id={RID}') == 'notif'


# ---- Admin notif pulse
class TestNotif:
    def test_pulse_unauth_401(self):
        r = requests.get(BASE + '/admin/notif/pulse')
        assert r.status_code == 401 and r.json()['ok'] is False

    def test_pulse_items(self, s):
        r = s.get(BASE + '/admin/notif/pulse')
        d = r.json()
        assert d['ok'] is True and isinstance(d['items'], list)
        types = {i['type'] for i in d['items']}
        assert {'surat', 'aduan'} <= types


# ---- Instagram
class TestInstagram:
    def test_unconfigured_redirects_koneksi(self, s):
        h = s.get(BASE + '/admin/instagram').text
        assert 'ig-status-disconnected' in h

    def test_comments_invalid_id(self, s):
        d = s.get(BASE + '/admin/instagram/comments?media=abc').json()
        assert d == {'ok': False, 'error': 'ID tidak valid.'}

    def test_fake_token_friendly_error_and_disconnect(self, s):
        tok, _ = csrf(s, '/admin/instagram?tab=koneksi')
        r = s.post(BASE + '/admin/instagram/koneksi', data={'csrf_token': tok, 'ig_access_token': 'TEST_fake_token_123',
                   'ig_user_id': '17841400000000000'})
        assert 'Access Token tidak valid' in r.text, flash_text(r.text)[:300]
        h = s.get(BASE + '/admin/instagram?tab=ringkasan').text
        assert 'ig-api-error' in h
        # berita IG button with no thumbnail
        bh = s.get(BASE + '/admin/berita').text
        assert 'berita-ig-btn-1' in bh
        tok2 = re.search(r'name="csrf_token" value="([a-f0-9]+)"', bh).group(1)
        r2 = s.post(BASE + '/admin/instagram/berita/1', data={'csrf_token': tok2})
        assert 'gambar' in r2.text.lower() or 'thumbnail' in r2.text.lower()
        tok, _ = csrf(s, '/admin/instagram?tab=koneksi')
        s.post(BASE + '/admin/instagram/putus', data={'csrf_token': tok})
        assert sql("SELECT setting_value FROM site_settings WHERE setting_key='ig_access_token'") == ''


# ---- Admin pages smoke
PAGES = ['dashboard', 'penduduk', 'keluarga', 'wilayah', 'berita', 'kategori-berita', 'pengumuman', 'agenda', 'galeri', 'album',
         'permohonan', 'layanan', 'pengaduan', 'pesan', 'chat', 'profil-desa', 'perangkat', 'sotk', 'sdgs', 'transparansi',
         'pembangunan', 'dokumen', 'idm', 'bansos', 'stunting', 'umkm', 'potensi', 'pengaturan', 'menu', 'halaman', 'faq', 'musik',
         'event', 'hiburan', 'kontak-darurat', 'pwa', 'qr', 'kunjungan', 'screenshot-log', 'audit', 'users', 'roles', 'sistem',
         'cloning', 'akun', 'instagram', 'komentar']


@pytest.mark.parametrize('p', PAGES)
def test_admin_page(s, p):
    r = s.get(BASE + '/admin/' + p)
    assert r.status_code == 200, r.status_code
    assert '/admin/login' not in r.url
    for bad in ['Fatal error', 'Warning:</b>', 'Notice:</b>', 'Deprecated:</b>', 'Parse error', 'Uncaught']:
        assert bad not in r.text, f'{p}: {bad}'
    assert 'admin-page-head' in r.text, f'{p}: no admin-page-head'
