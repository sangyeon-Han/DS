SET search_path TO public;

---- 1-1 조건에 맞는 영업관리 대상 조회-----
select sale_id,
	sale_date,
	product_id,
	sales_dept_id,
	customer_id,
	sales_type,
	sale_amount,
	payment_status
from sales
where sale_date >= '2025-04-01'
	and sale_date < '2025-07-01'
	and sales_type <> '반품'
	and sale_amount >= 500000
order by 
	sale_amount desc,sale_date desc;
/* [해석]
   - 조건을 만족하는 거래는 총 106건입니다.
   - 판매금액이 가장 큰 거래는 S20250406 정상판매(제품 P020, 4,092,915원)이다.
   - 상위 거래 중 결제 상태가 10번째 12번째에 미결제인 건이 있다.
*/

-----1-2 조회 조건을 간결하게 표현하기-----

select sale_id,
	sale_date,
	product_id,
	sales_dept_id,
	customer_id,
	sales_type,
	sale_amount,
	payment_status
from sales
where sale_date between '2025-04-01' and '2025-06-30'
	and sales_type <> '반품'
	and sale_amount >= 500000
order by 
	sale_amount desc,sale_date desc;
