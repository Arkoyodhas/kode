# Regression for "Internal Server Error" report: public pages, admin pages, verification, deny .htaccess
import os, re, subprocess, pytest, requests
import admin_session

BASE = os.environ.get('LOCAL_PHP_BASE', 'http://localhost:3000')
ERR = re.compile(r'(Fatal error|Parse error|Warning:|Notice:|Deprecated:|Uncaught)', re.I)


def code_of_request1():
    out = subprocess.run(['mysql', '-N', '-e', 'select verify_code from service_requests where id=1', 'sambimyi_desa'],
                         capture_output=True, text=True).stdout.strip()
    return out


@pytest.fixture(scope='module')
def admin():
    admin_session.BASE = BASE  # admin_session reads sys.argv[1] by default
    s, r = admin_session.login()
    assert '/admin' in r.url and 'login' not in r.url, r.url
    return s


# Public pages
@pytest.mark.parametrize('path', ['/', '/layanan', '/berita', '/profil', '/pengaduan', '/kontak', '/admin/login'])
def test_public(path):
    r = requests.get(BASE + path)
    assert r.status_code == 200
    assert not ERR.search(r.text)


# Admin pages
@pytest.mark.parametrize('path', ['/admin', '/admin/dashboard', '/admin/permohonan', '/admin/permohonan/detail/1',
                                  '/admin/instagram', '/admin/berita', '/admin/penduduk', '/admin/pengaturan'])
def test_admin_pages(admin, path):
    r = admin.get(BASE + path)
    assert r.status_code == 200, path
    assert 'admin/login' not in r.url
    assert not ERR.search(r.text)


# Public verification of request 1
def test_verifikasi():
    code = code_of_request1()
    assert code and code != 'NULL'
    r = requests.get(f'{BASE}/layanan/verifikasi/{code}')
    assert r.status_code == 200
    assert 'data-testid="letter-verify-valid"' in r.text and code in r.text
    assert 'Budi Santoso' not in r.text  # name masked
    bad = requests.get(f'{BASE}/layanan/verifikasi/ZZZZINVALID')
    assert bad.status_code in (200, 404)
    assert not ERR.search(bad.text)


# Web-exposure guards
def test_cleanup_tool_not_web():
    assert requests.get(BASE + '/tools/cleanup-letters.php').status_code == 404


@pytest.mark.parametrize('d', ['memory', 'tests', 'test_reports', 'plan'])
def test_deny_htaccess(d):
    p = f'/app/{d}/.htaccess'
    assert os.path.isfile(p)
    assert 'Require all denied' in open(p).read()
