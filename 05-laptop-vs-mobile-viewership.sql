

--Assume you're given the table on user viewership categorised by device type where the three types are laptop, tablet, and phone. Write a query that calculates the total viewership for laptops and mobile devices where mobile is defined as the sum of tablet and phone viewership. Output the total viewership for laptops as laptop_views and the total viewership for mobile devices as mobile_views.

-- Bilgisayar, tablet ve telefon olarak üç farklı cihaz türüne göre ayrılmış izlenimleri toplam olarak göremek için bir sorgu yazılması istenilmektedir. Bilgisayarlar ve mobil cihazlar (tablet ve telefon izlenmelerinin toplamı olarak tanımlanmıştır)

  

SELECT

    SUM(CASE WHEN device_type = 'laptop' THEN 1 ELSE 0 END) AS laptop_views,

    SUM(CASE WHEN device_type IN ('tablet','phone') THEN 1 ELSE 0 END) AS mobile_views

FROM viewership;

-- 1. adımda laptop ve mobil (tablet + telefon) izlenme sayıları isteniyordu
-- 2. adımda CASE WHEN her satır için koşula bakıp 1 ya da 0 döndürmek toplamada kolaylık olacaktır. SUM bu değerleri toplayarak sayımı yapıyor.
-- AS ile sütun adlarını sorunun istediği şekilde veriyoruz. 

-- NOT : Sorguyu count ile yapmak isterseniz unutmayın ki count sadece null olmayanları sayar!! 
-- NOTE: If you wish to perform the query using `count`, keep in mind that `count` only counts non-null values!!


SELECT

    COUNT(CASE WHEN device_type = 'laptop' THEN 1 END) AS laptop_views,

    COUNT(CASE WHEN device_type IN ('tablet','phone') THEN 2 END) AS mobile_views

FROM viewership;