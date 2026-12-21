SET search_path TO public;

------2-1 제품별 판매 실적 집계------
select 
	p.product_id,
	p.product_name,
	count(*) as transaction_count,
	SUM(s.quantity) as total_quantity,
	SUM(s.sale_amount) as total_sales_amount,
	round(AVG(s.sale_amount),2) as avg_sales_amount
from sales s
join products p on s.product_id = p.product_id
where s.sale_date between '2025-04-01' and '2025-06-30'
	and s.saleS_type <> '반품'
group by p.product_id,p.product_name
order by total_sales_amount desc;

-------2-2 영업 부서별 판매 실적 집계-------

select d.sales_dept_id,
	d.sales_dept_name,
	d.sales_region,
	count(*) as transaction_count,
	SUM(s.quantity) as total_quantity,
	SUM(s.sale_amount) as total_sales_amount,
	round(AVG(s.sale_amount),2) as avg_sales_amount
from sales s
join sales_departments d on s.sales_dept_id = d.sales_dept_id
where s.sale_date between '2025-04-01' and '2025-06-30'
	and s.sales_type <> '반품'
group by d.sales_dept_id,
	d.sales_dept_name,
	d.sales_region
order by total_sales_amount desc;


-----2-3 제품 영업 부서별 실적 비교 및 해석

/*
1)총 판매 금액 높은 것은 리피다운정 20mg 이고 호남영업팀이다.
2)1위의 판매금액은 34490967 원이고 꼴찌의 판매금액은 9895165 이다 둘은 3.49 배 가량 차이 난다.
3)거래 건수가 호남이 26건 강원이 16건이기도 하고 평균 판매금액이 1326575.65와 618447.81 이기에 실적 차이가 났다
4)제품 중에서는 인펙트 주가 3645260.00으로 제일 높았기도 하고 판매량이 엄청 크진 않았지만 가장 비쌌기에 2위를 차지했다.
5)데이터 상에서의 차이가 눈에 띄긴 했지만 하나를 만들때의 제품 단가 같은 무수한 조건들이 많아서 이 집계만으로는 판단하기는 힘들다.



*/


-----2-4 일정 실적 이상인 영업 부서 조회
select d.sales_dept_id,
	d.sales_dept_name,
	d.sales_region,
	count(*) as transaction_count,
	SUM(s.quantity) as total_quantity,
	SUM(s.sale_amount) as total_sales_amount,
	round(AVG(s.sale_amount),2) as avg_sales_amount
from sales s
join sales_departments d on s.sales_dept_id = d.sales_dept_id
where s.sale_date between '2025-04-01' and '2025-06-30'
	and s.sales_type <> '반품'
group by d.sales_dept_id,
	d.sales_dept_name,
	d.sales_region
having sum(s.sale_amount)>= 30000000
order by total_sales_amount desc;

------ 호남영업팀 과 영남영업팀 두건만 조회된다.

