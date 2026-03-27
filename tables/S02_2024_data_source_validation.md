# S02. 2024 data-source validation summary

- Canonical CSV: `tables/S02_2024_data_source_validation.csv`
- Rows: `4`
- Columns: `4`
- Note: Climate provenance note: row-level source composition in 2024 was approximately 90.98% ERA5-only, 8.04% INMET-only, 0.42% mixed INMET-ERA5, and 0.57% imputed complete rows.

| Data source || Coverage summary || Key 2024 validation result || Interpretation for this paper |
| --- | --- | --- | --- |
| SINASC || 2,389,325 live births || annual total matched official total; daily and event-year coverage passed; event-vs-daily reconciliation passed || Perinatal numerator archive accepted for journal synthesis. |
| SIM || 1,532,015 deaths || annual total matched official total; date-year coverage passed; individual-vs-daily reconciliation passed || Mortality archive accepted for journal synthesis. |
| SIH-SUS || 14,171,364 admissions || annual total matched official total; competence-year coverage passed; individual-vs-daily reconciliation passed || Child-admission archive accepted for journal synthesis, subject to system-scope limitations. |
| Climate || 2,038,620 municipality-day rows in 5570 municipalities || full daily municipality coverage; zero missingness in primary climate variables and heat index || Retained climate archive accepted for journal synthesis. |
