# 03. SQL 제약회사 제품·판매 데이터 분석

제약회사 제품·판매 데이터로 2025년 2분기(4월 1일 ~ 6월 30일) 판매 실적을 조회·집계하고, JOIN·서브쿼리·View·윈도우 함수로 영업부서와 제품별 실적을 분석한 과제입니다.

- 사용 도구: PostgreSQL, DBeaver
- 각 문제의 결과와 해석은 SQL 파일 안에 주석으로 작성했습니다.

## 폴더 구조

```
03_SQL_제약회사판매분석/
├── README.md
├── 제약회사_제품판매_데이터_원본.csv      # 원본 데이터 (500건)
├── Part1_조건조회.sql                    # 1-1, 1-2  SELECT · WHERE · ORDER BY · BETWEEN
├── Part2_집계비교.sql                    # 2-1 ~ 2-4 JOIN · GROUP BY · 집계 함수 · HAVING
├── Part3_JOIN_서브쿼리.sql               # 3-1       다중 JOIN · WHERE절 서브쿼리
├── Part4_데이터셋_검증.sql               # 4-1       5개 테이블 JOIN · base_sales View · 결합 검증
├── Part5_윈도우함수_부서평균.sql         # 5-1       AVG · SUM OVER (PARTITION BY) · CASE WHEN
├── Part6_윈도우함수_상위제품.sql         # 6-1       CTE · DENSE_RANK · 부서별 상위 3개 제품
└── images/
    ├── Part5_결과.png
    └── Part6_결과.png
```

## 실행 방법

1. CSV를 DBeaver로 `public` 스키마에 **`제약회사_제품판매_데이터`** 테이블 이름으로 Import
2. 제공된 Part 0 SQL을 실행해 관계형 테이블 5개 생성
   (`product_groups` 6, `products` 30, `sales_departments` 7, `customers` 50, `sales` 500행)
3. Part 1 ~ Part 6 SQL을 순서대로 실행

- 모든 SQL 파일은 `SET search_path TO public;`으로 시작합니다.
- Part 4에서 `base_sales` View를 만들기 때문에 Part 5, 6보다 먼저 실행해야 합니다.

## 주요 결과

| Part | 결과 |
|------|------|
| 1 | 2분기 · 반품 제외 · 50만 원 이상 거래 106건 (1-1과 1-2 결과 동일) |
| 2 | 총판매금액 1위 제품 리피다운정 20mg (17,145,700원), 1위 부서 호남영업팀 (34,490,967원) / 3천만 원 이상 부서 2곳 |
| 3 | 2분기 정상 거래 평균 1,174,142.25원보다 큰 거래 60건 |
| 4 | 결합 전후 140건 동일, 고유 sale_id 140, NULL 0건, 판매금액 합계 164,379,915원 동일 → 누락·중복 없음 |
| 5 | 평균 거래금액 1위 충청영업팀 (1,560,650.13원)이지만 거래 15건으로 총액은 5위 |
| 6 | 리피다운정 20mg이 4개 부서에서 3위 이내, 온라인사업팀은 1위 제품 비중 28.08%로 판매 집중도가 가장 높음 |
