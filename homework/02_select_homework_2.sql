## Q1
#재직 중이고 휴대폰 마지막 자리가 2인 직원 중 입사일이 가장 최근인 직원 3명의 사원번호, 직원명, 전화번호, 입사일, 퇴직여부를 출력하세요.
#- 참고. 퇴사한 직원은 퇴직여부 컬럼값이 ‘Y’이고, 재직 중인 직원의 퇴직여부 컬럼값은 ‘N’
select EMP_ID, EMP_NAME, PHONE, HIRE_DATE, ENT_YN from employee
where ENT_YN = 'N' and PHONE like '%2'
order by HIRE_DATE desc
limit 3;

## Q2
# 재직 중인 ‘대리’들의 직원명, 직급명, 급여, 사원번호, 이메일, 전화번호, 입사일을 출력하세요.
# 단, 급여를 기준으로 내림차순 출력하세요.

select * from employee;
select * from job;
# => jobcode J6이 대리

select
    EMP_NAME as 직원명,
    JOB_NAME as 직급명,
    SALARY as 급여,
    EMP_ID as 사번,
    EMAIL as 이메일,
    PHONE as 전화번호,
    HIRE_DATE as 입사일
from
    employee e
join
    job j
on
    e.job_code = j.job_code
where ENT_YN = 'N' and JOB_NAME = '대리'
order by SALARY desc;

# select EMP_NAME, SALARY, EMP_NO, EMAIL, PHONE, HIRE_DATE from employee
# where ENT_YN = 'N' and JOB_CODE = 'J6'
# order by SALARY desc;
