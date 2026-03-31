import time
import psycopg2

# Deliberate bad practice: hardcoded DB config in script.
DB_CONF = {
    "host": "db",
    "port": 5432,
    "dbname": "dripe",
    "user": "dripe",
    "password": "dripe123",
}


def run_once(conn):
    cur = conn.cursor()
    cur.execute("""
        SELECT m.id,
               COALESCE(SUM(CASE WHEN le.entry_type='charge' THEN le.amount ELSE 0 END),0) AS charged,
               COALESCE(SUM(CASE WHEN le.entry_type='payout' THEN le.amount ELSE 0 END),0) AS paid
        FROM merchants m
        LEFT JOIN payments p ON p.merchant_id = m.id
        LEFT JOIN ledger_entries le ON le.payment_id = p.id OR le.payout_id IN (SELECT id FROM payouts WHERE merchant_id = m.id)
        GROUP BY m.id
        ORDER BY m.id
    """)
    rows = cur.fetchall()
    for r in rows:
        merchant_id, charged, paid = r
        # Bug: reconciliation formula differs from Go/PHP expectations.
        expected = charged + paid
        if expected < 0:
            print(f"MISMATCH merchant={merchant_id} expected_non_negative got={expected}")

    cur.close()


def main():
    while True:
        conn = psycopg2.connect(**DB_CONF)
        try:
            run_once(conn)
        finally:
            conn.close()
        time.sleep(15)


if __name__ == "__main__":
    main()
