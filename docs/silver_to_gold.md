# Silver to Gold

The `gold` layer is the last promoted layer before shared marts and the official analytical steps.

## Purpose

The gold layer exists to:

- define stable, analysis-ready targets;
- preserve exact field contracts needed by downstream marts;
- keep domain promotion separate from step-specific modelling choices.

## Public implementation

The public repository documents gold targets rather than distributing gold datasets.

Relevant files:

- `config/source_to_gold_map.csv`
- `r/05_silver_to_gold_track.R`

The generated manifest records which domains are expected to feed:

- `gold_mnch_panel`
- `gold_mnch_mortality`
- `gold_mnch_perinatal`

and which validation condition governs readiness for each source family.
