-- duplicates
SELECT model_version, sample_id, predicted, COUNT(*) AS copies
FROM predictions GROUP BY model_version, sample_id, predicted HAVING COUNT(*) > 1;

-- inconsistent
SELECT model_version, sample_id,
COUNT(DISTINCT predicted) AS n_labels, GROUP_CONCAT(DISTINCT predicted) AS labels
FROM predictions GROUP BY model_version, sample_id HAVING COUNT(DISTINCT predicted) > 1;

-- version_disagreement
SELECT sample_id, COUNT(DISTINCT predicted) AS n_labels
FROM predictions GROUP BY sample_id HAVING COUNT(DISTINCT predicted) > 1;