-- 공간을 둘 이상 등록한 사람을 "헤비 유저"
-- 등록한 공간의 정보를 아이디 순으로 조회하는 SQL문
WITH HEAVY AS (

                SELECT      *
                FROM        PLACES
                GROUP BY    HOST_ID
                HAVING      COUNT(ID) >= 2
                ORDER BY    HOST_ID
                )
                
SELECT      P.ID,
            P.NAME,
            P.HOST_ID
FROM        PLACES P
INNER JOIN  HEAVY H
ON          P.HOST_ID = H.HOST_ID
ORDER BY    P.ID