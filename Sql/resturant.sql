CREATE TABLE restaurant_table (
    table_id SERIAL PRIMARY KEY,
    table_number INT NOT NULL UNIQUE,
    capacity INT NOT NULL CHECK (capacity > 0),
    status VARCHAR(50) NOT NULL check (status in ('available','occupied','reserved','out of services'))
);