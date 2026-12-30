# grado-factorio-modpack

Five Factorio **2.1** modpacks, <!-- deliberate: modpacks --> ported from the three 1.1 packs
published on the mod portal by `ostogvin`. A pack is an `info.json` and nothing else unless
compatibility between member mods forces Lua into it.

## The chain

```
Grado_NonChanging      quality of life; adds no content (see GLOSSARY.md, *Promise*)
  |
  +-- Grado_ChangingBase   may add content and change saves; compatible with most overhauls
        |
        +-- Grado_ABC          Angel's + Bob's + MadClown. The shared overhaul core.
              |
              +-- Grado_ABCX     + Space Extension (SpaceX), via SpaceModFeorasFork
              +-- Grado_ABCS     + Space Age
```

**ABCX and ABCS are mutually exclusive.** `SpaceModFeorasFork` declares `! space-age`, so the two
end-game routes cannot be combined. That is why ABC exists as its own pack: everything they share
lives there, and each branch adds its own end-game.

## Status

**Skeleton only.** The packs declare line 2.1, and none has been loaded on it yet: they moved
there before their first release, on 2026-10-24, with twelve members dropped or replaced for want
of a 2.1 release (see [docs/decisions.md](docs/decisions.md)). On line 2.0, the dependency lists
were resolved from the 1.1 packs against the mod portal, and
**one pack has been loaded and played: `Grado_NonChanging`**, with its members of before the move,
on Factorio 2.0.77 (2026-09-29 to 2026-09-30). 24 of its 26 named members were seen working, the
save reloaded with the members' data that was checked <!-- deliberate: checked -->, and one
key-binding clash turned up - see
[docs/loads/Grado_NonChanging-2026-09-29.md](docs/loads/Grado_NonChanging-2026-09-29.md). The other
four packs each have a recorded load, from 2026-10-04, and have not been played: a load shows the
mods start together, not that the pack plays well. `Grado_ABCX` was also refused beside Space Age,
as intended. The records are in [docs/loads/](docs/loads/). See
[docs/porting-notes.md](docs/porting-notes.md) for what was kept, replaced and dropped, and for the
open questions. [docs/catalogue/](docs/catalogue/) is the other half: one file per pack, one entry
per mod, recording what each mod does, how current it is and whether it should stay. **All five
packs have now been surveyed**, the last two on 2026-09-22 - which is a claim about the portal, not
about the game.

## Staging a pack

One command puts a pack, and every mod it needs, into one mods directory:

```
git submodule update --init
pwsh -File scripts/stage-pack.ps1 Grado_ABC
```

It resolves the pack's closure to exact releases for the pack's `factorio_version` and the
installed game's build, fetches those releases, and zips the pack and every pack under it as
`<name>_<version>.zip`, the version read from each `info.json`. Resolving, fetching and
packing are the shared tools', as is the load the printed line runs: the zip is
`pack-mods.ps1`'s, which packs the files git tracks under the pack directory and warns of any
untracked file it leaves out - a git-ignored one is left out without a word. Staging again
replaces the old zips and any unpacked directory of a pack, and removes any other
`<name>_<version>` copy of a member first. The default target is
`.mod-cache/<pack>/`, which is git-ignored, and staging there again also removes any mod the pack
has since dropped, and the `.zips` folder an older fetch left; the command prints the
`load-harness.ps1` line that loads it. Where `.mod-cache/<pack>` is itself a link to another folder,
the command refuses, as that folder's own mods would be removed.

The members in `.mod-cache/<pack>/` are links into a mod store that every project on the machine
shares, which holds one copy of each mod version from each source: on Windows in
`%LOCALAPPDATA%\grado-factorio-tools\mod-store`, elsewhere in
`~/.local/share/grado-factorio-tools/mod-store`. **A file edited in a linked mod is edited for every
project that links to that copy.** The pack zips beside the links are real files. Removing a link
leaves the store's copy; `vendor/grado-factorio-tools/scripts/prune-mod-store.ps1` lists the copies
no set links to, and deletes them with `-Remove`.

The options:

