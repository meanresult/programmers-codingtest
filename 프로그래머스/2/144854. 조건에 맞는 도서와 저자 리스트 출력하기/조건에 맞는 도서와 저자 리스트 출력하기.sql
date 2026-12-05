-- [BOOK] 각 도서의 정보를 담은 테이블
-- [AUTHOR] 도서의 저자의 정보를 담은 테이블

-- WHERE        '경제' 카테고리에 속하는 도서들
-- SELECT       도서 ID(BOOK_ID), 저자명(AUTHOR_NAME), 출판일(PUBLISHED_DATE)
-- ORDER BY     출판일 

WITH BOOKE AS (
                SELECT      BOOK_ID,
                            AUTHOR_ID,
                            PUBLISHED_DATE 

                FROM        BOOK

                WHERE       CATEGORY = '경제'
                )

                
SELECT      B.BOOK_ID,
            A.AUTHOR_NAME,
            B.PUBLISHED_DATE 

FROM        BOOKE B
INNER JOIN  AUTHOR A
ON          B.AUTHOR_ID = A.AUTHOR_ID

ORDER BY    B.PUBLISHED_DATE