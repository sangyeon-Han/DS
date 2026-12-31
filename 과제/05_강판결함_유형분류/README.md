# 강판 결함 유형 분류

강판 결함 1,941건의 측정값으로 결함 유형 7가지를 분류하는 프로젝트입니다. 현재 **문제 정의 → 데이터 탐색 → 전처리 → Baseline**까지 진행했습니다.

## 파일 구성

| 파일 | 내용 |
|---|---|
| `steel_plates_baseline_v2.ipynb` | 문제 정의, 데이터 탐색, 전처리, Baseline 모델 비교 |
| `강판 결함 데이터 탐색(EDA) 정리.pdf` | 데이터 탐색과 전처리 결정 정리 (12월 29일 기준) |
| `steel_plates_faults.csv` | 원본 데이터 (1,941행 × 34열) |

원본 CSV의 열 이름 `K_Scatch`는 노트북에서 `K_Scratch`로 바로잡아 사용합니다.

## 실행 방법

1. `steel_plates_faults.csv`를 노트북과 같은 폴더에 둡니다. (코랩은 왼쪽 폴더 창에 올립니다.)
2. 노트북을 위에서부터 순서대로 실행합니다.

- 필요한 패키지: numpy, pandas, matplotlib, scikit-learn 1.9.1, xgboost 3.5.0, lightgbm 4.7.0

## 주요 결과

Train 5조각 교차검증 결과입니다. Test 데이터는 아직 사용하지 않았습니다.

| 모델 | Accuracy | Macro F1 |
|---|---|---|
| HGBT | 0.782 | 0.800 |
| XGBoost | 0.778 | 0.790 |
| LightGBM | 0.773 | 0.786 |
| GradientBoosting | 0.768 | 0.781 |

상위 4개 모델은 점수 차이가 작아 모두 후보로 두었습니다.

## 다음 단계

불균형 처리, 하이퍼파라미터 튜닝, 최종 모델 선정

## 데이터 출처

[UCI Steel Plates Faults](https://archive.ics.uci.edu/dataset/198/steel+plates+faults)
