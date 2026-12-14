---
title: "Summaries"
fig-dpi: 300
lightbox: auto
execute:
  cache: false
  warning: false
format: 
  html:
    toc: true
    code-fold: true
    code-tools: true
    code-link: true
knitr: 
  opts_chunk: 
    out.width: "100%"
---

::: {.cell}

:::



| Last updated: 2026-12-14 07:03:36 using pinned data version from: 2026-12-11 00:38:24
| Users can load data by running (requires one-time google drive authentication):


::: {.cell}

```{.r .cell-code}
library(tidyverse)
library(pins)
library(nanoparquet)
library(googledrive)

# Load the board of pinned data sets (authenticated users only)
board <- board_gdrive(path = as_id("1OZlphhu6vYm1A2Bm2-zD7a4luS5nGWgS")) 

# To see available pinned data
board %>% pin_list()

# To read the raw IMU predictions throughout the day
# and filter out naps/exclusions
ds <- board %>% pin_read("imu_raw_samples") %>%
  filter(nap_period == 0, exclude_period == 0)
ds_multi <- board %>% pin_read("imu_raw_samples_multi") %>%
  filter(nap_period == 0, exclude_period == 0) #for days 2-5 multiday

# To read REDCap data (AIMS, Demographics, caregiver surveys, motor milestones)
redcap <- board %>% pin_read("redcap_data")

# To read the hourly EMA REDCap data
ema <- board %>% pin_read("ema") #day 1 for everyone
ema_multi <- board %>% pin_read("ema") #days 2-5 for multiday participants

# To read sleep and target-child-directed speech predictions from LENA
sleep_tcds <- board %>% pin_read("sleep_tcds")
```
:::



### Usable data



::: {.cell tbl-cap='Usable data and total recording length in hours'}

```{.r .cell-code}
usable_data <- ds %>% count(id, session) %>% mutate(usable_hours = n/3600)
recording_duration <- ds %>% group_by(id, session) %>% 
  mutate(recording_hours = as.numeric(max(time) - min(time))) %>% 
  slice_head(n = 1) %>% ungroup
  
usable_data %>% left_join(recording_duration) %>% 
  get_summary_stats(usable_hours, recording_hours, show = c("mean", "sd","min","max")) %>% 
  flextable() %>% autofit()
```

::: {.cell-output-display}

```{=html}
<div class="tabwid"><style>.cl-89a58892{}.cl-89a2de08{font-family:'Helvetica';font-size:11pt;font-weight:normal;font-style:normal;text-decoration:none;color:rgba(0, 0, 0, 1.00);background-color:transparent;}.cl-89a3f8c4{margin:0;text-align:left;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);padding-bottom:5pt;padding-top:5pt;padding-left:5pt;padding-right:5pt;line-height: 1;background-color:transparent;}.cl-89a3f8ce{margin:0;text-align:right;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);padding-bottom:5pt;padding-top:5pt;padding-left:5pt;padding-right:5pt;line-height: 1;background-color:transparent;}.cl-89a40080{width:1.389in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-89a40081{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-89a4008a{width:0.668in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-89a4008b{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-89a4008c{width:1.389in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-89a4008d{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-89a4008e{width:0.668in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-89a40094{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-89a40095{width:1.389in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-89a40096{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-89a40097{width:0.668in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-89a40098{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}</style><table data-quarto-disable-processing='true' class='cl-89a58892'><thead><tr style="overflow-wrap:break-word;"><th class="cl-89a40080"><p class="cl-89a3f8c4"><span class="cl-89a2de08">variable</span></p></th><th class="cl-89a40081"><p class="cl-89a3f8ce"><span class="cl-89a2de08">n</span></p></th><th class="cl-89a4008a"><p class="cl-89a3f8ce"><span class="cl-89a2de08">mean</span></p></th><th class="cl-89a4008a"><p class="cl-89a3f8ce"><span class="cl-89a2de08">sd</span></p></th><th class="cl-89a4008a"><p class="cl-89a3f8ce"><span class="cl-89a2de08">min</span></p></th><th class="cl-89a4008b"><p class="cl-89a3f8ce"><span class="cl-89a2de08">max</span></p></th></tr></thead><tbody><tr style="overflow-wrap:break-word;"><td class="cl-89a4008c"><p class="cl-89a3f8c4"><span class="cl-89a2de08">usable_hours</span></p></td><td class="cl-89a4008d"><p class="cl-89a3f8ce"><span class="cl-89a2de08">82</span></p></td><td class="cl-89a4008e"><p class="cl-89a3f8ce"><span class="cl-89a2de08">6.138</span></p></td><td class="cl-89a4008e"><p class="cl-89a3f8ce"><span class="cl-89a2de08">2.155</span></p></td><td class="cl-89a4008e"><p class="cl-89a3f8ce"><span class="cl-89a2de08">1.399</span></p></td><td class="cl-89a40094"><p class="cl-89a3f8ce"><span class="cl-89a2de08">10.899</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-89a40095"><p class="cl-89a3f8c4"><span class="cl-89a2de08">recording_hours</span></p></td><td class="cl-89a40096"><p class="cl-89a3f8ce"><span class="cl-89a2de08">82</span></p></td><td class="cl-89a40097"><p class="cl-89a3f8ce"><span class="cl-89a2de08">9.034</span></p></td><td class="cl-89a40097"><p class="cl-89a3f8ce"><span class="cl-89a2de08">2.659</span></p></td><td class="cl-89a40097"><p class="cl-89a3f8ce"><span class="cl-89a2de08">1.466</span></p></td><td class="cl-89a40098"><p class="cl-89a3f8ce"><span class="cl-89a2de08">12.799</span></p></td></tr></tbody></table></div>
```

:::
:::

::: {.cell layout-ncol="2"}

```{.r .cell-code}
usable_data  %>% 
  ggplot(aes(x = usable_hours)) + 
  geom_histogram() + 
  scale_x_binned(name = "Hours", limits = c(2,14))
```

::: {.cell-output-display}
![Usable hours after exclusions](summaries_files/figure-html/Usable-data-histograms-1.png){width=100%}
:::

```{.r .cell-code}
recording_duration  %>% 
  ggplot(aes(x = recording_hours)) + 
  geom_histogram() + 
  scale_x_binned(name = "Hours", limits = c(2,14))
```

::: {.cell-output-display}
![Recording length in hours](summaries_files/figure-html/Usable-data-histograms-2.png){width=100%}
:::
:::




### Infant Position Frequency by Age (Overall)



::: {.cell tbl-cap='Position summary statistics'}

