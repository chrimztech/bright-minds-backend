-- Itemized earnings/deductions breakdown behind the existing flat `allowances`/`deductions`
-- totals, so a payslip can name actual allowance/deduction lines instead of one lump figure.
ALTER TABLE payslips ADD COLUMN IF NOT EXISTS allowance_items TEXT;
ALTER TABLE payslips ADD COLUMN IF NOT EXISTS deduction_items TEXT;
