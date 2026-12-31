# DS (Data Science)

데이터 사이언스 프로젝트와 과제, 수업 실습을 모아둔 저장소입니다. 폴더마다 README가 있어서 내용과 결과를 바로 볼 수 있습니다.

## 프로젝트

| 프로젝트 | 주제 | 사용 도구 |
|------|------|-----------|
| [강판 결함 유형 분류](./projects/steel_plates_classification) | 데이터 탐색, 전처리, Baseline 모델 비교 | pandas, scikit-learn, xgboost, lightgbm |

## 과제

| # | 과제 | 주제 | 사용 도구 |
|---|------|------|-----------|
| 01 | [주택가격 파이썬 기초](./과제/01_주택가격_파이썬기초) | CSV 읽기, 형 변환, 조건 검색, 함수와 예외 처리, 자료구조 선택 | pandas |
| 02 | [호텔예약 데이터 분석](./과제/02_호텔예약_데이터분석) | 결측치·오류값 처리, IQR 이상치, 파생변수, 취소율 시각화 | pandas, numpy, matplotlib, seaborn |
| 03 | [SQL 제약회사 판매분석](./과제/03_SQL_제약회사판매분석) | 조건 조회, 집계·HAVING, JOIN·서브쿼리, View 검증, 윈도우 함수 | PostgreSQL, DBeaver |
| 04 | [추론통계 & 실험설계](./assignments/04_inferential_statistics) | t검정, ANOVA·Tukey HSD, 단순 선형 회귀, A/B 테스트 | pandas, numpy, scipy, matplotlib |

## 수업 실습

| 강의 | 주제 | 핵심 내용 | 사용 도구 |
|------|------|-----------|-----------|
| 2.06 | [데이터 스케일링](./실습/2.06_데이터스케일링) | 스케일러 5종 비교, 결정트리 vs SVM에서 스케일링 효과 | scikit-learn |

## 폴더 구조

```
DS/
├── README.md                              # 지금 보는 파일 (전체 목록)
├── projects/
│   └── steel_plates_classification/
│       ├── README.md
│       ├── steel_plates_baseline_v2.ipynb
│       ├── 강판 결함 데이터 탐색(EDA) 정리.pdf
│       └── steel_plates_faults.csv
├── 과제/
│   ├── 01_주택가격_파이썬기초/
│   │   ├── README.md
│   │   └── 주택가격_파이썬기초.ipynb
│   ├── 02_호텔예약_데이터분석/
│   │   ├── README.md
│   │   └── 호텔예약_데이터분석.ipynb
│   └── 03_SQL_제약회사판매분석/
│       ├── README.md
│       ├── 제약회사_제품판매_데이터_원본.csv
│       ├── Part1_조건조회.sql ~ Part6_윈도우함수_상위제품.sql
│       └── images/
├── assignments/
│   └── 04_inferential_statistics/
│       ├── README.md
│       ├── 의사결정_요약.md
│       ├── requirements.txt
│       ├── Part1_주방품질_두집단비교.ipynb ~ Part4_게임_AB테스트.ipynb
│       └── data/
└── 실습/
    └── 2.06_데이터스케일링/
        ├── README.md
        └── 2.06_데이터스케일링.ipynb
```

## 새로 올리는 규칙

**프로젝트**는 `projects/` 폴더에, **과제**는 `과제/` 폴더에, **수업 실습**은 `실습/` 폴더에 넣습니다.

1. 폴더 이름
   - 과제: `번호_주제` (예: `과제/03_고객이탈_분류모델`)
   - 실습: `강의번호_주제` (예: `실습/2.07_교차검증`)
2. 노트북이 여러 개면 순서대로 `Part1_내용.ipynb`, `Part2_내용.ipynb` …
3. 데이터는 `원본` / `전처리완료`처럼 상태가 보이게 이름 붙이기
4. 폴더마다 `README.md` 작성 (폴더 구조 · 실행 방법 · 주요 결과)
5. 이 파일의 **과제** 또는 **수업 실습** 표에 한 줄 추가
6. 커밋 메시지는 한 줄로: `03 고객이탈 분류모델 과제 제출`, `2.07 교차검증 실습`