```{.r .cell-code}
ds_sum <- ds %>% group_by(id, session) %>% 
  mutate(total_samples = n()) %>% group_by(id, session, pos) %>% 
  summarize(pos_n  = n(), total_samples = mean(total_samples)) %>% ungroup
ds_sum <- ds_sum %>% complete(nesting(id, session), pos, fill = list(pos_n = 0, total_samples = 1))
ds_sum$pos_prop = ds_sum$pos_n/ds_sum$total_samples*100
ds_sum$session = as.numeric(ds_sum$session)

ds_sum %>% group_by(pos, session) %>% 
  get_summary_stats(pos_prop, show = c("mean", "sd","min","max")) %>% 
  select(-variable) %>% flextable() %>% autofit()
```

::: {.cell-output-display}

```{=html}
<div class="tabwid"><style>.cl-8a2b2efc{}.cl-8a28691a{font-family:'Helvetica';font-size:11pt;font-weight:normal;font-style:normal;text-decoration:none;color:rgba(0, 0, 0, 1.00);background-color:transparent;}.cl-8a2984f8{margin:0;text-align:right;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);padding-bottom:5pt;padding-top:5pt;padding-left:5pt;padding-right:5pt;line-height: 1;background-color:transparent;}.cl-8a2984f9{margin:0;text-align:left;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);padding-bottom:5pt;padding-top:5pt;padding-left:5pt;padding-right:5pt;line-height: 1;background-color:transparent;}.cl-8a298c78{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c79{width:0.888in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c82{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c83{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c84{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c85{width:0.888in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c8c{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c8d{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c8e{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c8f{width:0.888in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c90{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c96{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c97{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c98{width:0.888in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c99{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298c9a{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298ca0{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298ca1{width:0.888in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298ca2{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298ca3{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298ca4{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298caa{width:0.888in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298cab{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8a298cac{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}</style><table data-quarto-disable-processing='true' class='cl-8a2b2efc'><thead><tr style="overflow-wrap:break-word;"><th class="cl-8a298c78"><p class="cl-8a2984f8"><span class="cl-8a28691a">session</span></p></th><th class="cl-8a298c79"><p class="cl-8a2984f9"><span class="cl-8a28691a">pos</span></p></th><th class="cl-8a298c82"><p class="cl-8a2984f8"><span class="cl-8a28691a">n</span></p></th><th class="cl-8a298c83"><p class="cl-8a2984f8"><span class="cl-8a28691a">mean</span></p></th><th class="cl-8a298c83"><p class="cl-8a2984f8"><span class="cl-8a28691a">sd</span></p></th><th class="cl-8a298c83"><p class="cl-8a2984f8"><span class="cl-8a28691a">min</span></p></th><th class="cl-8a298c83"><p class="cl-8a2984f8"><span class="cl-8a28691a">max</span></p></th></tr></thead><tbody><tr style="overflow-wrap:break-word;"><td class="cl-8a298c84"><p class="cl-8a2984f8"><span class="cl-8a28691a">1</span></p></td><td class="cl-8a298c85"><p class="cl-8a2984f9"><span class="cl-8a28691a">Supine</span></p></td><td class="cl-8a298c8c"><p class="cl-8a2984f8"><span class="cl-8a28691a">31</span></p></td><td class="cl-8a298c8d"><p class="cl-8a2984f8"><span class="cl-8a28691a">23.892</span></p></td><td class="cl-8a298c8d"><p class="cl-8a2984f8"><span class="cl-8a28691a">16.179</span></p></td><td class="cl-8a298c8d"><p class="cl-8a2984f8"><span class="cl-8a28691a">5.698</span></p></td><td class="cl-8a298c8d"><p class="cl-8a2984f8"><span class="cl-8a28691a">57.754</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298c84"><p class="cl-8a2984f8"><span class="cl-8a28691a">2</span></p></td><td class="cl-8a298c85"><p class="cl-8a2984f9"><span class="cl-8a28691a">Supine</span></p></td><td class="cl-8a298c8c"><p class="cl-8a2984f8"><span class="cl-8a28691a">28</span></p></td><td class="cl-8a298c8d"><p class="cl-8a2984f8"><span class="cl-8a28691a">18.010</span></p></td><td class="cl-8a298c8d"><p class="cl-8a2984f8"><span class="cl-8a28691a">10.600</span></p></td><td class="cl-8a298c8d"><p class="cl-8a2984f8"><span class="cl-8a28691a">3.949</span></p></td><td class="cl-8a298c8d"><p class="cl-8a2984f8"><span class="cl-8a28691a">44.385</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298c84"><p class="cl-8a2984f8"><span class="cl-8a28691a">3</span></p></td><td class="cl-8a298c85"><p class="cl-8a2984f9"><span class="cl-8a28691a">Supine</span></p></td><td class="cl-8a298c8c"><p class="cl-8a2984f8"><span class="cl-8a28691a">23</span></p></td><td class="cl-8a298c8d"><p class="cl-8a2984f8"><span class="cl-8a28691a">11.164</span></p></td><td class="cl-8a298c8d"><p class="cl-8a2984f8"><span class="cl-8a28691a">6.579</span></p></td><td class="cl-8a298c8d"><p class="cl-8a2984f8"><span class="cl-8a28691a">1.760</span></p></td><td class="cl-8a298c8d"><p class="cl-8a2984f8"><span class="cl-8a28691a">25.060</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298c8e"><p class="cl-8a2984f8"><span class="cl-8a28691a">1</span></p></td><td class="cl-8a298c8f"><p class="cl-8a2984f9"><span class="cl-8a28691a">Prone</span></p></td><td class="cl-8a298c90"><p class="cl-8a2984f8"><span class="cl-8a28691a">31</span></p></td><td class="cl-8a298c96"><p class="cl-8a2984f8"><span class="cl-8a28691a">18.194</span></p></td><td class="cl-8a298c96"><p class="cl-8a2984f8"><span class="cl-8a28691a">13.210</span></p></td><td class="cl-8a298c96"><p class="cl-8a2984f8"><span class="cl-8a28691a">2.280</span></p></td><td class="cl-8a298c96"><p class="cl-8a2984f8"><span class="cl-8a28691a">51.909</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298c8e"><p class="cl-8a2984f8"><span class="cl-8a28691a">2</span></p></td><td class="cl-8a298c8f"><p class="cl-8a2984f9"><span class="cl-8a28691a">Prone</span></p></td><td class="cl-8a298c90"><p class="cl-8a2984f8"><span class="cl-8a28691a">28</span></p></td><td class="cl-8a298c96"><p class="cl-8a2984f8"><span class="cl-8a28691a">14.183</span></p></td><td class="cl-8a298c96"><p class="cl-8a2984f8"><span class="cl-8a28691a">10.495</span></p></td><td class="cl-8a298c96"><p class="cl-8a2984f8"><span class="cl-8a28691a">1.929</span></p></td><td class="cl-8a298c96"><p class="cl-8a2984f8"><span class="cl-8a28691a">47.832</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298c8e"><p class="cl-8a2984f8"><span class="cl-8a28691a">3</span></p></td><td class="cl-8a298c8f"><p class="cl-8a2984f9"><span class="cl-8a28691a">Prone</span></p></td><td class="cl-8a298c90"><p class="cl-8a2984f8"><span class="cl-8a28691a">23</span></p></td><td class="cl-8a298c96"><p class="cl-8a2984f8"><span class="cl-8a28691a">12.711</span></p></td><td class="cl-8a298c96"><p class="cl-8a2984f8"><span class="cl-8a28691a">7.822</span></p></td><td class="cl-8a298c96"><p class="cl-8a2984f8"><span class="cl-8a28691a">5.141</span></p></td><td class="cl-8a298c96"><p class="cl-8a2984f8"><span class="cl-8a28691a">41.814</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298c97"><p class="cl-8a2984f8"><span class="cl-8a28691a">1</span></p></td><td class="cl-8a298c98"><p class="cl-8a2984f9"><span class="cl-8a28691a">Sitting</span></p></td><td class="cl-8a298c99"><p class="cl-8a2984f8"><span class="cl-8a28691a">31</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">36.600</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">14.910</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">13.208</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">60.349</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298c97"><p class="cl-8a2984f8"><span class="cl-8a28691a">2</span></p></td><td class="cl-8a298c98"><p class="cl-8a2984f9"><span class="cl-8a28691a">Sitting</span></p></td><td class="cl-8a298c99"><p class="cl-8a2984f8"><span class="cl-8a28691a">28</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">41.910</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">10.318</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">28.228</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">63.506</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298c97"><p class="cl-8a2984f8"><span class="cl-8a28691a">3</span></p></td><td class="cl-8a298c98"><p class="cl-8a2984f9"><span class="cl-8a28691a">Sitting</span></p></td><td class="cl-8a298c99"><p class="cl-8a2984f8"><span class="cl-8a28691a">23</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">40.849</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">10.936</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">24.578</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">67.114</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298c97"><p class="cl-8a2984f8"><span class="cl-8a28691a">1</span></p></td><td class="cl-8a298c98"><p class="cl-8a2984f9"><span class="cl-8a28691a">Standing</span></p></td><td class="cl-8a298c99"><p class="cl-8a2984f8"><span class="cl-8a28691a">31</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">10.459</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">8.395</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">1.673</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">36.694</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298c97"><p class="cl-8a2984f8"><span class="cl-8a28691a">2</span></p></td><td class="cl-8a298c98"><p class="cl-8a2984f9"><span class="cl-8a28691a">Standing</span></p></td><td class="cl-8a298c99"><p class="cl-8a2984f8"><span class="cl-8a28691a">28</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">16.609</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">7.202</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">1.049</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">31.565</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298c97"><p class="cl-8a2984f8"><span class="cl-8a28691a">3</span></p></td><td class="cl-8a298c98"><p class="cl-8a2984f9"><span class="cl-8a28691a">Standing</span></p></td><td class="cl-8a298c99"><p class="cl-8a2984f8"><span class="cl-8a28691a">23</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">26.050</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">10.866</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">6.150</span></p></td><td class="cl-8a298c9a"><p class="cl-8a2984f8"><span class="cl-8a28691a">57.772</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298ca0"><p class="cl-8a2984f8"><span class="cl-8a28691a">1</span></p></td><td class="cl-8a298ca1"><p class="cl-8a2984f9"><span class="cl-8a28691a">Held</span></p></td><td class="cl-8a298ca2"><p class="cl-8a2984f8"><span class="cl-8a28691a">31</span></p></td><td class="cl-8a298ca3"><p class="cl-8a2984f8"><span class="cl-8a28691a">10.856</span></p></td><td class="cl-8a298ca3"><p class="cl-8a2984f8"><span class="cl-8a28691a">6.551</span></p></td><td class="cl-8a298ca3"><p class="cl-8a2984f8"><span class="cl-8a28691a">2.506</span></p></td><td class="cl-8a298ca3"><p class="cl-8a2984f8"><span class="cl-8a28691a">31.771</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298ca0"><p class="cl-8a2984f8"><span class="cl-8a28691a">2</span></p></td><td class="cl-8a298ca1"><p class="cl-8a2984f9"><span class="cl-8a28691a">Held</span></p></td><td class="cl-8a298ca2"><p class="cl-8a2984f8"><span class="cl-8a28691a">28</span></p></td><td class="cl-8a298ca3"><p class="cl-8a2984f8"><span class="cl-8a28691a">9.288</span></p></td><td class="cl-8a298ca3"><p class="cl-8a2984f8"><span class="cl-8a28691a">5.636</span></p></td><td class="cl-8a298ca3"><p class="cl-8a2984f8"><span class="cl-8a28691a">2.494</span></p></td><td class="cl-8a298ca3"><p class="cl-8a2984f8"><span class="cl-8a28691a">25.515</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8a298ca4"><p class="cl-8a2984f8"><span class="cl-8a28691a">3</span></p></td><td class="cl-8a298caa"><p class="cl-8a2984f9"><span class="cl-8a28691a">Held</span></p></td><td class="cl-8a298cab"><p class="cl-8a2984f8"><span class="cl-8a28691a">23</span></p></td><td class="cl-8a298cac"><p class="cl-8a2984f8"><span class="cl-8a28691a">9.227</span></p></td><td class="cl-8a298cac"><p class="cl-8a2984f8"><span class="cl-8a28691a">5.315</span></p></td><td class="cl-8a298cac"><p class="cl-8a2984f8"><span class="cl-8a28691a">3.113</span></p></td><td class="cl-8a298cac"><p class="cl-8a2984f8"><span class="cl-8a28691a">23.200</span></p></td></tr></tbody></table></div>
```

