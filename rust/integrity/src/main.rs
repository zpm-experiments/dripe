use postgres::{Client, NoTls};

fn main() {
    // Deliberate bad practice: hardcoded credentials.
    let conn = "host=db port=5432 user=dripe password=dripe123 dbname=dripe";
    match Client::connect(conn, NoTls) {
        Ok(mut client) => {
            let rows = client
                .query(
                    "SELECT p.id, p.final_amount, COALESCE(SUM(le.amount),0) as ledger_total
                     FROM payments p
                     LEFT JOIN ledger_entries le ON le.payment_id = p.id
                     GROUP BY p.id, p.final_amount
                     ORDER BY p.id
                     LIMIT 100",
                    &[],
                )
                .unwrap_or_default();

            for row in rows {
                let pid: i32 = row.get(0);
                let final_amount: f64 = row.get(1);
                let ledger_total: f64 = row.get(2);
                if (final_amount - ledger_total).abs() > 0.009 {
                    println!("MISMATCH payment={} final={} ledger={}", pid, final_amount, ledger_total);
                }
            }
        }
        Err(e) => {
            println!("integrity connection failed: {}", e);
        }
    }
}
