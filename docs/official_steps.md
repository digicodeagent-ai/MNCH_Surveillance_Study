# Official Analytical Steps

This public release follows the official analytical boundary of the study: `step0` through `step7`.

## Boundary

- Track A and Track B are legacy code paths and are intentionally excluded.
- `step8` and `step9` are post-analytic editorial layers and are not part of the public analytical surface here.

## Steps

The authoritative step registry is `config/step_registry.csv`.

In plain English:

1. `step0` freezes the archive and records the baseline state.
2. `step1` builds descriptive analytical surfaces.
3. `step2` compares baseline estimable models and routes viable outcomes forward.
4. `step3` compares exposure families and threshold logic.
5. `step4` selects lags or delivery-aligned timing windows.
6. `step5` screens contextual coherence and directional reversals.
7. `step6` translates retained contrasts into burden-facing outputs and applies publication gates.
8. `step7` escalates selected outcomes and writes the reportable surface.

## Public implementation

This repository rebuilds publication tables from selected step outputs using:

- `r/07_step_registry.R`
- `r/08_extract_step_freeze.R`
- `r/09_build_step_progression_tables.R`
- `r/10_build_main_paper_tables.R`
- `r/11_build_supplement_tables.R`
