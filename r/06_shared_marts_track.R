source(file.path(getwd(), "r", "01_project_registry.R"))

track <- shared_marts[order(shared_marts$shared_mart), ]
write_csv(track, file.path(manifests_dir, "shared_marts_track.csv"))