:::
:::

::: {.cell layout-ncol="2"}

```{.r .cell-code}
ggplot(ds_sum, aes(x = session, y = pos_prop, color = pos)) + 
  stat_summary(position = position_dodge(.1)) + 
  stat_summary(geom = "line", position = position_dodge(.1)) + 
  ylim(0,101) + ylab("% of time") + xlab("Session") +
  scale_x_continuous(breaks = 1:3, labels = c("7 mo","9 mo","11 mo"), limits = c(0.5,3.5)) + 
  scale_color_manual(values = pal, name ="") + 
  theme(legend.position = "bottom")
```

::: {.cell-output-display}
![Position means and SE](summaries_files/figure-html/frequency-by-age-overall-1.png){width=100%}
:::

```{.r .cell-code}
ggplot(ds_sum, aes(x = session, y = pos_prop, fill = pos)) + 
  stat_summary(geom = "bar", position = "stack") + 
  ylim(0,101) + ylab("% of time") + xlab("Session") +
  scale_x_continuous(breaks = 1:3, labels = c("7 mo","9 mo","11 mo"), limits = c(0.5,3.5)) + 
  scale_fill_manual(values = pal, name ="") + 
  theme(legend.position = "bottom")
```

::: {.cell-output-display}
![Position distribution](summaries_files/figure-html/frequency-by-age-overall-2.png){width=100%}
:::
:::



