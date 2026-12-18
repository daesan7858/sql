-- 집계 함수: AGGREGATE 함수
-- NULL 값은 제외하고 계산함
COUNT()
MIN()
MAX()
SUM()
AVG()

-- 직원인원수, 월급합, 평균월급, 최대월급, 최소월급
SELECT  COUNT(EMPLOYEE_ID)      직원인원수,
        SUM(SALARY)             월급합,
        ROUND(AVG(SALARY), 2)             평균월급,
        MAX(SALARY)             최대월급,
        MIN(SALARY)             최소월급
 FROM EMPLOYEES;

-- 직원수
SELECT COUNT(*), COUNT(EMPLOYEE_ID), COUNT(SALARY)
 FROM EMPLOYEES;      -- 109, 109, 107
-- 월급평균
SELECT 691416 / 107
 FROM DUAL;
-- 부서수
SELECT  COUNT(*), COUNT(DEPARTMENT_ID), COUNT(DISTINCT DEPARTMENT_ID)
 FROM EMPLOYEES;                            --106

SELECT  COUNT(DEPARTMENT_ID)
 FROM DEPARTMENTS;                          --27

-- 분산 VARIANCE(), 표준편차 STDDEV()
SELECT VARIANCE(salary), STDDEV(salary), AVG(SALARY)
       FROM employees;

-- 일반칼럼, 집계함수는 같이 사용할 수 없다(표 줄수가 다르니까) | GROUP BY는 가능
-- ORA-00937: 단일 그룹의 그룹 함수가 아닙니다
SELECT  DEPARTMENT_ID  부서번호, SUM(SALARY) 부서별월급합
 FROM EMPLOYEES;

-- 부서별 월급합
SELECT  DEPARTMENT_ID  부서번호, SUM(SALARY) 부서별월급합
 FROM EMPLOYEES
 GROUP BY DEPARTMENT_ID
 ORDER BY DEPARTMENT_ID;

-- 부서 50, 60, 80번 부서가 아닌 인원수, 월급합, 월급평균
SELECT  COUNT(EMPLOYEE_ID)                          인원수,
        SUM(SALARY)                                 월급합,
        TO_CHAR(AVG(SALARY), '999,990.000')         월급평균
 FROM EMPLOYEES
 WHERE DEPARTMENT_ID NOT IN(50, 60, 80);
 
-- 부서별 인원수, 월급합
SELECT  DEPARTMENT_ID                부서번호,
        COUNT(EMPLOYEE_ID)           부서별인원수,
        SUM(SALARY)                  월급합
 FROM EMPLOYEES
 GROUP BY DEPARTMENT_ID
 ORDER BY DEPARTMENT_ID;
 
----------------------------------------
SQL문 실행순서
FROM -> WHERE -> GROUP BY -> SELECT -> ORDER BY
따라서 SELECT에서 AS로 만든 이름은 그 전단계에선 쓰지 못함
----------------------------------------

-- 부서별 인원수가 5명이상인 부서번호
SELECT  DEPARTMENT_ID                부서번호,
        COUNT(EMPLOYEE_ID)           부서별인원수
 FROM EMPLOYEES
 GROUP BY DEPARTMENT_ID
 HAVING COUNT(EMPLOYEE_ID) >= 5  -- 집계함수로 조건
 ORDER BY DEPARTMENT_ID;
-- 부서별 월급총계가 20000 이상인 부서번호
SELECT  DEPARTMENT_ID               부서번호,
        SUM(SALARY)                 부서별월급총계
 FROM EMPLOYEES
 GROUP BY DEPARTMENT_ID
 HAVING SUM(SALARY) >= 20000
 ORDER BY DEPARTMENT_ID;
-- JOB_ID 별 인원수 
SELECT  JOB_ID                      직업번호,
        COUNT(EMPLOYEE_ID)          인원수
 FROM EMPLOYEES
 GROUP BY JOB_ID
 ORDER BY JOB_ID;

SELECT  JOB_ID                      직업번호,
        COUNT(EMPLOYEE_ID)          인원수
 FROM EMPLOYEES
 GROUP BY ROLLUP(JOB_ID)   -- 인원수의 합도 추가로 출력
 ORDER BY JOB_ID;

SELECT  JOB_ID                      직업번호,
        COUNT(EMPLOYEE_ID)          인원수
 FROM EMPLOYEES
 GROUP BY CUBE(JOB_ID)   -- 인원수의 합도 추가로 출력
 ORDER BY JOB_ID;
 
