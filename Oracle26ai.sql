SELECT 'Connected Successfully' AS STATUS
FROM DUAL;

CREATE TABLE RESUMES (
    ID NUMBER,
    CATEGORY VARCHAR2(100),
    MATCH_SCORE NUMBER
);


SELECT table_name
FROM user_tables
WHERE table_name = 'RESUMES';

SELECT CATEGORY,
       COUNT(*) AS TOTAL_CANDIDATES
FROM RESUMES
GROUP BY CATEGORY
ORDER BY TOTAL_CANDIDATES DESC;


SELECT CATEGORY,
       ROUND(AVG(MATCH_SCORE),2) AS AVG_SCORE
FROM RESUMES
GROUP BY CATEGORY
ORDER BY AVG_SCORE DESC;



SELECT *
FROM RESUMES
ORDER BY MATCH_SCORE DESC
FETCH FIRST 10 ROWS ONLY;

--Candidate Analytics
SELECT COUNT(*) AS TOTAL_CANDIDATES
FROM RESUMES;

--Business Question:
--How many candidates are available in the talent pool?


--Category-wise Hiring Pool
SELECT CATEGORY,
       COUNT(*) AS TOTAL_CANDIDATES
FROM RESUMES
GROUP BY CATEGORY
ORDER BY TOTAL_CANDIDATES DESC;

--Business Question:
--Which job categories have the largest candidate pool?


--Average Match Score by Category
SELECT CATEGORY,
       ROUND(AVG(MATCH_SCORE),2) AVG_SCORE
FROM RESUMES
GROUP BY CATEGORY
ORDER BY AVG_SCORE DESC;

--Business Question:
--Which category has the strongest candidate quality?

--High-Potential Candidates
SELECT *
FROM RESUMES
WHERE MATCH_SCORE >= 80
ORDER BY MATCH_SCORE DESC;

--Business Question:
--Which candidates should recruiters contact first?

--Hiring Funnel
SELECT
COUNT(CASE WHEN MATCH_SCORE >= 80 THEN 1 END) AS SELECTED,
COUNT(CASE WHEN MATCH_SCORE BETWEEN 60 AND 79 THEN 1 END) AS REVIEW,
COUNT(CASE WHEN MATCH_SCORE < 60 THEN 1 END) AS REJECTED
FROM RESUMES;

--Business Question:
--How many candidates fall into each recruitment stage?


--Top 5 Categories by Match Quality
SELECT CATEGORY,
       ROUND(AVG(MATCH_SCORE),2) AVG_SCORE
FROM RESUMES
GROUP BY CATEGORY
ORDER BY AVG_SCORE DESC
FETCH FIRST 5 ROWS ONLY;

--Business Question:
--Which departments have the strongest applicants?

--Skill Gap Analysis

DESC RESUMES;

--Talent Availability
SELECT CATEGORY,
       COUNT(*) TOTAL
FROM RESUMES
GROUP BY CATEGORY
HAVING COUNT(*) > 100;

--Business Question:
--Which job roles have abundant talent available?