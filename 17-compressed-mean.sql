-- Compressed Mean

-- You're trying to find the mean number of items per order on Alibaba, rounded to 1 decimal place using tables which includes information on the count of items in each order (item_count table) and the corresponding number of orders for each item count (order_occurrences table).

-- Sipariş başına ortalama ürün sayısı istenmektedir. Buna göre ;

SELECT
  ROUND(SUM(item_count * order_occurrences)::NUMERIC / SUM(order_occurrences), 1) AS mean
FROM items_per_order;

-- 1. adımda item_count * order_occurrences ile toplam ürün sayısını buluyoruz.
-- 2. adımda bunu toplam sipariş sayısına (SUM(order_occurrences)) bölerek ortalamayı hesaplıyoruz.
-- 3. adımda tam sayı bölmesini önlemek için bölmeden önce NUMERIC'e çeviriyor, ROUND ile tek ondalığa yuvarlıyoruz.

