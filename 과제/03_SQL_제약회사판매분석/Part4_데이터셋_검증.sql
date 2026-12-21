SET search_path TO public;

drop view if exists base_sales;
create view base_sales as
select s.sale_id,
       s.sale_date,
       s.product_id,
       p.product_name,
       pg.product_group_name,
       s.sales_dept_id,
       d.sales_dept_name,
       c.customer_name,
       c.customer_type,
       c.customer_region,
       s.sales_type,
       s.quantity,
       s.sale_amount,
       s.payment_status
from sales s
join products          p  on s.product_id       = p.product_id
join product_groups    pg on p.product_group_id = pg.product_group_id
join customers         c  on s.customer_id      = c.customer_id
join sales_departments d  on s.sales_dept_id    = d.sales_dept_id
where s.sale_date >= '2025-04-01'
  and s.sale_date <  '2025-07-01'
  and s.sales_type <> '반품';

--- View 로 조회 하기 ---
select * 
from base_sales
order by sale_date asc, sale_id asc;
-- 결과: 140행 / 첫 행 S20250039 | 2025-04-01 | P001 | 카디오프릴정 5mg | 순환기계 | D05 | 충청영업팀 | 인천의원39 | 의원 | 인천 | 정상판매 | 52 | 650000 | 결제완료

--검증

select count(*)
from sales
where sale_date >= '2025-04-01'
  and sale_date <  '2025-07-01'
  and sales_type <> '반품';
-- 결과: 140

select count(*)
from base_sales;
-- 결과: 140

select count(*), count(distinct sale_id)
from base_sales;
-- 결과: 140, 140

select count(*)
from base_sales
where product_name is null;
-- 결과: 0

select count(*)
from base_sales
where product_name is null
   or product_group_name is null
   or customer_name is null
   or sales_dept_name is null
   or sale_amount is null;
-- 결과: 0

select sum(sale_amount)
from sales
where sale_date >= '2025-04-01'
  and sale_date <  '2025-07-01'
  and sales_type <> '반품';
-- 결과: 164379915

select sum(sale_amount)
from base_sales;
-- 결과: 164379915

/*
 각 테이블을 해당 컬럼으로 JOIN 한 이유는 PK인 product_id,customer_id,sales_dept_id 아고 sales에 같은 이름의 컬럼들은 
 PK를 참조하는 FK이기 떄문이다.
 product_group의 PK인 product_group_id는 sales에 없고 proucts에 FK로 들어가기 때문에 sales -> products -> product_groups 순서로 연결했다
 
 INNER JOIN과 LEFT JOIN 중 사용한 것은 INNER JOIN을 사용하였고 FK가 기준 테이블에 존재하기 때문에 사용했고
 누락이 없는지는 결합 전후 건수 비교로 확인했다.
 목적이 판매 실적 분석이므로 금액이 음수인 반품을 제외했고
 포함하면 반품액을 뺀 순매출(163,218,215원)을 분석이 된다..
 결합 전후 140건 동일, 행 수 = 고유 sale_id 140, NULL 0건, 금액 합계 164,379,915원 동일하였기 때문에 누락과 중복은 없었다.
 */

   