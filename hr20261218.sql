-- 직원이름, 부서명

-- 카티션 프로덕트
SELECT  EMPLOYEES.FIRST_NAME || ' ' || EMPLOYEES.LAST_NAME     직원이름,
        departments.department_name                            부서명
 FROM EMPLOYEES, DEPARTMENTS
 ORDER BY EMPLOYEE_ID
;   -- 2943 : 109 망 * 27부서
    -- 매칭조건이 없다

SELECT  E.FIRST_NAME || ' ' || E.LAST_NAME     직원이름,
        D.department_name                      부서명
 FROM EMPLOYEES  E, DEPARTMENTS  D
 ORDER BY E.EMPLOYEE_ID
;

-- INNER JOIN : 양쪽 다 존재하는 데이터 출력
SELECT      e.first_name || ' ' || e.last_name 직원이름,
            d.department_name                  부서명
 FROM       EMPLOYEES E, DEPARTMENTS D
 WHERE      E.DEPARTMENT_ID = D.DEPARTMENT_ID
 ORDER BY   EMPLOYEE_ID
; -- 106명 : E.DEPARTMENT_ID가 NULL인 3명을 제외함

-- LEFT OUTER JOIN : 왼쪽을 전부출력하고, 오른쪽은 있으면 출력하고 없으면 NULL
-- 모든 직원을 출력해줘
--- 단, 부서가 없으면 '부서없음' 출력
--- 없는 쪽에 기호 붙임
SELECT      e.first_name || ' ' || e.last_name      직원이름,
            NVL(d.department_name, '부서없음')      부서명
 FROM       EMPLOYEES E, DEPARTMENTS D
 WHERE      E.DEPARTMENT_ID = D.DEPARTMENT_ID(+)
 ORDER BY   EMPLOYEE_ID
; -- 109개

-- RIGHT OUTER JOIN : 오른쪽 기준
-- 모든 부서명을 출력
--- 부서명 전체 출력하고, 부서에 직원이 있으면 직원이름 출력
--- 부서에 직원이 없으면 NULL
SELECT      CASE e.first_name || ' ' || e.last_name
                WHEN ' ' THEN '없음'
                 else e.first_name || ' ' || e.last_name
                 END                AS            직원이름,
            NVL(d.department_name, '부서없음')      부서명
 FROM       EMPLOYEES E, DEPARTMENTS D
 WHERE      E.DEPARTMENT_ID(+) = D.DEPARTMENT_ID
 ORDER BY   EMPLOYEE_ID
; 
  -- 122              : 직원106명 부서11개
  -- 직원이 없는 부서 : 27-11 = 16

  -- FULL OUTER JOIN : 모든직원과 모든 부서명을 전부 출력 - 109(11) + 16(27-11)
  -- 옛날 문법(+)에는 FULL OUTER JOIN 명령이 없다
  
------------------------------------------------------------------
NEW 문법
1. CROSS JOIN
SELECT  E.FIRST_NAME, E.LAST_NAME,
        D.DEPARTMENT_NAME
 FROM   EMPLOYEES E CROSS JOIN DEPARTMENTS D
; -- 2943개

2. (INNER) JOIN
-- JOIN 조건은 ON 명령을 사용한다
SELECT  E.FIRST_NAME, E.LAST_NAME, D.DEPARTMENT_NAME
 FROM   EMPLOYEES E INNER JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
 ORDER BY E.EMPLOYEE_ID
; -- 106

3. LEFT (OUTER) JOIN
SELECT  E.FIRST_NAME, E.LAST_NAME, D.DEPARTMENT_NAME
 FROM   EMPLOYEES E LEFT JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
 ORDER BY E.EMPLOYEE_ID
; -- 109 : 106 + 3

4. RIGHT (OUTER) JOIN
SELECT  E.FIRST_NAME, E.LAST_NAME, D.DEPARTMENT_NAME
 FROM   EMPLOYEES E RIGHT JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
 ORDER BY E.EMPLOYEE_ID
; -- 122 : 106 + 16


5. FULL (OUTER) JOIN
SELECT  E.FIRST_NAME, E.LAST_NAME, D.DEPARTMENT_NAME
 FROM   EMPLOYEES E FULL JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
 ORDER BY E.EMPLOYEE_ID
; -- 125 : 106 + 3 + 16

-----------------------------------------------------------
-- 직원이름, 담당업무(JOB_TITLE)
-- INNER JOIN
SELECT  E.FIRST_NAME || ' ' || E.LAST_NAME  직원이름,
        J.JOB_TITLE                         담당업무
 FROM  EMPLOYEES E 
    JOIN JOBS J
    ON E.JOB_ID = J.JOB_ID
 ORDER BY E.EMPLOYEE_ID ASC
