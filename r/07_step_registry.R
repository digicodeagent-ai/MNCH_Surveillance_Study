source(file.path(getwd(), "r", "01_project_registry.R"))

registry <- step_registry[order(step_registry$step_id), ]
write_csv(registry, file.path(manifests_dir, "official_step_registry.csv"))
