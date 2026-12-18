CREATE TABLE IF NOT EXISTS transactions (
    transaction_id      INTEGER PRIMARY KEY AUTOINCREMENT,
    step                INTEGER NOT NULL,
    transaction_type    TEXT    NOT NULL,
    amount              REAL    NOT NULL,
    origin_account      TEXT    NOT NULL,
    old_balance_origin  REAL    NOT NULL DEFAULT 0,
    new_balance_origin  REAL    NOT NULL DEFAULT 0,
    destination_account TEXT    NOT NULL,
    old_balance_dest    REAL    NOT NULL DEFAULT 0,
    new_balance_dest    REAL    NOT NULL DEFAULT 0
);

CREATE INDEX IF NOT EXISTS idx_txn_origin_step ON transactions (origin_account, step);
CREATE INDEX IF NOT EXISTS idx_txn_dest_step   ON transactions (destination_account, step);

CREATE TABLE IF NOT EXISTS alerts (
    alert_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    transaction_id INTEGER NOT NULL UNIQUE,
    risk_level     TEXT    NOT NULL CHECK (risk_level IN ('MEDIUM', 'HIGH')),
    rule_codes     TEXT    NOT NULL,   -- JSON array, e.g. ["HIGH_VALUE","REPEATED_ACTIVITY"]
    reasons        TEXT    NOT NULL,   -- JSON array of human-readable reasons
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (transaction_id) REFERENCES transactions (transaction_id)
);

CREATE INDEX IF NOT EXISTS idx_alert_risk ON alerts (risk_level);

CREATE TABLE IF NOT EXISTS monitoring_runs (
    run_id                 INTEGER PRIMARY KEY AUTOINCREMENT,
    run_at                 TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    transactions_scanned   INTEGER NOT NULL,
    alerts_created         INTEGER NOT NULL,
    max_transaction_id     INTEGER NOT NULL,
    rule_config            TEXT    NOT NULL   -- JSON of the thresholds used
);
