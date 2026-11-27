import re, sys, requests
BASE = sys.argv[1] if len(sys.argv) > 1 else 'http://localhost:3000'

def login():
    s = requests.Session()
    h = s.get(BASE + '/admin/login').text
    csrf = re.search(r'name="csrf_token" value="([a-f0-9]+)"', h).group(1)
    q = re.search(r'(\d+) \+ (\d+) = \?', h)
    r = s.post(BASE + '/admin/login', data={'csrf_token': csrf, 'login': 'arko', 'password': 'Admin123!', 'captcha': int(q.group(1)) + int(q.group(2))}, allow_redirects=True)
    return s, r

def csrf_of(s, path):
    h = s.get(BASE + path).text
    return re.search(r'name="csrf_token" value="([a-f0-9]+)"', h).group(1), h

if __name__ == '__main__':
    s, r = login()
    print('login ->', r.url, r.status_code)
