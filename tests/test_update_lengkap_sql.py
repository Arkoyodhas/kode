# Regression tests for database/update_lengkap.sql (idempotent schema upgrade script)
import subprocess, os, pytest, urllib.request

SQL = "/app/database/update_lengkap.sql"
DUMP = "/app/database/sambimyi_desa.sql"
REF = "sambimyi_desa"
DBS = ["t_test_dump", "t_test_empty", "t_test_partial"]


def mysql(db=None, sql=None, file=None):
    cmd = ["mysql", "-uroot", "-N", "-B"] + ([db] if db else [])
    if sql:
        cmd += ["-e", sql]
    r = subprocess.run(cmd, stdin=open(file) if file else None, capture_output=True, text=True)
    return r


def ok(r):
    assert r.returncode == 0, r.stderr
    return r.stdout


def schema(db):
    cols = ok(mysql(sql=f"SELECT TABLE_NAME,COLUMN_NAME,COLUMN_TYPE,IS_NULLABLE,IFNULL(COLUMN_DEFAULT,'<NULL>'),EXTRA FROM information_schema.COLUMNS WHERE TABLE_SCHEMA='{db}' ORDER BY 1,2"))
    idx = ok(mysql(sql=f"SELECT TABLE_NAME,INDEX_NAME,NON_UNIQUE,GROUP_CONCAT(COLUMN_NAME ORDER BY SEQ_IN_INDEX) FROM information_schema.STATISTICS WHERE TABLE_SCHEMA='{db}' GROUP BY 1,2,3 ORDER BY 1,2"))
    return set(cols.splitlines()), set(idx.splitlines())


def counts(db, tables=("users", "site_settings", "news", "services")):
    return {t: int(ok(mysql(db, f"SELECT COUNT(*) FROM `{t}`")).strip()) for t in tables}


def diff(db):
    rc, ri = schema(REF)
    tc, ti = schema(db)
    return {"cols_missing": sorted(rc - tc), "cols_extra": sorted(tc - rc),
            "idx_missing": sorted(ri - ti), "idx_extra": sorted(ti - ri)}


@pytest.fixture(scope="module", autouse=True)
def dbs():
    for d in DBS:
        ok(mysql(sql=f"DROP DATABASE IF EXISTS `{d}`; CREATE DATABASE `{d}` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci"))
    yield
    for d in DBS:
        mysql(sql=f"DROP DATABASE IF EXISTS `{d}`")


def test_dump_upgrade_and_data_preserved():
    ok(mysql("t_test_dump", file=DUMP))
    before = counts("t_test_dump")
    ok(mysql("t_test_dump", file=SQL))
    after = counts("t_test_dump")
    new_keys = int(ok(mysql("t_test_dump", "SELECT COUNT(*) FROM site_settings WHERE setting_key IN ('ig_access_token','ig_user_id','ig_autopost','ig_caption_template','tte_signer_name','tte_signer_title','tte_stamp_image')")).strip())
    print("before", before, "after", after, "new keys", new_keys)
    for t in ("users", "news", "services"):
        assert before[t] == after[t]
    assert after["site_settings"] - before["site_settings"] <= 7
    assert new_keys == 7
    d = diff("t_test_dump")
    print(d)
    assert not d["cols_missing"] and not d["idx_missing"], d


def test_dump_rerun_idempotent():
    s1 = schema("t_test_dump"); c1 = counts("t_test_dump")
    ok(mysql("t_test_dump", file=SQL))
    assert schema("t_test_dump") == s1
    assert counts("t_test_dump") == c1
    dup = ok(mysql("t_test_dump", "SELECT setting_key FROM site_settings GROUP BY setting_key HAVING COUNT(*)>1"))
    assert dup.strip() == ""


def test_empty_db():
    ok(mysql("t_test_empty", file=SQL))
    ok(mysql("t_test_empty", file=SQL))
    d = diff("t_test_empty")
    print(d)
    assert d == {"cols_missing": [], "cols_extra": [], "idx_missing": [], "idx_extra": []}


def test_partial_old_restored():
    ok(mysql("t_test_partial", file=DUMP))
    ok(mysql("t_test_partial", file=SQL))
    ok(mysql("t_test_partial", "ALTER TABLE service_requests DROP INDEX idx_verify_code; ALTER TABLE service_requests DROP COLUMN letter_file, DROP COLUMN verify_code; DROP TABLE instagram_posts"))
    ok(mysql("t_test_partial", file=SQL))
    d = diff("t_test_partial")
    print(d)
    assert not d["cols_missing"] and not d["idx_missing"], d


@pytest.mark.parametrize("path", ["/", "/admin/login"])
def test_app_up(path):
    assert urllib.request.urlopen("http://localhost:3000" + path, timeout=20).status == 200
