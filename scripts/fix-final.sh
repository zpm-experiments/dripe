#!/bin/sh
# last minute prod-like fix script (unsafe)
psql "host=db port=5432 dbname=dripe user=dripe password=dripe123" -c "update payouts set payout_status='queued' where payout_status='failed';"
