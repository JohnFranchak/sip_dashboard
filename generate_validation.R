library(tidyverse)
library(googledrive)
library(googlesheets4)
library(pins)
library(tidyvyur)
drive_auth(email = TRUE)

board <- board_folder("/Volumes/padlab/study_sensorsinperson/data_processed/datasets/", versioned = T)
board_gd <- board_gdrive(path = as_id("1OZlphhu6vYm1A2Bm2-zD7a4luS5nGWgS"))

# Load coding progress
sheet <- drive_get(as_id("https://docs.google.com/spreadsheets/d/1pcb7Pe7_3Rh5qsjDuHjQzlpUy9hY1Uh1Oae0Xj1FiUg/edit?usp=sharing"))
coding_prog <- read_sheet(sheet, sheet = "Coding Progress") %>% 
  rename(position_rel = `position reliability (%)`) %>% 
  rename(restraint_rel = `restraint reliability`) %>% 
  select(subj, sess, position_rel, restraint_rel)

study_dir <- "/Volumes/padlab/study_sensorsinperson/data/"
proc_dir <- "/Volumes/padlab/study_sensorsinperson/data_processed/"

read_column <- function(id, session, code) {
  temp_opf <- read_opf(str_glue("{study_dir}{id}/{session}/coding/sip_{id}_{session}.opf"))
  temp_ds <- temp_opf %>% .[[code]] 
  if (is.null(temp_ds)) return(NULL)
  ppt_redcap <- read_csv(str_glue("{proc_dir}imu/{id}_{session}/session_info.csv"))
  sync_point <- force_tz(as_datetime(ppt_redcap$sync_point_la), "America/Los_Angeles")
  temp_ds <- temp_ds %>% select(-onset, -offset, -duration_s) %>% 
    mutate(id = id, session = session, .before = 1)
  temp_ds <- temp_ds %>% mutate(onset = sync_point + seconds(onset_s),
                                offset = sync_point + seconds(offset_s))
}

position_ids <- coding_prog %>% drop_na(position_rel)

position_val <- map2_dfr(position_ids$subj, position_ids$sess, ~read_column(.x, .y, "pos_clean"))

board %>% pin_write(name = "position_val", x = position_val,
                    title = "Ground truth position datavyu codes",
                    description = "Onsets/offsets in local Pacific time",
                    type = "parquet")
board_gd %>% pin_write(name = "position_val", x = position_val,
                       title = "Ground truth position datavyu codes",
                       description = "Onsets/offsets in local Pacific time",
                       type = "parquet")

restraint_ids <- coding_prog %>% drop_na(restraint_rel)

restraint_val <- map2_dfr(restraint_ids$subj, restraint_ids$sess, ~read_column(.x, .y, "restr_clean"))

board %>% pin_write(name = "restraint_val", x = restraint_val,
                    title = "Ground truth restraint datavyu codes",
                    description = "Onsets/offsets in local Pacific time",
                    type = "parquet")
board_gd %>% pin_write(name = "restraint_val", x = restraint_val,
                       title = "Ground truth restraint datavyu codes",
                       description = "Onsets/offsets in local Pacific time",
                       type = "parquet")
