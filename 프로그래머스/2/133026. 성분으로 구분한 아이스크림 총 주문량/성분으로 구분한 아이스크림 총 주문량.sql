-- [FIRST_HALF] : 아이스크림 가게의 상반기 주문 정보
-- [ICECREAM_INFO] : 테이블과 아이스크림 성분에 대한 정보

-- GROUP BY 상반기 동안 각 아이스크림 성분 타입
-- HAVING   성분 타입에 대한 아이스크림의 총주문량
-- 작은 순서대로 조회


SELECT      I.INGREDIENT_TYPE,
            SUM(H.TOTAL_ORDER) AS TOTAL_ORDER

FROM        FIRST_HALF H
INNER JOIN  ICECREAM_INFO I
ON          H.FLAVOR = I.FLAVOR

GROUP BY    I.INGREDIENT_TYPE

ORDER BY    TOTAL_ORDER ASC