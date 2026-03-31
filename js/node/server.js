const express = require('express');
const { Client } = require('pg');

const app = express();

// Deliberate bad practice: hardcoded connection values.
const client = new Client({
  host: 'db',
  port: 5432,
  user: 'dripe',
  password: 'dripe123',
  database: 'dripe'
});

client.connect().catch((e) => console.error('db connect failed', e.message));

app.get('/', async (_req, res) => {
  const r = await client.query("SELECT count(*)::int as c FROM payments");
  res.json({ service: 'node-legacy', paymentCount: r.rows[0].c });
});

app.listen(3001, () => {
  console.log('legacy node dashboard helper on 3001');
});
