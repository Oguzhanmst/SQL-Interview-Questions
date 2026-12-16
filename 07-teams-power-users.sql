-- Team Power Users

-- Write a query to identify the top 2 Power Users who sent the highest number of messages on Microsoft Teams in August 2022. Display the IDs of these 2 users along with the total number of messages they sent. Output the results in descending order based on the count of the messages.

-- 2022 yılının ağustos ayında teams üzerinde en çok mesaj göndermiş ilk 2 kullanıcının bulunması istenilmektedir. 


SELECT 
  sender_id,
  COUNT(*) AS message_count
FROM messages
WHERE sent_date >= '2022-08-01'
  AND sent_date < '2022-09-01'
GROUP BY sender_id
ORDER BY message_count DESC
LIMIT 2;

-- 1. adımda sender_id ve mesaj sayısı seçiliyor (her satır bir mesaj)
-- 2. adımda Ağustos 2022 ye göre filtreleniyor ve kullanıcı bazında gruplanıyor çünkü en çok mesaj atan kullanıcı istenilmektedir. 
-- 3. adımda mesaj sayısına göre büyükten küçüğe sıralanıp LIMIT 2 ile ilk iki kullanıcı alınıyor 