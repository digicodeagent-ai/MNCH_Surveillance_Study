# Bronze to Silver

The `silver` layer is the harmonisation layer between source-specific ingestion and analysis-ready promotion.

## Purpose

At this stage the goal is to:

- reconcile field names and structures across source families;
- create domain-consistent entities and keys;
- preserve the validation trail needed for `gold`;
- separate individual-level or event-level harmonisation from publication-facing tables.

## Public implementation

This repository exposes the `bronze -> silver` layer as documentation and manifests only.

Relevant files:

- `config/source_to_gold_map.csv`
- `r/04_bronze_to_silver_track.R`

The generated manifest records:

- domain;
- expected silver promotion scripts;
- downstream gold targets;
- the critical validation statement attached to the domain.
