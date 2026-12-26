-- IBM db2 Product Analytics

--IBM is analyzing how their employees are utilizing the Db2 database by tracking the SQL queries executed by their employees. The objective is to generate data to populate a histogram that shows the number of unique queries run by employees during the third quarter of 2023 (July to September). Additionally, it should count the number of employees who did not run any queries during this period.
-- Display the number of unique queries as histogram categories, along with the count of employees who executed that number of unique queries.

WITH employee_queries AS (
  SELECT
    e.employee_id,
    COUNT(DISTINCT q.query_id) AS unique_queries
  FROM employees e
  LEFT JOIN queries q
    ON e.employee_id = q.employee_id
   AND q.query_starttime >= '2023-07-01'
   AND q.query_starttime <  '2023-10-01'
  GROUP BY e.employee_id
)
SELECT
  unique_queries,
  COUNT(employee_id) AS employee_count
FROM employee_queries
GROUP BY unique_queries
ORDER BY unique_queries;

-- 1. adımda tüm çalışanların gelmesi için employees tablosunu queries ile LEFT JOIN yapıyoruz. Çalışan ve sorgu eşleştirmesi
-- 2. adımda tarih filtresini WHERE yerine ON'a yazıyoruz. WHERE'de olsaydı sorgusu olmayan çalışanlar (NULL) elenecekti bu nedenle where işlemini join içine ekliyoruz. 
-- 3. adımda her çalışanın benzersiz sorgu sayısını bulup bu sayıya göre gruplayarak histogramı oluşturuyoruz.


-- NOT : Soruda oluşan tuzaklar mevcuttur örn olarak Where ile filtreleme yapıldığında NULL değerlerin gelmemesi

-- 1. JOIN yönü: FROM queries LEFT JOIN employees yazınca sadece sorgu çalıştıranlar gelir,
--    hiç sorgusu olmayan çalışanlar hiç görünmez. Tamamı istenen tablo (employees) solda olmalı.

-- 2. WHERE filtresi: LEFT JOIN'den sonra sağ tablonun sütunu (query_starttime) WHERE'de filtrelenirse
--    eşleşmeyen satırlar (NULL) elenir ve sorgu INNER JOIN gibi çalışır. Filtre ON kısmına yazılmalı.