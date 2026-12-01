-- [ANIMAL_INS] : 동물 보호소에 들어온 동물의 정보
-- [ANIMAL_OUTS] : 동물 보호소에서 입양 보낸 동물의 정보

-- 데이터 유실
-- JOIN - 입양을 간 기록은 있는데, 보호소에 들어온 기록이 없는 
-- ORDER BY - 동물의 ID와 이름을 ID 순으로 조회하는 SQL문을 작성



SELECT      O.ANIMAL_ID,
            O.NAME

FROM        ANIMAL_OUTS O

LEFT JOIN   ANIMAL_INS I
ON          O.ANIMAL_ID = I.ANIMAL_ID

WHERE       I.ANIMAL_ID IS NULL

ORDER BY    O.ANIMAL_ID,
            O.NAME
