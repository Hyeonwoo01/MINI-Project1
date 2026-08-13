DROP TABLE IF EXISTS store_sales;
DROP TABLE IF EXISTS population;

CREATE TABLE store_sales (
    store_id TEXT PRIMARY KEY,
    store_name TEXT,
    category_large_code TEXT,  
    category_large TEXT,
    category_mid_code TEXT,    
    category_mid TEXT,
    sigungu TEXT,
    region_code TEXT,
    region_name TEXT,
    lon REAL,
    lat REAL
);

CREATE INDEX idx_store_sigungu ON store_sales(sigungu);
CREATE INDEX idx_store_category ON store_sales(category_mid_code);

CREATE TABLE population (
    sigungu TEXT PRIMARY KEY,
    total_pop INTEGER,
    pop_20s INTEGER,
    pop_30s INTEGER,
    pop_65plus INTEGER
);