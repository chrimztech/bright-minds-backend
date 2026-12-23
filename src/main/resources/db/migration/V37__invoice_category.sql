-- An invoice's category used to only ever come from its linked fee_item, so a combined or
-- free-text invoice (no fee_item_id) always fell into the "SCHOOL_FEE" default bucket with no
-- way to fix it after the fact. Give the invoice its own category, independent of the fee item
-- link, and backfill it for every invoice that does have a fee item so existing data isn't lost.
ALTER TABLE invoices ADD COLUMN IF NOT EXISTS category VARCHAR(50);

UPDATE invoices i
SET category = fi.category
FROM fee_items fi
WHERE i.fee_item_id = fi.id AND i.category IS NULL;
