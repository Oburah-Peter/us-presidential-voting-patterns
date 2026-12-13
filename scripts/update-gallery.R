# Run after rendering to embed actual PNGs in the GitHub README.
path <- "README.md"
x <- readLines(path, warn = FALSE)
start <- match("<!-- GALLERY START -->", x)
end <- match("<!-- GALLERY END -->", x)
if (!is.na(start) && !is.na(end)) x <- x[-seq(start, end)]
files <- sort(list.files("figures", pattern = "[.]png$", full.names = TRUE))
if (!length(files)) stop("Render the report first; no PNG files exist.")
gallery <- c("", "<!-- GALLERY START -->", "## Figure gallery", "", unlist(lapply(files, function(f) c(paste0("![", tools::file_path_sans_ext(basename(f)), "](", f, ")"), ""))), "<!-- GALLERY END -->")
writeLines(c(x, gallery), path)
