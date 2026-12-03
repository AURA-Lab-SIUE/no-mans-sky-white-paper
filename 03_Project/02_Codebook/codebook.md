# Codebook: Steam reviews of No Man's Sky

One case is one Steam review: the full text in the `review` column of the data file, including any earlier version of the review that the writer left in the post (often marked "Original review", "EDIT", or "previous review"). The coder reads only that text. The `row_id` column labels the output row and holds no information for coding. Nothing outside the text is used: not the writer's play time, not the writer's recommendation, and not the coder's own knowledge of the game, its updates, or its developer. If a review implies something without saying it, the implication is not coded.

Four variables are coded for every case, in this order: `history_frame`, `main_subject`, `developer_eval`, and `fit_note`. Each is defined below with its allowed codes, the rule for each code, decision rules for borderline cases, and paraphrased examples cited by `row_id`.

## General rules for every variable

- Code what the text says. Do not fill gaps with what you know about the game.
- Ignore Steam formatting tags such as `[h1]`, `[b]`, `[i]`, `[url]`, `[list]`, and `[spoiler]`. Code the text inside them as ordinary text. Text inside `[spoiler]` counts in full.
- Ignore spelling, grammar, profanity, emoji, and capitalization. None of them takes a code.
- Read the review whole before coding any variable. A score or compliment that the surrounding text contradicts (a perfect score at the end of a list of crashes) means what the surrounding text means. This applies to `developer_eval`; it does not change `history_frame` or `main_subject`, which code reference and subject, not tone.
- A very short review (a word, a score, or one sentence) is coded under the same rules. Where a rule gives no result, the fallback codes are `history_frame` = no, `main_subject` = other, and `developer_eval` = none.
- A review not written in English, or unreadable, takes the fallback codes and the `fit_note` "not readable".
- A review that holds more than one version of itself (a current text and an earlier one) is one case, and every part of it counts.

## history_frame

Definition: whether the review refers to the game's launch, to the game as it was at an earlier time, or to its having been changed, fixed, or rebuilt over time.

Codes: `yes`, `no`.

### yes

Code yes when the text does any one of these:

- (a) Names the game's launch, release, or first year (2016), or the writer's pre-order or purchase at launch, or says the writer has played since launch or from the beginning.
- (b) Describes the game as it was at an earlier time, or says it has improved, grown, evolved, been fixed, been polished, or come a long way, or says the game is finally or at last good, worth it, playable, or worth coming back to. The words "finally" and "at last" assert an earlier period when the game was not, so they count even when that period is not described.
- (c) Treats the game's updates as a series over time that changed the game ("with every update it became", "update after update", "the evolution of this game").

### no

Code no otherwise, and in particular when the text only does one or more of these:

- Names the current update as the occasion for the review, or praises it ("bought it because of the update", "the new update adds VR").
- Compares the game with the version just before the current update (a feature the update broke, a frame rate a patch improved) without reaching back to the launch, the first year, or a run of updates over years.
- Mentions updates as an ongoing feature of the game without saying the game was different before.
- Dates something other than the game (a forum thread, a video, another game) to an earlier year.
- Refers to the writer's own past ("my first time playing", "bought it today") without saying anything about how the game was.

### Decision rules

- A year or the word "launch" or "release" counts only when it dates the game, its state, a feature, a bug, a promise, or the writer's purchase or play of the game.
- "Now" counts only together with "finally" or "at last", or when the text names what was different before. "Now" as a plain time marker ("the game now has VR") does not count.
- The direction of the comparison does not matter. A review that remembers the launch fondly and says the game still feels the same is yes.
- An earlier review kept in the post is part of the text. The case is yes only if the text, read whole, describes the earlier state or the change; the mere presence of an older section does not make it yes.
- A bug, problem, or missing feature dated to the launch or to an early update is yes under (b), whatever the review thinks of the game.

### Examples