### Infant Position Frequency by Age (Individual)



::: {.cell}

```{.r .cell-code}
ggplot(ds_sum, aes(x = session, y = pos_prop, color = pos, group = id)) + 
  facet_wrap(~ pos) + 
  geom_point() + geom_line() +  
  ylim(0,100) + ylab("% of time") + xlab("Session") +
  scale_x_continuous(breaks = 1:3, labels = c("7 mo","9 mo","11 mo"), limits = c(0.5,3.5)) + 
  scale_color_manual(values = pal, name ="") + 
  theme(legend.position = "none")
```

::: {.cell-output-display}
![](summaries_files/figure-html/frequency-by-age-individual-1.png){width=90%}
:::
:::



### Infant Restraint Frequency by Age (Overall)



::: {.cell tbl-cap='Restraint summary statistics'}

```{.r .cell-code}
ds_sum_restraint <- ds %>% group_by(id, session) %>% 
  mutate(total_samples = n()) %>% group_by(id, session, restraint) %>% 
  summarize(restraint_n  = n(), total_samples = mean(total_samples)) %>% ungroup
ds_sum_restraint <- ds_sum_restraint %>% complete(nesting(id, session), restraint, fill = list(restraint_n = 0, total_samples = 1))
ds_sum_restraint$restraint_prop = ds_sum_restraint$restraint_n/ds_sum_restraint$total_samples*100
ds_sum_restraint$session = as.numeric(ds_sum_restraint$session)

ds_sum_restraint %>% group_by(restraint, session) %>% 
  get_summary_stats(restraint_prop, show = c("mean", "sd","min","max")) %>% 
  select(-variable) %>% flextable() %>% autofit()
```

::: {.cell-output-display}

```{=html}
<div class="tabwid"><style>.cl-8aeb6e88{}.cl-8ae88ad8{font-family:'Helvetica';font-size:11pt;font-weight:normal;font-style:normal;text-decoration:none;color:rgba(0, 0, 0, 1.00);background-color:transparent;}.cl-8ae99b3a{margin:0;text-align:right;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);padding-bottom:5pt;padding-top:5pt;padding-left:5pt;padding-right:5pt;line-height: 1;background-color:transparent;}.cl-8ae99b3b{margin:0;text-align:left;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);padding-bottom:5pt;padding-top:5pt;padding-left:5pt;padding-right:5pt;line-height: 1;background-color:transparent;}.cl-8ae9a1fc{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8ae9a206{width:1.16in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8ae9a207{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8ae9a208{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8ae9a209{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8ae9a210{width:1.16in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8ae9a211{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8ae9a212{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8ae9a213{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8ae9a21a{width:1.16in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8ae9a21b{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8ae9a224{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}</style><table data-quarto-disable-processing='true' class='cl-8aeb6e88'><thead><tr style="overflow-wrap:break-word;"><th class="cl-8ae9a1fc"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">session</span></p></th><th class="cl-8ae9a206"><p class="cl-8ae99b3b"><span class="cl-8ae88ad8">restraint</span></p></th><th class="cl-8ae9a207"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">n</span></p></th><th class="cl-8ae9a208"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">mean</span></p></th><th class="cl-8ae9a208"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">sd</span></p></th><th class="cl-8ae9a208"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">min</span></p></th><th class="cl-8ae9a208"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">max</span></p></th></tr></thead><tbody><tr style="overflow-wrap:break-word;"><td class="cl-8ae9a209"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">1</span></p></td><td class="cl-8ae9a210"><p class="cl-8ae99b3b"><span class="cl-8ae88ad8">Restrained</span></p></td><td class="cl-8ae9a211"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">31</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">26.093</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">12.793</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">7.843</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">56.786</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8ae9a209"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">2</span></p></td><td class="cl-8ae9a210"><p class="cl-8ae99b3b"><span class="cl-8ae88ad8">Restrained</span></p></td><td class="cl-8ae9a211"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">28</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">23.802</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">13.529</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">4.963</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">54.996</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8ae9a209"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">3</span></p></td><td class="cl-8ae9a210"><p class="cl-8ae99b3b"><span class="cl-8ae88ad8">Restrained</span></p></td><td class="cl-8ae9a211"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">23</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">21.830</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">8.446</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">8.169</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">36.106</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8ae9a209"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">1</span></p></td><td class="cl-8ae9a210"><p class="cl-8ae99b3b"><span class="cl-8ae88ad8">Unrestrained</span></p></td><td class="cl-8ae9a211"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">31</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">73.907</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">12.793</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">43.214</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">92.157</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8ae9a209"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">2</span></p></td><td class="cl-8ae9a210"><p class="cl-8ae99b3b"><span class="cl-8ae88ad8">Unrestrained</span></p></td><td class="cl-8ae9a211"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">28</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">76.198</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">13.529</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">45.004</span></p></td><td class="cl-8ae9a212"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">95.037</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8ae9a213"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">3</span></p></td><td class="cl-8ae9a21a"><p class="cl-8ae99b3b"><span class="cl-8ae88ad8">Unrestrained</span></p></td><td class="cl-8ae9a21b"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">23</span></p></td><td class="cl-8ae9a224"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">78.170</span></p></td><td class="cl-8ae9a224"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">8.446</span></p></td><td class="cl-8ae9a224"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">63.894</span></p></td><td class="cl-8ae9a224"><p class="cl-8ae99b3a"><span class="cl-8ae88ad8">91.831</span></p></td></tr></tbody></table></div>
```

:::
:::

::: {.cell layout-ncol="2"}

```{.r .cell-code}
ggplot(ds_sum_restraint, aes(x = session, y = restraint_prop, color = restraint)) + 
  stat_summary(position = position_dodge(.1)) + 
  stat_summary(geom = "line", position = position_dodge(.1)) + 
  ylim(0,101) + ylab("% of time") + xlab("Session") +
  scale_x_continuous(breaks = 1:3, labels = c("7 mo","9 mo","11 mo"), limits = c(0.5,3.5)) + 
  scale_color_manual(values = restraint_pal, name ="") + 
  theme(legend.position = "bottom")
```

::: {.cell-output-display}
![Restraint means and SE](summaries_files/figure-html/restraint-by-age-overall-1.png){width=100%}
:::

```{.r .cell-code}
ggplot(ds_sum_restraint, aes(x = session, y = restraint_prop, fill = restraint)) + 
  stat_summary(geom = "bar", position = "stack") + 
  ylim(0,101) + ylab("% of time") + xlab("Session") +
  scale_x_continuous(breaks = 1:3, labels = c("7 mo","9 mo","11 mo"), limits = c(0.5,3.5)) + 
  scale_fill_manual(values = restraint_pal, name ="") + 
  theme(legend.position = "bottom")
```

