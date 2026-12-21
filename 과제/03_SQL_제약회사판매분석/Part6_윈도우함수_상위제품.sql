SET search_path TO public;

-----6-1 영업부서별 판매 상위 제품 분석-----
with product_sales_cte as (
    select sales_dept_id,
           sales_dept_name,
           product_id,
           product_name,
           sum(sale_amount) as product_sales
    from base_sales
    group by sales_dept_id, sales_dept_name, product_id, product_name
),
ranked as (
    select *,
           dense_rank() over (partition by sales_dept_id order by product_sales desc) as product_rank,
           round(product_sales * 100.0
                 / nullif(sum(product_sales) over (partition by sales_dept_id), 0), 2) as product_sales_ratio
    from product_sales_cte
)
select sales_dept_id,
       sales_dept_name,
       product_id,
       product_name,
       product_sales,
       product_rank,
       product_sales_ratio
from ranked
where product_rank <= 3
order by sales_dept_id asc, product_rank asc, product_id asc;

------ 7개 부서마다 3개씩 21행이 조회된다. (공동 순위는 없었다)

/*
 with로 단계를 나눠서 제품별 합계를 먼저 구하고 그 다음 순위랑 비중을 계산한 뒤에 3위 이내만 골랐다.
 윈도우 함수 결과는 같은 select의 where에서 쓸 수 없어서 순위를 먼저 계산하고 바깥에서 걸렀다.
 dense_rank는 금액이 같으면 같은 순위를 주고 다음 순위를 건너뛰지 않는다.
 비중의 분모는 3위 안의 제품만이 아니라 걸러내기 전에 계산한 부서 전체 판매금액이다.
*/

-----6-1 비즈니스 지표 해석

/*
1)부서별로 판매금액이 가장 높은 제품은 수도권병원1팀, 호남영업팀, 충청영업팀은 인펙트주이고
  수도권병원2팀은 프로바이오캡슐, 영남영업팀은 글루코밸런스정, 강원영업팀이랑 온라인사업팀은 리피다운정 20mg이다.
2)리피다운정 20mg은 영남, 호남, 강원, 온라인 4개 부서에서 3위 안에 들어서 여러 부서에서 골고루 팔리는 제품이다.
  인펙트주는 3개 부서에서 1위였지만 부서마다 거래 1건의 금액이라 단가가 비싼 주사제라서 큰 거래 1건으로 순위가 정해졌다.
3)1위 제품의 비중이 가장 높은 부서는 온라인사업팀으로 리피다운정 20mg이 28.08%를 차지했다.
  한 제품이 부서 매출의 4분의 1 넘게 차지해서 이 제품 판매가 줄어들면 부서 실적이 크게 흔들릴 수 있다.
4)판매금액은 매출이 큰 것이지 이익이 큰 것은 아니라서 수익성이 높다고 판단하기는 힘들어서
  제품 원가, 할인율, 반품률, 결제 상태 같은 데이터가 더 필요하다.
*/
