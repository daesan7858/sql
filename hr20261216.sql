-- 사장님 출력
SELECT *
 FROM EMPLOYEES
 WHERE MANAGER_ID IS NULL
;

-- King 이라는 사람을 출력
SELECT *
 FROM EMPLOYEES
 WHERE LAST_NAME = 'King'
;

-- 월급이 5000 이상인 직원정보
--- 직원번호, 직원이름, 월급, 부서정보
--- 월급많은 순서로
----    EMPLOYEE_ID(칼럼명)     직원번호(별칭, Alias)
SELECT  EMPLOYEE_ID             직원번호,
        FIRST_NAME              직원이름,
        LAST_NAME               성,
        SALARY                  월급,
        DEPARTMENT_ID           부서정보
 FROM EMPLOYEES
 WHERE SALARY >= 5000
 ORDER BY SALARY DESC
;
-- 전화번호에 100이 포함된 직원
SELECT E.employee_id                       직원번호,
       E.first_name || ' ' || E.LAST_NAME  이름,
       E.phone_number                      전화
 FROM EMPLOYEES E
 WHERE PHONE_NUMBER LIKE '%100%'
;
-- 90번 부서의 직원번호, 직원이름, 부서번호
SELECT EMPLOYEE_ID,
       FIRST_NAME,
       LAST_NAME,
       DEPARTMENT_ID
 FROM EMPLOYEES
 WHERE DEPARTMENT_ID = 90
;
-- 부서가 없는 직원번호, 직원이름, 월급, 상사번호, 부서번호
SELECT
    employee_id                     직원번호,
    first_name || ' ' || LAST_NAME  이름,
    salary,
    manager_id,
    department_id
 FROM
    employees
 WHERE DEPARTMENT_ID IS NULL
;
-- 부서번호가 60, 90 부서의 직원번호(번호, 이름, 이메일, 부서번호)
SELECT
    employee_id                     직원번호,
    first_name || ' ' || LAST_NAME  이름,
    email,
    department_id
FROM
    employees
WHERE DEPARTMENT_ID = 60 OR DEPARTMENT_ID = 90
-- order by first_name || ' ' || LAST_NAME asc
-- order by 이름 asc
order by 2 asc
;
-- 월급이 12000 이상인 직원의 번호, 이름, 이메일, 월급을 월급순으로 출력
-- 같은 월급이면 이름 오름차순
SELECT
    employee_id                     직원번호,
    first_name || ' ' || LAST_NAME  이름,
    email,
    salary
FROM
    employees
WHERE SALARY >= 12000
order by salary desc, 이름 asc
;
-- 월급이 10000~15000 인 직원의 사번, 이름, 월급, 부서번호
SELECT
    employee_id                     직원번호,
    first_name || ' ' || LAST_NAME  이름,
    salary,
    department_id
FROM
    employees
WHERE SALARY BETWEEN 10000 AND 15000
ORDER BY SALARY DESC;
-- 직원이름이 GRANT 인 직원을 찾으세요
-- UPPER(), LOWER(), INITCAP()
SELECT
    employee_id                     직원번호,
    first_name || ' ' || LAST_NAME  이름,
    department_id
FROM
    employees
WHERE UPPER(FIRST_NAME) = 'GRANT' or UPPER(last_name) = 'GRANT'
;
-- 사번, 월급, 10% 인상한 월급
SELECT
    employee_id                     사번,
    first_name || ' ' || last_name  이름,
    salary                          월급,
    salary * 1.1                    "10% 인상된 월급"
FROM
    employees
;
-- 사번, 이름, 월급, 보너스 연봉, 부서
-- 보너스 : 월급*보너스퍼센트
-- 데이터가 NULL일 때 처리 명령 : NVL(COMMISSION_PCT, 0)
-- NULL 값이 일반값을 게산하면 결과 = NULL
-- 연봉 : 월급 * 12 + 보너스
SELECT
    employee_id                                 사번,
    first_name || ' ' || last_name              이름,
    salary                                      월급,
    --commission_pct                            보너스퍼센트,
    NVL(COMMISSION_PCT, 0)                      보너스퍼센트,
    NVL(salary * commission_pct, 0)             보너스,
    SALARY*12 + NVL(salary * commission_pct,0)  연봉,
    department_id                               부서
 FROM
    employees
