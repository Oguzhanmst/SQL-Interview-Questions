
-- Average Review Ratings

-- Given the reviews table, write a query to retrieve the average star rating for each product, grouped by month. The output should display the month as a numerical value, product ID, and average star rating rounded to two decimal places. Sort the output first by month and then by product ID.

-- `reviews` tablosunu temel alarak, her bir ürün için aylara göre gruplandırılmış ortalama yıldız puanını getiren bir sorgu yazın. Çıktıda ay sayısal bir değer olarak, ürün kimliği (product ID) ve iki ondalık basamağa yuvarlanmış ortalama yıldız puanı yer almalıdır. Sonuçları önce aya, ardından ürün kimliğine göre sıralayın.

SELECT 
  EXTRACT(MONTH FROM submit_date) AS mth,
  product_id AS product,
  ROUND(AVG(stars),2) AS avg_stars
FROM reviews
GROUP BY mth, product
ORDER BY mth, product;

-- 1. adımda EXTRACT ile submit_date içerisinden ay bilgisini sayı olarak alıyoruz.
-- 2. adımda ay ve ürün bazında gruplayıp AVG ile ortalama puanı alınıyor, öncelik ay olacak şekilde ilerlenmektedir. ROUND ile iki ondalığa yuvarlıyoruz.
-- 3. adımda sonuçları önce aya, sonra ürüne göre sıralıyoruz.