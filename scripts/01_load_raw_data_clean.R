# ### pre sharable data
# # prolific saves demographics with public IDs, for this reason, the private ID was added so that the demographic read in, in this workflow only has the private ID. The code below is what was used to do that:
# prolific_demographic$ID <- unblinded_long$"Participant Private ID"[match(prolific_demographic$`Participant.id`, unblinded_long$"Participant Public ID")]
# ## next, we filter the df, keeping rows where either their status is marked as complete, or their priv ID is one of the exceptions noted above
# 
# # ## next, we filter the df, keeping rows where either their status is marked as complete, or their priv ID is one of the exceptions noted above
# priv_prolific_demographic <- prolific_demographic %>%
#   filter(Status == "AWAITING REVIEW") |> 
#   dplyr::select(-"Participant.id", -"Submission.id")
# write.csv(priv_prolific_demographic, "data_raw/private_prolific_demographic.csv")
###############################################################################
# READ IN DFs
################################################################################
read_in_csv <- function(csv){
  df <- read.csv(csv)
  df
}

################################################################################
# COMBINE KEYS
################################################################################
# keys were counterbalanced (aka F=Yes or J=Yes) so we combine the two datasets here
combine_keys_to_one_df <- function(data_fkey, data_jkey){
  # find common columns (stops any issues when binding)
  common_cols <- intersect(names(data_fkey), names(data_jkey))
  df <- bind_rows(
    data_fkey |> select(all_of(common_cols)),
    data_jkey |> select(all_of(common_cols))
  )
  df
}

################################################################################
# CLEAN RAW DATA
################################################################################
# clean demographic data