; -- 109
-- FULL OUTER JOIN
SELECT  E.FIRST_NAME || ' ' || E.LAST_NAME  직원이름,
        J.JOB_TITLE                         담당업무
 FROM  EMPLOYEES E 
    FULL JOIN JOBS J
    ON E.JOB_ID = J.JOB_ID
 ORDER BY E.EMPLOYEE_ID ASC
; -- 109 (왜? 양쪽 모두에 빈 데이터가 없으니)

-- 부서명, 부서위치(CITY, STREET_ADDRESS)
SELECT  D.DEPARTMENT_NAME           부서명,
        l.country_id                국가,
        L.CITY                      부서위치,
        L.STREET_ADDRESS            도로명주소
 FROM   DEPARTMENTS D JOIN LOCATIONS L ON D.LOCATION_ID = L.LOCATION_ID
;

-- 부서명, 부서장이름
SELECT  D.DEPARTMENT_NAME                   부서명,
        E.FIRST_NAME || ' ' || E.LAST_NAME  부서장이름
 FROM   DEPARTMENTS D
 JOIN   EMPLOYEES E
  ON    D.MANAGER_ID = E.MANAGER_ID
 ORDER BY D.DEPARTMENT_ID ASC
;

-- 모든 부서명 출력(LEFT OUTER JOIN)
SELECT  D.DEPARTMENT_NAME                   부서명,
        E.FIRST_NAME || ' ' || E.LAST_NAME  부서장이름
 FROM   DEPARTMENTS D
        LEFT JOIN EMPLOYEES E
            ON D.MANAGER_ID = E.MANAGER_ID
 ORDER BY D.DEPARTMENT_ID ASC
;

-- 직원명, 부서명, 부서위치(CITY, STREET_ADDRESS)
SELECT  E.FIRST_NAME || ' ' || E.LAST_NAME    직원명,
        D.DEPARTMENT_NAME                     부서명,
        L.CITY                                부서위치,
        L.STREET_ADDRESS                      도로명주소
 FROM   EMPLOYEES E, DEPARTMENTS D, LOCATIONS L
 WHERE E.DEPARTMENT_ID = D.DEPARTMENT_ID
  AND  D.LOCATION_ID = L.LOCATION_ID
ORDER BY E.EMPLOYEE_ID ASC
;

SELECT  E.FIRST_NAME, E.LAST_NAME, D.DEPARTMENT_NAME, L.CITY, L.STREET_ADDRESS
 FROM   EMPLOYEES E
        JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
        JOIN LOCATIONS L   ON D.LOCATION_ID = L.LOCATION_ID
 ORDER BY E.EMPLOYEE_ID ASC
; -- 106

-- 109명의 정보출력 : OUTER JOIN에 JOIN된 것도 OUTER JOIN 해야한다
SELECT  E.FIRST_NAME, E.LAST_NAME, D.DEPARTMENT_NAME, L.CITY, L.STREET_ADDRESS
 FROM   EMPLOYEES E
     LEFT   JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
     LEFT   JOIN LOCATIONS L   ON D.LOCATION_ID = L.LOCATION_ID
 ORDER BY E.EMPLOYEE_ID ASC
; -- 109

-- 직원명, 부서명, 국가, 부서위치(CITY, STREET_ADDRESS)
SELECT  E.FIRST_NAME || ' ' || E.LAST_NAME          직원명,
        D.DEPARTMENT_NAME                           부서명,
        L.COUNTRY_ID                                국가명,
        C.COUNTRY_NAME                              국가,
        L.STREET_ADDRESS                            부서위치
 FROM   EMPLOYEES E JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
                    JOIN LOCATIONS L   ON D.LOCATION_ID   = L.LOCATION_ID
                    JOIN COUNTRIES C   ON L.COUNTRY_ID    = C.COUNTRY_ID
 ORDER BY E.DEPARTMENT_ID
;

-- 모든 직원이름, 부서명, 국가명, 부서위치(CITY, STREET_ADDRESS)
SELECT  E.FIRST_NAME || ' ' || E.LAST_NAME          직원명,
        D.DEPARTMENT_NAME                           부서명,
        L.COUNTRY_ID                                국가명,
        L.CITY                                      국가,
        L.STREET_ADDRESS                            부서위치
 FROM   EMPLOYEES E LEFT JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
                    LEFT JOIN LOCATIONS L   ON D.LOCATION_ID   = L.LOCATION_ID
 ORDER BY E.DEPARTMENT_ID
;

