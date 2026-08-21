# Load packages required to define the pipeline:
library(targets)
library(crew)
library(parallelly)

# Set target options:
tar_option_set(controller=crew_controller_local(workers=availableCores()-3), seed = 123,
               packages = c("tibble", "dplyr", "stringr", "purrr", "lme4", "lmerTest", "sjPlot", 
                            "RColorBrewer", "showtext", "ggplot2", "emmeans", "parameters", "see",
                            "performance", "patchwork", "ggeffects", "tidyr", "sf", "ggrepel", "scales", 
                            "data.table","janitor","psych", "REdaS", "paran","stringr")
)

# Run the R scripts in the R/ folder with your custom functions:
tar_source("scripts")

# Replace the target list below with your own:
list(
  tar_target(
    name = data,
    command = tibble(x = rnorm(100), y = rnorm(100))
    # format = "qs" # Efficient storage for general data objects.
  ),
  tar_target(
    name = model,
    command = coefficients(lm(y ~ x, data = data))
  )
)
