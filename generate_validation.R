library(tidyverse)
library(googledrive)
library(googlesheets4)
library(tidyvyur)
drive_auth(email = TRUE)

# Load coding progress
sheet <- drive_get(as_id("https://docs.google.com/spreadsheets/d/1pcb7Pe7_3Rh5qsjDuHjQzlpUy9hY1Uh1Oae0Xj1FiUg/edit?usp=sharing"))
coding_prog <- read_sheet(sheet, sheet = "Coding Progress") %>% 
  rename(position_rel = `position reliability (%)`) %>% 
  rename(restraint_rel = `restraint reliability`) %>% 
  select(subj, sess, position_rel, restraint_rel)

study_dir <- "/Volumes/padlab/study_sensorsinperson/data/"
proc_dir <- "/Volumes/padlab/study_sensorsinperson/data_processed/"

read_column <- function(id, session, code) {
  ppt_redcap <- read_csv(str_glue("{proc_dir}imu/{id}_{session}/session_info.csv"))
  sync_point <- force_tz(ppt_redcap$sync_point_lh, "America/Los_Angeles")
  temp_opf <- read_opf(str_glue("{study_dir}{id}/{session}/coding/sip_{id}_{session}.opf"))
  temp_ds <- temp_opf %>% .[[code]] %>% select(-onset, -offset, -duration_s)
  temp_ds <- temp_ds %>% mutate(id = id, session = session, .before = 1)
  temp_ds <- temp_ds %>% mutate(onset = sync_point + seconds(onset_s),
                                offset = sync_point + seconds(offset_s))

}


