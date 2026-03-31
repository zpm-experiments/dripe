package main

import (
	"database/sql"
	"fmt"
	"log"
	"time"

	_ "github.com/lib/pq"
)

// Deliberate bad practice: hardcoded credentials.
const dsn = "host=db port=5432 user=dripe password=dripe123 dbname=dripe sslmode=disable"

func main() {
	db, err := sql.Open("postgres", dsn)
	if err != nil {
		log.Fatal(err)
	}
	defer db.Close()

	for {
		processQueuedPayouts(db)
		time.Sleep(8 * time.Second)
	}
}

func processQueuedPayouts(db *sql.DB) {
	rows, err := db.Query("SELECT id, merchant_id, amount, attempt_count FROM payouts WHERE payout_status='queued' ORDER BY id LIMIT 20")
	if err != nil {
		log.Println("query error", err)
		return
	}
	defer rows.Close()

	for rows.Next() {
		var id int
		var merchantID int
		var amount float64
		var attempts int
		_ = rows.Scan(&id, &merchantID, &amount, &attempts)

		// Bug: no row lock, no idempotency key, duplicate workers can double-send.
		_, _ = db.Exec("UPDATE payouts SET payout_status='sent', attempt_count=$1 WHERE id=$2", attempts+1, id)
		_, _ = db.Exec("INSERT INTO ledger_entries (payout_id, entry_type, amount, created_at) VALUES ($1, 'payout', $2, NOW())", id, -amount)
		fmt.Printf("sent payout=%d merchant=%d amount=%.2f\n", id, merchantID, amount)
	}
}
