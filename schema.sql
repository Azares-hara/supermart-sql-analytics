CREATE TABLE orders (
    order_id       TEXT PRIMARY KEY,
    customer_name  TEXT,
    category       TEXT,
    sub_category   TEXT,
    city           TEXT,
    order_date     DATE,
    region         TEXT,
    sales          REAL,
    discount       REAL,
    profit         REAL,
    state          TEXT,
    profit_margin  REAL
);
