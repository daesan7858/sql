CREATE TABLE  MEMBER_TBL 
(
    NUM       NUMBER( 6, 0  ) PRIMARY KEY  NOT NULL -- 자동증가 
,   NAME      VARCHAR2( 300 ) NOT NULL
,   PHONE     VARCHAR2( 20  ) NOT NULL
,   EMAIL     VARCHAR2( 320 ) NOT NULL
,   POST      VARCHAR2( 7   )    
,   ADDR1     VARCHAR2( 300 )      
,   ADDR2     VARCHAR2( 200 ) 
,   BDATE     DATE            
,   GENDER    VARCHAR2(1)        CHECK( GENDER IN (NULL, 'M', 'F') )   --  M / F  male/female
,   FAV       VARCHAR2(200)      -- 운동/독서/영화감상/음악/등산      
,   MEMO      VARCHAR2(4000)   
,   INDATE    DATE               DEFAULT   SYSDATE                  -- 기본값 : 오늘
)
;

DROP TABLE MYCLASS_TBL;
CREATE TABLE  MYCLASS_TBL 
(
    NUM       NUMBER( 6, 0  )   primary key
,   NAME      VARCHAR2( 300 )   NOT NULL 
,   PHONE     VARCHAR2( 20  )   NOT NULL UNIQUE
,   EMAIL     VARCHAR2( 320 )   UNIQUE
,   GENDER    VARCHAR2(1)       CHECK ( GENDER IN (  'M', 'F' )  ) 
,   INDATE    DATE              DEFAULT   SYSDATE                 
)
;

SELECT * FROM MYCLASS_TBL;

INSERT INTO  MYCLASS_TBL (NUM, NAME,    PHONE,           EMAIL,              GENDER)
 VALUES                  (1,  '허태훈', '010-7561-1447', 'HAWKY7@NAVER.COM', 'M');

INSERT INTO  MYCLASS_TBL (NUM, NAME,    PHONE,           EMAIL,              GENDER)
 VALUES                  (2,  '카리나', '010-7561-1234', 'KARINA@NAVER.COM', 'F');

INSERT INTO  MYCLASS_TBL (NUM, NAME,    PHONE,           EMAIL,              GENDER)
 VALUES                  (3,  '장원영', '010-1243-1234', 'JJANG@NAVER.COM',  'F');

INSERT INTO  MYCLASS_TBL (NUM, NAME,    PHONE,           EMAIL,              GENDER)
 VALUES                  (4,  '미나미', '010-9999-1234', 'MINAMI@NAVER.COM',  NULL);
 
INSERT INTO  MYCLASS_TBL (NUM, NAME,    PHONE,           EMAIL,              GENDER)
 VALUES                  (6,  '윈터', '010-2222-3333', 'WINTER@NAVER.COM', 'F'); 

COMMIT;


-- 입력되지 않는 오류 DATA
-- PRIMARY KEY 중복방지
-- 오류 보고 -
-- ORA-00001: 무결성 제약 조건(TEST.SYS_C008449)에 위배됩니다
INSERT INTO  MYCLASS_TBL (NUM, NAME,    PHONE,           EMAIL,              GENDER)
 VALUES                  (1,  '박태훈', '010-7561-1447', 'HAWKY7@NAVER.COM', 'M');

-- UNIQUE : PHONE 번호 중복
-- 오류 보고 -
-- ORA-00001: 무결성 제약 조건(TEST.SYS_C008450)에 위배됩니다
INSERT INTO  MYCLASS_TBL (NUM, NAME,    PHONE,           EMAIL,              GENDER)
 VALUES                  (5,  '카리나2', '010-7561-1234', 'KARINA2@NAVER.COM', 'F');

-- CHECK : DOMAIN제약조건 위반
-- SQL 오류: ORA-12899: "TEST"."MYCLASS_TBL"."GENDER" 열에 대한 값이 너무 큼(실제: 6, 최대값: 1)
INSERT INTO  MYCLASS_TBL (NUM, NAME,    PHONE,           EMAIL,              GENDER)
 VALUES                  (5,  '카리나', '010-7561-1234', 'KARINA2@NAVER.COM', '여자');

--  ORA-02290: 체크 제약조건(TEST.SYS_C008454)이 위배되었습니다
INSERT INTO  MYCLASS_TBL (NUM, NAME,    PHONE,           EMAIL,              GENDER)
 VALUES                  (6,  '윈터', '010-2222-3333', 'WINTER@NAVER.COM', 'A'); 

COMMIT; 

 

-------------------------------------------
자료 조회

-- '카리나' 를 검색
SELECT      NUM, NAME, PHONE
 FROM       MYCLASS_TBL
 WHERE      NAME = '카리나';
 
SELECT      NUM, NAME, PHONE, EMAIL, GENDER, INDATE
 FROM       MYCLASS_TBL
 WHERE      NAME = '카리나';
 
 -- 함수 가능
SELECT      NUM, 
            NAME, 
            PHONE, 
            LOWER(EMAIL), 
            GENDER, 
            TO_CHAR(INDATE, 'YYYY-MM-DD HH24:MI:SS') 
 FROM       MYCLASS_TBL
 WHERE      NAME = '카리나';
 

-- WHERE 조건 
>, <, >=, <=, = , !=(<>)
NOT, AND, OR
범위 (90~100): KOR  BETWEEN 90 AND 100  
GENDER   IN ('M', 'F' )
  GENDER = 'M' OR GENDER = 'F'
IS NULL : NULL 비교 (= NULL 은 에러)   
  
남자 중에서 국어점수 90~100
WHERE  GENDER = 'M'
 AND   KOR  BETWEEN  90 AND 100

조건 문자열 패턴 비교

전화가 010 으로 시작하는 번호를 출력 
% : 0 개의 글자이상
~시작하는 LIKE    '010%'
~끝나는   LIKE    '%010' 
~을 포함하는 LIKE '%010%' -- 시작, 중간, 끝 다 가능

한개의 글자  - _ : 반드시 1개의 글자
  LIKE '김_'

SELECT
    NUM,
    NAME,
    PHONE,
    EMAIL,
    GENDER,
    INDATE
FROM
    MYCLASS_TBL
WHERE 
    PHONE  LIKE  '%-7561-%';
    
-- 여자
  
SELECT
    num,
    name,
    phone,
    email,
    gender,
    indate
FROM
    myclass_tbl
WHERE    
    GENDER = 'F'
;


번호 1, 3, 4
SELECT *
 FROM  MYCLASS_TBL
 WHERE NUM = 1
  OR   NUM = 3
  OR   NUM = 4;
  
SELECT *
 FROM  MYCLASS_TBL
 WHERE NUM IN ( 1, 3, 4 );
 
-- 2026년 12월 15일 입사한 사람 출력
SELECT      NUM,
            NAME,
            PHONE,
            EMAIL,
            GENDER,
            TO_CHAR(INDATE, 'YYYY-MM-DD HH24:MI:SS')
 FROM       MYCLASS_TBL
 -- WHERE      TO_CHAR(INDATE, 'YYYY-MM-DD')  = '2026-12-15'
 WHERE      TO_CHAR(INDATE, 'YYYY-MM-DD HH24:MI:SS') 
     BETWEEN '2026-12-15 00:00:00' AND  '2026-12-15 23:59:59'
 ORDER BY   NAME  ASC
 ;

  
  
  
  







