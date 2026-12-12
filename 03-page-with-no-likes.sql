-- Page With No Likes

-- Assume you're given two tables containing data about Facebook Pages and their respective likes (as in "Like a Facebook Page").
-- Write a query to return the IDs of the Facebook pages that have zero likes. The output should be sorted in ascending order based on the page IDs.

-- Facebook sayfa verisi ve bu safaların beğeni sayılarına sahip olduğumuz iki tablo, Hiç beğenisi olmayan Facebook sayfalarının kimliklerini (ID'lerini) döndürecek bir sorgu yazılması istenilmektedir. Çıktı, sayfa kimliklerine göre artan sırada sıralanmalıdır.

SELECT 

  pages.page_id
  
FROM pages
LEFT JOIN page_likes 
ON pages.page_id = page_likes.page_id
WHERE z.user_id IS NULL
ORDER BY pages.page_id ASC;

-- 1. adımda tablo birleşiminde bizden istenen id (pages.page_id) seçilmektedir. İstenilene göre hiç beğenisi olmayan sayfa kimlikleri iki tablo birleşiminde null olarak gelmektedir.
-- 2. adımda WHERE ... IS NULL ile sadece bu sayfaları filtrelemek ve ID'ye göre sıralamaktır.
