-- Average Post Hiatus (Part 1)

-- Given a table of Facebook posts, for each user who posted at least twice in 2021, write a query to find the number of days between each user’s first post of the year and last post of the year in the year 2021. Output the user and number of the days between each user's first and last post.

-- 2021 yılında en az iki gönderisi olan her kullanıcı için bu kullanıcı yıl içindeki ilk göndersi ile son gönderisi arasında kaç gün geçtiğini bulan bir sorgu yazılması istenilmiştir. 

-- İstenilen ->

-- 2021 yılında en az iki gönderi olan kullanıcılar 
-- ilk ve son gönderisi arasındaki gün sayısını bulmak s

SELECT 

  user_id,
  (MAX(post_date)::date - MIN(post_date)::date) AS days_between

FROM posts
WHERE DATE_PART('year', post_date::DATE) = 2021
GROUP BY user_id
HAVING COUNT(post_id) >= 2;

-- 1. gün farkını alabilmek adına MAX ve MIN değeri alıyoruz çünkü istenilen ilk ve son tarih arası fark. 
-- 2. 2021 yılına göre filtreleyerek user_id bazında gruplamak gerekir. 
-- 3. HAVING COUNT(post_id) >= 2 ile en az 2 gönderisi olan kullanıcıların gruplarını bırakmak 