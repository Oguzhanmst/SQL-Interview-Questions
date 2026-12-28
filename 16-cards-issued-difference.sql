-- Cards Issued Difference

-- Your team at JPMorgan Chase is preparing to launch a new credit card, and to gain some insights, you're analyzing how many credit cards were issued each month. Write a query that outputs the name of each credit card and the difference in the number of issued cards between the month with the highest issuance cards and the lowest issuance. Arrange the results based on the largest disparity.

-- Zorlaştırılması adına biraz farklı şekilde sorulmuştur ancak her kredi kartının en çok satış yapan ay ve en az satış yapan aylardaki satış farkı istenilmektedir. 


SELECT 
  card_name,
  MAX(issued_amount) - MIN(issued_amount) AS difference
FROM monthly_cards_issued
GROUP BY card_name
ORDER BY difference DESC;


-- 1. adımda card_name bazında grupluyoruz kredi kartı bazında sorgu yapılması istenilmektedir. 
-- 2. adımda her kart için MAX(issued_amount) - MIN(issued_amount) ile en yüksek ay ve en düşük ay arasındaki farkı buluyoruz
-- 3. adımda farka göre büyükten küçüğe sıralıyoruz. ORDER BY ... DESC 