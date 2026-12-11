-- Data Science Skills

-- You are asked to find the most suitable candidates for a Data Science position. You need to identify candidates who are proficient in Python, Tableau, and PostgreSQL. Sort the output in ascending order by candidate ID.
-- Python, Tableau ve PostgreSQL konularında yetkin adayları belirlenmesi ve çıktıyı, aday kimliğine (candidate ID) göre artan sırada sıralanması istenmektedir. 


SELECT

    candidate_id
    
FROM candidates
WHERE skill IN ('Python','Tableau','PostgreSQL')
GROUP BY candidate_id
HAVING COUNT(DISTINCT skill) = 3
ORDER BY candidate_id;

-- 1. adımda tablodan candidate_id sütunu seçilip tablonun genelinde sadece uygun yetenekleri olan kişilere göre filtrelenip yine candidate_id göre gruplanmaktadır.
-- 2. adımda COUNT(DISTINCT skill) ile her adayın kaç farklı yeteneği olduğunu saymak ve (DISTINCT tekrar eden 'skill' bir kez sayar) HAVING ile de 3 yeteneğin hepsine sahip adayları filtrelenmektedir. 
