-- Charity DBMS (Simple)
-- 03_queries.sql: example reports

-- 1. List all donors
SELECT donor_id, full_name, phone, email
FROM donors
ORDER BY donor_id;

-- 2. Total donated per campaign
SELECT c.name AS campaign,
       SUM(d.amount) AS total_donated
FROM campaigns c
LEFT JOIN donations d ON d.campaign_id = c.campaign_id
GROUP BY c.name
ORDER BY c.name;

-- 3. Total donated per donor
SELECT dn.full_name AS donor,
       SUM(d.amount) AS total_donated
FROM donors dn
JOIN donations d ON d.donor_id = dn.donor_id
GROUP BY dn.full_name
ORDER BY total_donated DESC;

-- 4. Campaign balance (donations - aid payments)
SELECT c.name AS campaign,
       NVL((SELECT SUM(amount) FROM donations    WHERE campaign_id = c.campaign_id), 0) AS money_in,
       NVL((SELECT SUM(amount) FROM aid_payments WHERE campaign_id = c.campaign_id), 0) AS money_out,
       NVL((SELECT SUM(amount) FROM donations    WHERE campaign_id = c.campaign_id), 0)
       - NVL((SELECT SUM(amount) FROM aid_payments WHERE campaign_id = c.campaign_id), 0) AS balance
FROM campaigns c
ORDER BY c.name;

-- 5. Recent donations with donor and campaign names
SELECT d.donation_id,
       dn.full_name AS donor,
       c.name       AS campaign,
       d.amount,
       d.donated_on
FROM donations d
JOIN donors dn    ON dn.donor_id = d.donor_id
JOIN campaigns c  ON c.campaign_id = d.campaign_id
ORDER BY d.donated_on DESC;
