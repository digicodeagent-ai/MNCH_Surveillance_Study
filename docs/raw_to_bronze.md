# Raw to Bronze

This repository does not distribute raw data, but it documents the expected source families and the public promotion tracks used to move each source into the `bronze` layer.

## Purpose

The `bronze` layer is the first standardised checkpoint after raw acquisition. At this stage, the priority is:

- preserving source lineage;
- applying minimal structural cleaning;
- recording source provenance;
- separating domain-specific acquisition logic from downstream harmonisation.

## Source domains

The public release documents six source domains:

- climate;
- SINASC live births;
- SIM mortality;
- SIH-SUS admissions;
- stillbirth;
- population denominators.

## Public mapping

The authoritative mapping lives in `config/source_to_gold_map.csv`.

The R scripts that expose this layer are:

- `r/02_source_to_gold_map.R`
- `r/03_raw_to_bronze_track.R`

These scripts do not execute private extraction jobs. They write public manifests that show:

- which raw sources feed each domain;
- which bronze promotion scripts are expected;
- which validation rules matter before a domain can move forward.
