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

# combine bcps school years
bcps <- bind_rows(
  y1 %>% mutate(year = 2008),
  y2 %>% mutate(year = 2009),
  y3 %>% mutate(year = 2010),
  y4 %>% mutate(year = 2011))

# check for repeated grades within students
bcps %>%
  count(id, grade) %>%
  filter(n > 1)

# check whether bcps students applied to seed
bcps %>%
  distinct(id) %>%
  anti_join(seed, by = "id")

# check lottery and enrollment status of bcps students
bcps %>%
  distinct(id) %>%
  inner_join(seed, by = "id") %>%
  count(lottery_selected, enrolled)

# retain first observed test scores for each grade
bcps_wide <- bcps %>%
  arrange(id, grade, year) %>%
  distinct(id, grade, .keep_all = TRUE) %>%
  select(id, grade, mathscore, readscore) %>%
  pivot_wider(
    names_from = grade,
    values_from = c(mathscore, readscore),
    names_sep = "_bcps")

# preserve all seed applicants
seed_full <- seed %>%
  left_join(bcps_wide, by = "id") %>%
  mutate(
    mathscore6 = coalesce(mathscore6, mathscore_bcps6),
    mathscore7 = coalesce(mathscore7, mathscore_bcps7),
    mathscore8 = coalesce(mathscore8, mathscore_bcps8),
    readscore6 = coalesce(readscore6, readscore_bcps6),
    readscore7 = coalesce(readscore7, readscore_bcps7),
    readscore8 = coalesce(readscore8, readscore_bcps8))

dim(seed_full)

# assess availability of middle school outcomes
seed_full %>%
  group_by(lottery_selected, enrolled) %>%
  summarise(
    n = n(),
    across(
      c(mathscore6, mathscore7, mathscore8,
        readscore6, readscore7, readscore8),
      ~ sum(!is.na(.))),
    .groups = "drop")

# examine pre-treatment trends among students with grade 6 outcomes
seed_full %>%
  filter(!is.na(mathscore6)) %>%
  group_by(enrolled) %>%
  summarise(
    n = n(),
    math4 = mean(mathscore4),
    math5 = mean(mathscore5),
    math_change = mean(mathscore5 - mathscore4),
    read4 = mean(readscore4),
    read5 = mean(readscore5),
    read_change = mean(readscore5 - readscore4))

# examine differences in pre-treatment trends
pre_math <- lm(
  I(mathscore5 - mathscore4) ~ enrolled + factor(cohort),
  data = seed_full %>% filter(!is.na(mathscore6)))

pre_read <- lm(
  I(readscore5 - readscore4) ~ enrolled + factor(cohort),
  data = seed_full %>% filter(!is.na(readscore6)))

summary(pre_math)
summary(pre_read)