# Shared Marts

The official `step0-step7` flow does not read raw or promoted source data directly. It consumes shared marts built from the gold layer.

## Purpose

Shared marts provide:

- a stable analytical surface across outcome families;
- harmonised denominators and exposure fields;
- a clean separation between source promotion and step-specific analysis.

## Public implementation

This repository documents the shared-mart structure in:

- `config/shared_marts_map.csv`
- `r/06_shared_marts_track.R`

The public release does not ship mart datasets. It ships only:

- the mart mapping;
- the frozen step outputs;
- the R scripts that use those frozen outputs to rebuild tables.
