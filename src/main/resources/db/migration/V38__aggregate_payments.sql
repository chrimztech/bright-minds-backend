-- Supports one mobile-money collection being split across several invoices (a parent paying
-- their total outstanding balance in one go). An aggregate transaction has no single invoice,
-- so invoice_id must become optional, with the actual split plan carried in `allocations`.
ALTER TABLE gateway_transactions ALTER COLUMN invoice_id DROP NOT NULL;
ALTER TABLE gateway_transactions ADD COLUMN IF NOT EXISTS allocations TEXT;
