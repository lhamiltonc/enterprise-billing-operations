-- AI-assisted portfolio demonstration; fictional data; PostgreSQL.
CREATE TEMP TABLE invoices (id text PRIMARY KEY, amount_cents integer, status text);
CREATE TEMP TABLE payments (id text PRIMARY KEY, invoice_id text REFERENCES invoices(id), amount_cents integer, status text);
INSERT INTO invoices VALUES ('INV-1001',5000,'open'),('INV-1002',3000,'paid'),('INV-1003',2000,'open');
INSERT INTO payments VALUES ('PAY-1','INV-1001',5000,'succeeded'),('PAY-2','INV-1002',3000,'succeeded'),('PAY-3','INV-1003',2000,'failed');
WITH settled AS (SELECT invoice_id, SUM(amount_cents) AS paid_cents FROM payments WHERE status='succeeded' GROUP BY invoice_id)
SELECT i.id,i.status,i.amount_cents,COALESCE(s.paid_cents,0) AS paid_cents FROM invoices i LEFT JOIN settled s ON i.id=s.invoice_id WHERE i.status='open' AND COALESCE(s.paid_cents,0)>=i.amount_cents;
-- Expected: INV-1001. Successful processor events are illustrative, not proof of bank settlement.