- yes: S012, a writer who says the launch deserved its criticism and the game is far better now. S188, a writer who says the first flight into space amazed them at launch in 2016 and still does. S745, a writer who says the game started out empty and grew richer with each update. S479, a writer who says a quest bug that has been in the game since release blocked a friend's progress; the review says nothing good about the game and is still yes.
- no: S331, a writer who bought the game that day because of the update and cannot get past a crash. S425, a writer who says the current update broke a feature the patch notes promised; the only comparison is with the version just before. S568, a writer who likes that free updates keep the game engaging and says nothing about an earlier state. S416, a writer who notes that forum threads about the crash date from 2016; the year dates the threads, not the game.

## main_subject

Definition: the subject that takes up the largest share of the review's text, found by counting units as described below.

Codes: `content`, `performance`, `value`, `developer`, `change`, `other`.

### Code definitions

- `content`: what the game contains and how it plays. Exploration, planets, creatures, visuals, sound, story, missions, base building, crafting, inventory, combat, flight, controls, menus and interface, the tutorial and learning curve, difficulty, grind, multiplayer, VR as an experience, how much there is to do, and how the game feels to play (relaxing, immersive, boring, overwhelming). Advice on platform or input device (play with a controller) is content.
- `performance`: whether the game runs. Crashes, freezes, frame rate, stuttering, optimization, hardware and driver requirements, server or connection problems, and bugs or glitches that stop or break play, including quest and save bugs.
- `value`: money. Price, sales, discounts, refunds, whether the game is worth its cost, whether to buy now or wait for a sale, and pre-ordering as a purchase regret.
- `developer`: Hello Games as people or a company. Their effort, honesty, communication, support responses, marketing, business practices, continued support, and future direction.
- `change`: how the game differs from an earlier time. It was one thing and is now another; it has improved, been fixed, grown, or evolved; the launch as contrasted with the present.
- `other`: none of the above. The player community, the writer's friends, a comparison with another game that names no aspect, the writer's circumstances, a joke, or a bare verdict with no aspect named.

### Procedure: what "most of the text" means

1. Split the text into units. A unit is one sentence. In a list-format review (lines that start with a label, a bullet, or a dash), each line is a unit. A fragment standing on its own line is a unit.
2. Give each unit every subject it names. Most units name one; some name two. A unit whose point is that something has improved or changed counts for change; if it also describes that thing as it is now, it counts for content as well.
3. Skip a unit that only states a verdict, score, or recommendation with no aspect named ("great game", "10/10", "buy it", "get another game instead"); that describes the writer's circumstances (platform, hours played, hardware) without bearing on a point; or that is a greeting, header, separator, or sign-off. A unit that supports a point takes the subject of that point: a hardware list under a crash complaint is performance.
4. The subject with the most units wins. A plurality is enough; it need not be a majority.
5. On a tie, the tied subject that appears first in the text wins, reading from the first word. Inside a unit that names two tied subjects, the one named first wins.
6. If every unit was skipped, code other.

### Boundary rules

- Design versus defect. A mechanic the writer dislikes (a harsh death penalty, enemies that spawn too close, a long tutorial, stiff controls) is content even if the writer calls it broken. Something that does not work as the game intends (a crash at startup, a quest that will not advance, a feature the patch notes list that is absent) is performance.
- Time is content, money is value. "keeps me busy for weeks" and "a time warp game" are content (how much there is to do). Value needs price, cost, sale, refund, or pre-order regret.
- Praise or blame of the developer for changing the game ("hats off to the team for polishing a bad start") counts for developer and for change.
- A comparison with another game counts for the aspect it compares (flight that is friendlier than in another title is content). A bare "play that other game instead" is a verdict and is skipped.
- The player community, the writer's friends, and other players are other unless the unit also names an aspect of the game.
- Sarcasm and tone do not change the subject.

### Examples

