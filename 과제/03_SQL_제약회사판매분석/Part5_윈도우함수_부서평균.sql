SET search_path TO public;

-----5-1 개별 거래의 영업부서 평균 대비 판매 실적 분석-----
select sale_id,
       sale_date,
       sales_dept_name,
       product_name,
       sale_amount,
       round(avg(sale_amount) over (partition by sales_dept_id), 2) as dept_avg_sales,
       sum(sale_amount) over (partition by sales_dept_id)           as dept_total_sales,
       round(sale_amount - avg(sale_amount) over (partition by sales_dept_id), 2)
           as sales_diff,
       round(sale_amount * 100.0 / nullif(sum(sale_amount) over (partition by sales_dept_id), 0), 2)
           as sales_ratio,
       case
           when sale_amount > avg(sale_amount) over (partition by sales_dept_id) then '평균 초과'
           when sale_amount = avg(sale_amount) over (partition by sales_dept_id) then '평균 동일'
           else '평균 미만'
       end as sales_level
from base_sales
order by sales_dept_id asc, sale_amount desc, sale_id asc;

------ 결과는 140행으로 base_sales 행 수 140과 같다.

/*
 partition by sales_dept_id로 부서별 평균이랑 합계를 구했고 group by와 다르게 거래 행이 그대로 남아있다.
 비중은 정수 나눗셈으로 소수점이 사라지지 않게 100.0을 곱했고 분모가 0일 때를 대비해서 nullif를 썼다.
 평균 초과 여부는 반올림하기 전의 평균으로 비교했다.
*/

-----5-1 비즈니스 지표 해석

/*
1)평균 거래 판매금액이 가장 높은 부서는 충청영업팀 1560650.13원이고 가장 낮은 부서는 강원영업팀 618447.81원으로 약 2.5배 차이가 난다.
2)수도권병원2팀에서 판매 비중이 가장 높은 거래는 S20250486 프로바이오캡슐 2465255원이고 부서 전체 판매금액 12339477원의 19.98%를 차지한다.
  거래 12건 중에 1건이 20% 가까이 차지하기 때문에 큰 거래 몇 건에 실적이 많이 좌우된다.
3)평균이 가장 높은 충청영업팀은 전체 판매금액이 23409752원으로 7개 부서 중 5위였다. 거래 건수가 15건으로 적었기 때문이고
  전체 1위인 호남영업팀은 평균은 2위였지만 거래 건수가 26건으로 가장 많아서 총액이 제일 컸다.
4)평균 판매금액과 전체 판매금액만으로는 지역 시장 크기나 거래처 수, 미결제 같은 대금 회수 여부, 할인이나 원가에 따른 이익을 알 수 없다.
  또 분기 거래가 12~26건으로 적어서 큰 거래 몇 건 때문에 평균이 크게 바뀔 수 있어서 이것만으로 성과를 평가하기는 힘들다.*/
