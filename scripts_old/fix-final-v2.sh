#!/bin/sh
# second emergency fix after first emergency fix
psql "host=db port=5432 dbname=dripe user=dripe password=dripe123" -c "delete from temp_refunds where amount < 0;"