- `content`: S208, a writer who spends most of the text explaining that the core loop is gathering and refining resources and who will like that, while also contrasting the present game with its launch. S385, a newcomer who finds the crafting, upgrade, and combat systems overwhelming without an in-game introduction.
- `performance`: S416, a list of crash troubleshooting steps and the writer's hardware. S084, a writer whose frame-rate problems on one graphics card were resolved by a new renderer, with an earlier review about the same problem kept in the post; performance leads content by one unit.
- `value`: no pilot review had value as its plurality subject. S084 holds one value unit (buy it on sale) among many. A review whose text mostly argued that the price was or was not fair would be value.
- `developer`: S448, one sentence praising a developer who keeps investing in a game past its selling peak. S663, a writer who calls the company honorable and true to its word, thanks it, and reports buying extra copies to support it.
- `change`: S516, a writer for whom the game's evolution from a shallow start to a living universe is the point of the review, who says the progress matters more than whether any version is finally good. S048, a writer who was bored at launch and finds the game decent after the update, in two units that are both change.
- `other`: no pilot review was other. A review that only jokes, only gives a score, or only talks about the writer's friends would be other.

## developer_eval

Definition: the review's judgment of Hello Games, the game's developer, as people or a company.

Codes: `positive`, `negative`, `mixed`, `none`.

### Who counts as the developer

The text must name the developer (Hello Games, the devs, the developer or developers, the team, the studio, the company, Sean Murray) or use "they", "them", or "you" where the context makes the makers the referent (they fixed it, they added, they promised, they abandoned it, they listened, "congratulations developers, you changed my mind"). Agentless statements ("bugs have been fixed", "the missing features are in now", "the patch notes said") do not count, and neither do statements about the game itself, however much they imply something about its makers.

### What counts as a judgment

An evaluative word applied to the developer (good, honorable, lazy, greedy), thanks or blame addressed to the developer, or a factual report of the developer's conduct with a clear direction: kept supporting, delivered, fixed, responded (favorable); abandoned, lied, misled, did not answer (unfavorable). A conditional hope ("if they optimize VR") and a plain mention ("the logo shows and then the game crashes") are not judgments.

### Codes

- `positive`: every judgment of the developer is favorable, or the present-conduct rule below resolves to favorable.
- `negative`: every judgment of the developer is unfavorable, or the present-conduct rule resolves to unfavorable. Sarcastic praise, read as the surrounding text means it, is negative.
- `mixed`: both favorable and unfavorable judgments of the developer appear, and neither the present-conduct rule nor a closing statement resolves them.
- `none`: no judgment of the developer: no mention at all, or a mention without evaluation.

### Decision rules

- Present-conduct rule. When the text judges the developer's past conduct one way and its present conduct the other way, code the judgment of the present conduct.
- Closing statement. If the present-conduct rule does not apply and the text ends its talk about the developer with a summary judgment, code that judgment. Otherwise code mixed.
- "They" that refers to critics, other players, or reviewers is not the developer. S516 has both: critics who called the game shallow, and developers who built on it. Only the second counts.
- A judgment of the game at launch ("deserved the criticism") is about the game, not the developer, unless the developer is named.
- Liking the updates as a feature of the game is not a judgment of the developer. Thanks for the updates addressed to a named developer is.

### Examples

- `positive`: S448, a developer praised for continued investment. S208, a past marketing mistake and a present direction called the right one; the present conduct wins.
- `negative`: S416, a support request to the developer that went unanswered, with a perfect score at the end of a crash list read as sarcasm.
- `mixed`: no pilot review was mixed. A review that praised the developer's effort and blamed its communication, both about the present and with no closing judgment, would be mixed.
- `none`: S012, where the launch deserved its criticism and the game is better now, but the developer is never named. S190, where promised features have been added and the writer swears off pre-orders, with no agent named. S479, a bug since release, with no agent named.

## fit_note

Definition: a free-text field of one sentence at most, filled only when a decision rule (a tie-break, a boundary rule, the present-conduct rule, or a fallback) decided a code, or when no rule covered the case. Left empty otherwise.

