# Pre-registration: What Players Credit When They Recommend a Rebuilt Game

## Registration

Written December 2, 2026, and committed to this repository before any review in the sample was coded; the commit's date is the registration date. Every later change to the plan below is reported in the paper's Methods as a departure, with its reason.

## The question

No Man's Sky launched badly in 2016 and was rebuilt through years of free updates. This study asks whether players who review the game in the two weeks around three of those updates still judge it against its launch, and whether that history goes with a warmer or a cooler verdict.

## Hypotheses and research question

- **H1.** The share of reviews that refer to the game's launch or its history declines across the three updates: NEXT (2018), Beyond (2019), and Frontiers (2021).
- **H2.** Reviews that refer to the game's launch or its history recommend the game at a higher rate than reviews that do not.
- **RQ1.** What do the reviews that do not recommend the game center on?

## Data

- **Population.** English-language Steam reviews of No Man's Sky posted from seven days before to seven days after the release of NEXT (July 24, 2018), Beyond (August 14, 2019), and Frontiers (September 1, 2021).
- **Source.** A course dataset of 750 reviews, 250 per update, drawn at random with a fixed seed from all 11,551 English reviews posted in those windows, collected from Steam's public review service on October 8, 2026.
- **Frame.** The 436 reviews of 20 words or more. Shorter reviews are excluded because they hold too little text to code for subject.
- **Sample.** 165 reviews, 55 per update, drawn from the frame by `draw-sample.R` with seed 20261205, after the pilot reviews are set aside.
- **Size.** To detect an effect of w = .25 at alpha = .05 with 80 percent power, a test with 1 degree of freedom needs 126 cases and a test with 2 needs 155. The RQ1 test, with 5 degrees of freedom, has 69 percent power at 165 cases, and that is reported.
- **Handling.** The reviews are real posts by real people. The repository holds no review text and no Steam identifiers; examples in the paper are paraphrased and cited by `row_id`.

## Variables

Coded from the review text under the codebook in `03_Project/02_Codebook/codebook.md`, summarized here:

| Variable | Codes | Rule in brief |
|---|---|---|
| `history_frame` | yes, no | yes when the review names the launch or the first year, describes the game as it was earlier or as improved, fixed, or finally good, or treats the updates as a series that changed the game over years. |
| `main_subject` | content, performance, value, developer, change, other | the subject with the most sentence units: what the game contains and how it plays (content); whether it runs (performance); money (value); Hello Games as people or a company (developer); how the game differs from an earlier time (change); none of these (other). Ties go to the subject that appears first. |
| `developer_eval` | positive, negative, mixed, none | the review's judgment of a named developer; when past and present conduct are judged differently, the present counts; none when the developer is not judged. |

Taken from Steam as recorded: the update, the reviewer's verdict (recommended or not), the review's word count, the hours played when the review was written, and whether the review was edited after posting.

When a tie-break, a boundary rule, or a fallback decides a code, or no rule covers a case, the coder says so in a `fit_note` column, without copying review text; those cases are reported in the paper.

## Coding and reliability

This study is coded by AI models, as a proof of concept. No person codes the sample.

- **Codebook.** Built by an AI model (Anthropic's Claude Fable) from a pilot of 30 reviews from the frame, 10 per update, set aside from the sample. The codebook is fixed at this commit.
- **Two coding runs.** Each run is a separate model session that receives only the codebook and the coding sheet (the `row_id` and text of the 165 sampled reviews). Neither run sees the hypotheses, this file, the other run's codes, or any other file. Run 1 uses Claude Fable; run 2 uses Claude Opus. The model version and date of each run are reported.
- **Statistic and threshold.** Cohen's kappa for each coded variable between run 1 and run 2, with percent agreement. A variable at .80 or above is reliable; .67 to .79 is reported as tentative; below .67, the variable's tests are reported as exploratory.
- **Codes analyzed.** Run 1's codes are the primary analysis. Every test is repeated with run 2's codes, and every review the runs coded differently is listed by `row_id`.
- **Limitation.** Agreement between two AI runs shows that the codebook can be applied the same way twice; it does not show that a person would code the reviews the same way. A human coding pass, as a third coder, is planned for a later date to show where the AI codes and human judgment differ.

## Analysis

- **Descriptive statistics.** Counts and percentages for every coded variable, by update.
- **H1.** Chi-square test for trend in proportions of `history_frame` across the updates in release order (NEXT, Beyond, Frontiers); H1 is supported only when the trend is significant and the share falls from NEXT to Frontiers. Cramer's V for the update by `history_frame` table, with a 95 percent confidence interval; achieved power at 1 degree of freedom.
- **H2.** Chi-square test of `history_frame` by verdict; phi and the odds ratio, each with a 95 percent confidence interval; achieved power.
- **RQ1.** Chi-square test of `main_subject` by verdict; Cramer's V with a 95 percent confidence interval; achieved power. Then at least three themes from the reviews that do not recommend the game, each with paraphrased examples cited by `row_id`.
- **Small counts.** Only 25 of the 165 sampled reviewers did not recommend the game. When any expected count in a test is under 5, Fisher's exact test replaces the chi-square test, with a p-value simulated from 10,000 draws for a table larger than 2 by 2.
- **Alpha.** .05 for each test.
- **Robustness.** H1 and H2 are run again without the reviews edited after posting, because an edited review can mention updates released after the one it is filed under. They are run a third time with run 2's codes.
