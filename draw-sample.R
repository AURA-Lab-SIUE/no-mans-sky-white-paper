# Draw the pilot and the coding sample from the No Man's Sky Steam reviews.
# Run from the workspace's top folder. The seed is fixed, so the same rows come out every time.

library(tidyverse)

# The course file: 750 English Steam reviews, 250 per update.
reviews <- read_csv("data/mod05-E02-steam-reviews.csv")

# The frame: reviews of 20 words or more. Shorter reviews carry too little to code for subject.
frame <- reviews %>%
  filter(word_count >= 20)

set.seed(20261205)

# The pilot: 10 reviews per update, coded twice to measure stability.
pilot <- frame %>%
  group_by(update) %>%
  slice_sample(n = 10) %>%
  ungroup()

# The sample: 55 reviews per update, drawn from the frame without the pilot reviews.
coding_sample <- frame %>%
  anti_join(pilot, by = "row_id") %>%
  group_by(update) %>%
  slice_sample(n = 55) %>%
  ungroup()

# The coding files keep only what the coder reads. They hold review text, so they stay on this
# computer: .gitignore keeps data/nms-*.csv out of the repository. The pilot keeps the update,
# for building the codebook; the coding sheet leaves it out, so the coders cannot see it.
pilot %>%
  select(row_id, update, review) %>%
  arrange(row_id) %>%
  write_csv("data/nms-pilot.csv")

coding_sample %>%
  select(row_id, review) %>%
  arrange(row_id) %>%
  write_csv("data/nms-sample.csv")

# Counts for the Methods section.
frame %>%
  count(update)

coding_sample %>%
  count(update)
