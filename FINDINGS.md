# Model Evaluation Findings

## Threshold selection
Thresholds were chosen on validation data only: highest F1 with FPR <= 10%.
Selected model (by validation): **v2_logreg_words**, threshold **0.75**.

## Benchmark results
| model_version | accuracy | macro_f1 | threshold | flag_precision | flag_recall | flag_f1 | flag_fpr |
|---|---|---|---|---|---|---|---|
| v1_naive_bayes | 0.514 | 0.460 | 0.800 | 1.000 | 0.333 | 0.500 | 0.000 |
| v2_logreg_words | 0.736 | 0.662 | 0.750 | 1.000 | 0.500 | 0.667 | 0.000 |
| v3_logreg_words_chars | 0.681 | 0.612 | 0.800 | 1.000 | 0.333 | 0.500 | 0.000 |

## Findings
- On unseen sentences, v2_logreg_words has flag precision 1.00, recall 0.50 and FPR 0.00.
- Its weakest class is manipulated (F1 0.10).
- The benchmark FPR stays within the 10% target.
- SQL checks found 12 duplicate groups and 8 inconsistent predictions (faults injected on purpose).

## Limitations
The data is small, synthetic and hand-written. Variants of one sentence are not independent samples.
Text alone cannot verify whether a claim is false or an image was altered. These classes need human review.