::: {.cell-output-display}
![Restraint distribution](summaries_files/figure-html/restraint-by-age-overall-2.png){width=100%}
:::
:::


### Infant Restraint Frequency by Age (Individual)



::: {.cell}

```{.r .cell-code}
ggplot(ds_sum_restraint, aes(x = session, y = restraint_prop, color = restraint, group = id)) + 
  facet_wrap(~ restraint) + 
  geom_point() + geom_line() +  
  ylim(0,100) + ylab("% of time") + xlab("Session") +
  scale_x_continuous(breaks = 1:3, labels = c("7 mo","9 mo","11 mo"), limits = c(0.5,3.5)) + 
  scale_color_manual(values = restraint_pal, name ="") + 
  theme(legend.position = "none")
```

::: {.cell-output-display}
![](summaries_files/figure-html/restraint-by-age-individual-1.png){width=90%}
:::
:::


 
### Posture by Restraint



::: {.cell}

```{.r .cell-code}
ds_sum_posrest <- ds %>% group_by(id, session) %>% 
  mutate(total_samples = n()) %>% group_by(id, session, pos, restraint) %>% 
  summarize(posrest_n  = n()) %>% ungroup
ds_sum_posrest <- ds_sum_posrest %>% complete(nesting(id, session), restraint, pos, fill = list(posrest_n = 0))
ds_sum_posrest <- ds_sum_posrest %>% group_by(id, session) %>% 
  mutate(total_samples = sum(posrest_n)) %>% ungroup
ds_sum_posrest$prop = ds_sum_posrest$posrest_n/ds_sum_posrest$total_samples*100
ds_sum_posrest$session = as.numeric(ds_sum_posrest$session)

ggplot(ds_sum_posrest, aes(x = session, y = prop, color = pos)) + 
  stat_summary(position = position_dodge(.1)) + 
  stat_summary(geom = "line", position = position_dodge(.1)) + 
  facet_wrap(~ restraint) + 
  ylab("% of time") + xlab("Session") +
  scale_x_continuous(breaks = 1:3, labels = c("7 mo","9 mo","11 mo"), limits = c(0.5,3.5)) + 
  coord_cartesian(ylim = c(0,55)) + 
  scale_color_manual(values = pal, name ="") + 
  theme(legend.position = "bottom")
```

::: {.cell-output-display}
![](summaries_files/figure-html/posture-by-restraint-1.png){width=90%}
:::
:::





### Infant AIMS by Session



::: {.cell tbl-cap='AIMS summary statistics'}

```{.r .cell-code}
redcap %>% group_by(session) %>% 
  get_summary_stats(aims_supine_total, aims_prone_total, aims_sitting_total, aims_standing_total, aims_totalscore, show = c("mean", "sd","min","max")) %>% arrange(variable, session) %>% 
  flextable() %>% autofit()
```

::: {.cell-output-display}

