# Main Article Table Crosswalk

This repository does not distribute manuscript `.docx` files. It distributes the code and frozen inputs needed to rebuild the publication tables.

| Table | Output CSV | Builder script | Key inputs |
| --- | --- | --- | --- |
| Table 1 | `tables/main_table_1_principal_outcomes.csv` | `r/10_build_main_paper_tables.R` | `headline_burden_estimates.csv; supplementary_burden_estimates.csv; updated_endpoint_hierarchy_table.csv; outcome_publication_map.csv` |
| Table 2 | `tables/main_table_2_supportive_and_provisional_outcomes.csv` | `r/10_build_main_paper_tables.R` | `headline_burden_estimates.csv; supplementary_burden_estimates.csv; updated_endpoint_hierarchy_table.csv; outcome_publication_map.csv; dlnm_lag_response_summary_table.csv; fe_proxy_vs_case_crossover_comparison_table.csv` |
| Table 3 | `tables/main_table_3_macroregional_principal_outcomes.csv` | `r/10_build_main_paper_tables.R` | `headline_burden_estimates.csv; supplementary_burden_estimates.csv; updated_endpoint_hierarchy_table.csv` |
| Box 1 | `tables/main_box_1_minimum_surveillance_uses.csv` | `r/10_build_main_paper_tables.R` | `box_illustrative_uses.csv` |