;

-- 날짜 처리 ---------------------------------------
ALTER SESSION SET NLS_DATE_FORMAT='YYYY-MM-DD HH24:MI:SS'

SELECT 7 / 2 FROM DUAL;      -- 3.5

SELECT SYSDATE FROM DUAL;    -- 2026-12-16 05:40:10

-- 어제, 오늘, 내일
SELECT SYSDATE - 1   어제,
       SYSDATE       오늘,
       SYSDATE + 1   내일
 FROM DUAL;
-- 일주일 전 날짜, 현재, 일주일 후 날짜
SELECT SYSDATE - 7   전,
       SYSDATE       현재,
       SYSDATE + 7   후
 FROM DUAL;
 
SELECT SQRT(4), ROUND(SQRT(2), 3)
 -- 수학에서 SQRT() 안에는 음수가 안된다
 FROM DUAL;
-- 변환 함수
 TO_DATE(문자)        -> 날짜
 TO_NUMBER(문자)      -> 숫자
 TO_CHAR(날짜)        -> 문자
 TO_CHAR(문자, 포맷)  -> 문자형식
 
반올림 ROUND(실수, 자리수)
            ROUND(123.45678, 3) -> 123.457
짤림 TRUNC(실수, 자리수)
            TRUNC(123.45678, 3) -> 123.456
            
SELECT SYSDATE            년월일시분초,
       SYSTIMESTAMP       년월일시분초나노초
    FROM DUAL;
-- 2027년 12 25일 -> 내년 X-MAS 까지 몇일 남았냐 : 날짜1 - 날짜2
-- 날짜는 문자로 표시 '2027-12-25'
SELECT
    TO_DATE('2027-12-25') - SYSDATE
 FROM DUAL;
-- 년도에 따른 날짜 계산법
   년 * 365.2422 일 : 윤년포함
-- 월별처리
-- ADD_MONTHS(날짜,숫자)
SELECT ADD_MONTHS(SYSDATE, 1) 한달후,
       ADD_MONTHS(SYSDATE, -1) 한달전
 FROM DUAL;
-- MONTH_BETWEEN(날짜1,날짜2)
SELECT SYSDATE FROM DEPARTMENTS;

-- 각 직원 근무년수
SELECT employee_id                                  직원번호,
       CONCAT(CONCAT(FIRST_NAME, ' '), LAST_NAME)   직원이름,
       hire_date                                    입사일,
       ROUND((SYSDATE - HIRE_DATE)/365.2422)        근무연수,
       ROUND(MONTHS_BETWEEN(SYSDATE, HIRE_DATE)/12) 근무연수2
 FROM EMPLOYEES;
 
-- 입사월의 첫번째 날짜와 마지막 날짜
SELECT EMPLOYEE_ID                                        사번,
       TO_CHAR(HIRE_DATE, 'YYYY-MM-DD')                   입사일,
       TO_CHAR(TRUNC(HIRE_DATE, 'MONTH'), 'YYYY-MM-DD')   "입사월의 첫번째 날짜",
       TO_CHAR(LAST_DAY(HIRE_DATE), 'YYYY-MM-DD')         "입사월의 마지막 날짜"
 FROM EMPLOYEES;
 
SELECT NEXT_DAY(SYSDATE, '화요일')
      FROM DUAL;

문자 함수
SELECT LENGTH('대한민국 KOREA 2026'),   -- 15 문자
        LENGTHB('대한민국 KOREA 2026')  -- 23 BYTE
 FROM DUAL;
SELECT SUBSTRB('ABCDEFG', 1, 4), SUBSTRB('가나다라마바사', 1, 4)
      FROM DUAL;

-- 모든 FORMAT 소수이하 자동 반올림
SELECT TO_CHAR(12345.56789, '999,999,999.000')
 FROM DUAL;     --12,345.568

SELECT TO_CHAR(123456789, '99,999')
 FROM DUAL;     -- #######

SELECT SYSDATE,
        TO_CHAR(SYSDATE, 'AM')
 FROM DUAL;