```{=html}
<div class="tabwid"><style>.cl-8c0136fe{}.cl-8bfe3e7c{font-family:'Helvetica';font-size:11pt;font-weight:normal;font-style:normal;text-decoration:none;color:rgba(0, 0, 0, 1.00);background-color:transparent;}.cl-8bff6572{margin:0;text-align:right;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);padding-bottom:5pt;padding-top:5pt;padding-left:5pt;padding-right:5pt;line-height: 1;background-color:transparent;}.cl-8bff6573{margin:0;text-align:left;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);padding-bottom:5pt;padding-top:5pt;padding-left:5pt;padding-right:5pt;line-height: 1;background-color:transparent;}.cl-8bff6d56{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d57{width:1.644in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d58{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d59{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d60{width:0.668in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d61{width:0.531in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d62{width:0.574in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 1.5pt solid rgba(102, 102, 102, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d63{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d6a{width:1.644in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d6b{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d6c{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d74{width:0.668in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d75{width:0.531in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d76{width:0.574in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d77{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d7e{width:1.644in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d7f{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d80{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d81{width:0.668in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d88{width:0.531in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d89{width:0.574in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d8a{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d8b{width:1.644in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d8c{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d92{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d93{width:0.668in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d94{width:0.531in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d95{width:0.574in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d9c{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d9d{width:1.644in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d9e{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6d9f{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6da6{width:0.668in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6da7{width:0.531in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6da8{width:0.574in;background-color:transparent;vertical-align: middle;border-bottom: 0 solid rgba(0, 0, 0, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6da9{width:0.803in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6db0{width:1.644in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6db1{width:0.455in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6db2{width:0.752in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6db3{width:0.668in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6dba{width:0.531in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}.cl-8bff6dbb{width:0.574in;background-color:transparent;vertical-align: middle;border-bottom: 1.5pt solid rgba(102, 102, 102, 1.00);border-top: 0 solid rgba(0, 0, 0, 1.00);border-left: 0 solid rgba(0, 0, 0, 1.00);border-right: 0 solid rgba(0, 0, 0, 1.00);margin-bottom:0;margin-top:0;margin-left:0;margin-right:0;}</style><table data-quarto-disable-processing='true' class='cl-8c0136fe'><thead><tr style="overflow-wrap:break-word;"><th class="cl-8bff6d56"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">session</span></p></th><th class="cl-8bff6d57"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">variable</span></p></th><th class="cl-8bff6d58"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">n</span></p></th><th class="cl-8bff6d59"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">mean</span></p></th><th class="cl-8bff6d60"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">sd</span></p></th><th class="cl-8bff6d61"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">min</span></p></th><th class="cl-8bff6d62"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">max</span></p></th></tr></thead><tbody><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d63"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">1</span></p></td><td class="cl-8bff6d6a"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_supine_total</span></p></td><td class="cl-8bff6d6b"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">29</span></p></td><td class="cl-8bff6d6c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">7.759</span></p></td><td class="cl-8bff6d74"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">1.618</span></p></td><td class="cl-8bff6d75"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">4</span></p></td><td class="cl-8bff6d76"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">9</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d63"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">2</span></p></td><td class="cl-8bff6d6a"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_supine_total</span></p></td><td class="cl-8bff6d6b"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">24</span></p></td><td class="cl-8bff6d6c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">8.792</span></p></td><td class="cl-8bff6d74"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">0.658</span></p></td><td class="cl-8bff6d75"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">6</span></p></td><td class="cl-8bff6d76"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">9</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d63"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">3</span></p></td><td class="cl-8bff6d6a"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_supine_total</span></p></td><td class="cl-8bff6d6b"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">22</span></p></td><td class="cl-8bff6d6c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">8.909</span></p></td><td class="cl-8bff6d74"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">0.294</span></p></td><td class="cl-8bff6d75"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">8</span></p></td><td class="cl-8bff6d76"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">9</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d63"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">4</span></p></td><td class="cl-8bff6d6a"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_supine_total</span></p></td><td class="cl-8bff6d6b"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">13</span></p></td><td class="cl-8bff6d6c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">8.692</span></p></td><td class="cl-8bff6d74"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">0.480</span></p></td><td class="cl-8bff6d75"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">8</span></p></td><td class="cl-8bff6d76"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">9</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d63"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">1</span></p></td><td class="cl-8bff6d6a"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_prone_total</span></p></td><td class="cl-8bff6d6b"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">29</span></p></td><td class="cl-8bff6d6c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">11.103</span></p></td><td class="cl-8bff6d74"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">3.437</span></p></td><td class="cl-8bff6d75"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">8</span></p></td><td class="cl-8bff6d76"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">20</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d63"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">2</span></p></td><td class="cl-8bff6d6a"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_prone_total</span></p></td><td class="cl-8bff6d6b"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">25</span></p></td><td class="cl-8bff6d6c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">15.800</span></p></td><td class="cl-8bff6d74"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">3.753</span></p></td><td class="cl-8bff6d75"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">8</span></p></td><td class="cl-8bff6d76"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">20</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d63"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">3</span></p></td><td class="cl-8bff6d6a"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_prone_total</span></p></td><td class="cl-8bff6d6b"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">22</span></p></td><td class="cl-8bff6d6c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">18.773</span></p></td><td class="cl-8bff6d74"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">1.926</span></p></td><td class="cl-8bff6d75"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">12</span></p></td><td class="cl-8bff6d76"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">21</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d63"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">4</span></p></td><td class="cl-8bff6d6a"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_prone_total</span></p></td><td class="cl-8bff6d6b"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">13</span></p></td><td class="cl-8bff6d6c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">19.692</span></p></td><td class="cl-8bff6d74"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">1.437</span></p></td><td class="cl-8bff6d75"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">16</span></p></td><td class="cl-8bff6d76"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">21</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d77"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">1</span></p></td><td class="cl-8bff6d7e"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_sitting_total</span></p></td><td class="cl-8bff6d7f"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">30</span></p></td><td class="cl-8bff6d80"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">8.600</span></p></td><td class="cl-8bff6d81"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">2.647</span></p></td><td class="cl-8bff6d88"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">2</span></p></td><td class="cl-8bff6d89"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">12</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d77"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">2</span></p></td><td class="cl-8bff6d7e"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_sitting_total</span></p></td><td class="cl-8bff6d7f"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">25</span></p></td><td class="cl-8bff6d80"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">11.320</span></p></td><td class="cl-8bff6d81"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">1.314</span></p></td><td class="cl-8bff6d88"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">8</span></p></td><td class="cl-8bff6d89"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">12</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d77"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">3</span></p></td><td class="cl-8bff6d7e"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_sitting_total</span></p></td><td class="cl-8bff6d7f"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">22</span></p></td><td class="cl-8bff6d80"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">11.909</span></p></td><td class="cl-8bff6d81"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">0.426</span></p></td><td class="cl-8bff6d88"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">10</span></p></td><td class="cl-8bff6d89"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">12</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d77"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">4</span></p></td><td class="cl-8bff6d7e"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_sitting_total</span></p></td><td class="cl-8bff6d7f"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">13</span></p></td><td class="cl-8bff6d80"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">11.923</span></p></td><td class="cl-8bff6d81"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">0.277</span></p></td><td class="cl-8bff6d88"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">11</span></p></td><td class="cl-8bff6d89"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">12</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d8a"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">1</span></p></td><td class="cl-8bff6d8b"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_standing_total</span></p></td><td class="cl-8bff6d8c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">30</span></p></td><td class="cl-8bff6d92"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">3.033</span></p></td><td class="cl-8bff6d93"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">1.542</span></p></td><td class="cl-8bff6d94"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">2</span></p></td><td class="cl-8bff6d95"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">8</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d8a"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">2</span></p></td><td class="cl-8bff6d8b"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_standing_total</span></p></td><td class="cl-8bff6d8c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">25</span></p></td><td class="cl-8bff6d92"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">6.400</span></p></td><td class="cl-8bff6d93"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">2.843</span></p></td><td class="cl-8bff6d94"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">2</span></p></td><td class="cl-8bff6d95"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">10</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d8a"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">3</span></p></td><td class="cl-8bff6d8b"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_standing_total</span></p></td><td class="cl-8bff6d8c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">21</span></p></td><td class="cl-8bff6d92"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">10.095</span></p></td><td class="cl-8bff6d93"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">2.385</span></p></td><td class="cl-8bff6d94"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">2</span></p></td><td class="cl-8bff6d95"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">15</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d8a"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">4</span></p></td><td class="cl-8bff6d8b"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_standing_total</span></p></td><td class="cl-8bff6d8c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">13</span></p></td><td class="cl-8bff6d92"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">13.231</span></p></td><td class="cl-8bff6d93"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">3.811</span></p></td><td class="cl-8bff6d94"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">3</span></p></td><td class="cl-8bff6d95"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">16</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d9c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">1</span></p></td><td class="cl-8bff6d9d"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_totalscore</span></p></td><td class="cl-8bff6d9e"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">29</span></p></td><td class="cl-8bff6d9f"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">30.517</span></p></td><td class="cl-8bff6da6"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">6.921</span></p></td><td class="cl-8bff6da7"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">20</span></p></td><td class="cl-8bff6da8"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">49</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d9c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">2</span></p></td><td class="cl-8bff6d9d"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_totalscore</span></p></td><td class="cl-8bff6d9e"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">24</span></p></td><td class="cl-8bff6d9f"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">42.875</span></p></td><td class="cl-8bff6da6"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">7.079</span></p></td><td class="cl-8bff6da7"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">26</span></p></td><td class="cl-8bff6da8"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">51</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6d9c"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">3</span></p></td><td class="cl-8bff6d9d"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_totalscore</span></p></td><td class="cl-8bff6d9e"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">21</span></p></td><td class="cl-8bff6d9f"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">49.667</span></p></td><td class="cl-8bff6da6"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">4.408</span></p></td><td class="cl-8bff6da7"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">33</span></p></td><td class="cl-8bff6da8"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">56</span></p></td></tr><tr style="overflow-wrap:break-word;"><td class="cl-8bff6da9"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">4</span></p></td><td class="cl-8bff6db0"><p class="cl-8bff6573"><span class="cl-8bfe3e7c">aims_totalscore</span></p></td><td class="cl-8bff6db1"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">13</span></p></td><td class="cl-8bff6db2"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">53.538</span></p></td><td class="cl-8bff6db3"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">4.994</span></p></td><td class="cl-8bff6dba"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">39</span></p></td><td class="cl-8bff6dbb"><p class="cl-8bff6572"><span class="cl-8bfe3e7c">58</span></p></td></tr></tbody></table></div>
```

