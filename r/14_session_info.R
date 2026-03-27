source(file.path(getwd(), "r", "01_project_registry.R"))

session_lines <- capture.output(sessionInfo())
write_text(session_lines, file.path(env_dir, "session_info.txt"))

si <- sessionInfo()
base_pkgs <- si$basePkgs %||% character()
other_pkgs <- names(si$otherPkgs %||% list())
loaded_pkgs <- unique(c(base_pkgs, other_pkgs))

package_manifest <- data.frame(
  package = loaded_pkgs,
  stringsAsFactors = FALSE
)
write_csv(package_manifest, file.path(env_dir, "package_manifest.csv"))
