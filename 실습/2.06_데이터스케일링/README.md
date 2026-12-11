# 2.06 데이터 스케일링 (Data Scaling)

scikit-learn의 스케일러 5가지를 유방암 데이터셋에 적용해서 데이터 분포가 어떻게 바뀌는지, 모델 정확도에는 어떤 영향을 주는지 확인한 실습입니다.

## 폴더 구조

```
2.06_데이터스케일링/
├── README.md
└── 2.06_데이터스케일링.ipynb
```

## 실행 방법

- 환경: Python 3, Jupyter
- 라이브러리: scikit-learn, numpy, pandas, matplotlib, seaborn
- 데이터: `sklearn.datasets.load_breast_cancer()` (따로 내려받지 않아도 됩니다)

## 다룬 스케일러

| 스케일러 | 방식 | 이상치 영향 |
|----------|------|-------------|
| StandardScaler | 평균 0, 분산 1로 변환 | 큼 |
| MinMaxScaler | 0 ~ 1 사이로 변환 | 큼 |
| RobustScaler | 중앙값과 사분위수(IQR) 사용 | 작음 |
| Normalizer | 행(샘플)마다 벡터 길이를 1로 맞춤 | - |
| MaxAbsScaler | 절댓값 최대를 1로 맞춤 (-1 ~ 1) | 있음 |

## 주요 내용

- 결정트리(DecisionTreeClassifier)는 스케일링 전후 정확도가 0.9123으로 같았습니다. 값의 크기가 아니라 임계값을 기준으로 분할하기 때문입니다.
- 거리와 마진을 쓰는 SVM은 스케일링의 영향을 크게 받습니다. 그래서 SVC로 스케일링 효과를 검증했습니다.
- 스케일링 전후 분포를 히스토그램으로 비교했습니다.
- 부록: IQR 계산 예시
