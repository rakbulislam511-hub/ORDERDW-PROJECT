CREATE TABLE IF NOT EXISTS ORDERDW.FACT_SALES AS
SELECT
  o.order_id,
  c.customer_key,
  p.product_key,
  d.date_key,
  o.quantity,
  o.unit_price,
  o.quantity * o.unit_price AS total_amount
FROM staging_orders o
JOIN ORDERDW.DIM_CUSTOMER c
  ON o.customer_id = c.customer_id
JOIN ORDERDW.DIM_PRODUCT p
  ON o.product_id = p.product_id
JOIN ORDERDW.DIM_DATE d
  ON o.order_date = d.full_date;
