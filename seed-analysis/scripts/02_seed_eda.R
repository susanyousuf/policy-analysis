# SEED data 

seed08 <- readxl::read_xlsx("data/raw/seed_2008_cohort_data.xlsx")
seed09 <- readxl::read_xlsx("data/raw/seed_2009_cohort_data.xlsx")

glimpse(seed08)
glimpse(seed09)

# 1,411 applicant records
# two years of pre-treatment test scores (grades 4 and 5)
# three years of post-treatment scores (grades 6–8)

# combining the cohorts 
seed <- bind_rows(
  seed08 %>% mutate(cohort = 2008),
  seed09 %>% mutate(cohort = 2009))

n_distinct(seed$id)

# examine lottery compliance 
seed %>% count(lottery_selected, enrolled)

seed %>% count(cohort, lottery_selected, enrolled)

# check missingness and inconsistent categories
seed %>%
  summarise(across(everything(), ~ sum(is.na(.))))

seed %>% count(gender)

# standardize gender categories
seed <- seed %>%
  mutate(gender = case_when(
    gender %in% c("F", "Female", "f") ~ "F",
    gender %in% c("M", "Male", "m") ~ "M",
    TRUE ~ NA_character_
  ))

seed %>% count(gender)
seed %>% count(farmselr)
seed %>% count(iep_r)
seed %>% count(educm)

# compare baseline achievement by lottery outcome
seed %>%
  group_by(lottery_selected) %>%
  summarise(
    n = n(),
    across(c(mathscore4, mathscore5,
             readscore4, readscore5), mean))

# compare baseline achievement among lottery winners
seed %>%
  filter(lottery_selected == 1) %>%
  group_by(enrolled) %>%
  summarise(
    n = n(),
    across(c(mathscore4, mathscore5,
             readscore4, readscore5), mean))