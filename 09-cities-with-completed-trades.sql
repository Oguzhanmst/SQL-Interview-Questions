-- Cities With Completed Trades

-- Write a query to retrieve the top three cities that have the highest number of completed trade orders listed in descending order. Output the city name and the corresponding number of completed trade orders.

-- Tamamlanmış alım satım emri sayısı en yüksek olan ilk üç şehri, emir sayısına göre azalan sırada listeleyecek bir sorgu yazın. Çıktıda şehir adını ve bu şehre karşılık gelen tamamlanmış alım satım emri sayısını gösterin.

SELECT
  u.city,
  SUM(CASE WHEN t.status = 'Completed' THEN 1 ELSE 0 END) as total_orders
FROM users u
JOIN trades t ON u.user_id = t.user_id
GROUP BY u.city
ORDER BY total_orders DESC
LIMIT 3;

-- 1. adımda trades ve users tabloları user_id üzerinden birleştirilir.
-- 2. adımda sadece tamamlanmış işlemleri hesaplamak için CASE WHEN ile 1 ya da 0 yapılarak toplama sağlanır.
-- 3. adımda şehir bazında gruplayıp işlemleri topluyoruz, azalan sırada sıralayıp LIMIT 3 ile ilk üç şehri alıyoruz.


-- ALTERNATİF KISA ÇÖZÜM & ALTERNATIVE SHORT SOLUTION

SELECT
  u.city,
  COUNT(*) AS total_orders
FROM trades t
JOIN users u ON t.user_id = u.user_id
WHERE t.status = 'Completed'
GROUP BY u.city
ORDER BY total_orders DESC
LIMIT 3;

-- 1. adımda trades ve users tablolarını user_id üzerinden birleştiriyoruz.
-- 2. adımda WHERE ile sadece tamamlanmış işlemleri bırakıyoruz.
-- 3. adımda şehir bazında gruplayıp işlemleri sayıyoruz, azalan sırada sıralayıp LIMIT 3 ile ilk üç şehri alıyoruz.



