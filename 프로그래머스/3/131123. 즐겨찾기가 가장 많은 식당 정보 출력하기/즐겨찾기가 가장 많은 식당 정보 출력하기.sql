-- 테이블에서 음식종류별(GROUP BY)로 즐겨찾기수가 가장 많은(MAX) 식당의 음식
-- SELECT FOOD_TYPE	REST_ID	REST_NAME	FAVORITES
-- ORDER BY 음식 종류를 기준으로 내림차순
WITH MAX_V AS (
            SELECT      FOOD_TYPE AS M_FOOD_TYPE,
                        MAX(FAVORITES) AS M_FAVORITES

            FROM        REST_INFO
            GROUP BY    FOOD_TYPE
            )
            
            
SELECT      R.FOOD_TYPE,
            R.REST_ID,
            R.REST_NAME,
            R.FAVORITES
FROM        REST_INFO R
INNER JOIN  MAX_V M
ON          R.FAVORITES = M.M_FAVORITES
            AND R.FOOD_TYPE = M.M_FOOD_TYPE
ORDER BY    R.FOOD_TYPE DESC

# SELECT      *
# FROM        REST_INFO
# WHERE       FOOD_TYPE = '중식'