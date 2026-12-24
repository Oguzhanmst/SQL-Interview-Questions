--App Click-through Rate (CTR)

-- Assume you have an events table on Facebook app analytics. Write a query to calculate the click-through rate (CTR) for the app in 2022 and round the results to 2 decimal places.
-- Definition and note:
-- Percentage of click-through rate (CTR) = 100.0 * Number of clicks / Number of impressions To avoid integer division, multiply the CTR by 100.0, not 100.

-- Tıklanma (click) ve gösterim (impression) oranı ile ctr hesaplanmasını istenilmektedir. virgülden sonra iki basamak ile

--100,0 * Tıklama sayısı / Gösterim sayısı
SELECT 
  app_id,
  ROUND(
        100.0 * 
        COUNT(*) FILTER (WHERE event_type = 'click') / 
        COUNT(*) FILTER (WHERE event_type = 'impression'),
    2) as ctr
FROM events
WHERE EXTRACT(YEAR FROM timestamp) = '2022'
GROUP BY app_id
ORDER BY app_id DESC

-- 1. Adımda 2022 yılında göre filtrelemek ve app id göre gruplaması yapılmalıdır. 
-- 2. Adımda ise COUNT özelliğine ek olarak özel koşul ekleyebilmek için FILTER kullanıyoruz bu count(), avg(), SUM() gibi fonskiyonlara özel koşul eklememize yarar. 

-- NOT : bölmenin sorunsuz olabilmesi için dilerseniz eğer impression satırsı 0 gelirse 0 bölmede sorun olamaması adına COUNT(*) FILTER (WHERE event_type = 'impression') için NULLIF kullanabilirsiniz. 
-- Örn : NULLIF(COUNT(*) FILTER (WHERE event_type = 'impression'),0) -> değer sıfır gelirse null döndür demektir.