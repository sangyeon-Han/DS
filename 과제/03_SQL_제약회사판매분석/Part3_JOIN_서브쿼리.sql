SET search_path TO public;

select sale_id,
	sale_date,
	product_name,
	customer_name,
	customer_type,
	customer_region,
	sales_type,
	quantity,
	sale_amount,
	payment_status
from sales s
join products  p on s.product_id  = p.product_id
join customers c on s.customer_id = c.customer_id
where sale_date between '2025-04-01' and '2025-06-30'
	and sales_type <> '반품'
	and s.sale_amount > (
		select avg(sale_amount)
		from sales
		where  sale_date between '2025-04-01' and '2025-06-30'
		and sales_type <> '반품'
	)
order by sale_amount desc, sale_date desc;

/* [3-1]
   - 2분기 정상 거래의 평균 판매금액은 1,174,142.25원이며, 이보다 큰 거래는 60건이다.
   - 가장 큰 거래는 S20250406(제품 인펙트주, 거래처 대구약국34, 4,092,915원)이다.
   - 평균 초과 거래 중 결제 상태가 '결제완료'가 아닌 건이 7건 있어 대금 회수 확인이 필요하다.
*/