- `-ModsDirectory <dir>` puts the set somewhere else, as real copies and not links. Naming
  `.mod-cache/<pack>` itself counts too: its links become real copies. A named directory is never
  pruned: a mod the pack drops stays there until you remove it. The resolver's pin file goes beside
  it, as `<dir>.pins.psd1`, and the fetch reads it from there; with no `-ModsDirectory` it is
  `.mod-cache/<pack>.pins.psd1`. So staging elsewhere leaves the default one as it was. Factorio
  took a staged directory as its mods directory as it stands, on the one run made: the fetch of that
  day left a `.zips` subdirectory there, and the game passed over it without a word - no log line,
  no `mod-list.json` entry (2.0.77 headless, `Grado_NonChanging`, 2026-09-24, #59). The game then
  writes a `mod-list.json` into the directory, enabling every mod it finds there - and `space-age`,
  `quality` and `elevated-rails` too, on an install that owns the expansion. Use one directory per
  pack: a second pack staged into the same one joins the first pack's members, and `Grado_ABCX`
  beside `Grado_ABCS` is a set that must never exist.
- `-Build 2.1.23` resolves for the build it names, which need not be the installed one. It has to be
  on the pack's `factorio_version` line, or the command refuses.
- `-FactorioExe <path>` names the install, when it is not where `load-harness.ps1` looks.

A pack that does not resolve stops the command before anything is fetched. A pack whose declared
`base >=` is below its members' floor still stages: the resolver reports that without failing
(#16).

It needs PowerShell 7, and fetching needs the mod-portal login Factorio stores once you sign in
in the game. `pwsh -File scripts/stage-pack.ps1 -SelfTest` checks the staging half without the
network. The tools it runs live in `vendor/grado-factorio-tools`.

## Dumping a staged pack's prototypes

One command, run from the repository root, gives the path of a `--dump-data` dump of a staged
pack, on its last line. It is the shared dump cache in the tools submodule, handed the pack's
staged directory:

```
pwsh -File vendor/grado-factorio-tools/scripts/get-dump.ps1 .mod-cache/Grado_ABC
pwsh -File vendor/grado-factorio-tools/scripts/get-dump.ps1 .mod-cache/Grado_ABCS -With space-age
```

The dump is kept in `.dump-cache/` under the directory the command is run from, which at the
repository root is git-ignored and outside the staged mod directories, as
`<pack>[+<bundled mods>]-<checksum>-<id>.json`: the checksum is the
prototype list checksum the game prints, and the game's log (`.log`) and the staged set the dump is
of (`.key`) lie beside it. Asking again runs nothing while the staged set is the same, and the
command says which it did. A member at another release, a mod disabled with `-Disabled <names>`,
another `-With` selection, another game build, or a file added to or removed from a staged mod, is
another set and gets a dump of its own. What it cannot see is in the script's header.

To clear the cache, delete `.dump-cache/`, or the three files of one dump. Nothing else reads it.
`pwsh -File vendor/grado-factorio-tools/scripts/get-dump.ps1 -SelfTest` checks the caching without
the game.

## Checks

Two of the git hooks that `git config core.hooksPath .githooks` wires up check: `commit-msg`
checks the shape of a commit message, its scope against `commit-scopes.txt`, and the members it
changes, and `pre-commit` runs first the shared
Markdown check, `vendor/grado-factorio-tools/scripts/markdown-check.ps1`, on the staged Markdown
files.
Both hooks need the tools submodule, so a clone runs `git submodule update --init` too; without
it each hook says which check did not run, and does not refuse the commit for that. The Markdown
check refuses broken emphasis and code spans, ragged tables, links that lead nowhere, and a prose
line over 100 characters: the hook and the workflow hand it `-MaxLineLength 100`, and without
that it does not read length. Its header says what it reads as what, and which lines are not held
to the limit. It does not judge prose.
`-Range origin/main...HEAD` checks the Markdown a branch changed, `-All` every tracked file, and
`-SelfTest` proves it can fail.

A pull request gets both checks, among others, from `.github/workflows/check.yml`, over its own
commits, with each check's self-test and the session hooks' first. Nothing is installed on the
runner.

Three more hooks from the same `core.hooksPath` check nothing: `post-checkout` after a branch
switch, `post-merge`, and `post-rewrite` after a rebase each run the shared
`vendor/grado-factorio-tools/scripts/follow-pin.ps1`, which brings the tools submodule to the pin
the new `HEAD` records. A submodule with uncommitted work, or not at the pin the old `HEAD`
records, is left, with one line saying why and the command to run. Each hook exits 0, and each is
the script's `.EXAMPLE` word for word. Why they exist, and what the script cannot see, is in the
script's header.

The shared `vendor/grado-factorio-tools/scripts/glossary-check.ps1`, run with
`-Range origin/main...HEAD -LeftFile glossary-left.txt`, lists each line a branch adds that uses
a word `GLOSSARY.md` tells you to avoid, with the term that avoids it, and fails if it lists one.
`glossary-left.txt` names the words left to the reviewer, each with why. A deliberate use is
marked on its line with `<!-- deliberate: word -->` and is not listed. A pull request gets this
one from the same workflow, with its self-test. No hook runs it. `-List` prints the avoid entries
it matches and the ones it leaves to a reader, with why.

The shared `comment-line-check.ps1`, in the same directory, reads each comment line of the
scripts, of `.githooks/` and of `.github/workflows/*.yml`, and fails on a line over 100
characters; its header says which lines it leaves. A refusal names the command that rewraps each
refused file. The `pre-commit` hook runs it on the staged files after the Markdown check, and the
same workflow runs it on every tracked one, with its self-test.

The `pre-commit` hook also runs four shared checks on the staged `scripts/*.ps1`, each from the
same directory: `param-check.ps1`, a list parameter never split on commas;
`variable-case-check.ps1`, a variable spelt two ways in one scope; `help-check.ps1`, a help block
PowerShell does not read; and `strict-list-check.ps1`, on the scripts that set strict mode, a
read strict mode can throw on. The same workflow runs their self-tests.

The shared `cited-commit-check.ps1` reads every tracked `.md`, `.lua`, `.ps1`, `.py` and `.js`
file for a commit hash that names a commit of the clone `origin/main` does not reach, which a
rebase merge or `git gc` can take away. The load and trace records, `docs/loads/` and
`docs/traces/`, are exempt. The same workflow runs it, with its self-test, and no hook does; its
header says why.

The shared `form-check.ps1`, in the same directory, reads `.githooks/`, `.github/workflows/` and
`.claude/settings.json` for each tools script they run, and fails on one with no form in
`scripts/pin-forms.psd1`, naming the script and each gate line that runs it. A `-SelfTest` form
is enough. It fails, too, on a forms file it cannot read or that holds no form, on no gate file,
and on no tools script. The `pre-commit` hook runs it, on the working tree rather than as staged,
and the same workflow, with its self-test. Its header says which calls it reads and which it
cannot see.

`scripts/overlap-rows-check.ps1` reads every `| **Overlaps** |` row in `docs/catalogue/` against
the five packs' dependency lists, and fails on a row that names, outside `~~ ~~`, a mod its tagged
pack does not list, or that stands in the entry of a mod not in the dependencies of its own pack
or of a pack below it. The `pre-commit` hook runs it on the staged content, and the same workflow
at the pull request's head, with its self-test. `-Revision <commit>` reads a commit instead. Its
header says what it cannot see.

`scripts/player-page-check.ps1` reads the Markdown in each pack's directory, the pages that ship
in the pack's zip, and fails on a line holding `<!--`, an HTML comment, naming the file and the
line. A pack directory is a top-level directory with an `info.json`. Where the glossary check
flags a word on such a page, the line is reworded. The `pre-commit` hook runs it on the staged
pages, and the same workflow, with `-All`, on every tracked one, with its self-test.

`scripts/member-change-check.ps1` refuses a commit that gains or loses a pack member with no `!`
before its subject's colon, and names each pack and member. A member is a dependency with no
prefix or with `~`; a mod the game supplies is not one. The `commit-msg` hook runs it on the
commit being made, after the message check, and the same workflow over the pull request's
commits, with its self-test. Its header says what it cannot see.

The shared `vendor/grado-factorio-tools/scripts/absolute-words.ps1 -Range origin/main...HEAD` lists
each line a branch adds, in Markdown,
in a comment or in a commit message, that holds a word such as "only", "every" or "cannot". Code
is left out, and what else it cannot see is in its header. It does not fail: the list is for a
session to walk before the pre-PR review. Its self-test runs in the same workflow, and no hook
runs it.

`scripts/mentions.ps1 -Range origin/main...HEAD` lists each tracked line that names what a branch
changed: a script, a member a pack gains or loses, a `base >=` floor or `factorio_version` an
`info.json` replaces, or a tools script whose call in `.githooks/`, `.github/workflows/` or
`.claude/settings.json` the branch changes, named there by its path or through a variable set to
the submodule. On a branch that moves the tools pin it names too
each tools script this repository runs that the move changes and each tools file the move
changes that a line cites by its path, and prints the tools commits between the pins that call
themselves breaking. Load records, traces and the lines the branch adds are left out, and a hit
inside a dated note is tagged. It does not fail: the list is handed to the pre-PR reviewer, who
reads each line against the diff. Its self-test runs in the same workflow, and no hook runs it.

The shared `vendor/grado-factorio-tools/scripts/reword-commit.ps1 -Commit <sha> -MessageFile <file>`
rewords one commit of a branch that is not pushed, the tip or one under it, replays the commits
above it, and prints each old and new hash. It does not move the branch if a tree changed or the
commit check rejects a message. Its self-test runs in the same workflow.

`scripts/pr-body.ps1 -Draft <file> -Review <report> -Out <file>` puts the pre-PR reviewer's
findings and confirmation under the draft of a pull request body, word for word, and fails on a
finding the confirmation does not answer, on a draft without the `mattpocock-skills:pr`
template's three headings, in order, and on a report whose findings or confirmation cite by hash
a commit not on `origin/main`, by the shared body check's own test. Without the tools submodule
it says that last check did not run. Its self-test runs in the same workflow.

`glossary-check.ps1` fails on a `GLOSSARY.md` it cannot read, an empty one, or one with no
`_Avoid_` entry it matches, `comment-line-check.ps1`'s `-All` on no tracked script, hook or
workflow, `overlap-rows-check.ps1` on no row in any catalogue file, `player-page-check.ps1`'s
`-All` on no pack directory or none holding Markdown, and `pr-body.ps1` on an
empty `## Findings`: each a run that read nothing it must cover.

The shared `vendor/grado-factorio-tools/scripts/pr-body-check.ps1` reads a pull request body: it
fails on a commit cited by hash that is not on `main`, on a closing keyword outside a bare
`Closes #N` line, and on an invisible format character, such as U+FEFF. It fails, too, on a body
without the `mattpocock-skills:pr` template's three headings, once each and in order, or without one
of its four markers under its own heading: `**Before:**` and `**After:**` under `## Evidence`,
`**Door:**` and `**Blast Radius:**` under `## Merge Danger`. A session runs it on the body file
before `gh pr create`, a session hook, below, runs it too, and the same workflow runs it on the
pull request's body, again when the body is edited, with its self-test.

Agent sessions also get a hook from `.claude/settings.json`: a shell command that changes
directory into `.mod-cache/`, or into the default mod store every project shares, is
refused before it runs, because a session's tooling writes state files where its shell stands.
Reading either by path is not affected. The hook is the shared one,
`vendor/grado-factorio-tools/scripts/refuse-cd-into-mod-cache.ps1`. To check it from the
repository root, in PowerShell: the first is refused with exit 2, the second passes with exit 0.

```
'{"cwd":".","tool_input":{"command":"cd .mod-cache/Grado_ABC && ls"}}' | pwsh -NoProfile -File vendor/grado-factorio-tools/scripts/refuse-cd-into-mod-cache.ps1 -Root .; $LASTEXITCODE
'{"cwd":".","tool_input":{"command":"ls .mod-cache/Grado_ABC"}}' | pwsh -NoProfile -File vendor/grado-factorio-tools/scripts/refuse-cd-into-mod-cache.ps1 -Root .; $LASTEXITCODE
```

Its `-SelfTest -Settings .claude/settings.json` runs the command wired here and fails if that
command no longer reaches the hook. The pull request check runs it, among its self-tests.

In a clone without the submodule the wiring exits 0 and prints JSON that hands the session one
message: the script was not found, the command was
NOT checked by the mod-cache hook, <!-- deliberate: checked -->
and `git submodule update --init` fetches the script. The command runs (#184, #228). Measured
2026-10-12 with Claude Code 2.1.296, run headless with the project's settings alone, in a clone
of `1b30cbe` without the submodule and with this wiring: `echo mod-cache-probe` with the Bash
tool and `Write-Output mod-cache-probe` with the PowerShell tool each ran, and the agent's reply
quoted the message as "hook additional context". In both runs the session's events also held it
as a notice, "PreToolUse:Bash says:" and "PreToolUse:PowerShell says:". Measured 2026-10-14
with Claude Code 2.1.299, the CLI started interactively with `--setting-sources project`, in
auto mode, so no permission dialog appeared, in a fresh clone of `7a0bec5` without the submodule:
the same two probes each showed the message in the default view, under the tool call, as
"PreToolUse:Bash says:" and "PreToolUse:PowerShell says:". The Ctrl+O transcript view added nothing
about it. An agent read the terminal through herdr and Truls watched it, and he said the read
matched what he saw; the text is on #231. The desktop app and the IDE extensions were not measured.
With the submodule present the self-test above passed on the same day, and its last case runs the
wired command. Before this the wiring printed a line to the same effect to stderr and exited 1,
and in the one run measured on 2026-10-11, with the Bash tool, what the tool call returned to the
agent held nothing of it (#224).

A second hook there, the shared `vendor/grado-factorio-tools/scripts/ask-before-download.ps1`,
stops a command that installs a package
(`npm install`, `i`, `ci`, `add` or `exec`, `npx`, `pip install`, also as `python -m pip`,
`gem install`, `cargo install`, and `install` under `winget`, `choco` or `scoop`) or fetches an
`.exe`, `.msi`, `.zip`, `.tar.gz` or `.tgz` from anywhere but `mods.factorio.com`, and tells the
session to ask Truls, who runs an approved command himself. It refuses and does not ask: its header
has the measurement of 2026-10-08 that says why. Reading the portal, staging a pack, `git` and the
rest of `gh` pass: `gh release download` is refused. Its header says what it cannot see, and it has
a `-SelfTest` too.

Five more shared hooks there refuse a shell command before it runs, each from
`vendor/grado-factorio-tools/scripts/` and each with its header saying what it refuses and what
it cannot see: `refuse-python-heredoc.ps1`, Python run from a heredoc;
`refuse-backtick-substitution.ps1`, a backtick span bash would run as a command;
`refuse-hanging-bash.ps1`, a Bash command that would hang on its input, a heredoc over 60 lines,
or on Windows two backslashes in a row, each refusal logged to `.claude/refused-bash.log`, which
git ignores; `refuse-git-hook-skip.ps1`, a `git commit` or `git push` with the hooks skipped; and
`refuse-pr-body.ps1`, a `gh pr create` or `gh pr edit` whose body `pr-body-check.ps1` fails or the
hook cannot read from a file, and a `gh pr comment`, `gh issue create` or `gh issue comment` whose
body file `markdown-check.ps1 -Body` fails or the hook cannot read. It is wired with
`-CheckMarkdown`, which refuses broken Markdown in a pull request's body too, and
`-MaxLineLength 100`, which holds the body file of all five commands.
A `SessionStart` hook, `warn-skipped-install.ps1`, warns a session whose clone skipped
`core.hooksPath` or the submodule. Each wired hook's `-SelfTest -Settings .claude/settings.json`
runs in the pull request check.

## Publishing

`Grado_NonChanging`, `Grado_ChangingBase` and `Grado_ABCX` already exist on the portal under
`ostogvin` as 1.1 entries, and the 2.1 packs go to those same entries - the 1.1 releases stay in
place, and a player still on 1.1 keeps a working install. `Grado_ABC` and `Grado_ABCS` are new
entries.

All five start at `0.1.0` and version independently from there, and a pack's version does not move
before its first release. A pack's major version tracks save compatibility: a major bump means a
dependency change an existing save cannot survive, a minor a save-safe one, a patch metadata only.
The one exception is `0.x` to `1.0.0`, which signals maturity instead - the pack has been loaded in
Factorio and works. See [docs/adr/0002-any-pack-can-go-major-and-1-0-0-signals-maturity.md](docs/adr/0002-any-pack-can-go-major-and-1-0-0-signals-maturity.md).