-- 부서명, 국가 : 모든부서 : 27줄 이상
SELECT  D.DEPARTMENT_NAME           부서명,
        C.COUNTRY_NAME              국가
 FROM   DEPARTMENTS D JOIN LOCATIONS L ON D.LOCATION_ID = L.LOCATION_ID
                      JOIN COUNTRIES C ON L.COUNTRY_ID  = C.COUNTRY_ID
 ORDER BY D.DEPARTMENT_NAME
;

-- 직원명, REGION
SELECT  E.FIRST_NAME || ' ' || E.LAST_NAME      직원명,
        R.REGION_NAME                           REGION
 FROM   EMPLOYEES E JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
                    JOIN LOCATIONS L   ON D.LOCATION_ID   = L.LOCATION_ID
                    JOIN COUNTRIES C   ON L.COUNTRY_ID    = C.COUNTRY_ID
                    JOIN REGIONS R     ON C.REGION_ID     = R.REGION_ID
 ORDER BY REGION, 직원명
;

-- 직원명, 부서위치 단 IT부서만
SELECT  E.FIRST_NAME || ' ' || E.LAST_NAME                              직원명,
        D.DEPARTMENT_NAME                                               부서명,
        L.STATE_PROVINCE || ' ' || L.CITY || ' ' || L.STREET_ADDRESS    주소
 FROM   EMPLOYEES E
  JOIN   DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
  JOIN   LOCATIONS L   ON D.LOCATION_ID   = L.LOCATION_ID
 WHERE  D.DEPARTMENT_ID = 60
 ORDER BY 직원명 ASC
;

-- 부서명별 월급평균
1)
SELECT  D.DEPARTMENT_ID                     부서번호,
        D.DEPARTMENT_NAME                   부서명,
        ROUND(AVG(E.SALARY), 3)             월급평균
 FROM   EMPLOYEES E RIGHT JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
 GROUP BY D.DEPARTMENT_ID, D.DEPARTMENT_NAME
 ORDER BY D.DEPARTMENT_ID
;

2)
SELECT  D.DEPARTMENT_NAME                   부서명,
        ROUND(AVG(E.SALARY), 3)             월급평균
 FROM   EMPLOYEES E RIGHT JOIN DEPARTMENTS D ON E.DEPARTMENT_ID = D.DEPARTMENT_ID
 GROUP BY D.DEPARTMENT_NAME
 ORDER BY D.DEPARTMENT_NAME
;

-- 직원이름, 담당업무
--- 사번, 업무시작일, 업무종료일, 담당업무, 부서번호
SELECT  JH.EMPLOYEE_ID                        사번,
        TO_CHAR(JH.START_DATE, 'YYYY-MM-DD')  업무시작일,
        TO_CHAR(JH.END_DATE, 'YYYY-MM-DD')    업무종료일,
        JH.JOB_ID                             담당업무,
        JH.DEPARTMENT_ID                      부서번호
 FROM   JOB_HISTORY JH
 UNION
 SELECT E.EMPLOYEE_ID                         사번,
        TO_CHAR(E.HIRE_DATE, 'YYYY-MM-DD')    업무시작일,
        '재직중'                              업무종료일,
        E.JOB_ID                              담당업무,
        E.DEPARTMENT_ID                       부서번호
  FROM  EMPLOYEES E
;

-- INLINE VIEW : 인라인 뷰 - ODRER BY 사용가능
              -- SUBQUERY 는 ORDER BY 사용불가
---- 가상의 TABLE :
-- SELECT * FROM (인라인 뷰)
--- 사번, 업무시작일, 업무종료일, 담당업무, 부서번호
SELECT  사번,E.FIRST_NAME || ' ' || E.LAST_NAME 이름,업무시작일,업무종료일,담당업무,부서번호
 FROM   (
     SELECT  JH.EMPLOYEE_ID                        사번,
            TO_CHAR(JH.START_DATE, 'YYYY-MM-DD')  업무시작일,
            TO_CHAR(JH.END_DATE, 'YYYY-MM-DD')    업무종료일,
            JH.JOB_ID                             담당업무,
            JH.DEPARTMENT_ID                      부서번호
     FROM   JOB_HISTORY JH
     UNION
     SELECT E.EMPLOYEE_ID                         사번,
            TO_CHAR(E.HIRE_DATE, 'YYYY-MM-DD')    업무시작일,
            '재직중'                              업무종료일,
            E.JOB_ID                              담당업무,
            E.DEPARTMENT_ID                       부서번호
      FROM  EMPLOYEES E
 )   T
  JOIN  EMPLOYEES E
   ON   T.사번 = E.EMPLOYEE_ID
 ORDER BY 사번, 업무시작일 ASC
;

