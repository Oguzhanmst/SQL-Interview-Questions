-- Histogram of Tweets

-- In other words, group the users by the number of tweets they posted in 2022 and count the number of users in each group.
-- Kullanıcıları 2022 yılında gönderdikleri tweet sayısına göre gruplamak ve her bir gruptaki kullanıcıları saymak isteniyor.


WITH tweet_count AS (
    SELECT
        user_id,
        COUNT(*) as tweet_number
    FROM tweets
    WHERE tweet_date BETWEEN '2022-01-01' AND '2022-12-31'
    GROUP BY user_id
)

SELECT 
  COUNT(user_id) as user_number,
  tweet_number
FROM tweet_count
GROUP BY tweet_number
ORDER BY tweet_number 

-- 1. adımda (CTE) 2022 yılındaki tweetleri filtreleyip her kullanıcının kaç tweet attığı bulunmuştur. 
-- 2. adımda ise bu tweet sayılarına göre gruplayıp her grupta kaç kullanıcı olduğunu sayılmıştır. 