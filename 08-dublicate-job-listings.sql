
--Duplicate Job Listings

-- Assume you're given a table containing job postings from various companies on the LinkedIn platform. Write a query to retrieve the count of companies that have posted duplicate job listings.
-- Definition:
-- Duplicate job listings are defined as two job listings within the same company that share identical titles and descriptions.

-- Aynı başlık ve açıklamayla birden fazla ilan yayınlamış şirketlerin sayısı istenmektedir.


WITH duplicates AS (
  SELECT company_id
  FROM job_listings
  GROUP BY company_id, title, description
  HAVING COUNT(*) > 1
)
SELECT COUNT(DISTINCT company_id) AS duplicate_companies
FROM duplicates;


-- 1. adımda company_id, title ve descriptiona göre gruplayıp HAVING ile birden fazla tekrar eden ilanları buluyoruz.
-- 2. adımda bu şirketleri sayıyoruz. Bir şirketin birden fazla ilanı tekrarlanıyorsa CTE'de birden fazla kez görünür, bu yüzden COUNT(DISTINCT company_id) kullanılmaktadır. 