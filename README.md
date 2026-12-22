# ML Model Evaluation & Content Quality Monitoring System

Benchmarks text classifiers on `normal`, `misleading`, `manipulated` and `policy_violation` content.

**Stack:** Python, SQL (SQLite), Pandas, Scikit-learn, Plotly, Google Colab

## Run
Upload `content_quality_monitoring.ipynb` to Google Colab and choose **Runtime > Run all**.

## What it does
- Builds a 576-row benchmark dataset from 64 base sentences, split by sentence to avoid leakage
- Compares three model versions on precision, recall, F1 and false-positive rate
- Finds duplicate and inconsistent predictions with SQL (faults are injected for testing)
- Chooses flag thresholds on validation data, with an FPR limit of 10%
- Produces `dashboard.html` and `FINDINGS.md`

## Results (benchmark split)
| Model | Accuracy | Macro F1 | Flag recall | Flag FPR |
|---|---|---|---|---|
| Naive Bayes | 0.51 | 0.46 | 0.33 | 0.00 |
| Logistic Regression, words (selected) | 0.74 | 0.66 | 0.50 | 0.00 |
| Logistic Regression, words + characters | 0.68 | 0.61 | 0.33 | 0.00 |

The `manipulated` class performs poorly (F1 about 0.10): the models do not generalise to its unseen sentences.

## Limitations
Synthetic, hand-written data. The benchmark has only 12 distinct base sentences, so results are indicative only.