:::
:::

::: {.cell}

```{.r .cell-code}
aims_long <- redcap %>% rename(aims_total_score = aims_totalscore) %>% pivot_longer(cols = c("aims_supine_total", "aims_prone_total", "aims_sitting_total", "aims_standing_total", "aims_total_score"),
                        names_to = "Scale", values_to = "Score", names_pattern = "^[^_]+_([^_]+)_[^_]+$") %>% 
  mutate(Total = ifelse(Scale == "total", "Total", "Subscale"))

ggplot(aims_long, aes(x = session, y = Score, color = Scale, group = Scale)) + 
  facet_wrap(~ Total, scales = "free_y" ) + 
  stat_summary(position = position_dodge(.1)) + 
  stat_summary(geom = "line", position = position_dodge(.1)) + 
  ylab("Score") + xlab("Session") +
  scale_x_continuous(breaks = 1:4, labels = c("7 mo","9 mo","11 mo","13 mo")) + 
  theme(legend.position = "bottom")
```

::: {.cell-output-display}
![AIMS scores by age](summaries_files/figure-html/AIMS-by-age-overall-1.png){width=100%}
:::
:::



### Infant Position by AIMS



::: {.cell layout-nrow="5"}

```{.r .cell-code}
ds_sum_aims <- left_join(ds_sum, redcap)

ds_sum_aims %>% 
ggplot(aes(x = aims_supine_total, y = pos_prop,color = as.factor(session))) + 
  facet_wrap(~pos) + 
  geom_point(size = 2.5, shape = 21) + geom_smooth(method = "lm", se = F) + 
  scale_color_discrete(name = "Session") + theme(legend.position = "bottom") + 
  ylab("% of awake time") + xlab("AIMS Supine") + ylim(0,100)
```

::: {.cell-output-display}
![Supine AIMS](summaries_files/figure-html/position-by-AIMS-1.png){width=100%}
:::

```{.r .cell-code}
ds_sum_aims %>% 
ggplot(aes(x = aims_prone_total, y = pos_prop, color = as.factor(session))) + 
  facet_wrap(~pos) + 
  geom_point(size = 2.5, shape = 21) + geom_smooth(method = "lm", se = F) + 
  scale_color_discrete(name = "Session") + theme(legend.position = "bottom") + 
  ylab("% of awake time") + xlab("AIMS Prone") + ylim(0,100)
```

::: {.cell-output-display}
![Prone AIMS](summaries_files/figure-html/position-by-AIMS-2.png){width=100%}
:::

```{.r .cell-code}
ds_sum_aims %>% 
ggplot(aes(x = aims_sitting_total, y = pos_prop, color = as.factor(session))) + 
  facet_wrap(~pos) + 
  geom_point(size = 2.5, shape = 21) + geom_smooth(method = "lm", se = F) + 
  scale_color_discrete(name = "Session") + theme(legend.position = "bottom") + 
  ylab("% of awake time") + xlab("AIMS Sitting") + ylim(0,100)
```

::: {.cell-output-display}
![Sitting AIMS](summaries_files/figure-html/position-by-AIMS-3.png){width=100%}
:::

```{.r .cell-code}
ds_sum_aims %>% 
ggplot(aes(x = aims_standing_total, y = pos_prop, color = as.factor(session))) + 
  facet_wrap(~pos) + 
  geom_point(size = 2.5, shape = 21) + geom_smooth(method = "lm", se = F) + 
  scale_color_discrete(name = "Session") + theme(legend.position = "bottom") + 
  ylab("% of awake time") + xlab("AIMS Standing") + ylim(0,100)
```

::: {.cell-output-display}
![Standing AIMS](summaries_files/figure-html/position-by-AIMS-4.png){width=100%}
:::

```{.r .cell-code}
ds_sum_aims %>% 
ggplot(aes(x = aims_totalscore, y = pos_prop, color = as.factor(session))) + 
  facet_wrap(~pos) + 
  geom_point(size = 2.5, shape = 21) + geom_smooth(method = "lm", se = F) + 
  scale_color_discrete(name = "Session") + theme(legend.position = "bottom") + 
  ylab("% of awake time") + xlab("AIMS Total Score") + ylim(0,100)
```

::: {.cell-output-display}
![Total AIMS](summaries_files/figure-html/position-by-AIMS-5.png){width=100%}
:::
:::



### Infant Restraint by AIMS



::: {.cell layout-nrow="2"}

```{.r .cell-code}
ds_sum_restraint_aims <- left_join(aims_long, filter(ds_sum_restraint, restraint == "Restrained"))

ds_sum_restraint_aims %>% filter(Scale != "total") %>% 
ggplot(aes(x = Score, y = restraint_prop, color = as.factor(session))) + 
  facet_wrap(~Scale, scales = "free_x") + 
  geom_point(size = 2.5, shape = 21) + geom_smooth(method = "lm", se = F) + 
  scale_color_discrete(name = "Session") + theme(legend.position = "bottom") + 
  ylab("Restraint (% of awake time)") + xlab("AIMS Score") + ylim(0,100)
```

::: {.cell-output-display}
![AIMS Subscales](summaries_files/figure-html/restraint-by-AIMS-1.png){width=100%}
:::

```{.r .cell-code}
ds_sum_restraint_aims %>% filter(Scale == "total") %>% 
ggplot(aes(x = Score, y = restraint_prop, color = as.factor(session))) + 
  geom_point(size = 2.5, shape = 21) + geom_smooth(method = "lm", se = F) + 
  scale_color_discrete(name = "Session") + theme(legend.position = "bottom") + 
  ylab("Restraint (% of awake time)") + xlab("AIMS Total Score") + ylim(0,100)
```

::: {.cell-output-display}
![AIMS Total](summaries_files/figure-html/restraint-by-AIMS-2.png){width=100%}
:::
:::



### Infant Restraint and Position by AIMS



::: {.cell layout-nrow="5"}

```{.r .cell-code}
ds_sum_posrest_aims <- left_join(ds_sum_posrest, redcap)

ds_sum_posrest_aims %>% 
ggplot(aes(x = aims_supine_total, y = prop, color = as.factor(session))) + 
  facet_grid(restraint ~ pos) + 
  geom_point(size = 2.5, shape = 21) + geom_smooth(method = "lm", se = F) + 
  scale_color_discrete(name = "Session") + theme(legend.position = "bottom") + 
  ylab("% of awake time") + xlab("AIMS Supine") + ylim(0,100)
```

::: {.cell-output-display}
![Supine AIMS](summaries_files/figure-html/restraint-position-by-AIMS-1.png){width=100%}
:::

