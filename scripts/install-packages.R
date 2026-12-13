packages <- c("tidyverse", "knitr", "scales", "plotly", "htmlwidgets", "rmarkdown")
missing <- setdiff(packages, rownames(installed.packages()))
if (length(missing)) install.packages(missing, repos = "https://cloud.r-project.org")
