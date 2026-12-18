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