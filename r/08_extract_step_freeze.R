source(file.path(getwd(), "r", "01_project_registry.R"))

freeze_paths <- list.files(
  derived_dir,
  recursive = TRUE,
  full.names = TRUE,
  pattern = "\\.csv$"
)

freeze_inventory <- lapply(freeze_paths, function(path) {
  info <- file.info(path)
  rel <- relative_path(path)
  parts <- strsplit(rel, "/", fixed = TRUE)[[1]]
  freeze_group <- if (length(parts) >= 2L) parts[2] else NA_character_
  subgroup <- if (length(parts) >= 3L) parts[3] else NA_character_
  data <- read_csv(path)
  data.frame(
    freeze_group = freeze_group,
    subgroup = subgroup,
    file_name = basename(path),
    relative_path = rel,
    row_count = nrow(data),
    column_count = ncol(data),
    file_size_bytes = as.numeric(info$size),
    md5 = unname(tools::md5sum(path)),
    stringsAsFactors = FALSE
  )
})

freeze_inventory <- do.call(rbind, freeze_inventory)
freeze_inventory <- freeze_inventory[order(freeze_inventory$freeze_group, freeze_inventory$subgroup, freeze_inventory$file_name), ]

write_csv(freeze_inventory, file.path(manifests_dir, "freeze_inventory.csv"))
