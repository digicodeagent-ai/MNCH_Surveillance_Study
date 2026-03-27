root_dir <- normalizePath(getwd(), winslash = "/", mustWork = FALSE)

config_dir <- file.path(root_dir, "config")
derived_dir <- file.path(root_dir, "derived-data")
step_freeze_dir <- file.path(derived_dir, "step7_freeze")
round2_dir <- file.path(derived_dir, "round2_validation")
docs_dir <- file.path(root_dir, "docs")
paper_dir <- file.path(root_dir, "paper")
supplement_dir <- file.path(root_dir, "supplement")
tables_dir <- file.path(root_dir, "tables")
manifests_dir <- file.path(root_dir, "manifests")
env_dir <- file.path(root_dir, "env")

`%||%` <- function(x, y) {
  if (is.null(x) || length(x) == 0L) {
    y
  } else {
    x
  }
}

ensure_dir <- function(path) {
  if (!dir.exists(path)) {
    dir.create(path, recursive = TRUE, showWarnings = FALSE)
  }
  invisible(path)
}

read_csv <- function(path) {
  utils::read.csv(
    path,
    stringsAsFactors = FALSE,
    check.names = FALSE
  )
}

read_config_csv <- function(filename) {
  read_csv(file.path(config_dir, filename))
}

write_csv <- function(data, path) {
  ensure_dir(dirname(path))
  utils::write.csv(data, path, row.names = FALSE, na = "")
  invisible(path)
}

write_text <- function(lines, path) {
  ensure_dir(dirname(path))
  writeLines(lines, con = path)
  invisible(path)
}

relative_path <- function(path) {
  full <- normalizePath(path, winslash = "/", mustWork = FALSE)
  prefix <- paste0(normalizePath(root_dir, winslash = "/", mustWork = FALSE), "/")
  sub(paste0("^", prefix), "", full)
}

split_multi <- function(x) {
  parts <- unlist(strsplit(as.character(x), ";", fixed = TRUE), use.names = FALSE)
  trimws(parts[nzchar(trimws(parts))])
}

explode_delimited <- function(data, column, output_column = column) {
  rows <- vector("list", nrow(data))
  for (idx in seq_len(nrow(data))) {
    values <- split_multi(data[[column]][idx])
    if (length(values) == 0L) {
      values <- ""
    }
    expanded <- data[rep(idx, length(values)), , drop = FALSE]
    expanded[[output_column]] <- values
    rows[[idx]] <- expanded
  }
  do.call(rbind, rows)
}

coerce_logical_flag <- function(x) {
  if (is.logical(x)) {
    return(x)
  }
  x <- trimws(as.character(x))
  truthy <- tolower(x) %in% c("true", "t", "1", "yes", "y")
  falsy <- tolower(x) %in% c("false", "f", "0", "no", "n")
  out <- rep(NA, length(x))
  out[truthy] <- TRUE
  out[falsy] <- FALSE
  out
}

yes_no <- function(x) {
  flags <- coerce_logical_flag(x)
  ifelse(is.na(flags), "", ifelse(flags, "Yes", "No"))
}

escape_markdown <- function(x) {
  x <- as.character(x)
  x[is.na(x)] <- ""
  x <- gsub("\\|", "\\\\|", x)
  x <- gsub("\n", " ", x, fixed = TRUE)
  x
}

render_markdown_preview <- function(table_id, title, csv_path, md_path, note = NULL, n_preview = 20L) {
  data <- read_csv(csv_path)
  preview <- utils::head(data, n_preview)
  con <- file(md_path, open = "wt")
  on.exit(close(con), add = TRUE)

  writeLines(paste0("# ", table_id, ". ", title), con)
  writeLines("", con)
  writeLines(paste0("- Canonical CSV: `", relative_path(csv_path), "`"), con)
  writeLines(paste0("- Rows: `", nrow(data), "`"), con)
  writeLines(paste0("- Columns: `", ncol(data), "`"), con)
  if (!is.null(note) && nzchar(note)) {
    writeLines(paste0("- Note: ", note), con)
  }
  writeLines("", con)

  if (nrow(preview) == 0L) {
    writeLines("No rows available.", con)
    return(invisible(md_path))
  }

  header <- paste(paste0("| ", escape_markdown(names(preview)), " "), collapse = "|")
  divider <- paste(rep("| --- ", ncol(preview)), collapse = "")
  writeLines(paste0(header, "|"), con)
  writeLines(paste0(divider, "|"), con)
  apply(preview, 1, function(row) {
    line <- paste(paste0("| ", escape_markdown(row), " "), collapse = "|")
    writeLines(paste0(line, "|"), con)
  })
  invisible(md_path)
}

format_decimal <- function(x, digits = 3L) {
  x <- as.numeric(x)
  out <- format(round(x, digits), nsmall = digits, trim = TRUE, scientific = FALSE)
  out[is.na(x)] <- ""
  out
}

format_int <- function(x) {
  x <- as.numeric(x)
  out <- format(round(x), trim = TRUE, scientific = FALSE)
  out[is.na(x)] <- ""
  out
}

format_rr_ci <- function(estimate, lower, upper, digits = 3L) {
  paste0(
    format_decimal(estimate, digits),
    " (",
    format_decimal(lower, digits),
    "-",
    format_decimal(upper, digits),
    ")"
  )
}

format_excess_ui <- function(value, lower, upper) {
  paste0(
    format_int(value),
    " (",
    format_int(lower),
    "-",
    format_int(upper),
    ")"
  )
}

git_stdout <- function(args) {
  out <- tryCatch(
    system2("git", args = args, stdout = TRUE, stderr = TRUE),
    error = function(e) character()
  )
  if (!length(out)) {
    return("")
  }
  if (!is.null(attr(out, "status")) && attr(out, "status") != 0L) {
    return("")
  }
  paste(out, collapse = "\n")
}

git_commit_hash <- function() {
  git_stdout(c("rev-parse", "HEAD"))
}

git_release_tag <- function() {
  git_stdout(c("describe", "--tags", "--exact-match"))
}

json_escape <- function(x) {
  x <- gsub("\\\\", "\\\\\\\\", x)
  x <- gsub("\"", "\\\\\"", x)
  x <- gsub("\n", "\\\\n", x, fixed = TRUE)
  x
}

json_array_lines <- function(values, indent = "    ") {
  if (!length(values)) {
    return("[]")
  }
  c(
    "[",
    paste0(indent, "\"", json_escape(values), "\"", ifelse(seq_along(values) < length(values), ",", "")),
    "]"
  )
}

write_release_manifest_json <- function(path, repo_name, release_tag, commit_hash, freeze_date, environment_files, table_inventory) {
  lines <- c(
    "{",
    paste0("  \"repo_name\": \"", json_escape(repo_name), "\","),
    paste0("  \"release_tag\": \"", json_escape(release_tag), "\","),
    paste0("  \"commit_hash\": \"", json_escape(commit_hash), "\","),
    paste0("  \"freeze_date\": \"", json_escape(freeze_date), "\","),
    "  \"environment_files\": "
  )
  env_lines <- json_array_lines(environment_files, indent = "    ")
  lines <- c(lines, paste0("  ", env_lines))
  lines[length(lines)] <- paste0(lines[length(lines)], ",")
  lines <- c(lines, "  \"table_inventory\": ")
  table_lines <- json_array_lines(table_inventory, indent = "    ")
  lines <- c(lines, paste0("  ", table_lines))
  lines <- c(lines, "}")
  write_text(lines, path)
}
