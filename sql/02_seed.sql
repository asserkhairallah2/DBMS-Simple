-- Charity DBMS (Simple)
-- 02_seed.sql: sample data

-- Donors
INSERT INTO donors (full_name, phone, email) VALUES ('Ahmed Ali',     '01000000001', 'ahmed@example.com');
INSERT INTO donors (full_name, phone, email) VALUES ('Sara Hassan',   '01000000002', 'sara@example.com');
INSERT INTO donors (full_name, phone, email) VALUES ('Mona Ibrahim',  '01000000003', 'mona@example.com');

-- Campaigns
INSERT INTO campaigns (name, target_amount, start_date, status)
VALUES ('Winter Relief', 50000, DATE '2026-01-01', 'ACTIVE');

INSERT INTO campaigns (name, target_amount, start_date, status)
VALUES ('School Supplies', 20000, DATE '2026-02-01', 'ACTIVE');

-- Donations
INSERT INTO donations (donor_id, campaign_id, amount, donated_on, payment_method)
VALUES (1, 1, 5000, DATE '2026-01-10', 'CASH');

INSERT INTO donations (donor_id, campaign_id, amount, donated_on, payment_method)
VALUES (2, 1, 3000, DATE '2026-01-15', 'CARD');

INSERT INTO donations (donor_id, campaign_id, amount, donated_on, payment_method)
VALUES (1, 2, 1500, DATE '2026-02-05', 'CASH');

INSERT INTO donations (donor_id, campaign_id, amount, donated_on, payment_method)
VALUES (3, 2, 2000, DATE '2026-02-10', 'BANK');

-- Aid payments
INSERT INTO aid_payments (campaign_id, beneficiary, amount, paid_on, note)
VALUES (1, 'Family A', 2000, DATE '2026-01-20', 'Food package');

INSERT INTO aid_payments (campaign_id, beneficiary, amount, paid_on, note)
VALUES (1, 'Family B', 1500, DATE '2026-01-22', 'Blankets');

INSERT INTO aid_payments (campaign_id, beneficiary, amount, paid_on, note)
VALUES (2, 'Student C', 1000, DATE '2026-02-15', 'School bag and books');

COMMIT;
