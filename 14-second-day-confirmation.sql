--Second Day Confirmation

--Assume you're given tables with information about TikTok user sign-ups and confirmations through email and text. New users on TikTok sign up using their email addresses, and upon sign-up, each user receives a text message confirmation to activate their account. Write a query to display the user IDs of those who did not confirm their sign-up on the first day, but confirmed on the second day.

-- TikTok'a kayıt olan kullanıcılardan kayıt gününden sonraki günde hesap onayı yapanların user_id'ye göre listelenmesi istenilmektedir.

SELECT 
    e.user_id
FROM emails e
JOIN texts t ON e.email_id = t.email_id
WHERE t.signup_action = 'Confirmed'
  AND t.action_date::date - e.signup_date::date = 1;

-- 1. adımda emails ve texts tablolarını email_id üzerinden birleştirmemiz 
-- 2. adımda sadece onaylanmış "Confirmed" mesajları alıyoruz.
-- 3. adımda kayıt ile onay arasında tam 1 gün olanları filtreliyoruz çünkü bizden sonraki gün yani ikinci gün onaylayanları. 