SELECT SYSDATE,
        TO_CHAR(SYSDATE, 'YYYY'),
        TO_CHAR(SYSDATE, 'YYY'),
        TO_CHAR(SYSDATE, 'YY'),
        TO_CHAR(SYSDATE, 'MONTH'),      -- December 韓:12월
        TO_CHAR(SYSDATE, 'MON'),        -- Dec      韓:12월
        TO_CHAR(SYSDATE, 'DAY'),        -- 수요일
        TO_CHAR(SYSDATE, 'DD'),         -- 16 일
        TO_CHAR(SYSDATE, 'D'),          -- 4 (요일 숫자 1(일)~7)
        TO_CHAR(SYSDATE, 'DY')          -- 수
 FROM DUAL;

SELECT  EMPLOYEE_ID,
        SALARY,
        COMMISSION_PCT,
        NVL(COMMISSION_PCT, 0),
        --NVL(COMMISSION_PCT, ' ') : 에러- TYPE이 다름
        DECODE (COMMISSION_PCT, NULL, '보너스없음'
                                    , COMMISSION_PCT * SALARY)
 FROM EMPLOYEES;

-- 요일을 한자로 출력
-- 日月火水木金土日  曜日
SELECT  SYSDATE                     날짜,
        TO_CHAR(SYSDATE, 'DY')      요일,
        DECODE(TO_CHAR(TO_DATE('2026-12-25'), 'DY'), '일', '日',
                                                     '월', '月',
                                                     '화', '火',
                                                     '수', '水',
                                                     '목', '木',
                                                     '금', '金',
                                                     '토', '土',
                                                     '일', '日'
                                )   曜日
 FROM DUAL;
 
-- 직원번호 중 가장 큰 숫자는
SELECT  MAX(EMPLOYEE_ID)
 FROM EMPLOYEES;
-- 신입사원 입사
INSERT INTO EMPLOYEES (EMPLOYEE_ID, FIRST_NAME, LAST_NAME, EMAIL, PHONE_NUMBER, HIRE_DATE, JOB_ID,
                        SALARY, COMMISSION_PCT, MANAGER_ID, DEPARTMENT_ID )
 VALUES               ( 207,          '보검',       '박',  'PARKBK',    NULL,      SYSDATE, 'IT_PROG',
                        NULL,     NULL,            NULL,       NULL);
INSERT INTO EMPLOYEES (EMPLOYEE_ID, FIRST_NAME, LAST_NAME, EMAIL, PHONE_NUMBER, HIRE_DATE, JOB_ID,
                        SALARY, COMMISSION_PCT, MANAGER_ID, DEPARTMENT_ID )
 VALUES               ( 208,          '원영',       '장',  'CIRCLE0',    NULL,      SYSDATE, 'IT_PROG',
                        NULL,     NULL,            NULL,       NULL);

COMMIT;
-- 직원수 몇명이냐
SELECT COUNT(*)
 FROM EMPLOYEES;
-- 부서번호가 60번인 인원수
SELECT COUNT(*)
 FROM EMPLOYEES
 WHERE DEPARTMENT_ID = 60;
-- 입사년월이 17년 2월인 사원출력
SELECT  EMPLOYEE_ID                         사번,
        FIRST_NAME || ' ' || LAST_NAME      이름,
        HIRE_DATE                           입사일,
        JOB_ID                              담당업무
 FROM EMPLOYEES
 WHERE TO_CHAR(HIRE_DATE, 'YYYY-MM') = '2017-02'
 --WHERE HIRE_DATE LIKE '17/02%';                               ---비추
 --WHERE HIRE_DATE BETWEEN '17/02/01' AND LAST_DAY('17/02/01')  ---비추
 ORDER BY HIRE_DATE ASC;
-- '17/02/07' 에 입사한 사람출력
SELECT  EMPLOYEE_ID                         사번,
        FIRST_NAME || ' ' || LAST_NAME      이름,
        TO_CHAR(HIRE_DATE, 'YYYY-MM-DD')    입사일,
        JOB_ID                              담당업무
 FROM EMPLOYEES
 WHERE TO_CHAR(HIRE_DATE, 'YYYY-MM-DD') = '2017-02-07'
 ORDER BY 이름 ASC;
