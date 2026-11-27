#!/usr/bin/env python3
"""Buat database/update_lengkap.sql (idempoten) dari skema database lokal yang sudah lengkap."""
import re, subprocess, sys, datetime

DB = sys.argv[1] if len(sys.argv) > 1 else 'sambimyi_desa'
OUT = sys.argv[2] if len(sys.argv) > 2 else '/app/database/update_lengkap.sql'


def q(sql):
    return subprocess.run(['mysql', '-uroot', '-N', '-B', '--raw', DB, '-e', sql], capture_output=True, text=True, check=True).stdout


def lit(s):
    return "'" + s.replace('\\', '\\\\').replace("'", "''") + "'"


def block(check_sql, alter_sql):
    return (f"SET @x := ({check_sql});\n"
            f"SET @s := IF(@x = 0, {lit(alter_sql)}, 'DO 0');\n"
            "PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;\n")


tables = [t for t in q('SHOW TABLES').split('\n') if t]
creates, alters = [], []
for t in tables:
    ddl = q(f'SHOW CREATE TABLE `{t}`').split('\t', 1)[1].replace('\\n', '\n').strip()
    ddl = re.sub(r' AUTO_INCREMENT=\d+', '', ddl)
    ddl = re.sub(r'utf8mb4_uca1400_\w+', 'utf8mb4_unicode_ci', ddl)
    creates.append(ddl.replace('CREATE TABLE ', 'CREATE TABLE IF NOT EXISTS ', 1) + ';\n')
    for line in ddl.split('\n')[1:]:
        line = line.strip().rstrip(',')
        m = re.match(r'^`([^`]+)` (.+)$', line)
        if m and 'AUTO_INCREMENT' not in m.group(2):
            col = m.group(1)
            alters.append(block(
                f"SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = '{t}' AND COLUMN_NAME = '{col}'",
                f"ALTER TABLE `{t}` ADD COLUMN {line}"))
            continue
        m = re.match(r'^(UNIQUE |FULLTEXT )?KEY `([^`]+)` (\(.+\))$', line)
        if m:
            kind = (m.group(1) or '').strip()
            alters.append(block(
                f"SELECT COUNT(*) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = '{t}' AND INDEX_NAME = '{m.group(2)}'",
                f"ALTER TABLE `{t}` ADD {kind + ' ' if kind else ''}INDEX `{m.group(2)}` {m.group(3)}"))

settings = {
    'ig_access_token': '', 'ig_user_id': '', 'ig_autopost': '0', 'ig_caption_template': '',
    'tte_signer_name': '', 'tte_signer_title': '', 'tte_stamp_image': '',
}
setting_sql = ''.join(
    f"INSERT INTO `site_settings` (`setting_key`, `setting_value`) SELECT {lit(k)}, {lit(v)} FROM DUAL "
    f"WHERE NOT EXISTS (SELECT 1 FROM `site_settings` WHERE `setting_key` = {lit(k)});\n" for k, v in settings.items())

with open(OUT, 'w') as f:
    f.write(f"""-- =====================================================================
-- UPDATE DATABASE LENGKAP — Website Desa (dibuat {datetime.date.today():%d-%m-%Y})
-- Aman dijalankan berulang kali: hanya MENAMBAH tabel/kolom/indeks yang belum ada.
-- Tidak menghapus atau mengubah data yang sudah ada.
-- Cara pakai: phpMyAdmin -> pilih database website -> tab Import -> pilih file ini -> Go.
-- Kompatibel MySQL 5.7+/8 dan MariaDB 10.3+.
-- Jika import berhenti di 'ADD UNIQUE INDEX' (Duplicate entry), hapus baris ganda pada tabel itu lalu import ulang.
-- =====================================================================
SET NAMES utf8mb4;
SET @OLD_FK := @@FOREIGN_KEY_CHECKS;
SET FOREIGN_KEY_CHECKS = 0;

-- ---------- 1. Tabel yang belum ada ----------
""")
    f.write('\n'.join(creates))
    f.write("\n-- ---------- 2. Kolom & indeks yang belum ada ----------\n")
    f.write('\n'.join(alters))
    f.write("\n-- ---------- 3. Pengaturan baru (Instagram & Cap TTE) ----------\n")
    f.write(setting_sql)
    f.write("\nSET FOREIGN_KEY_CHECKS = @OLD_FK;\n-- Selesai.\n")
print(OUT, len(tables), 'tabel,', len(alters), 'pemeriksaan kolom/indeks')