-- 부서별 모으고 같은부서는 직업별 인원수, 월급평균
SELECT  DEPARTMENT_ID                               부서별,
        JOB_ID                                      직업별,
        COUNT(EMPLOYEE_ID)                          인원수,
        TO_CHAR(AVG(SALARY), '999,990.000')         월급평균
 FROM EMPLOYEES
 GROUP BY DEPARTMENT_ID, JOB_ID
 ORDER BY DEPARTMENT_ID, JOB_ID;

SELECT  DEPARTMENT_ID                               부서별,
        JOB_ID                                      직업별,
        COUNT(EMPLOYEE_ID)                          인원수,
        TO_CHAR(AVG(SALARY), '999,990.000')         월급평균
 FROM EMPLOYEES
 GROUP BY ROLLUP(DEPARTMENT_ID, JOB_ID)
 ORDER BY DEPARTMENT_ID, JOB_ID;

SELECT  DEPARTMENT_ID                               부서별,
        JOB_ID                                      직업별,
        COUNT(EMPLOYEE_ID)                          인원수,
        TO_CHAR(AVG(SALARY), '999,990.000')         월급평균
 FROM EMPLOYEES
 GROUP BY CUBE(DEPARTMENT_ID, JOB_ID)
 ORDER BY DEPARTMENT_ID, JOB_ID;

----------------------------------------------------
결합연산자 - 줄단위 결합
 조건 - 두 테이블의 결합될 칸의 수와 칸들의 타입이 동일해야한다.
1. UNION        중복 제거
2. UNION ALL    중복 포함
3. INTERSECT    교집합 : 공통부분
4. MINUS        차집합 : A - B

SELECT * FROM EMPLOYEES WHERE DEPARTMENT_ID = 80;   --34
SELECT * FROM EMPLOYEES WHERE DEPARTMENT_ID = 50;   --45

SELECT * FROM EMPLOYEES WHERE DEPARTMENT_ID = 80
UNION
SELECT * FROM EMPLOYEES WHERE DEPARTMENT_ID = 50;   --79

-- 주의 : 칼럼수가 같고 칼럼끼리 TYPE 같으면 가능하다
SELECT EMPLOYEE_ID, FIRST_NAME          FROM EMPLOYEES
UNION
SELECT DEPARTMENT_ID, DEPARTMENT_NAME   FROM DEPARTMENTS;

---------------------------------------------------
SUBQUERY : QUERY 문 안에 QUERY 가 들어간다 -> 쿼리~~(서브쿼리~~);
-- () 안에는 ORDER BY는 사용불가
-- 두번 물어봐야할 때 사용

-- IT 부서의 직원정보를 출력하시오
1. IT 부서의 부서번호 : 60
SELECT  DEPARTMENT_ID
 FROM DEPARTMENTS
 WHERE DEPARTMENT_NAME = 'IT';  -- 60

2. 직원명단
SELECT  EMPLOYEE_ID                         직원번호,
        FIRST_NAME || ' ' || LAST_NAME      직원이름,
        DEPARTMENT_ID                       부서번호
 FROM EMPLOYEES
 WHERE DEPARTMENT_ID = 60;

1+2를 한번에는 못할까
SELECT  EMPLOYEE_ID                         직원번호,
        FIRST_NAME || ' ' || LAST_NAME      직원이름,
        DEPARTMENT_ID                       부서번호
 FROM EMPLOYEES
 WHERE DEPARTMENT_ID = (
        SELECT  DEPARTMENT_ID
         FROM DEPARTMENTS
         WHERE DEPARTMENT_NAME = 'IT'
 )
 ;

-- 평균월급보다 많은 월급을 받는 사람의 명단
SELECT  EMPLOYEE_ID                     직원번호,
        FIRST_NAME || ' ' || LAST_NAME  직원이름,
        PHONE_NUMBER                    전화번호,
        SALARY                          월급
 FROM EMPLOYEES
 WHERE SALARY >= (
        SELECT AVG(SALARY)
         FROM EMPLOYEES
         )
;

-- 우리 회사의 최고월급을 받는 사람과 최저월급을 받는 사람의 명단 출력
SELECT  EMPLOYEE_ID                         사번,
        FIRST_NAME || ' ' || LAST_NAME      이름,
        PHONE_NUMBER                        전화번호,
        SALARY                              월급
 FROM EMPLOYEES
-- WHERE SALARY = (SELECT MAX(SALARY) FROM EMPLOYEES)
--  OR   SALARY = (SELECT MIN(SALARY) FROM EMPLOYEES)
 WHERE SALARY IN ((SELECT MAX(SALARY) FROM EMPLOYEES), (SELECT MIN(SALARY) FROM EMPLOYEES))
;

