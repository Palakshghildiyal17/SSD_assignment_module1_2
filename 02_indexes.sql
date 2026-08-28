-- 02_indexes.sql
-- Supporting indexes + the partial unique index constraint

-- FK lookup indexes
CREATE INDEX idx_appointments_clinic  ON appointments(clinic_id);
CREATE INDEX idx_appointments_patient ON appointments(patient_id);
CREATE INDEX idx_wallet_audit_patient ON wallet_audit_logs(patient_id);

-- Prevent a patient from having more than one concurrently-active appointment
CREATE UNIQUE INDEX idx_active_consult
ON appointments (patient_id)
WHERE status IN ('WAITING', 'IN_CONSULTATION');

-- Speeds up the moving-average window query (Step 06), which groups by
-- clinic_id and date
CREATE INDEX idx_appointments_clinic_created
ON appointments (clinic_id, created_at);