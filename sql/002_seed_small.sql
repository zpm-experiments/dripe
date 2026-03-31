INSERT INTO merchants (merchant_name, status) VALUES
('Alpha Shop', 'active'),
('Old Bazaar', 'active'),
('Broken Outlet', 'hold');

INSERT INTO users (email, status) VALUES
('alice@example.local', 'active'),
('bob@example.local', 'active'),
('eve@example.local', 'blocked');

INSERT INTO user_data (user_id, state, risk_flag) VALUES
(1, 'ok', 'low'),
(2, 'ok', 'medium'),
(2, 'ok', NULL),
(3, 'blocked', 'high');

INSERT INTO payments (merchant_id, customer_id, amount, total_amount, final_amount, currency, payment_status, status, state) VALUES
(1, 1, 10.0150, 10.0150, 10.0200, 'USD', 'captured', 'captured', 'ok'),
(1, 2, 20.3333, NULL, 20.3400, 'USD', 'captured', 'captured', 'ok'),
(2, 2, 9.9950, 9.9950, 10.0000, 'USD', 'partial', 'partial', 'pending'),
(3, 3, -4.1000, -4.1000, -4.1000, 'USD', 'captured', 'captured', 'bad');

INSERT INTO payouts (merchant_id, amount, payout_status, attempt_count, notes) VALUES
(1, 50.00, 'queued', 0, 'nightly payout'),
(1, 50.00, 'queued', 1, 'duplicate queue row'),
(2, 40.00, 'failed', 3, 'retry later maybe');

INSERT INTO ledger_entries (payment_id, payout_id, entry_type, amount) VALUES
(1, NULL, 'charge', 10.02),
(1, NULL, 'charge', 10.02),
(2, NULL, 'charge', 20.34),
(NULL, 1, 'payout', -50.00);

INSERT INTO refunds (payment_id, amount, refund_status, state) VALUES
(1, 10.02, 'done', 'refunded'),
(3, -4.10, 'done', 'refunded');

INSERT INTO webhook_events (payment_id, event_type, delivery_status, retry_count, payload) VALUES
(1, 'payment.captured', 'failed', 5, '{"id":1,"event":"payment.captured"}'),
(1, 'payment.captured', 'failed', 6, '{"id":1,"event":"payment.captured"}'),
(2, 'refund.created', 'sent', 1, '{"id":2,"event":"refund.created"}');

INSERT INTO activity_logs (log_type, message) VALUES
('ops', 'manual payout queued by admin'),
('recon', 'MISMATCH merchant 1 expected 30.36 got 40.38');
