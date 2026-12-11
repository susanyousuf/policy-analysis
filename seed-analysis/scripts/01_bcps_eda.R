# bcps_district_scores 2008-2012 EDA 
# BCPS district scores are four xlsx files SY 2008-2009, 
# 2009-2010, 2010-2011, 2011-2012

# load libraries and combine tables for eda 
library(tidyverse)

y1 <- readxl::read_xlsx("data/raw/bcps_district_scores_2008-09.xlsx")
# 2008 - 2009 has 4 variables all numeric: id, grade, mathscore, readscore
# a total of 494 observations

summary(y1)
# id ranges from 1.910e+08 to 9.997e+09 
# grade is 6th
# mathscore mean is 410.8, min 327.0 and max is 493.0
# readscore mean is 405.3, min 297.0 and max is 489.0 
head(y1)

y2 <- readxl::read_xlsx("data/raw/bcps_district_scores_2009-10.xlsx")
# 2009-2010 includes same 4 variables but more observations at 705
# than the previous SY

summary(y2) 
head(y2)
# min grade is 6 and max grade is 7
# mathscore mean is 406.2, min 327.0, max 499.0 
# readscore mean is 405.3, min 308.0, max 490

y3 <- readxl::read_xlsx("data/raw/bcps_district_scores_2010-11.xlsx")
summary(y3)
head(y3)
# 2010-2011 includes some 4 variables but only 680 observations
# which is less than the previous SY 
# grade appears to be 6,7,8
# mathscore mean is 404.7, min 309, max 479
# readscore mean is 408, min 292, max 503