```{.r .cell-code}
ds_sum_posrest_aims %>% 
ggplot(aes(x = aims_prone_total, y = prop, color = as.factor(session))) + 
  facet_grid(restraint ~ pos) +
  geom_point(size = 2.5, shape = 21) + geom_smooth(method = "lm", se = F) + 
  scale_color_discrete(name = "Session") + theme(legend.position = "bottom") + 
  ylab("% of awake time") + xlab("AIMS Prone") + ylim(0,100)
```

::: {.cell-output-display}
![Prone AIMS](summaries_files/figure-html/restraint-position-by-AIMS-2.png){width=100%}
:::

```{.r .cell-code}
ds_sum_posrest_aims %>% 
ggplot(aes(x = aims_sitting_total, y = prop, color = as.factor(session))) + 
  facet_grid(restraint ~ pos) +
  geom_point(size = 2.5, shape = 21) + geom_smooth(method = "lm", se = F) + 
  scale_color_discrete(name = "Session") + theme(legend.position = "bottom") + 
  ylab("% of awake time") + xlab("AIMS Sitting") + ylim(0,100)
```

::: {.cell-output-display}
![Sitting AIMS](summaries_files/figure-html/restraint-position-by-AIMS-3.png){width=100%}
:::

```{.r .cell-code}
ds_sum_posrest_aims %>% 
ggplot(aes(x = aims_standing_total, y = prop, color = as.factor(session))) + 
  facet_grid(restraint ~ pos) +
  geom_point(size = 2.5, shape = 21) + geom_smooth(method = "lm", se = F) + 
  scale_color_discrete(name = "Session") + theme(legend.position = "bottom") + 
  ylab("% of awake time") + xlab("AIMS Standing") + ylim(0,100)
```

::: {.cell-output-display}
![Standing AIMS](summaries_files/figure-html/restraint-position-by-AIMS-4.png){width=100%}
:::

```{.r .cell-code}
ds_sum_posrest_aims %>% 
ggplot(aes(x = aims_totalscore, y = prop, color = as.factor(session))) + 
facet_grid(restraint ~ pos) +
  geom_point(size = 2.5, shape = 21) + geom_smooth(method = "lm", se = F) + 
  scale_color_discrete(name = "Session") + theme(legend.position = "bottom") + 
  ylab("% of awake time") + xlab("AIMS Total Score") + ylim(0,100)
```

::: {.cell-output-display}
![Total AIMS](summaries_files/figure-html/restraint-position-by-AIMS-5.png){width=100%}
:::
:::



### Infant Restraint and Position by Milestones



::: {.cell layout-nrow="4"}

```{.r .cell-code}
ds_sum_posrest_aims <- ds_sum_posrest_aims %>%  
  mutate(crawl = factor(crawl, levels = c("No","Yes"), labels = c("Non-Crawler","Crawler")),
         cruise = factor(cruise, levels = c("No","Yes"), labels = c("Non-Cruiser","Cruiser")))


ds_sum_posrest_aims %>% filter(restraint == "Restrained") %>% 
  ggplot(data = . , aes(x = session, y = prop, color = pos, shape = crawl, linetype = crawl)) + 
  stat_summary(geom = "line", position = position_dodge(.1)) + 
  stat_summary(position = position_dodge(.1), linetype = 1, fill = "white") + 
  facet_wrap(~ pos) + 
  ylab("% of time") + xlab("Session") +
  scale_x_continuous(breaks = 1:3, labels = c("7 mo","9 mo","11 mo"), limits = c(0.5,3.5)) + 
  coord_cartesian(ylim = c(0,55)) + 
  scale_shape_manual(values = c(21, 22)) +
  scale_color_manual(values = pal, name ="", guide = F) + 
  theme(legend.position = "bottom") + ggtitle("Restrained time")
```

::: {.cell-output-display}
![Restrained Time by Crawling](summaries_files/figure-html/restraint-position-by-milestones-1.png){width=100%}
:::

```{.r .cell-code}
ds_sum_posrest_aims %>% filter(restraint == "Unrestrained") %>% 
  ggplot(data = . , aes(x = session, y = prop, color = pos, linetype = crawl, shape = crawl)) + 
  stat_summary(geom = "line", position = position_dodge(.1)) + 
  stat_summary(position = position_dodge(.1), linetype = 1, fill = "white") + 
  facet_wrap(~ pos) + 
  ylab("% of time") + xlab("Session") +
  scale_x_continuous(breaks = 1:3, labels = c("7 mo","9 mo","11 mo"), limits = c(0.5,3.5)) + 
  coord_cartesian(ylim = c(0,55)) + 
  scale_shape_manual(values = c(21, 22)) +
  scale_color_manual(values = pal, name ="", guide = F) + 
  theme(legend.position = "bottom") + ggtitle("Unrestrained time")
```

::: {.cell-output-display}
![Unrestrained Time by Crawling](summaries_files/figure-html/restraint-position-by-milestones-2.png){width=100%}
:::

```{.r .cell-code}
ds_sum_posrest_aims %>% filter(restraint == "Restrained") %>% 
  ggplot(data = . , aes(x = session, y = prop, color = pos, shape = cruise, linetype = cruise)) + 
  stat_summary(geom = "line", position = position_dodge(.1)) + 
  stat_summary(position = position_dodge(.1), linetype = 1, fill = "white") + 
  facet_wrap(~ pos) + 
  ylab("% of time") + xlab("Session") +
  scale_x_continuous(breaks = 1:3, labels = c("7 mo","9 mo","11 mo"), limits = c(0.5,3.5)) + 
  coord_cartesian(ylim = c(0,55)) + 
  scale_shape_manual(values = c(21, 22)) +
  scale_color_manual(values = pal, name ="", guide = F) + 
  theme(legend.position = "bottom") + ggtitle("Restrained time")
```

::: {.cell-output-display}
![Restrained Time by Cruising](summaries_files/figure-html/restraint-position-by-milestones-3.png){width=100%}
:::

```{.r .cell-code}
ds_sum_posrest_aims %>% filter(restraint == "Unrestrained") %>% 
  ggplot(data = . , aes(x = session, y = prop, color = pos, shape = cruise, linetype = cruise)) + 
  stat_summary(geom = "line", position = position_dodge(.1)) + 
  stat_summary(position = position_dodge(.1), linetype = 1, fill = "white") + 
  facet_wrap(~ pos) + 
  ylab("% of time") + xlab("Session") +
  scale_x_continuous(breaks = 1:3, labels = c("7 mo","9 mo","11 mo"), limits = c(0.5,3.5)) + 
  coord_cartesian(ylim = c(0,55)) + 
  scale_shape_manual(values = c(21, 22)) +
  scale_color_manual(values = pal, name ="", guide = F) + 
  theme(legend.position = "bottom") + ggtitle("Unrestrained time")
```

::: {.cell-output-display}
![Unrestrained Time by Cruising](summaries_files/figure-html/restraint-position-by-milestones-4.png){width=100%}
:::
:::

