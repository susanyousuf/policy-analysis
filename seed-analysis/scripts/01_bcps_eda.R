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

y4 <- readxl::read_xlsx("data/raw/bcps_district_scores_2011-12.xlsx")
summary(y4)
head(y4)
# 2011-2012 includes same 4 variables but only 205 observations 
# which is substantially less than the previous SY 
# grade appears to be 7 and 8
# mathscore mean is 408.5, min 345, max 479
# readscore mean is 406, min 334, max 478 

# 08-09 with 494 obs grade 6 only 
# 09-10 with 705 obs grade 6 and 7
# 10-11 with 680 obs grade 6, 7, and 8
# 11-12 with 205 obs grade 7 and 8 

y1 %>% count(grade)
y2 %>% count(grade)
y3 %>% count(grade)
y4 %>% count(grade)

# 08-09 grade 6 n = 494 
# 09-10 grade 6 n = 240 and grade 7 n = 465
# 10-11 grade 6 n = 4, grade 7 n = 226, grade 8 n = 450
# 11-12 grade 7 n = 4 and grade 8 n = 201

#n_distinct(id) will give me unique students
n_distinct(y1$id)
n_distinct(y2$id)
n_distinct(y3$id)
n_distinct(y4$id)

# 494 and 705 and 680 and 205 

#count(id) will give me observation counts per student 
#intersect(id) will give me students appearing in both datasets 
nrow(y1)
nrow(y2)
nrow(y3)
nrow(y4)

# ID vector count elements
length(y1$id)
length(y2$id)
length(y3$id)
length(y4$id)
length(intersect(y1$id, y2$id))
length(intersect(y2$id, y3$id))
length(intersect(y3$id, y4$id))

