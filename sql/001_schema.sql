CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS user_data (
    id SERIAL PRIMARY KEY,
    user_id INT,
    state VARCHAR(50),
    risk_flag VARCHAR(50),
    updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS merchants (
    id SERIAL PRIMARY KEY,
    merchant_name VARCHAR(255),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS merchant_info (
    id SERIAL PRIMARY KEY,
    merchant_id INT,
    payout_account VARCHAR(255),
    state VARCHAR(50),
    notes TEXT
);

CREATE TABLE IF NOT EXISTS payments (
    id SERIAL PRIMARY KEY,
    merchant_id INT,
    customer_id INT,
    amount NUMERIC(14,4),
    total_amount NUMERIC(14,4),
    final_amount NUMERIC(14,4),
    currency VARCHAR(12),
    payment_status VARCHAR(50),
    status VARCHAR(50),
    state VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS payment_transactions (
    id SERIAL PRIMARY KEY,
    payment_id INT,
    txn_ref VARCHAR(100),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS ledger (
    id SERIAL PRIMARY KEY,
    ref_id INT,
    amount NUMERIC(14,4),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS ledger_entries (
    id SERIAL PRIMARY KEY,
    payment_id INT,
    payout_id INT,
    entry_type VARCHAR(50),
    amount NUMERIC(14,4),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS refunds (
    id SERIAL PRIMARY KEY,
    payment_id INT,
    amount NUMERIC(14,4),
    refund_status VARCHAR(50),
    state VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS payouts (
    id SERIAL PRIMARY KEY,
    merchant_id INT,
    amount NUMERIC(14,4),
    payout_status VARCHAR(50),
    attempt_count INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT NOW(),
    notes TEXT
);

CREATE TABLE IF NOT EXISTS settlement_batches (
    id SERIAL PRIMARY KEY,
    batch_date DATE,
    status VARCHAR(50),
    total_amount NUMERIC(14,4),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS webhook_events (
    id SERIAL PRIMARY KEY,
    payment_id INT,
    event_type VARCHAR(100),
    delivery_status VARCHAR(50),
    retry_count INT DEFAULT 0,
    payload TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS activity_logs (
    id SERIAL PRIMARY KEY,
    log_type VARCHAR(50),
    message TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS audit_log_new (
    id SERIAL PRIMARY KEY,
    actor VARCHAR(100),
    action VARCHAR(100),
    details TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS temp_refunds (
    id SERIAL PRIMARY KEY,
    payment_id INT,
    amount NUMERIC(14,4),
    reason TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);
