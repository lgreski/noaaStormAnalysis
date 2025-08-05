#
# download 2025 NOAA data

if(!dir.exists("./data")) dir.create("./data")
library("R.utils") # needed for ungzip() 

# files to download

theFiles <- c("locations","details","fatalities")

dlList <- lapply(theFiles,function(x) {
     prefix <- "https://www.ncei.noaa.gov/pub/data/swdi/stormevents/csvfiles/StormEvents_"
     postfix <- "-ftp_v1.0_d2025_c20250731.csv.gz"
    # download.file(paste0(prefix,x,postfix),paste0("./data/",x,postfix),mode="wb")
     gunzip(paste0("./data/",x,postfix),paste0("./data/",x,"-c20250731.csv"))
})

# load the details file
library(readr)
df <- read_csv("./data/details-c20250731.csv")

library(tidyverse)

# count events by state
df %>% 
     group_by(STATE) %>%
     summarise(count = n()) %>%
     ungroup() %>%
     arrange(.,desc(count))

df %>%
     filter(STATE == "MICHIGAN") -> mi_events