Rules:

- Describe the decision; do not copy any review text into the note.
- Name the variable and the rule applied ("main_subject tie, change first in text").
- Do not propose new codes.
- If no rule covered the case, start the note with "no rule:" and say in a few words what the case was.

## Coding sheet

Each coding run returns one CSV file in UTF-8 with this header row, exactly:

```
row_id,history_frame,main_subject,developer_eval,fit_note
```

- One row per review, in the order the reviews appear in the input file, with the `row_id` copied exactly.
- `history_frame` is one of: yes, no.
- `main_subject` is one of: content, performance, value, developer, change, other.
- `developer_eval` is one of: positive, negative, mixed, none.
- Codes are lowercase and spelled exactly as above. No other value, no blank code, no abbreviation.
- `fit_note` is empty when there is nothing to note. A note that contains a comma or a double quote is enclosed in double quotes, with any inner double quote doubled.
- The file holds no other columns, no comments, and no text outside the rows.

Format illustration (made-up row ids, not data):

```
row_id,history_frame,main_subject,developer_eval,fit_note
S000,no,content,none,
S001,yes,change,positive,"main_subject tie between change and developer, change first in text"
```

End of coder instructions

## Development notes

These notes record how the 30-review pilot set shaped the rules above. They are for the Methods section, not for the coders.

- `main_subject` gained the code `change`. Six pilot reviews (S012, S048, S095, S366, S516, S517) spend most of their text on how the game differs from an earlier time rather than on any present feature. Under the draft codes, they would have fallen to content or other and lost their subject.
- "Most of the text" became a counting procedure (sentence units, plurality, tie by order in the text). Four pilot reviews (S084, S095, S366, S737) have two subjects within one unit of each other, and a reader's impression of them differs from a count. The tie-break decided S095 (three subjects at one unit each) and S366 (change and developer at one unit each).
- The horizon for `history_frame` was narrowed. The draft's "the game's earlier state" would have caught S425 and S603, which compare only with the version before the current update. The rule now requires the launch, the first year, or a run of updates over years. "Finally" and "at last" were made sufficient on their own (S366, S084), "now" alone was made insufficient, and a year that dates something other than the game was excluded (S416, where 2016 dates forum threads).
- `developer_eval` dropped `neutral` and gained `mixed`. A mention of the developer without a judgment is now `none`, which is what a non-evaluative mention means for this variable, and `mixed` covers a review that judges the developer both ways with no resolution. No pilot review was mixed.
- `developer_eval` requires a named agent. Agentless constructions about promising, fixing, and adding were common (S190, S385, S425, S479, S745) and invite the coder to infer the developer. The rule codes them `none`. The pronoun "they" needs a developer referent; S516 uses it for critics and for developers in adjacent sentences.
- The present-conduct rule came from S208, which faults the developer's launch marketing and praises its present direction.
- The design-versus-defect boundary came from S232 (harsh mechanics, coded content) and S425 (a feature that does not work as the patch notes say, coded performance).
- `value` and `other` had zero pilot cases. Both codes stay, with rules, because a 30-review pilot cannot show they are absent from the full set.
- Cases where the draft rules left the coder unsure, and the rule tightened for each: S095 (three-way tie; tie-break order written down to the clause level), S366 (whether "finally" alone is a history reference; made sufficient), S416 (a year dating forum threads; excluded), S425 (patch notes as the developer's words; excluded under the named-agent rule), S190 (agentless promises; excluded under the same rule), and S517 (whether "glad I stuck with it" is a verdict or a change unit; either reading gives change, so the rule was left as it is).
- Self-check distribution over the 30 pilot reviews: `history_frame` 17 yes and 13 no; `main_subject` content 16, performance 6, change 6, developer 2, value 0, other 0; `developer_eval` positive 8, negative 1, mixed 0, none 21.
