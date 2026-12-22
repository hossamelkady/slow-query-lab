-- One table: an online shop's orders

CREATE TABLE orders (
    id          bigserial PRIMARY KEY,
    customer_id integer        NOT NULL,
    status      text           NOT NULL,
    total       numeric(10, 2) NOT NULL,
    created_at  timestamptz    NOT NULL
);
