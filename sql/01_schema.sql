-- Charity DBMS (Simple)
-- 01_schema.sql: create the tables

-- Start clean (ignore errors if tables do not exist yet)
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE aid_payments CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE donations CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE campaigns CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/
BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE donors CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

-- 1) Donors: people who give money
CREATE TABLE donors (
  donor_id    NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  full_name   VARCHAR2(100) NOT NULL,
  phone       VARCHAR2(20),
  email       VARCHAR2(100)
);

-- 2) Campaigns: what we are raising money for
CREATE TABLE campaigns (
  campaign_id   NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name          VARCHAR2(120) NOT NULL,
  target_amount NUMBER(12,2)  NOT NULL,
  start_date    DATE          DEFAULT SYSDATE NOT NULL,
  status        VARCHAR2(20)  DEFAULT 'ACTIVE' NOT NULL,
  CONSTRAINT chk_campaign_target CHECK (target_amount > 0),
  CONSTRAINT chk_campaign_status CHECK (status IN ('ACTIVE', 'CLOSED'))
);

-- 3) Donations: money received from donors
CREATE TABLE donations (
  donation_id   NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  donor_id      NUMBER        NOT NULL,
  campaign_id   NUMBER        NOT NULL,
  amount        NUMBER(12,2)  NOT NULL,
  donated_on    DATE          DEFAULT SYSDATE NOT NULL,
  payment_method VARCHAR2(20) DEFAULT 'CASH' NOT NULL,
  CONSTRAINT fk_donation_donor    FOREIGN KEY (donor_id)    REFERENCES donors(donor_id),
  CONSTRAINT fk_donation_campaign FOREIGN KEY (campaign_id) REFERENCES campaigns(campaign_id),
  CONSTRAINT chk_donation_amount  CHECK (amount > 0),
  CONSTRAINT chk_donation_method  CHECK (payment_method IN ('CASH', 'CARD', 'BANK'))
);

-- 4) Aid payments: money given to beneficiaries
CREATE TABLE aid_payments (
  aid_id        NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  campaign_id   NUMBER        NOT NULL,
  beneficiary   VARCHAR2(120) NOT NULL,
  amount        NUMBER(12,2)  NOT NULL,
  paid_on       DATE          DEFAULT SYSDATE NOT NULL,
  note          VARCHAR2(200),
  CONSTRAINT fk_aid_campaign FOREIGN KEY (campaign_id) REFERENCES campaigns(campaign_id),
  CONSTRAINT chk_aid_amount  CHECK (amount > 0)
);
