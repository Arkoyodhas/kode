# Test credentials (LOCAL preview DB only)
- Admin login: /admin/login  username: `arko`  password: `Admin123!`  (+ math captcha shown on page)
- Local preview runs: `PHP_CLI_SERVER_WORKERS=6 php -S 0.0.0.0:3000 router.php` + MariaDB (db sambimyi_desa, user from config/config.php)
- Fonnte WhatsApp disabled & token blanked in LOCAL DB on purpose (dump contained live token) — never re-enable for tests.
- Instagram: no real token; use fake token to test error handling.
