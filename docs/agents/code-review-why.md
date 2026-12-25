# Code review — why the review rules exist

The rules are in `code-review.md` and the two shared pages it links, `code-review-rules.md` and
`code-review-procedure.md` in `vendor/grado-factorio-tools/docs/`. This page holds what stood
beside the rules in `code-review.md` until 2026-10-06:
the measurements that produced each rule, and why they are conventions and not plugin edits. It
moved word for word, so that a reviewer loads the rules without the history. Wording the rules
have lost, that day or later, is under *What the rules said before*.

## Why the threshold cannot be read as "these findings do not matter"

The rubric offers exactly five values — **0, 25, 50, 75, 100** — and the filter admits 80 or more.
So it admits exactly one of them. The effective rule is *score exactly 100*, and the 75 band, which
the rubric itself defines as

> Highly confident. The agent double checked the issue, and verified that it is very likely it is a
> real issue that will be hit in practice … The issue is very important

is discarded by construction. A finding can be verified, important, and dropped. *Since 2026-10-06
(#151) read "discarded" and "dropped" as left out of the workflow's own comment: such a finding is
now posted in a second one.*

**Measured here, on the first pull request this repository ever had.** [PR
#12](https://github.com/trulsjo/grado-factorio-modpack/pull/12): five review agents, nine findings,
**zero posted**. The two highest both scored 75, both were real, and both were fixed in `2f2181d`:

| finding | score | what it was |
|---|---|---|
| the catalogue's variant rule | 75 | said the variants "add one row each, and change nothing else", then described a dropped entry also changing section and Recommendation — and its own worked example broke both halves |
| the Picker open question | 75 | `docs/porting-notes.md` still said only two of nine Picker mods had replacements, in the same branch that documented `kry-picker-complete` disproving it |

A third, the irreconcilable `Kept 29 / 25 / 45` against `26 / 16 / 41` in one file, was excluded as
pre-existing and was also real; it is fixed in the same commit. The sibling measured the same shape
across its PRs #124, #126 and #127: ten findings, zero posted, nine real and subsequently fixed.

## Why the prose is reviewed

**This repository is almost entirely prose, and nothing here checks it.** A pack is an `info.json`
whose dependency list *is* the pack, and `CLAUDE.md` says these packs are expected to carry no Lua
at all. The one gate that exists — the shared check, at
`vendor/grado-factorio-tools/scripts/commit-check.ps1` since 2026-09-21 — reads the *shape* of a
commit message and says so in its own header. Nothing reads whether a sentence agrees with the
number beside it, and **nothing has ever been loaded in Factorio**, so the game cannot contradict a
claim either.

*True when this page was adopted on 2026-09-20. Since 2026-10-04 (#115 to #118) all five packs have
a recorded load on Factorio 2.0.77, and `Grado_NonChanging` has been played (#17, 2026-09-30); the
records are in `docs/loads/`. So the game can now contradict a claim about whether a pack starts.
It still cannot contradict a count, a date or a portal reading, which is what the rule below is
for.*

*Since 2026-10-06 (#149) there is a second gate, `scripts/markdown-check.ps1`, which reads the
shape of the Markdown and still not what a sentence says.*

*Since 2026-10-11 (#182) that gate is the shared check,
`vendor/grado-factorio-tools/scripts/markdown-check.ps1`, and this repository holds no copy.*

## Measured, not assumed

Every defect this project has produced so far has been prose or data, and none was catchable by
machinery:

| what escaped | where it was |
|---|---|
| "Sixteen mods are dropped with no replacement found" | `CLAUDE.md`. The true count is twenty; sixteen is the number of *replacements*, taken from the wrong table. Two documents written in one session agreed with each other and neither could check the other — it took the portal to settle it (`3867050`) |
| "SpaceX is dead" | reported from `SpaceMod` having no 2.0 release, on a page that had already written the caveat that "missing" meant only *under that exact name*. `SpaceModFeorasFork` is live on 2.1, and the five-pack structure exists because of it |
| seven Picker mods "dropped, no replacement found" | a name-only search. Searching titles returns `kry-picker-complete`, a 2.1 modpack reassembling the family. The same mistake as the row above, made a second time, by the rule written after the first |
| two optional dependencies silently made mandatory | `? reverse-factory` and `? Squeak Through` are optional in the published 1.1 pack and required in the 2.0 one. Nobody decided that; it is now [#11](https://github.com/trulsjo/grado-factorio-modpack/issues/11) |

Three of those four are a claim stated more confidently than its evidence allowed. That is the
defect this repository actually produces, and no gate will ever catch it.

## Why a record does not cite `CLAUDE.md`

`CLAUDE.md` is loaded into every session and is slimmed for that reason. PR #152 (2026-10-05) took
out the project's highest 2.1 floor while four catalogue and load-record sentences cited
`CLAUDE.md` for a 2.1 floor, and only the review found it (`1c90e4e`, which put the floor back and
whose message counts the four). #158 (2026-10-06) pointed those four and three more at the records
that hold the facts.

## Why it is written here rather than fixed at source

The workflow is a plugin, at `~/.claude/plugins/cache/claude-plugins-official/code-review/`. It is
not this repository's to edit, and editing a cache would be undone by the next plugin update. So
this is a convention, and `CLAUDE.md` points at it so a review session loads it before running.

Nothing about the scoring, the rubric or the 80 is changed. The first rule drops one assumption —
that a filtered finding is a discarded one. The second adds one obligation the rubric never
mentions, because a plugin that reviews code cannot know that here there is almost no code to
review. *Since 2026-10-06 (#151) a third says when the workflow is run at all, and changes nothing
inside it either.*

## Why one review before the pull request

*Added 2026-10-06 (#151). The head of this page says it holds what moved here from
`code-review.md` word for word. That is so of four of the five sections above. *Why a record does
not cite `CLAUDE.md`* (#158) and this one were written here. The rule's reason also stands in
`code-review.md`, in one sentence, because #151 asked for it there.*

*The figures in this section are quoted from #151 or its two comments, which took them from the
sessions' logs, and were not counted again for this page. Two are not from #151: "about 30" and
the three notes not actioned, both read from PR #138's body on 2026-10-06.*

**The batch of 2026-10-05 (#130 to #137, PR #138) was reviewed twice.** A two-axis review on the
branch, standards and spec, found 27 things. Then the plugin pass ran five reviewers and four
scorers on the same diff and found five more, mostly wording. Together they cost about 1.4 million
subagent tokens. By #151's account the spec axis was the one that recomputed numbers from the
dumps, and it found the one real error of the batch; PR #138's body records the error and not
which reviewer found it.

**Only a review handed the raw output can check a figure against it.** That is inferred, from
what the plugin hands its reviewers. Read from source: its command file gives the five reviewers
`CLAUDE.md`, the changes, their blame and history, earlier pull requests with their comments, and
the comments in the modified files (`commands/code-review.md`, cache copy `2a8ad9f74633`, read
2026-10-06; the plugin carries no version number). A dump is in none of those. That is why the
mandatory review is the one before the pull request, and why it is defined by what it is handed.

**Narrowing the plugin pass was considered and not taken.** In the sibling, on
[realistic-fusion-refreshed#579](https://github.com/trulsjo/realistic-fusion-refreshed/pull/579),
the plugin pass's one finding at 100 was a figure missing its exponent. #151's first comment
infers that an instruction not to redo the arithmetic would have told it to skip that finding;
no narrowed pass was run.

**What the rule gives up.** On
[realistic-fusion-refreshed#594](https://github.com/trulsjo/realistic-fusion-refreshed/pull/594)
the plugin pass posted three findings at 100 after a clean confirmation; all three were wording
and all three were true. One was in a sentence a fix had added after the first review, which is
where "a fix that adds a sentence adds a claim" comes from. The sibling holds that confirmation
by the same reviewer is a weaker check than a fresh second round, and chose it on cost, from one
branch's evidence.

**Why the scorers stay.** Dropping them was the fifth option on #151. The score decides only which
comment a finding sits in: in PR #121 thirteen findings, twelve below the threshold, all fixed; in
PR #129 ten, nine below, all fixed. But the scorers did separate the one false positive in PR #138,
scored 0, and they are inside a plugin this repository does not edit.

**Why the findings go in the body.** PR #138's body gave a count of the first review's findings
("about 30", where #151 counts 27), the one real error and three notes not actioned (read
2026-10-06). The other findings are in no record on the pull request.

**Why the plugin pass's filtered findings go in a second comment.** No measurement is behind this
half of #151. It was ruled so that the pull request holds the plugin pass's whole report, as the
sibling ruled in realistic-fusion-refreshed#592.

## Why a fix narrows before it adds, and a figure is attributed where it stands

*Added 2026-10-06, from the retrospective of the session that ruled #151.* The plugin pass on PR
#163 posted eight findings, in its first two comments. The third comment there says three of them
were in sentences the pre-PR review's fixes had added, and that a read of the repair before it
was pushed found three more errors, each in a sentence the repair had added. One sentence was
false twice: "every figure in this section is quoted from #151" became "one is not from #151",
and two were not.

## Why a pull request waits for its review, and where a session is cleared

*Added 2026-10-11 (#159), decided by Truls that day; the answers are #159's two comments of
2026-10-11. What is given "by #159's account" is from its body and was
not counted again for this page.*

**By #159's account PR #152 was merged while its review ran**, nothing was posted to it, and
the fixes needed a second pull request and a rebase of the fix branch. #159 also offered
running the review unasked once the pull request was open. #151 overtook that: the pre-PR
review runs before the pull request exists and the plugin pass runs when Truls asks, so what
can still be running on an open pull request is a plugin pass or a confirmation. *Since
2026-12-24 a review by the panel in* `review-panel.md` *can be running too.*

**The check run is left out** because Truls merged PR #221 on 2026-10-11 with its glossary step
red, by his own ruling on that pull request, and a rule covering the check run would have
forbidden that. What happens if a pull request is merged while a review runs is left unwritten:
the rule is there to stop it.

**Why clearing points are named.** By #159's account the three largest sessions of 2026-10-03
to 2026-10-06 peaked at about 730k, 524k and 389k tokens of context, because one session
carried the implementing, the pull request, the review, the fixes, the new tickets and a
retrospective. What a clear loses is what stands in the session and nowhere else. Two cases
from 2026-10-11, by that session's own account: after PR #221 merged, three open items stood in
its last message alone until one became grado-factorio-tools#106; and that the merge of PR #222
waited on Truls was said in the conversation and not on the pull request. That is where the
last condition of each point comes from.

**Why the stretch from the reviewer's spawn to the open pull request is not one.** A clear there
loses the reviewer before its confirmation, or leaves a reviewed branch whose report is in a
scratch file and nowhere else. The pull request's body is built from that file.

**Why compaction is outside the rule.** It is not chosen. Whether a session can tell how full
its context is was not measured.

**Not taken:** an entry of its own in `docs/decisions.md`, where #151's entry gained a dated
note; and a term in `GLOSSARY.md`, which has none for how a session works.

**Why the time of implementing is still not one, after #139.** *Added 2026-10-13 (#243), ruled
by Truls that day in a grilling session; the ruling is #243's comment of 2026-10-13.* Until
then the rule waited on #139, which landed on 2026-10-12 in PR #240. By #243's account it kept
five scripts in `vendor/grado-factorio-tools/scripts` and a dump, so the output behind the five
sections they make can be made again after a clear, and output from anything else is as it was.
#140's count in the same pull request, made by a throwaway mod, is a case of the second kind.

**Files stood in six session directories after a clear**, measured 2026-10-13 on Truls's
machine by a session that had begun with `/clear`; the command and its whole output are in
#243's comment. There were 29 session directories under
`%TEMP%\claude\C--src-factorio-grado-factorio-modpack\`, and the eight with the latest
modification time were listed. The listing session's own was empty and one from 2026-10-12 was
empty. The other six, from 2026-10-12 and 2026-10-13, held 223, 58, 19, 214, 35 and 2054 files.
That those files are earlier sessions' raw output is inferred from where they stand: no file
was opened. Not measured: whether anything empties one of these directories, why the one from
2026-10-12 is empty, and the 21 not listed.

**Why a session with no branch has a point of its own.** Both of the two points need a pull
request, and the rule's opening read as the whole list. A grill makes no branch and ends in a
comment on its ticket. The session Truls ruled #243 in was one.

**Not taken on #243:**

- **Narrowing the rule** to a branch with a figure that cannot be made again, the ticket's
  second option. It asks a session to judge its figures when its context is fullest, and the
  command behind a kept script's figure, as it was run (#234), is in the session too.
- **Dropping the rule** for the time of implementing, the third option, and **leaving the
  sentence** as history, the fourth, which `code-review.md` stating the live rule does not allow.
- **A third clearing point between the tickets of a batch.** PR #252, PR #254 and PR #255, all
  of 2026-10-13, carried one ticket each, so no batch was there to outgrow a session, and it is
  the second option under another name.
- **A rule that a session writes its scratch path down.** How long those directories live was
  not measured.

## What the rules took from the brief

Decided by Truls, 2026-10-13, settling #178. The decision and its test are in
`docs/decisions.md`; this section holds what stands behind the three changes it made to the
rules.

Two findings of the plugin pass on PR #177 (2026-10-07) turned on whether the brief's
requirements are rules, each scored 75, in its
[comment](https://github.com/trulsjo/grado-factorio-modpack/pull/177#issuecomment-6044971703)
on that pull request (read 2026-10-13). Finding 1: the brief said it added no rule beside
requirements the rules did not state. Finding 6: its preparation step ran both checks on every
branch, where the rules handed their results over on a branch that records no measurements.

**The commit messages and the tickets.** The brief handed both over as it was first written:
`git show 21a405f:docs/agents/pre-pr-review-brief.md` (2026-10-07) has the `git log` line and
the `gh issue view` line, and it hands both over now. The versions between were not read. The
rules define the pre-PR review by what the reviewer is handed, so their list was two short of
the brief's.

**Both checks on every branch.** #173's body gives the reason the results are handed over: "A
clone that never wired up the hooks gets neither check and no message, so the hand-over is the
one place a branch is sure to have been checked." <!-- deliberate: checked -->
A branch that records measurements has commit
messages and Markdown as well, so the reason does not stop at the split, and the brief at
`21a405f` already ran both without a condition. Not measured: whether a branch that records
measurements ever reached its review with a failing check.

**Read-only.** The brief said it at `21a405f` and says it now. It is a rule because two others
rest on it: the reviewer that raised a finding reads the fix against it, and the fixes are one
commit of their own. No case of a reviewer making a fix was looked for.

## Why no check finds a dated note out of place

Decided by Truls, 2026-10-14, settling #181; the ruling is #181's comment of that day. The rule
that a dated note goes last in its paragraph is the reviewer's to find, as it was on PR #121,
PR #129, PR #138 and PR #177, and `markdown-check.ps1` gets no check for it.

**At this rate a check flags mostly what is not the thing.** Counted 2026-10-14 on `main` at
`7a0bec5` with the script in #181's first comment: 199 dated notes, and 82 with other text after
them in their paragraph. #181's hand sort of the 74 flags at `4cc5805` (2026-10-07) found about
14 to 17 that were the thing; the 82 were not sorted again.

**A check would have needed one form of note.** *Dated note* in `GLOSSARY.md` has two, and with
an italic label followed by roman text nothing in the markup shows where the note ends, so a
check could not tell the note's own text from older text after it. Retiring that form was the
cost of a check, and it was not taken.

**The notes already out of place stay.** No check fails on them, and a reviewer who meets one
has the paragraph in front of them in the diff.

## Why the plugin pass reads past the comments this repository posts

The plugin's first step stops the pass when "Claude has already commented on this PR" (*Read from
source*, `code-review:code-review` 1.0.1's command file). Here a pull request is given an
AI-generated comment with its check run's result, as `code-review.md`'s rule on when a session
that carries a branch is cleared asks. Read literally, the step stops the pass on any pull request
that has that comment (*Inferred* from the step and the comment). By the session's account, PR
#423's pass (2026-11-14) went ahead because its eligibility agent was told to tell a review from
other comments.

Without `--comment` the plugin posts nothing at all (*Read from source*, the same file). The first
rule says a pass that posts nothing
still says what it filtered, and the pull request holds the pass's whole report. PR #423's pass
raised no finding, and its record is `issuecomment-6880065525`.

## What the rules said before

`code-review.md` is loaded whole by every review, so since 2026-10-06 it states the live rule only
and its old wording is kept here. The passages below are word for word as they stood: on `0444fa2`
where a passage gives no span of its own.

**The head of the file**, two sentences now out:

> *Two rules until 2026-10-06, when #151 added the third.*

> Where this file said "the `/code-review` plugin" or "the `/code-review` workflow" before
> 2026-10-06 it meant the plugin pass, and now says so.

**The list at the head**, the end of its third item, now out:

> It also changed where the first rule's filtered findings are posted, dated where it sits.

**The first rule**, a clause that lost its date and three notes now out, in the order they stood:

> — or, since 2026-10-06 (#151), what reaches the pull request.

> *Until 2026-10-06 this said to post only what cleared the threshold, and the rest was told to the
> person who ran the review. #151 changed it, so that the pull request holds the plugin pass's
> whole report.*

> *Since 2026-10-06 (#151) "posts nothing" means the workflow's own comment carries nothing, and
> what it filtered is said in the second comment.*

> *Until 2026-10-06 this was written against re-scoring to get a finding published at all. Since
> then "the report" is the second comment as well as what the person who ran the review is told.*

Before #151 the first rule's own wording was: "Post to the PR only what clears the threshold,
exactly as the workflow says" and "Do not re-score to get a finding published."

**The quantifier line**, a note that is now plain text of the rule:

> *Since 2026-10-06: a fix that adds a figure re-walks every quantifier that covers the place it
> lands. Found in PR #163, twice.*

**The grep line**, whose list of files grew twice:

> Here that is `docs/porting-notes.md`, `docs/catalogue/`, `CLAUDE.md` and this file. *Since
> 2026-10-05 `docs/loads/` too, and the superseded wording of `CLAUDE.md`'s State is in
> `docs/porting-notes.md`, so an old figure may survive there and not in `CLAUDE.md`.* *Since
> 2026-10-06 `docs/decisions.md` and `docs/agents/code-review-why.md` too, which took the settled
> decisions from `CLAUDE.md` and the measurements from this file.*

**The head of the second rule**, before #149 added a check of the Markdown's shape (2026-10-06):

> **This repository is almost entirely prose, and nothing here checks it.** The commit hook reads
> the shape of a message, and a load can contradict only whether a pack starts.

**What the pre-PR reviewer is handed**, the end of its last item, before #173 added the result of
the Markdown check (2026-10-07):

> On any other
> branch, the result of `commit-check.ps1 -Range origin/main..HEAD`, and of the resolve if an
> `info.json` changed.

**The exception for `CLAUDE.md` and `code-review.md`**, as it stood until 2026-10-08. The rule
gained one sentence, decided by Truls on 2026-10-08 (#186): an added sentence owes the trail
nothing. The rest stands as quoted.

> **`CLAUDE.md` and this file are the exception.** Both are loaded whole, so each states the live
> rule only. When a line in one changes, its old wording goes, with its date, to the trail in
> `docs/porting-notes.md` for `CLAUDE.md` and to `code-review-why.md` for this file. A dated
> "since" or "until" note added to either is a finding.

**What the pre-PR reviewer is handed**, its last item, as it stood until 2026-10-09, when #198
made the glossary check fail on an unmarked use:

> - the output of `scripts/glossary-check.ps1 -Range origin/main..HEAD`, which lists each added line
>   that uses a word `GLOSSARY.md` avoids. It reports and does not judge: each use is the
>   reviewer's.

**What the pre-PR reviewer is handed**, the two ranges that had two dots until 2026-10-09, when
#204 gave the Markdown check's and the glossary check's three. The sentence that says why the
commit check keeps two was added then and stood nowhere before.

> `scripts/markdown-check.ps1 -Range origin/main..HEAD`, and of the resolve if an `info.json`
> changed.

> - the output of `scripts/glossary-check.ps1 -Range origin/main..HEAD`, which lists each added line

**What the pre-PR reviewer is handed**, the sentence on the two ranges, as it stood from #204
until #206, both 2026-10-09. #206 left the reason to the header of `.github/workflows/check.yml`
and kept a pointer.

> The commit check's range has two dots and the other two checks' have three: those two
> hand it to `git diff`, where two dots compare the two tips and judge a branch behind `main` on
> what `main` has changed since, and the commit check hands it to `git rev-list`, where three
> would add the commits of `main`.

**The rule on a reason written out twice**, its second sentence, as it stood from #206 until
#215, both 2026-10-09. #215 excepted a trail's quotation: as written the rule made a finding of
the two trails that quote the reason above.

> The same reason written out
> in a second file is a finding.

**The Markdown check's path**, in the head of the second rule and in what the pre-PR reviewer is
handed, as the two stood until 2026-10-11, when #182 deleted this repository's copy of the script
and ran the shared one from the tools submodule, and #209 handed that one a line limit of 100:

> hooks read the shape of a message and of the Markdown - emphasis, tables and links
> (`scripts/markdown-check.ps1`) - and a load can contradict only whether a pack starts.

> `scripts/markdown-check.ps1 -Range origin/main...HEAD`, and of the resolve if an `info.json`
> changed.

**The last paragraph of the third rule**, as it stood from 2026-10-06 until 2026-10-11, when Truls
decided #159 and the rule took its place:

> Two things are #159's to decide and are not settled here: whether a pull request may be merged
> while a review runs, and where a session can be cleared.

**What the pre-PR reviewer is handed**, the end of its measurements sentence, as it stood until
2026-10-12, when #234 added the commands. On PR #230 the prompt of two headless runs was in
neither saved stream and the command line had not been saved, so the reviewer could not read how
far the prompt led the reply, and a sentence of the README was narrowed (finding 1 in that pull
request's body).

> portal API's responses, a load's log - and the scripts that produced the figures.

**The clearing rule**, two sentences of it, as they stood from 2026-10-11 (#159) until
2026-10-13, when Truls ruled #243. The first now names the session it is for, and the second
gives a reason that does not wait on #139.

> **A session is cleared at two points, and it says when it has reached one** (#159).

> Nor is the time the tickets are being implemented: until #139 lands, the raw output behind a
> figure is in the session's scratch directory.

**What the pre-PR reviewer is handed**, the first two sentences of its item on measurements
and checks, as they stood until
2026-10-13, when Truls ruled #178 and the two checks' results were handed over on every branch.
The items on the commit messages and the tickets, and the sentence on read-only, were added
then and stood nowhere before.

> - on a branch that records measurements, the raw output behind them - a `--dump-data` dump, the
>   portal API's responses, a load's log - and the commands and scripts that produced the figures.
>   On any other branch, the results of `commit-check.ps1 -Range origin/main..HEAD` and of
>   `markdown-check.ps1 -Range origin/main...HEAD -MaxLineLength 100`, both in
>   `vendor/grado-factorio-tools/scripts/`, and of the resolve if an `info.json` changed.

**The pointer to the brief**, as it stood from 2026-10-07 (#167) until 2026-10-13 (#178):

> **The words it is handed them with are in `pre-pr-review-brief.md`**, for the review and for the
> confirmation, with the shape of the report.

**The rule on claim grades**, as it stood from 2026-10-06 (#157) until 2026-10-16, when #301
moved the grades and their rules to the shared page in `grado-factorio-tools`:

> **A claim has a grade, and two of the three are always marked.** The grades are in `GLOSSARY.md`:
> *Measured*, *Read from source* and *Inferred* (2026-10-06, #157). *Measured* may go unmarked
> inside a section that says how and when it was measured - a catalogue header's portal-reading
> date, a load record's build line. *Read from source* and *Inferred* are marked every time, and
> again wherever the conclusion is repeated, which is the rule above made general. Each grade has
> something it carries - its day and build, the release read, the claims it rests on - and a claim
> without it is not that grade. A conclusion takes the weakest grade among its parts. A claim that
> names nothing it rests on has no grade: it is marked "not measured" or it is a finding. Prose
> written before 2026-10-06 was not rewritten to these terms, so an old "confirmed" or "checked" is
> not a defect on its own.

**What the pre-PR reviewer is handed**, its item on `GLOSSARY.md`, as it stood until 2026-10-16
(#301):

> - `GLOSSARY.md`, which holds the three grades the rules above use;

**The clearing rule**, its sentence on a session with no branch, as it stood from 2026-10-13
(#243) until 2026-10-22, when #359 made it reach a figure the session repeated as well as one it
made. The grill on #33 put a tally copied from `docs/mod-catalogue.md` to Truls as a question's
premise, with no command behind it, and the tally was stale.

> **A session with no branch is cleared once what it decided is a comment on its ticket**, with
> the command and the output behind each figure it made. A grill is one.

**The head of the second rule**, as it stood from 2026-10-11 (#182, #209) until 2026-10-22, when
#357 added a check of what a catalogue's **Overlaps** rows say to the pre-commit hook:

> **This repository is almost entirely prose, and nothing here checks what it says.** The commit
> hooks read the shape of a message and of the Markdown - emphasis, tables, links and line length
> (`vendor/grado-factorio-tools/scripts/markdown-check.ps1`) - and a load can contradict only
> whether a pack starts.

**The confirmation**, what the reviewer reads a fix by, as it stood until 2026-10-25, when the
retro of PR #377 widened it. That pull request's plugin-pass findings 1 to 3 were in sentences
that fixes the pre-PR reviewer had proposed or passed added to the branch, by its classes comment
([`issuecomment-6395958532`](https://github.com/trulsjo/grado-factorio-modpack/pull/377#issuecomment-6395958532)).

> Continue the same subagent and have it
> read each fix against its own finding.

**What the pre-PR reviewer is handed**, the glossary check's path, as it stood from #204
(2026-10-09) until 2026-11-14, when #416 ran the shared script with this repository's words left
to the reviewer, in `glossary-left.txt`, and deleted this repository's copy:

> - the output of `scripts/glossary-check.ps1 -Range origin/main...HEAD`, which lists each
>   added line

**The whole page, made a stub on 2026-11-14 by #417.** The page as it stood before is
`git show 07a585a:docs/agents/code-review.md`, on `main`, with #416's one-line change to the
glossary check's path, above, after it. The stub keeps this repository's own rules, some
reworded, and its parameters; what left it is held now as follows:

- *The threshold gates the comment, not the report*, its rule that every finding that survived
  verification is reported, that a review posting nothing says what it filtered, and that a
  finding is not re-scored to move it: `code-review-rules.md`, *The threshold sorts the comment,
  not the report*, in `vendor/grado-factorio-tools/docs/`, which reports every finding, a
  verifier's verdict included. The plugin pass's second comment stays in the stub, under *The
  plugin pass*.
- *Review the prose*, its rules to check every number against the diff and to treat a quantifier
  as an instruction to enumerate: `code-review-rules.md`, *Prose*. Its closing "This binds the
  reviewer" is joined to the stub's lead-in to the prose checks.
- *One review before the pull request*: that every branch gets the review, none exempt, is the
  procedure's step 1 (`code-review-procedure.md`); that the review is read-only and posts nothing
  is its step 3; that it is run by the brief as it stands is its step 2; that a finding needing
  Truls's decision is not fixed by the session is its step 7; that the fixes are commits of their
  own and the reviewer that raised a finding reads its fix, and a fresh reviewer stands in, is its
  step 8; the class-naming of a plugin-pass finding is its step 9; and the merge rule, with "The
  check run is outside this rule", is its step 10, which asks for the CI workflow to pass before the
  merge. The cost and reason paragraph is above, under *Why one review before the pull request*.
- The page's opening list of the three rules and their dates: each date is now beside its rule
  in the stub.
- "One fresh subagent runs it, and it is defined by what the subagent is handed and not by a
  skill's name": the stub's second paragraph names the one fresh subagent, and what it is handed
  is the procedure's steps 2 and 4 with the stub's *The pre-PR review*.

**The plugin pass's second comment**, in the stub's *The plugin pass*, as it stood from #417
until later on 2026-11-14, when the plugin pass on PR #428 found it narrower than the shared
rules page, which reports every finding, a verifier's verdict included
([its comment](https://github.com/trulsjo/grado-factorio-modpack/pull/428#issuecomment-6884289030)).
The wording was carried from the old page, where it stood under "Report every finding that
survived verification":

> **Every other surviving finding goes in a second comment on the same pull request,
> with its score**

**What does the rewording**, in the stub's *The pre-PR review*, as it stood until 2026-11-15,
when #418 deleted this repository's copy for the shared one in `vendor/`:

> `scripts/reword-commit.ps1` does the rewording, for a commit under the tip too,

**The end of the *Check run* value**, as it stood until 2026-11-15, when #432 added the body
check's run on the draft of the pull request's body at a confirmation:

> `vendor/grado-factorio-tools/scripts/`, `scripts/mentions.ps1`, and the resolve if an
> `info.json` changed.

**The end of the *After the merge* bullet**, in the stub's *Where a session is cleared*, as it
stood until 2026-12-24, when #438 added that no ID switch follows: <!-- deliberate: id -->

> ticket or a line in the brain's *Still open*.

**The *Reviewer's copy* value**, as it stood until 2026-12-24, when #441 let the reviewer make
scratch repositories for the runs the shared rules' section on git asks for:

> The reviewer changes no file, in the repository or out of it, but
> its report.

**The reviews the stub names**, in its second paragraph, **what a session's last message says**, in
its *The pre-PR review*, and **what costs a fresh reviewer**, in its *Where a session is cleared*,
as they stood until 2026-12-25, when Truls ruled on the review panel in `review-panel.md`:

> **`/code-review` has meant three skills, and this file names two reviews.**

> **The merge is Truls's, so a session's last message says when a plugin pass or a confirmation is
> still running** (#159).

> **A clear before a
> plugin pass costs a fresh reviewer**, handed what step 8 of the procedure says, and it may be
> handed a figure whose raw output is gone.
