library('tidyverse')
library('sf')
library('terra')
library('geosphere')


setwd('/home/borshon/Documents/hello/R_r')

flat_rec_all <- read_csv('flat_rec_all.csv')
ace_rec_all <- read_csv('ace_rec_all.csv')


flat_rec_hist <- flat_rec_all %>%
  filter(type == 'historical record') %>%
  select(long, lat)
  
flat_rec_new <- flat_rec_all %>%
  filter(type == 'new record') %>%
  select(long, lat)

ace_rec_hist <- ace_rec_all %>%
  filter(type == 'historical record') %>%
  select(long, lat)

ace_rec_new <- ace_rec_all %>%
  filter(type == 'new record') %>%
  select(long, lat)


dist_flat_ <- geosphere::distHaversine(
  as.matrix(flat_rec_new), as.matrix(flat_rec_hist)
)

dist_flat_min <- min(dist_flat_) / 1000

dist_ace_ <- geosphere::distHaversine(
  as.matrix(ace_rec_new), as.matrix(ace_rec_hist)
)

dist_ace_min <- min(dist_ace_) / 1000















