-- [PRODUCT]        : 의류 쇼핑몰에서 판매중인 상품들의 상품 정보
-- [OFFLINE_SALE]   : 오프라인 상품 판매 정보

-- GROUP BY 상품코드 별
-- SELECT 매출액(판매가 * 판매량) AS SALES
-- INEER JOIN
-- ORDER BY 매출액 desc
--          ,상품코드 오름차순 asc


SELECT      
            P.PRODUCT_CODE,
            SUM(P.PRICE*O.SALES_AMOUNT) AS SALES -- 각 판매건들의 판매가*매출량들을 제품기준으로 합 

FROM        OFFLINE_SALE O
INNER JOIN  PRODUCT P
ON          O.PRODUCT_ID = P.PRODUCT_ID

GROUP BY    P.PRODUCT_CODE

ORDER BY    SALES DESC,
            P.PRODUCT_CODE