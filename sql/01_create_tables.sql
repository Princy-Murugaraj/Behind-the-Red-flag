-- Run in PostgreSQL after creating a database for this project.
-- Import only selected columns from the local CSV files using pgAdmin's Import/Export
-- or PostgreSQL COPY. Column types below are intentionally conservative.

CREATE TABLE IF NOT EXISTS train_transaction (
    TransactionID BIGINT PRIMARY KEY,
    isFraud SMALLINT,
    TransactionDT BIGINT,
    TransactionAmt NUMERIC(18,2),
    ProductCD TEXT,
    card1 NUMERIC,
    card2 NUMERIC,
    card3 NUMERIC,
    card4 TEXT,
    card5 NUMERIC,
    card6 TEXT,
    addr1 NUMERIC,
    addr2 NUMERIC,
    dist1 NUMERIC,
    dist2 NUMERIC,
    P_emaildomain TEXT,
    R_emaildomain TEXT
);

CREATE TABLE IF NOT EXISTS train_identity (
    TransactionID BIGINT PRIMARY KEY,
    DeviceType TEXT,
    DeviceInfo TEXT,
    id_12 TEXT,
    id_13 NUMERIC,
    id_14 NUMERIC,
    id_15 TEXT,
    id_16 TEXT,
    id_17 NUMERIC,
    id_18 NUMERIC,
    id_19 NUMERIC,
    id_20 NUMERIC,
    id_31 TEXT,
    id_32 NUMERIC,
    id_33 TEXT,
    id_34 TEXT,
    id_35 TEXT,
    id_36 TEXT,
    id_37 TEXT,
    id_38 TEXT
);
