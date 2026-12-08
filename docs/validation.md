# Validation and Evaluation

## Evidence from original lab

| Scenario | Evidence in README |
|---|---|
| SSH authentication | Figures 3.2–3.5 |
| Network DoS | Figures 3.6–3.9 |
| File integrity and YARA | Figures 3.10–3.11 |

## Proposed validation (not yet executed)

Test only authorized isolated systems, with benign controls and safe synthetic files. Record expected and observed detection, raw event IDs, timestamps, rule versions and environment. Do not execute malware.

Measure precision, recall, false-positive rate, alert latency (median/p95), dropped events and resource consumption. Label test events independently; synchronize clocks; separate detection latency from response latency. Report sample counts and uncertainty. Record absent or inconclusive evidence explicitly.

No benchmark dataset or exported alert corpus is currently supplied with this documentation package.