-- 오늘 입사한 사람
SELECT  EMPLOYEE_ID                         사번,
        FIRST_NAME || ' ' || LAST_NAME      이름,
        TO_CHAR(HIRE_DATE, 'YYYY-MM-DD')    입사일,
        JOB_ID                              담당업무
 FROM EMPLOYEES
 WHERE TO_CHAR(HIRE_DATE, 'YYYY-MM-DD') = TO_CHAR(SYSDATE, 'YYYY-MM-DD');
-- 화요일 입사자를 출력
SELECT  EMPLOYEE_ID                         사번,
        FIRST_NAME || ' ' || LAST_NAME      이름,
        TO_CHAR(HIRE_DATE, 'YYYY-MM-DD')    입사일,
        TO_CHAR(HIRE_DATE, 'DY')            입사요일,
        JOB_ID                              담당업무
 FROM EMPLOYEES
 WHERE TO_CHAR(HIRE_DATE, 'DY') = '화'
 ORDER BY HIRE_DATE ASC; 
-- 입사후 일주일 이내인 직원명단
SELECT  EMPLOYEE_ID                         사번,
        FIRST_NAME || ' ' || LAST_NAME      이름,
        TO_CHAR(HIRE_DATE, 'YYYY-MM-DD')    입사일,
        JOB_ID                              담당업무
 FROM EMPLOYEES
 WHERE TO_DATE(TO_CHAR(SYSDATE, 'YYYY-MM-DD')) - TO_DATE(TO_CHAR(HIRE_DATE, 'YYYY-MM-DD')) <= 7;
 -- WHERE HIRE_DATE BETWEEN SYSDATE-7 AND SYSDATE;  (TO_DATE(TO_CHAR())은 생략해서 적음)
 
--------------------------------------------------------
-- 사번, 이름, 부서명
SELECT  EMPLOYEE_ID, DEPARTMENT_ID
 FROM EMPLOYEES;
 
-- 중복을 제외한 부서번호 출력
SELECT  DISTINCT DEPARTMENT_ID
 FROM EMPLOYEES
 ORDER BY DEPARTMENT_ID;  -- 11개 + NULL : 12개

-- DEPARTMENTS TABLE 부서는 27개 -> 
10	Administration
20	Marketing
30	Purchasing
40	Human Resources
50	Shipping
60	IT
70	Public Relations
80	Sales
90	Executive
100	Finance
110	Accounting

-- DEPARTMENTS TABLE 부서 27개

-- 사번, 이름 부서명
-- DECODE -> ORACLE 전용
SELECT  EMPLOYEE_ID                         사번,
        FIRST_NAME || ' ' || LAST_NAME      이름,
        DECODE(DEPARTMENT_ID,   10, 	'Administration',
                                20,	    'Marketing',
                                30,	    'Purchasing',
                                40,	    'Human Resources',
                                50,	    'Shipping',
                                60,	    'IT',
                                70,	    'Public Relations',
                                80,	    'Sales',
                                90,	    'Executive',
                                100,	'Finance',
                                110,	'Accounting',
                                        '부서 없음'
        )  AS  부서명
 FROM EMPLOYEES
 ORDER BY EMPLOYEE_ID;

-- CASE WHEN : ANSI SQL 표준 -> ORACLE, MYSQL, MSSQL, POSTGRESQL 다 적용됨
SELECT  EMPLOYEE_ID                         사번,
        FIRST_NAME || ' ' || LAST_NAME      이름,
        CASE DEPARTMENT_ID
          WHEN 10  THEN	'Administration'
          WHEN 20  THEN	'Marketing'
          WHEN 30  THEN	'Purchasing'
          WHEN 40  THEN	'Human Resources'
          WHEN 50  THEN	'Shipping'
          WHEN 60  THEN	'IT'
          WHEN 70  THEN	'Public Relations'
          WHEN 80  THEN	'Sales'
          WHEN 90  THEN	'Executive'
          WHEN 100 THEN	'Finance'
          WHEN 110 THEN	'Accounting'
          ELSE          '부서 없음'
        END                      AS  부서명
 FROM EMPLOYEES
 ORDER BY EMPLOYEE_ID;