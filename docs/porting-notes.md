# Porting notes

Measured against the mod portal API on **2026-09-20**. Every mod here was
checked **by name only**, which is weaker than it sounds: a mod listed as dropped has no 2.0 release
*under that name*, and no replacement was found *by that search*.

**That search was not good enough, and one drop has already fallen to a better one.** Searching
titles and summaries rather than names turns up `kry-picker-complete`, a 2.1 modpack that
reassembles the Picker family; see `docs/mod-catalogue.md`. Treat every "dropped" line below as
unconfirmed until a survey has re-checked it that way.

*2026-10-06 (#154): the glossary at the repo root was renamed from `CONTEXT.md` to `GLOSSARY.md`.
Every pointer to it, in the dated records too, was rewritten to the new name, so the old name
appears in the history and in this line only.*

## Grado_NonChanging

33 mods in the 1.1 pack: **26 carried over, 3 replaced, 4 dropped** -> **29 in the 2.0 pack**.

**Changed again after the port, 2026-09-22 (#7): 29 members to 26.** The figures above describe
the 1.1 -> 2.0 port and are left as they were. #7 removed `AfraidOfTheDark`, `blueprint-sandboxes`
and `blueprint_flip_and_turn`, and replaced `Bottleneck` with `BottleneckLite` and
`MaxRateCalculator` with `RateCalculator`. 29 - 3 = 26. Per-mod reasons are in
`docs/catalogue/Grado_NonChanging.md`.

### Replaced

| 1.1 mod | 2.0 replacement |
|---|---|
| `PickerDollies` | `even-pickier-dollies` |
| `PickerExtended` | `kry-picker-extended` |
| `PipeVisualizer` | `PipeVisualizer-Updated` |

### Dropped - no 2.0 release, no replacement found

**Re-checked 2026-09-21 by the `Grado_NonChanging` survey: three of these four now have
coverage identified, and only `PickerInventoryTools` leaves a real gap. Closed 2026-09-22 by #7:
there is no gap - all four stay dropped and the pack lost no feature.** The requester-chest-from-
blueprint trick is base-game in 2.0. See `docs/catalogue/Grado_NonChanging.md`. The heading below
describes the original port search, not the current state.

- `PickerAtheneum`
- `PickerBeltTools`
- `PickerBlueprinter`
- `PickerInventoryTools`

### At the move to line 2.1, 2026-10-24 (#369)

**26 members to 24.** Six members had no release declaring `factorio_version` 2.1 on the resolve
of 2026-10-24 (*Resolves on stable 2.1.23* below), and Truls ruled each the same day. Reasons per
mod are in `docs/catalogue/Grado_NonChanging.md`, *Decisions, 2026-10-24*.

| Member | Now | Kind |
|---|---|---|
| `CleanFloor` | dropped | *Port drop* |
| `solar-calc` | dropped | *Port drop* |
| `PipeVisualizer-Updated` | `PipeVisualizer-2-1-Support` | *Stand-in* |
| `WhereIsMyBody` | `m_WhereIsMyBody` | replaced |
| `YARM` | `dqol-resource-monitor` | replaced |
| `SpeedControl` | `game-speed-control` | replaced |

## Grado_ChangingBase

31 entries in the 1.1 pack, of which 29 are members and 2 are optional: **17 carried over,
8 replaced, 6 dropped** -> **25 in the 2.0 pack**. The count only balances once the optionals are
named: `reverse-factory` carried over and `Squeak Through` was replaced, and both were `?` optional
upstream and are mandatory here. That change is issue #11, not a counting artefact.

**Changed again after the port, 2026-09-22 (#8): 25 members to 20.** The figures above describe
the 1.1 -> 2.0 port and are left as they were, because that is what this file records. #8 then
removed **five** members by decision rather than by an upstream gap - three of the four LTN mods,
`UltimateBeltsSpaceAge` and `StoneWaterWell-ActuallyUpdated` - and **replaced three**:
`LogisticTrainNetwork` with `cybersyn2`, `safefill` with `Waterfill_v17`, and
`ModuleInserterSimplified` with `ModuleInserterEx`. 25 - 5 - 3 + 3 = 20. Two of the
removals were the first application of this pack's promise, which was only written on 2026-09-22.
Per-mod reasons are in `docs/catalogue/Grado_ChangingBase.md` under *Decisions, 2026-09-22 (#8)* and
*Ruled out after the port*. #8 also settled #11 and #23.

**Corrected 2026-09-21: the carried-over figure read 16.** It was the members-only count sitting
next to the all-entries count for replacements, so the line added up to neither 31 nor 25. On the
all-entries basis this sentence uses, the two optionals are what separate it from the members-only
table below: `reverse-factory` makes carried-over 17 rather than 16, and `Squeak Through` makes
replacements 8 rather than 7. Both bases are now internally consistent - 17 + 8 + 6 = 31 entries,
17 + 8 = 25 mods in the 2.0 pack, and 16 + 7 + 6 = 29 members - and neither is comparable to the
other without saying which is being counted. Found by the review of #3; the measurement is release
`0.0.2` diffed against `Grado_ChangingBase/info.json`.

### Replaced

| 1.1 mod | 2.0 replacement | since |
|---|---|---|
| `LTN_Content_Reader` | `LTN_Content_Reader_Updated` | **out 2026-09-22 (#8)**, with LTN; no successor found |
| `miniloader` | `miniloader-redux` | |
| `ModuleInserter` | `ModuleInserterSimplified` | **replaced again 2026-09-22 (#8)** by `ModuleInserterEx`, the configurable successor the 1.1 mod actually had |
| `Nanobots` | `Nanobots2` | |
| `Squeak Through` | `squeak-through-2` | confirmed the right replacement, 2026-09-22 (#8, #11) |
| `UltimateBelts` | `UltimateBeltsSpaceAge` | **out 2026-09-22 (#8)** - the belt-tier layer fails this pack's promise |
| `UltimateResearchQueue` | `UltimateResearchQueue2` | |
| `WaterWell` | `StoneWaterWell-ActuallyUpdated` | **out 2026-09-22 (#8)** - free water fails this pack's promise |

**The `1.1 mod` column is the port's record and does not change.** **Four** of these eight
replacements did not survive #8 - `LTN_Content_Reader_Updated`, `ModuleInserterSimplified`,
`UltimateBeltsSpaceAge` and `StoneWaterWell-ActuallyUpdated` - and **three of the four took the 1.1
feature out of the pack with them**. The exception is `ModuleInserterSimplified`, which was replaced
again rather than dropped, so `ModuleInserter`'s feature is still here under a third name.
`safefill` and `LogisticTrainNetwork` are not in this table because they were carried over rather
than replaced during the port - see the pack header above for what #8 did to them.

### Dropped - no 2.0 release, no replacement found

**Re-checked 2026-09-21 by the `Grado_ChangingBase` survey: none is recommended for adding back as
itself, and not one of the six is a case of nothing existing** - "no replacement found" turns out to
be false for all six once titles and summaries are searched. Four stay dropped -
`crafting_combinator` was absorbed by the base game, `alien-biomes-hr-terrain` by a mandatory
dependency, `beautiful_bridge_railway` has a two-mod functional replacement that was deliberately
not taken, and `PickerTweaks` is the wrong kind of mod for a pack that must survive an overhaul.
Two, `PickerPipeTools` and `PickerVehicles`, are `reconsider:` against `kry-picker-complete`:
assessed by #3, and adopting it into this pack is #8's rather than this file's. See
`docs/catalogue/Grado_ChangingBase.md`. The heading below describes the original port search, not
the current state.

**Ruled 2026-09-22 (#8): all six stay dropped.** The four the survey recommended keeping dropped
were ratified as they stood. `PickerPipeTools` and `PickerVehicles` close against
`kry-picker-complete`, which #8 declined for this pack on the same grounds #7 used one layer down -
it is an addition of a mod never in the 1.1 pack. Restoring either feature-by-feature would mean two
or three mods for one, and `Orphan Finder`, the closest single successor, declares
`factorio_version` 2.0 and is unreachable at this pack's floor. **`PickerPipeTools`' pipe clamps
remain the one feature in this pack's drops with no successor found - searched by name, title and
summary, which is the strongest search this project runs and still not a proof of absence.** The
bundle's members are ticketed for assessment one at a time, as #46.

- `PickerPipeTools`
- `PickerTweaks`
- `PickerVehicles`
- `alien-biomes-hr-terrain`
- `beautiful_bridge_railway`
- `crafting_combinator`

### At the move to line 2.1, 2026-10-24 (#370)

**Still 20 members.** Two had no release declaring `factorio_version` 2.1 on the resolve of
2026-10-24 (*Resolves on stable 2.1.23* below), and Truls ruled both the same day. Reasons are in
`docs/catalogue/Grado_ChangingBase.md`, *Decisions, 2026-10-24*.

| Member | Now | Kind |
|---|---|---|
| `Nanobots2` | `Nanobots3` | replaced; the hidden `stdlib2` leaves with it |
| `qol_research` | `qol_research-21` | *Stand-in* |

## Grado_ABC

The 1.1 `Grado_ABCX` held 56 mods and is split here between `Grado_ABC` and `Grado_ABCX`. This
pack takes **41 carried over, 4 replaced** -> **45 in the 2.0 pack**. The **10 dropped** below are
the whole branch's.

**Changed again after the port, 2026-09-23 (#9): 44 mods to 41.** The figures above describe the
1.1 -> 2.0 port and are left as they were (the 45 counted `bobinserters`, whose line #8 removed on
2026-09-22). #9 made these changes:

- **Out:** the three Deadlock mods (`deadlock-beltboxes-loaders`, `DeadlockStackingForBobs`,
  `DeadlockStackingForVanilla`). The stacking feature is dropped entirely, because it covered
  vanilla and Bob's items and not Angel's or Clowns ones, and Truls is not sure he wants it at all.
- **Out:** `signalstrings`, a library nothing depends on, with no reason for it on record.
- **In:** `RealisticFusionPowerPort` (`Durikkan`, `1.9.2`), replacing `RealisticFusionPower` as a
  **comparison slot**. Truls wants it beside his own `realistic-fusion-refreshed`, which may replace
  it once published. The two share no prototype names, so they do not conflict.
- **Kept for now:** `angels-smelting-extended`. #50 assessed `angelsextended-remelting`, which #9
  did not accept as an alternative, and found it a complement (2026-09-30); whether it joins is
  Truls's.
- **Deferred to #49**, the additions survey: `ScienceCostTweakerM`, `deadlock-compat-AngelBobPlus`,
  `angelsaddons-bots` and `bobclasses`.

`angelsindustries` stays dropped, and a 2.x port would reopen the question rather than add it back
automatically. The pack's `description` now says it is not included. The pack also gained a promise
(`GLOSSARY.md`). Per-mod reasons are in `docs/catalogue/Grado_ABC.md` under *Decisions, 2026-09-23
(#9)*.

**Load drops, 2026-10-04 (#81): 41 mods to 39.** A load drop (`GLOSSARY.md`) is not a port drop, so
the twenty port drops stay twenty, and the *Replaced* table below still shows what the port did.
The first two are `True-Nukes_Continued` and `True-Nukes-Graphics_Continued`, and the hidden member
`Warheads_Continued` left with them. No replacement was added. What failed, why it was dropped and
what reopens it are in `docs/catalogue/Grado_ABC.md` under *Decisions, 2026-10-04 (#81)*.

**A choice drop, 2026-10-20 (#330): 39 mods to 38.** `PlutoniumEnergy` out, at Truls's ruling,
because the pack's nuclear chain is too overloaded. A choice drop (`GLOSSARY.md`) is neither a port
drop nor a load drop, so the twenty port drops stay twenty. No replacement. What the pack loses and
the ruling are in `docs/catalogue/Grado_ABC.md`, under *Decisions, 2026-10-20 (#330)*.

### Replaced

| 1.1 mod | 2.0 replacement |
|---|---|
| `RealisticReactors` | `RealisticReactorsReborn` |
| `spidertrontiers` | `spidertrontiers-community-updates` |
| `True-Nukes` | `True-Nukes_Continued` |
| `True-Nukes-Graphics` | `True-Nukes-Graphics_Continued` |
| `RealisticFusionPower` | `RealisticFusionPowerPort`, **added after the port** (2026-09-23, #9). It was listed as dropped below until then |

### Dropped - no 2.0 release, no replacement found

**Re-checked 2026-09-21 by the `Grado_ABC` part 1 survey: three of these ten - `angelsexploration`,
`angelsindustries` and `Clowns-Science` - now have their reason established, and the heading is
wrong about all three in the same way.** Both authors are active on 2.x and ported everything else;
these are the mods they chose not to bring forward, not casualties of a dying ecosystem.
`angelsexploration` and `angelsindustries` have no successor of any kind and stay dropped, the
second one being the largest single loss in the
project; `Clowns-Science` is `reconsider:` against `ScienceCostTweakerM`, which covers its recipes
and labs but not its fluid-and-power science generation. See `docs/catalogue/Grado_ABC.md`.

**The other seven were re-checked the same day by #5, and here the pattern breaks: two of them
genuinely are cases of nothing existing.** `baron-turrets` has no 2.x successor and its mandatory
`baron-library` has no 2.x release either, so it is blocked twice over; `MilesBobsExpansion` has
none either. What softens both is that the pack covers their ground another way -
`bobwarfare` for turrets, `bobassembly` for the machine ladder - which is a different claim from a
replacement existing. Four stay dropped for reasons of their own - `DeadlockCrating` is a
higher-ratio version of a
feature `deadlock-beltboxes-loaders` still supplies, and
`beautiful_bridge_railway_bob_fix_updated_new` patches a mod that is itself dropped from
`Grado_ChangingBase`, so it is the one drop whose disposal another pack decides.
`RealisticFusionPower` stays dropped with no slot held: the sibling `realistic-fusion-refreshed`
is unpublished, and more to the point it declares no Angel's or Bob's compatibility at all where
the mod it succeeds declared six optional hooks. The remaining two -
`DeadlockStackingForAngels` and `DeadlockStackingForMadclown` - are `reconsider:` as **one
question with the three Deadlock mods still in the pack**, because the only 2.x candidate replaces
the whole family's stacking recipes rather than filling either gap. See
`docs/catalogue/Grado_ABC.md`.

**Ruled 2026-09-23 (#9).** Nine of the ten stay dropped. `RealisticFusionPower` is replaced by
`RealisticFusionPowerPort` (see *Replaced* above). The Deadlock question was answered by dropping
the whole family, including the three members still in the pack.

The heading below describes the original port search, not the current state.

- `Clowns-Science`
- `DeadlockCrating`
- `DeadlockStackingForAngels`
- `DeadlockStackingForMadclown`
- `MilesBobsExpansion`
- `RealisticFusionPower`
- `angelsexploration`
- `angelsindustries`
- `baron-turrets`
- `beautiful_bridge_railway_bob_fix_updated_new`

### At the move to line 2.1, 2026-10-24 (#371)

**38 members to 35.** Four had no release declaring `factorio_version` 2.1 on the resolve of
2026-10-24 (*Resolves on stable 2.1.23* below), and Truls ruled each the same day. Reasons are in
`docs/catalogue/Grado_ABC.md`, *Decisions, 2026-10-24*.

| Member | Now | Kind |
|---|---|---|
| `angels-smelting-extended` | dropped | *Port drop* |
| `WideChestsBobs` | dropped | *Port drop* |
| `RealisticFusionPowerPort` | dropped | *Port drop*; `RealisticFusionPower`'s slot stays meant for `realistic-fusion-refreshed` |
| `RealisticReactorsReborn` | `RealisticReactorRebornPort` | *Stand-in* |

## Grado_ABCX

**1 replaced, nothing carried over or dropped** -> **1 in the 2.0 pack**. It is the 56th mod of the
1.1 `Grado_ABCX` list; the other 55 are accounted for under `Grado_ABC` above.

### Replaced

| 1.1 mod | 2.0 replacement |
|---|---|
| `SpaceMod` | `SpaceModFeorasFork` |

**Ruled on 2026-09-23 (#10): unchanged.** `SpaceModFeorasFork` stays the only member, and the
pack's own `! space-age` line stays. Reasons in `docs/catalogue/Grado_ABCX.md`.

## Grado_ABCS

**1 mod, and it is new.** `Grado_ABCS` did not exist in 1.1, so nothing here was carried over,
replaced or dropped.

**Ruled on 2026-09-23 (#10): unchanged.** `space-age` stays the only member: no bridge mod, and
`quality` and `elevated-rails` not named. Reasons in `docs/catalogue/Grado_ABCS.md`.

## Verified against the portal, 2026-09-20

The kept/replaced/dropped tables above were rebuilt from the published 1.1 entries under `ostogvin`
and diffed against this repo, rather than trusted. Every 1.1 mod is accounted for; none vanished
silently.

| Pack (1.1 -> 2.0) | 1.1 members | carried over | replaced | dropped |
|---|---|---|---|---|
| `Grado_NonChanging` `0.0.1` | 33 | 26 | 3 | 4 |
| `Grado_ChangingBase` `0.0.2` | 29 | 16 | 7 | 6 |
| `Grado_ABCX` `0.0.2` -> ABC + ABCX | 56 | 41 | 5 | 10 |

Drops total **20**, replacements total **16**. `CLAUDE.md` claimed sixteen drops until this check;
it had picked up the replacement count.

The column is *carried over*, not *kept*: it counts mods present under the same name in both,
which is not the size of the 2.0 pack. It also counts members only, so `Grado_ChangingBase` shows 16
carried over and 7 replacements where the section above lists 17 and 8. The two differences are the
same two mods: `reverse-factory` carried over and `Squeak Through` was replaced, and both were `?`
optional upstream, so neither counts as a 1.1 member.

Counting note: `Grado_ChangingBase` has two 1.1 releases. Its `0.0.2` dependency list holds 31
entries but only 29 members, because `? reverse-factory` and `? Squeak Through` are optional.
Counting those two as members is what produced the "31" in the brain page.

**Corrected 2026-09-21.** This paragraph said `0.0.2` "swapped `reverse-factory` for
`crafting_combinator`". Both 1.1 releases were read from the portal API that day and it is narrower
than that: `0.0.1` (2024-09-29) carried `reverse-factory` as a mandatory member with no
`crafting_combinator` and no `Squeak Through`; `0.0.2` (2024-10-08) **added** `crafting_combinator`
and `? Squeak Through` and **demoted** `reverse-factory` to optional. Nothing was swapped out. The
31/29 arithmetic above is unaffected. The demotion is half of issue #11 - `reverse-factory` was made
optional in 1.1 and mandatory again in 2.0, rather than simply staying optional through the port.

## Publishing identity, settled 2026-09-21

Three questions that had to be answered before anything reaches the portal. Measured against the
portal API on 2026-09-21: `Grado_NonChanging` had `0.0.1`, `Grado_ChangingBase` and `Grado_ABCX` had
`0.0.2`, all Factorio 1.1, all owned by `ostogvin`, 20-23 downloads each. `Grado_ABC`, `Grado_ABCS`
and `GradoABCS` were all unclaimed.

**The 2.0 packs reuse the three existing portal entries.** One entry holds releases for several game
versions and serves each player the newest one matching their build, so the 1.1 releases stay in
place and 1.1 players keep a working install. Publishing new entries instead would have left three
stale 1.1 entries that searchers still find. The download counts were not the argument - twenty
downloads is nothing - one URL per pack was.

**Version `0.1.0` on all five, and packs version independently from there.** `0.1.0` sits above
every published number, so it is legal on the reused entries, and the minor bump marks the 1.1 ->
2.0 break without claiming a stability nothing supports: no pack has been loaded in Factorio. *True
on 2026-09-21, when this was decided. Since 2026-10-04 (#115 to #118) all five packs have a recorded
load on 2.0.77, and only `Grado_NonChanging` has been played (#17); the records are in
`docs/loads/`. The versions did not move.* `1.0.0` would have been a lie and `2.0.0` would have read
as tracking the game version, which breaks the moment a pack targets 2.1. Continuing each entry's
own line (`0.0.2` / `0.0.3` / `0.0.3`) was the alternative; it left the largest change these packs
will ever have looking like a patch. Lockstep versioning was rejected with it - a pack's version
answers "did this pack's dependency list change", and lockstep would publish four no-op releases
every time one mod is swapped. What a bump *means* is a standing rule, not a port fact: see
`CLAUDE.md` and `docs/adr/0002-any-pack-can-go-major-and-1-0-0-signals-maturity.md`. *Until
2026-09-30 this pointed at ADR 0001, which 0002 supersedes (#70).*

**The name is `Grado_ABCS`, with the underscore.** `GradoABCS` was the alternative. A name is what
`info.json` resolves and what the portal URL carries, and it cannot be changed without abandoning
the entry, so this one is permanent. Its own sibling `Grado_ABCX` is already published with the
underscore, as are the other two; `ABCX` and `ABCS` sitting next to each other spelled differently
was the outcome to avoid.

**The titles changed too, which nobody had decided.** The three published entries carry their raw
name as the title (`Grado_NonChanging`); the repo had quietly moved to spaced titles
(`Grado Non-Changing`). Publishing to a reused entry would have renamed what players see as a side
effect. Settled deliberately instead: short identity, colon, descriptor - `Grado ABCX: Angel's,
Bob's, MadClown, SpaceX`. The initialisms are the vocabulary the docs and commit scopes already use,
but they mean nothing to someone browsing, and the descriptor names the mods people actually search
for. A title is display only and can be changed in any release, unlike the name.

## Effective Factorio floor, measured 2026-09-23 (#15)

What each pack declares against what it needs, for all five at once and against the memberships as
settled by #7-#10. **This table supersedes the per-pack readings under *Open questions* below**,
whose member counts predate those settlements. It is evidence for #16 and decides nothing.

**The mechanism.** `factorio_version` decides which game a mod is *served* to; a `base >=` in a
dependency list decides which game it *installs* on. They fail separately. On a 2.0 game the
member floor bites first: a pack can declare 2.0 and be fine, or declare 2.0 and be uninstallable,
depending on its members. On a 2.1 game the pack's own declaration bites first. Every pack below
declares `factorio_version` `2.0` and `base >= 2.0.0`. The `base` line never constrains anything.
*(Since 2026-09-24, #58, each pack declares its newest-2.0 floor from the table below, so on a
2.0 game the `base` line now states what the members need.)*
The `factorio_version` does: as declared, each pack is served to 2.0 games only, so the newest-2.0
column is what the packs as they stand would meet, and the latest-2.x column is what a 2.1
declaration would.

**Method, so it can be re-run.** Each pack's named members from its `info.json`, plus the lower
packs' members, walked to the full mandatory closure (every dependency without `?`, `(?)` or `!`)
through `https://mods.factorio.com/api/mods/<name>/full`, and each mod's `base >=` read. Done twice:
from each mod's **latest 2.x release**, which is what a 2.1 game would be served (where that
release declares 2.0, a 2.1 game is served nothing - see the last list below), and from its
**newest release declaring `factorio_version` 2.0**, which is what a 2.0 game would be served. The
closure is 29 mods for `Grado_NonChanging`, 52 for `Grado_ChangingBase`, 107 for `Grado_ABC` and
`Grado_ABCS`, and 108 for `Grado_ABCX`, one of each count being `Automatic_Train_Painter`'s
`+FluidWagonColorMask`, which is not a portal name. It is almost certainly a mangled prefix on
`FluidWagonColorMask`, already a named `Grado_NonChanging` member: `Automatic_Train_Painter`'s
newest 2.0 release, `2.0.1`, lists `?FluidWagonColorMask`. Whether the game accepts the `+` is
checkable only in game. Every other mod in every closure has a 2.0 release. The 2.0 closure is
one smaller for the two lower packs (that entry) and four smaller for the three above them (that
entry and three Artisanal Reskins libraries, `reskins-assets-base`, `reskins-assets-bobs` and
`reskins-sprite-utils`, that the older releases do not pull). *Corrected 2026-10-24 (#368): the
`+` is not mangled. On line 2.1 it is a prefix of its own, "a recommended dependency"
(<https://lua-api.factorio.com/2.1.23/auxiliary/mod-structure.html>, read 2026-10-24; the 2.0.77
page has no `+`), and `Automatic_Train_Painter` `2.1.0` declares `+FluidWagonColorMask`. The
resolver still reads it as part of the name: trulsjo/grado-factorio-tools#208.*

| Pack | Declares | Highest own member, latest 2.x | Effective floor, latest 2.x | Effective floor, newest 2.0 | Honours `base >= 2.0.0`? |
|---|---|---|---|---|---|
| `Grado_NonChanging` | `2.0`, `>= 2.0.0` | `>= 2.1.7` | `>= 2.1.20` | `>= 2.0.67` | **No** |
| `Grado_ChangingBase` | `2.0`, `>= 2.0.0` | `>= 2.1.12` | `>= 2.1.20` | `>= 2.0.74` | **No** |
| `Grado_ABC` | `2.0`, `>= 2.0.0` | `>= 2.1.0` | `>= 2.1.20` | `>= 2.0.74` | **No** |
| `Grado_ABCX` | `2.0`, `>= 2.0.0` | `>= 2.1.9` | `>= 2.1.20` | `>= 2.0.74` | **No** |
| `Grado_ABCS` | `2.0`, `>= 2.0.0` | unreadable (`space-age`) | `>= 2.1.20`, plus the expansion | `>= 2.0.74` | **No** |

**No pack honours its declaration on either reading.** *(Since 2026-09-24, #58, every pack
honours it on the newest-2.0 reading: each declares the floor in that column. The latest-2.x
reading is unchanged.)* The members responsible:

- **`Grado_NonChanging`.** Five members at `>= 2.1.7`: `BlueprintTools`, `Tapeline`,
  `even-distribution`, `even-pickier-dollies` and `helmod`. Eleven of its 26 require `>= 2.1`. Above
  them is the hidden `kry_stdlib`, pulled by `kry-picker-extended`, at `>= 2.1.20` - see below. On
  the 2.0 reading, `helmod`'s newest 2.0 release asks `>= 2.0.67`.
- **`Grado_ChangingBase`.** `cybersyn2` `0.4.0` and the hidden `0-things` it pulls, both
  `>= 2.1.12`. Eleven of its 20 require `>= 2.1`. On the 2.0 reading, `miniloader-redux`'s newest
  2.0 release asks `>= 2.0.74`, the highest in the project on that reading.
- **`Grado_ABC`.** Nothing of its own above `>= 2.1.0`. 25 of its 41 require `>= 2.1`: 22 write it
  `2.1.0`, and `angelsaddons-storage`, `pump` and `rso-mod` write `2.1`. The hidden `boblibrary` is
  at `2.1.0` too. Its floor is inherited.
- **`Grado_ABCX`.** `SpaceModFeorasFork` `1.3.4`, `>= 2.1.9`, below what it inherits.
- **`Grado_ABCS`.** `space-age` is not a portal mod, so this method cannot read it. Its `2.0.77`
  build, read from the installed game for #10, asks `base >= 2.0.0` and raises nothing on the 2.0
  reading; a 2.1 build is unread and is #29's.

**`Grado_NonChanging`'s known answer, re-derived.** #2 found six members at `>= 2.1.7` out of 29,
and #43 found five after #7. This run finds the same five by name, which proves the method on the
case with a known result. The ten-of-29 count at `>= 2.1` is now eleven of 26, on a membership #7
changed by five; `BottleneckLite` and `RateCalculator`, both in with #7, are two of the eleven.

**The 2.1.20 rests on one release, published the day of this measurement.** `kry_stdlib` `2.2.21`
(2026-09-23) is the first 2.2.x release of that library to declare a floor, and the first of any to
ask for more than `2.0.0`; `2.2.20` (2026-09-22) and everything back to `2.2.13` declare a bare
`base`. `kry-picker-extended` `1.2.4` asks only `kry_stdlib >= 2.2.13`, so a resolver that picked
an older release would leave the project high at `cybersyn2`'s `>= 2.1.12`, which is the previous
reading, and `Grado_NonChanging` at `>= 2.1.7`. Which release the game's mod manager actually
installs is not something the portal says, and is checkable only in game.

**Not served to a 2.1 game**, because the member's latest release declares `factorio_version` 2.0 -
the other half of the same question, and #43's rather than this table's: six in `Grado_NonChanging`
(`CleanFloor`, `PipeVisualizer-Updated`, `SpeedControl`, `WhereIsMyBody`, `YARM`, `solar-calc`),
three in `Grado_ChangingBase` (`Nanobots2`, `qol_research` and the hidden `stdlib2`) and eight in
`Grado_ABC` (`RealisticFusionPowerPort`, `RealisticReactorsReborn`, `True-Nukes-Graphics_Continued`,
`True-Nukes_Continued`, `WideChestsBobs`, `angels-smelting-extended`,
`spidertrontiers-community-updates` and the hidden `Warheads_Continued`). *Five in `Grado_ABC`
since 2026-10-04 (#81), which dropped the two `True-Nukes` mods and with them
`Warheads_Continued`.*

Not checked: whether the version constraints the members place on each other are satisfiable
together on the 2.0 reading. Every closure member but the bad name has a 2.0 release, but a mod
asking for a library `>= x` whose newest 2.0 release is below `x` would not show up here.
*Checked 2026-09-24 (#43): they are satisfiable on 2.0.77 - see the next section.*

## Resolves on stable 2.0.77, measured 2026-09-24 (#43)

**Factorio's stable release is 2.0.77; 2.1.20 is experimental**
(`https://factorio.com/api/latest-releases`, read 2026-09-24). So the question that decides whether
a pack installs today is the 2.0 one, and on portal metadata **all five packs resolve on 2.0.77 with
no conflict**. This retires #43's premise, that `Grado_NonChanging` "installs on no version of
Factorio": the 2.1 end is closed, the 2.0 end is open. It does not choose the packs' declared
target, which stays #16's. *Ruled 2026-09-24 (#16): declared line `2.0` - see below.*

**Method, so it can be re-run.** For each mod, take its newest release that declares
`factorio_version` 2.0 and whose `base` floor 2.0.77 satisfies - the release a 2.0.77 game is both
served and able to install. Walk the mandatory closure of all five packs from those releases, then
check every dependency line of every picked release against the other picks: mandatory version
constraints, `!` incompatibilities, and version ranges on optional dependencies whose mod is in the
closure. The union of all five packs is checked at once, which is stricter than checking each pack
alone. The game's own mods (`space-age`, `quality`, `elevated-rails`) are left out of the walk: the
fork's `! space-age` is the designed ABCX/ABCS exclusion, and the optional `space-age >= 2.0.0`
lines elsewhere are met by 2.0.77.

**Result.** The closure is 104 mods, 88 of them named members; the 108 of the 2.1 reading
(`Grado_ABCX`'s closure, which is the five-pack union because `space-age` is not counted) less
`+FluidWagonColorMask` and the three Artisanal Reskins libraries, as in the section above. Every
one has a qualifying release. **Zero constraint violations** of any of the three kinds. That
includes the case #9 left open, `WideChestsBobs` asking `WideChests >= 6.0.0`.

**What this does not prove.** It assumes the mod manager picks the newest qualifying release,
which is what the portal serves - and for all 104, the newest 2.0 release already satisfies the
2.0.77 floor, so the filter changed no pick. It reads metadata, and nothing has been loaded in game.
`space-age`
is not a portal mod, and its 2.0.77 build asks only `base >= 2.0.0` (#10). *"Nothing has been loaded
in game" was true of this check on 2026-09-24. Since 2026-10-04 (#115 to #118) all five packs have
a recorded load on 2.0.77. Each loaded a closure the same resolver picked on the day of the load,
not the 104 mods read here: the nukes mods left on 2026-10-04 (#81), and `Grado_ABC`'s resolve
that day was 100 mods. So what the game has borne out is the resolver, once per pack, and not this
reading. The records are in `docs/loads/`.*

**Not served at 2.1: seventeen, kept as a watch list for when 2.1 goes stable.** Their newest
release declares `factorio_version` 2.0, and `?version=2.1&namelist=` returns none of them
(2026-09-24). Fifteen are named members and two are hidden, the same set as the list in the section
above. *Superseded 2026-10-24 (#368): 2.1 went stable, and the resolve on line 2.1 that day is*
Resolves on stable 2.1.23 *below.*

| Introduced by | Mod | Newest release |
|---|---|---|
| `Grado_NonChanging` | `CleanFloor` | `2.0.0`, 2024-10-20 |
| | `SpeedControl` | `2.0.1`, 2024-10-27 |
| | `WhereIsMyBody` | `2.0.15`, 2024-11-19 |
| | `YARM` | `1.0.5`, 2025-01-01 |
| | `PipeVisualizer-Updated` | `2.4.4`, 2025-11-16 |
| | `solar-calc` | `0.5.72`, 2025-12-21 |
| `Grado_ChangingBase` | `Nanobots2` | `3.3.2`, 2025-03-12 |
| | `qol_research` | `3.4.2`, 2025-05-04 |
| | `stdlib2` (hidden, via `Nanobots2`) | `2.0.1`, 2024-10-29 |
| `Grado_ABC` | `RealisticFusionPowerPort` | `1.9.2`, 2025-12-13 |
| | `RealisticReactorsReborn` | `2.0.27`, 2025-08-01 |
| | `True-Nukes_Continued` | `0.3.36`, 2026-01-17 |
| | `True-Nukes-Graphics_Continued` | `0.0.3`, 2025-12-29 |
| | `Warheads_Continued` (hidden, via `True-Nukes_Continued`) | `0.0.21`, 2025-12-29 |
| | `WideChestsBobs` | `2.0.0`, 2025-07-27 |
| | `angels-smelting-extended` | `2.0.01`, 2026-08-22 |
| | `spidertrontiers-community-updates` | `0.3.1`, 2024-11-16 |

*Fourteen since 2026-10-04 (#81): `True-Nukes_Continued`, `True-Nukes-Graphics_Continued` and the
hidden `Warheads_Continued` are no longer in any pack, which leaves thirteen named and one hidden,
`stdlib2`.
The table is left as measured. The three are still to be looked at when 2.1 goes stable, for a
different reason: #113 revisits whether nukes come back or get a replacement.*

`Grado_ABCX` and `Grado_ABCS` add none: `SpaceModFeorasFork` is 2.1, and `space-age` is the game's.
**Ruled 2026-09-24 (#16):** this list is what the 2.1 release waits on, and that release starts
when factorio.com's stable release is 2.1.x. Each mod still missing then is Truls's to wait on,
replace or drop. The first release declares line `2.0`, with `base >= 2.0.67` for
`Grado_NonChanging` and `>= 2.0.74` for the other four - applied once the committed resolver
(trulsjo/grado-factorio-tools#14) re-measures them. *Applied 2026-09-24 (#58): the pinned
resolver re-measured all five on 2.0.77 and read the same two floors, and each `info.json` now
declares its floor.*

Upstream 2.1 plans and served replacements were not researched for these. They matter only at a
2.1 target, and whether to target 2.1 is #16's choice (*Ruled 2026-09-24 (#16), applied 2026-09-24
(#58).*); Truls closed #43 on the 2.0.77 result with this list kept as a watch list rather than a
sweep. *Qualified 2026-10-01 (#90): #83's union re-run found served 2.1 successors for one row and
for one candidate, named below. The others are still not researched.*

**2.1-only successors found so far (#83, named here by #90).** Each is served at 2.1 only, so none
is served on the declared 2.0 line, and each follows a mod that is not served at 2.1. Read on the
portal 2026-10-01. Whether to swap any of them in is #86's; this list makes no swap.

| Follows | Successor | Owner | Newest release |
|---|---|---|---|
| `Nanobots2` (row above) | `Nanobots2-continued` | `goakiller900` | `3.4.4`, 2026-08-28 |
| `Orphan Finder` (a `Grado_NonChanging` candidate, not a member) | `orphan-finder-v21` | `ElderAxe` | `1.4.0`, 2026-07-01 |
| | `OrphanPin` | `Hellrespawn` | `1.0.2`, 2026-07-14 |

`Nanobots2-continued` declares `! Nanobots2` and requires `kry_stdlib >= 2.2.4` where `Nanobots2`
requires `stdlib2`, so it is also the route off the hidden `stdlib2` row. `kry_stdlib` is already a
hidden member of `Grado_NonChanging`. `OrphanPin` drops map pins on the orphans rather than marking
them with arrows. The evidence is in `docs/catalogue/Grado_ChangingBase.md`, in `Nanobots2`'s
entry and in `Orphan Finder`'s under *Candidates, not members*. `Orphan Finder`'s entry in
`docs/catalogue/Grado_NonChanging.md` names the two and points there.

## Resolves on stable 2.1.23, measured 2026-10-24 (#368)

**Factorio's stable release is 2.1.23** (`https://factorio.com/api/latest-releases`, read
2026-10-24, where it printed 2.1.23 as both stable and experimental), and the installed game is
2.1.23 (`data/base/info.json`). Truls ruled the same day that all five packs move to line `2.1`
before their first release (`docs/decisions.md`).

**Method.** The pinned resolver, `vendor/grado-factorio-tools/scripts/resolve-modpack.ps1` at
`3e86514`, with `-Line 2.1 -Build 2.1.23` on all five `info.json` files in one run, as the pre-PR
review brief runs it. It picks each mod's newest release that declares `factorio_version` 2.1 and
whose `base` floor 2.1.23 meets, walks the mandatory closure, and checks every dependency line
against the picks. Its header says what it does not check.

**Result, before the member changes.** Effective floor `base >= 2.1.22` for every pack, from
`RateCalculator` `3.4.2`, a `Grado_NonChanging` member. No constraint violation. `UNRESOLVED`
lines for thirteen names, each pack repeating those of the packs below it:

- Twelve named members with no release declaring 2.1. `Grado_NonChanging`: `CleanFloor`,
  `PipeVisualizer-Updated`, `SpeedControl`, `WhereIsMyBody`, `YARM`, `solar-calc`.
  `Grado_ChangingBase`: `Nanobots2`, `qol_research`. `Grado_ABC`: `RealisticFusionPowerPort`,
  `RealisticReactorsReborn`, `WideChestsBobs`, `angels-smelting-extended`. Each was ruled on
  2026-10-24, and each pack's catalogue gives the reason: #369, #370, #371.
- `Automatic_Train_Painter` `2.1.0` declaring `+FluidWagonColorMask`, which the resolver reads as a
  name the portal does not know. On 2.1 the `+` marks a recommended dependency, and
  `FluidWagonColorMask` is a named member with a 2.1 release: trulsjo/grado-factorio-tools#208.

Of the fourteen in *Resolves on stable 2.0.77*'s watch list as it stood after #81, twelve are the
list above. `spidertrontiers-community-updates` resolves on 2.1. The hidden `stdlib2` was not
reached: the resolver walks no further than a member it cannot resolve, and `Nanobots2` is what
requires it. #370 replaces `Nanobots2` with `Nanobots3`, which needs no `stdlib2`.

**The 2.1 build of `space-age`**, read from the installed game's `data/space-age/info.json`
(2.1.23): `"base >= 2.1.0", "elevated-rails >= 2.1.0", "+ quality >= 2.1.0", "recycler >=
2.1.0"`. `quality` is recommended rather than required, so `Grado_ABCS` names it; `recycler` is a
mod the game supplies, new on 2.1. Its `base` floor is below the members', so `Grado_ABCS`'s floor
is the others'.

**Result, after the member changes** (#369 to #371, the same resolver and build, run 2026-10-24
14:31 +02:00 on the branch that carries them): 26 mods for `Grado_NonChanging`, 48 for
`Grado_ChangingBase`, 96 for `Grado_ABC`, 97 for `Grado_ABCX` and 96 for `Grado_ABCS`, game mods
not counted. Effective floor `base >= 2.1.22` for each, still from `RateCalculator` `3.4.2`. No
constraint violation. One `UNRESOLVED` line per pack, all the same one: `+FluidWagonColorMask`,
trulsjo/grado-factorio-tools#208.

**What this does not prove.** A resolve reads metadata. No pack has been loaded on 2.1: that is
#372, after the member changes.

## Open questions

- **`alien-biomes-hr-terrain` was dropped on the assumption that 2.0 `alien-biomes` absorbed the
  HR terrain. Answered 2026-09-21 and closed 2026-09-22 (#8): the drop was right, the mechanism was
  wrong, and the mod stays dropped - now by ruling and not only by recommendation.** `Earendel` did
  not grow `alien-biomes` to contain the terrain - he split *all* the graphics into
  `alien-biomes-graphics`, created 2024-10-17 for the 2.0 port and now a mandatory dependency of
  `alien-biomes` (`0.8.0`, 2.1, 2026-06-24), and edited the old mod's page to read "Not required for
  Factorio 2.0 games". A ChangingBase player gets the high-resolution terrain automatically. The
  difference matters: there is a third mod in the chain, named in none of our five dependency lists,
  that can go stale on its own. Evidence in `docs/catalogue/Grado_ChangingBase.md`. **This is now a
  pattern rather than an incident.** The `Grado_ABC` survey found **fifteen** such mods on
  2026-09-21 - nine from part 1 (`boblibrary`, `Clowns-Nuclear` and seven Angel's graphics packages)
  and six more from part 2 (four Artisanal Reskins packages, `rusty-locale` and
  `Warheads_Continued`) - every one mandatory, every one absent from all five dependency lists. The
  set was computed as the mandatory closure of all 45 members minus what the two lower packs already
  pull in, which is what keeps `flib` out of the count: it is a mandatory dependency here but
  `Grado_NonChanging` already installs it. Two are worth naming: `rusty-locale` is staler than any
  named member of the pack, and `Warheads_Continued` is content rather than art. Any survey reading
  a dependency list should expect this and should walk the closure rather than one level. See
  `docs/catalogue/Grado_ABC.md`. *Fourteen after #9 (2026-09-23), which took `rusty-locale` out with
  the Deadlock mods, and thirteen after #81 (2026-10-04), which took `Warheads_Continued` out with
  `True-Nukes_Continued`.*
- **`factorio_version` is declared `2.0`** on all five packs, while several member mods (Bob's,
  Angel's, MadClown) have moved to `2.1`. **Re-measured for all five on 2026-09-23 against the
  settled memberships (#15): see *Effective Factorio floor* above, which supersedes the readings in
  this entry.** **The member counts below are each pack as it stood when
  it was measured**: #7 and #8 then took the three lower lists to 26, 20 and 44 members, #9 took the
  third to 41 on 2026-09-23, #81 to 39 on 2026-10-04 and #330 to 38 on 2026-10-20, and the
  numerators have not been re-derived
  against them. **Answered for `Grado_NonChanging` on 2026-09-21, and the answer is no:** ten of its
  29 members require `base >= 2.1`, six of them `>= 2.1.7`, so a player on 2.0.x cannot satisfy the
  pack. See `docs/catalogue/Grado_NonChanging.md`. The mechanism is the members' own `base`
  requirements rather than the `factorio_version` field. **Answered the same way for
  `Grado_ChangingBase` on 2026-09-21, and it raises the floor:** eleven of its 25 members require
  `base >= 2.1`, and `WideChests` `6.3.0` requires `>= 2.1.8`, the highest seen in any pack at the
  time. **#8 raised it again on 2026-09-22, to `base >= 2.1.12`** - `cybersyn2`, and the `0-things`
  library it pulls, both require it, which is above `Grado_ABCX`'s 2.1.9 and is now the project
  high. That floor is inherited by `Grado_ABC`, `Grado_ABCX` and `Grado_ABCS`, so the swap changed
  the answer for four packs. Removing the four LTN mods took out one `>= 2.1.7` member and two
  `>= 2.1` ones, which lowers nothing, because the new member is higher than all of them. See
  `docs/catalogue/Grado_ChangingBase.md`. **Answered the same way for `Grado_ABC` on 2026-09-21:**
  all 29 of the overhaul-core members require `base >= 2.1`, 22 of them in their own dependency
  list, and the pack is now measured in full - **twenty-six of the 45 declare it directly** and the
  other nineteen are neutral or inherit it. It does not raise the floor - the highest requirement
  from ABC's own members is `>= 2.1.0` - but the pack inherits `Grado_ChangingBase`'s floor, which
  was `>= 2.1.8` when this was measured and is `>= 2.1.12` after #8, so that is the effective
  minimum for an ABC install. See `docs/catalogue/Grado_ABC.md`. **Answered for both end-game
  branches on 2026-09-22, and `Grado_ABCX` raises the floor again:** `SpaceModFeorasFork` `1.3.4`
  requires `base >= 2.1.9`, one patch above `WideChests` and, until 2026-09-22, **the highest
  requirement anywhere in the project** - measured across the chain's full mandatory closure, 98
  distinct named members of the three lower packs and 19 hidden mandatory dependencies, 117 mods,
  latest 2.x release each. `Grado_ABCS` adds nothing to the floor that can be read, because
  `space-age` is not a portal mod and its `base` requirement is unreadable by this method at all;
  from the portal alone it inherits `Grado_ChangingBase`'s floor, `>= 2.1.8` when this was measured
  and `>= 2.1.12` after #8. See `docs/catalogue/Grado_ABCX.md` and `docs/catalogue/Grado_ABCS.md`.
  **So the measurement is complete for four packs and not completable for the fifth without the
  game**, which is issue #29. The number itself is Truls's to set. **Ruled 2026-09-24 (#16), applied
  2026-09-24 (#58):** declared line `2.0` for the first release, with `base >= 2.0.67` for
  `Grado_NonChanging` and `>= 2.0.74` for the other four, and a 2.1 release once factorio.com's
  stable release is 2.1.x. What remained open until #58 was applying it - the `info.json` edits
  waited on the resolver (trulsjo/grado-factorio-tools#14) re-measuring them, and it is pinned here
  since 2026-09-24 (#24) - and #29's `space-age` reading. *The edits landed 2026-09-24 (#58), on a
  re-measurement that read the same floors; #29's reading stays open.* *(Partly read 2026-09-23,
  #10: `space-age` `2.0.77` in the installed game declares `base >= 2.0.0`, below the inherited
  `2.1.12`, so on 2.0.77 it does not raise the floor. A 2.1 build is unread. See
  `docs/catalogue/Grado_ABCS.md`, What the portal actually returns.)* **Every reading above is of
  each member's *latest* release, and that turns out to matter (2026-09-23, #9).** All 91 named mods
  checked (the three lower packs' lists before #9's removals, plus `RealisticFusionPowerPort`, so a
  superset of the 87 members after it) have at least one release declaring `factorio_version` 2.0,
  and none of those newest 2.0 releases asks for `base >= 2.1`. On a 2.0 game the portal serves each
  mod its newest 2.0 release, so the 2.1 floor measured here is a floor for a 2.1 target and not a
  proof that 2.0 is impossible. The hidden mandatory members pass the same check: `Grado_ABC`'s
  fourteen after #9, plus `flib`, `alien-biomes-graphics`, `kry_stdlib`, `stdlib2` and `0-things`.
  Not checked: whether the old releases' version floors on each other are consistent. See #43 and
  #16. *(Checked 2026-09-24, #43: consistent on stable 2.0.77, zero violations across all five
  packs - see *Resolves on stable 2.0.77* above.)*
- **`RealisticFusionPower` is among the drops.** It is the mod the separate
  *realistic-fusion-refreshed* project exists to succeed; that mod is a candidate to add here once
  it ships. **Answered in part 2026-09-23 (#9):** `RealisticFusionPowerPort` holds the slot for now,
  as a comparison against the sibling project, which may replace it once published.
- **The Picker family lost seven of nine - and for `Grado_NonChanging` that is now closed.**
  **#7 settled it on 2026-09-22: the four drops cost that pack nothing.** `kry-picker-extended` and
  `BlueprintTools` are already members and cover the belt, planner and sorting features, and the one
  feature thought to be missing - `PickerInventoryTools`' requester-chest-from-blueprint - turned
  out to be base-game. Dropping a blueprint on a requester chest's "Add section" button is vanilla
  2.0; the suggestion asking for it was closed Implemented, and a sweep of every 2.x mod by title
  and summary found nothing reproducing it because nothing needs to. The sentence below, that only
  `PickerInventoryTools`' requester-chest-from-blueprint has no successor found, is superseded. See
  `docs/catalogue/Grado_NonChanging.md`. **The three in `Grado_ChangingBase` were assessed on
  2026-09-21 and reach the same place from a different direction:** `PickerTweaks` is recommended to
  stay dropped on its own merits - a mod that adjusts base item values does not belong under an
  overhaul - while `PickerPipeTools` and `PickerVehicles` split into features covered mostly by
  `kry-picker-complete` members and optionals, and partly by mods already in the chain
  (`PipeVisualizer-Updated` and `VehicleSnap`, both `Grado_NonChanging` members, which are in
  neither that modpack's dependency list nor its optionals). Only `PickerPipeTools`' pipe clamps
  have no successor found. That is the second pack to arrive at the same modpack question, from a
  different direction. **Adoption is pack membership and splits by pack: `Grado_NonChanging`'s share
  is #7 and `Grado_ChangingBase`'s is #8.** No ticket owns it for the chain, and one answer would
  serve both. **#7 declined it for `Grado_NonChanging` on 2026-09-22** - out of that ticket's scope
  as an addition, and it carries `EvenDistributionLite` as a mandatory member, which would have
  overruled the decision to keep `even-distribution`. Its individual members are ticketed
  separately. `Grado_ChangingBase`'s share is still #8's and is not settled by that. **#8 settled it
  on 2026-09-22 and declined it here too**, on the same grounds: an addition of a mod never in the
  1.1 pack, plus the structural objection that a pack depending on a pack hands a third party
  control of several members at once. `PickerPipeTools` and `PickerVehicles` stay dropped, and the
  pipe clamps stay the one feature with no successor found. **So the Picker question is now closed
  for both packs that owned a share of it**, and the bundle's members are ticketed for assessment
  one at a time, for whichever pack each fits. See `docs/catalogue/Grado_ChangingBase.md`. Original
  note follows.
- **The Picker family lost seven of nine - and that is now disputed.** The name-only search found
  replacements for `PickerDollies` (`even-pickier-dollies`) and `PickerExtended`
  (`kry-picker-extended`) alone. Searching titles instead turns up `kry-picker-complete`, a 2.1
  modpack that reassembles the family; see its entry in `docs/mod-catalogue.md`. Adopting it is not
  straightforward, so the question is reopened, not closed - #2's to assess and #7's to settle.
- **Two dependencies the 1.1 pack declared optional became mandatory in the port. Closed
  2026-09-22 (#8, settling #11): both stay mandatory, by decision this time.** `? reverse-factory`
  and `? Squeak Through` were the only optional entries in any of the three published 1.1 packs, and
  the port flattened both without anyone choosing to. The reason for keeping the result: an optional
  dependency installs nothing - it only orders load if the player already has the mod - so a pack
  whose members are optional hands the player less than its list implies. `squeak-through-2` was
  also confirmed the right replacement for `Squeak Through`: it declares `! Squeak Through`, and the
  only other 2.1 candidate a name, title and summary search returns is `Exteros-QoL-System`, a QoL
  bundle that carries a Squeak Through among several features — declined as an addition, not absent.
- **The train-logistics paradigm was reopened and changed. Closed 2026-09-22 (#8, settling #23):
  `Grado_ChangingBase` moves from LTN to Cybersyn 2.** The four LTN mods are out and `cybersyn2` is
  in - and it is author-declared **alpha**, which was read and accepted rather than overlooked. The
  reasoning is that Project Cybersyn CS1, which #23 was written to weigh, has no migration to its
  own successor and so is a dead end, while doing this before any release costs nobody an invalid
  entity and doing it after would cost every logistic train stop in a player's base. The
  content-reader feature leaves the pack outright, because no CS2 content reader exists. See
  `docs/catalogue/Grado_ChangingBase.md`.
- **Nothing has been play-tested.** No pack has been loaded in Factorio, and no compatibility Lua
  has been written or shown to be needed. **This now matters more than it did**: as of 2026-09-22
  `Grado_ChangingBase`, and therefore the three packs above it, depend on a mod whose author
  describes it as having "known issues, bugs, missing features, and even the occasional crash".
  *2026-09-29 (#17): `Grado_NonChanging` has been **loaded** (`GLOSSARY.md`, *Load*) on 2.0.77, base
  only and with `space-age`, `quality` and `elevated-rails`. Both loads were clean: no error or
  warning in the log, and no conflict between members, so no compatibility Lua was shown to be
  needed. Not tested: play (the play session is still to run), a build below 2.0.77, multiplayer,
  and the other four packs, including `Grado_ChangingBase` and the alpha above. Record, with every
  resolved member version: `docs/loads/Grado_NonChanging-2026-09-29.md`.* *2026-09-30 (#17): its
  play session is complete. 24 of the 26 named members were seen working (`ixuAutoSave` and
  `kry-picker-extended` not confirmed), the save survived a reload with the members' data that was
  checked, and the only conflict found is a key binding: `YARM` and `PipeVisualizer-Updated` both
  default to `Alt+Y`. Whether that earns the first compatibility Lua is #73's.* *Base's
  `give-discharge-defense-remote` defaults to `Alt+Y` too, with or without Space Age (#71,
  2026-09-30).* *2026-10-04 (#115 to #118): the other four packs each have a recorded load on
  2.0.77, records in `docs/loads/`. Every base-only load was clean, none of the four was played, and
  `Grado_ABCX` was refused beside Space Age as intended.*

## The trail of CLAUDE.md's State and open decisions

Moved here on 2026-10-05. `CLAUDE.md` is loaded into every session, and these two sections had
grown to a quarter of it by keeping each superseded sentence beside its replacement. That rule
suits a record and this file is the record, so the text is here word for word as it stood on
`5f00aee`, and `CLAUDE.md` now says only what is true today. A fact that changes there gets its
old wording and a dated note here. Pointers inside the first two blocks below, such as "see *Settled
so far*" or "listed in `docs/porting-notes.md`", refer to `CLAUDE.md` as it stood. *Since
2026-10-06 the* Settled so far *list is `docs/decisions.md`, moved word for word.*

### State, as it stood

**Skeleton.** Five `info.json` files with resolved dependency lists, a README and
`docs/porting-notes.md`. First commit `3ab917c`, 2026-09-20.

**All five packs have a recorded load; one has been played.** *Until 2026-10-04 this line read
"One pack has been loaded and played; the other four have not."* The four loads of 2026-10-04, all
on 2.0.77, each with its record in `docs/loads/`: `Grado_ChangingBase` (#115) clean base only and
with Space Age, 53 mods; `Grado_ABC` (#116) clean base only, 103 mods; `Grado_ABCX` (#117) clean
base only, 105 mods, and refused with Space Age, the game citing the pack's `! space-age` and
`SpaceModFeorasFork`'s; `Grado_ABCS` (#118) clean with Space Age, 104 mods. None of the four has
had a play session (#26 to #29), and the logs of the three overhaul packs have non-fatal
complaints, in their records.
`Grado_NonChanging` loaded on
2.0.77, base only and again with Space Age, on 2026-09-29 (#17). Both loads were clean. Its play
session (2026-09-29 to 2026-09-30) saw 24 of its 26 named members working. `ixuAutoSave` and
`kry-picker-extended` were not confirmed. The save survived a reload with the members' data that was
checked. It found one clash, the `Alt+Y` key shared by `YARM` and `PipeVisualizer-Updated`, which
players can rebind. Whether the pack should carry Lua to change the default is #73's. Base's
`give-discharge-defense-remote` defaults to `Alt+Y` too, with or without Space Age (#71,
2026-09-30); it is not what stops `YARM`. See `docs/loads/Grado_NonChanging-2026-09-29.md`. *Until
2026-09-30 this line read "One pack has been loaded; none has had a play session."* *Load*, *Start*
and *Play session* are glossary terms (`GLOSSARY.md`), and they are not interchangeable. A load says
the prototypes and start-up scripts work together, and nothing about play. The other four packs are
still portal readings only. Treat "it resolves on the portal" and "it loads in the game" as
different claims: for those four, only the first is true. *Qualified 2026-10-01 (#80, #81): a
`--dump-data` run of a staged `Grado_ABC` on 2.0.77 failed in the data stage, in the hidden member
`Warheads_Continued` `0.0.21`. It is not a recorded load, and it is #81's.* *Ruled 2026-10-04
(#81): the cause is stale Bob's prototype names in `Warheads_Continued` and `True-Nukes_Continued`,
and a list bug against `Clowns-Nuclear`. `True-Nukes_Continued` and `True-Nukes-Graphics_Continued`
are out of `Grado_ABC`. With them out, a staged `Grado_ABC` loaded through the harness on 2.0.77,
base only, the same day: 103 mods validated and a map created. Not a recorded load either; that is
#27's.* *Superseded 2026-10-04 (#115 to #118): that load was recorded the same day (#116), again
103, and "it resolves" and "it loads" are now both true of all five packs, on 2.0.77. They are
still different claims, and "it loads" is not "it plays": for the four above, only the first two
are true.* *Until 2026-09-29 this
line read "Nothing
has been launched in Factorio", which the two runs below had already made false. #65 settled its
wording through #17.* Earlier runs, kept as history rather than as the record: *2026-09-24 (#59): a
**start**. A headless 2.0.77 run against a staged `Grado_NonChanging` created a map, exit 0, with
`space-age`, `quality` and `elevated-rails` auto-enabled beside it.* *2026-09-28 (#64): an
unrecorded load. The pack was zipped by the shared packer (tools `d09fba3`) and loaded through the
load harness on 2.0.77, base only: 29 mods validated (the 28 resolved members and the pack; `base`
not counted) and a map created. No member versions were written down, which is why #17 re-ran it.*

**The `Grado_ABCX` hold**, under *State*, as it stood from 2026-10-15 (#294) until
2026-10-19, when Truls ruled that `Grado_ABCX` has no 2.0 release. The ruling is in
`docs/decisions.md`.

> `Grado_ABCX`'s first 2.0 release is held until SpaceX's fourth stage can be reached (#294).

**All five packs on 2.0.77**, under *State*, as it stood from 2026-10-19 until 2026-10-24, when
Truls ruled that all five move to line 2.1 before their first release (#368). The ruling is in
`docs/decisions.md`.

> **All five packs have a recorded load on Factorio 2.0.77; one has been played.**
>
> - `Grado_NonChanging`: loaded, base only and with Space Age, and played (2026-09-29 to
>   2026-09-30, #17). 24 of its 26 named members were seen working; `ixuAutoSave` and
>   `kry-picker-extended` were not confirmed. <!-- deliberate: confirmed --> One clash found: `YARM`
>   and `PipeVisualizer-Updated` share `Alt+Y`, as does a base control that is not the cause (#71).
>   Whether the pack carries Lua to change a default is Truls's (#73).
> - `Grado_ChangingBase`, `Grado_ABC`, `Grado_ABCX`, `Grado_ABCS`: loaded 2026-10-04 (#115 to
>   #118). No play session yet (#26 to #29). `Grado_ABCX` is refused beside Space Age, as intended.
>   `Grado_ABCX` has no 2.0 release; its first is on 2.1, once SpaceX's fourth stage can be
>   reached there (#294).
>   The three overhaul packs log non-fatal complaints (#125).
>
> The records are in `docs/loads/`. **"It resolves on the portal", "it loads in the game" and "it
> plays" are three claims** (`GLOSSARY.md`: *Resolve*, *Load*, *Play session*). For the four upper
> packs only the first two are true. A *Start* is a fourth thing, less than a load.

### Decisions still open, as it stood

Listed in full with their evidence in `docs/porting-notes.md`. Do not close one silently.

- `factorio_version` is declared `2.0` on all five packs while several members have moved to `2.1`.
  The members' own floors answer it for four packs: the project high is `base >= 2.1.20`
  (`kry_stdlib` `2.2.21`, a hidden member of `Grado_NonChanging`, released 2026-09-23), which every
  pack inherits - or `base >= 2.1.12` (`cybersyn2`, #8) if the game installs an older
  `kry_stdlib`, which the constraint allows. `Grado_ABCS` cannot be answered until
  the pack is loaded, because `space-age` is not a portal mod (#29); its 2.0.77 build, read from
  disk on 2026-09-23, requires only `base >= 2.0.0`, and a 2.1 build is unread. The measurement is
  #15; the number to declare is #16. **#16 cannot be answered by choosing a number yet** - *true
  of a 2.1 target only; see the 2.0.77 result below (2026-09-24). Ruled 2026-09-24 (#16): see
  Settled so far.* A member
  declaring `factorio_version: 2.0` is not served to a 2.1 game at all, and several are members of
  every lower pack (#43). **Those floors are latest-release readings, and they overstate the case**
  (2026-09-23, #9): every one of the 87 members of the three lower packs has at least one release
  declaring 2.0 whose `base` floor is below 2.1, and the whole closure read that way asks
  `base >= 2.0.74` (`miniloader-redux`, #15). So a 2.0 target may resolve, while a 2.1 target
  strands the 2.0-only members. That makes "installs on no version of Factorio" unproven rather than
  true, and the choice between the two targets is #16's (*Ruled 2026-09-24 (#16), applied 2026-09-24
  (#58).*) The hidden members pass too. Not yet checked: whether the old releases' floors on each
  other are consistent. *Checked 2026-09-24 (#43): they are.* **Stable Factorio is 2.0.77; 2.1.20 is
  experimental** (read 2026-09-24). **On 2.0.77 all five packs resolve on portal metadata, with zero
  conflicts between the releases a 2.0.77 game would install** (#43, closed 2026-09-24) - so the 2.0
  target is no longer "may resolve". Seventeen members, two of them hidden, still have no 2.1
  release; that list is a watch list for when 2.1 goes stable, under *Resolves on stable 2.0.77* in
  `docs/porting-notes.md`. *Fourteen, one of them hidden, since 2026-10-04 (#81) dropped the nukes
  mods.* The five-pack table, dated 2026-09-23 and against the settled memberships, is *Effective
  Factorio floor* in `docs/porting-notes.md` (#15). **Ruled 2026-09-24 (#16) - see *Settled so
  far*.** What stayed open until #58 was applying it: the `info.json` edits waited on the resolver
  re-measuring the minimums. *Applied 2026-09-24 (#58): re-measured on 2.0.77, same floors, and the
  five `info.json` files declare them.* *Dated 2026-10-04 (#126), on "`Grado_ABCS` cannot be
  answered until the pack is loaded" above: the pack has loaded since, on 2.0.77 with Space Age
  (#118). The 2.1 build of `space-age` is still unread, so for the 2.1 line that sentence stands.*
- **`PickerPipeTools`' pipe clamps are the one feature lost in the port with no successor found** —
  a search, not a proof. All twenty port drops are now closed (#7, #8, #9): nineteen stay dropped
  and `RealisticFusionPower` was replaced by `RealisticFusionPowerPort`.

**The 2.1 line**, under *Decisions still open*, as it stood until 2026-10-24, when Truls ruled
that all five packs move to line 2.1 before their first release (#368), and #66 asked to close it.
The ruling is in `docs/decisions.md`; what the resolve on line 2.1 read that day is *Resolves on
stable 2.1.23* above.

> - **The 2.1 line.** The declared line is `2.0` (#16, in `docs/decisions.md`). A 2.1 release on the
>   same entries follows once factorio.com's stable release is 2.1.x. Stable Factorio is 2.0.77 and
>   2.1.20 is experimental (read 2026-09-24). What is known for that day:
>   - On a latest-release reading the project's highest floor is `base >= 2.1.20`, from the hidden
>     member `kry_stdlib` `2.2.21` (2026-09-23), or `base >= 2.1.12` from `cybersyn2` if the game
>     installs an older `kry_stdlib`. The table is *Effective Factorio floor* in
>     `docs/porting-notes.md` (#15).
>   - Fourteen members, one of them hidden, have no 2.1 release (since 2026-10-04, #81). The list
>     is under *Resolves on stable 2.0.77* there.
>   - The 2.1 build of `space-age` is unread.
>
> How the first item was measured and ruled, step by step: `docs/porting-notes.md`, *The trail of
> CLAUDE.md's State and open decisions*.

**`PickerPipeTools`' pipe clamps**, under *Decisions still open*, as it stood until 2026-10-24,
when *Port drop* (`GLOSSARY.md`) came to cover the move to line 2.1 as well (#368), and the
sentence's "the port" and "All twenty" stopped being the only ones.

> - **`PickerPipeTools`' pipe clamps are the one feature lost in the port with no successor
>   found**: a search, not a proof. All twenty port drops are closed (#7, #8, #9): nineteen stay
>   dropped and `RealisticFusionPower` was replaced by `RealisticFusionPowerPort`.

### Conventions and commit messages, as they stood

Moved here on 2026-10-06, after the retrospective of the session that ruled #151. Until then only
*State* and *Decisions still open* sent their old wording here. Now all of `CLAUDE.md` does. The
four passages below are word for word as they stood on `0444fa2`, each with what replaced it.

**The batch line**, under *Conventions*. It now gives the order in one sentence, with no dates.

> - **A batch of tickets lands as one pull request** (written down 2026-10-05; the practice since
>   PR #94): a branch named for its tickets, one commit per ticket, a review, then a rebase merge.
>   *Since 2026-10-06 (#151): the review is the pre-PR review, and it and one commit of its fixes
>   come before the pull request, whose body carries its findings. The plugin pass,
>   `code-review:code-review`, runs only when Truls asks. Until then this ended "Open the pull
>   request when the work is committed."*

**Two documents, two jobs**, under *Conventions*. It is now *Three documents, three jobs*, and the
sentence about this trail is a bullet of its own. *Four since 2026-10-20 (#331): see* Three
documents, three jobs *below.*

> - **Two documents, two jobs.** `docs/porting-notes.md` records what happened to the 1.1 packs,
>   and since 2026-10-05 the superseded wording of this file's *State* and *Decisions still open*;
>   `docs/catalogue/<pack>.md` records what is in each pack now and why, one entry per mod.
>   `docs/mod-catalogue.md` is the entry format. A fact about the port goes in the notes, a fact
>   about a mod goes in its catalogue entry. *A third since 2026-09-29 (#17):*
>   `docs/loads/<pack>-<date>.md` records one load and its play session - the build, the bundled
>   mods and every resolved member version, so the next load can be compared with it. The first one
>   is the template.

**The glossary's count**, in the bullet on `name` and `title`. `CLAUDE.md` no longer counts the
terms.

> `GLOSSARY.md` is the glossary: six terms, these two among them, each
> of which has been used here to mean two things. *Nine since 2026-09-24: `Promise` had already
> made it seven, and #43 added `Resolve` and #16 `Declared line`. Twelve since 2026-09-29: #17
> added `Load`, `Start` and `Play session`.* *Fourteen since 2026-10-04: #81 added `Hidden member`
> and `Load drop`.* *Seventeen since 2026-10-06: #157 added `Measured`, `Read from source` and
> `Inferred`, the three grades of evidence.*

**What counts as a breaking change**, under *Commit messages*. The clause on the old exemption is
out; the rule is unchanged.

> chain - **`Grado_NonChanging` included**, which was written here as exempt until 2026-09-22 and is
> not: `Tapeline`, `Todo-List`, `YARM` and `SpeedControl` all write to the save, and the removed
> `blueprint-sandboxes` created whole surfaces.

**"This file states the live rule only"**, under *Conventions*, as it stood until 2026-10-08. The
rule gained one sentence, decided by Truls on 2026-10-08 (#186): an added sentence owes the trail
nothing. The rest stands as quoted.

> - **This file states the live rule only.** It is loaded into every session. When a line here
>   changes, its old wording goes to *The trail of CLAUDE.md's State and open decisions* in
>   `docs/porting-notes.md`, with the date, and not beside the new one.

And as it stood from then until 2026-11-19, when #434 cut it to one line linking
`vendor/grado-factorio-tools/docs/writing-agent-docs.md`, *The live rule only*, which states the
rest of it for every repository (trulsjo/grado-factorio-tools#328). The line keeps only what is
this repository's own, where an old wording goes:

> - **This file states the live rule only.** It is loaded into every session. When a line here
>   changes, its old wording goes to *The trail of CLAUDE.md's State and open decisions* in
>   `docs/porting-notes.md`, with the date, and not beside the new one. A sentence added where none
>   stood owes the trail nothing.

**What the pull request check runs**, under *Commit messages*, as it stood until 2026-10-09, when
#194 added the download hook's self-test:

> its clone opted in: `.github/workflows/check.yml` runs this check and the Markdown check below
> over the pull request's commits, and both self-tests (#180).

And as it stood from then until #200 added the glossary check, also on 2026-10-09:

> its clone opted in: `.github/workflows/check.yml` runs this check and the Markdown check below
> over the pull request's commits, with both self-tests (#180) and the download hook's (#194).

And as it stood from #200 until #207, also on 2026-10-09, added a fifth self-test and left the
list of them to the workflow's self-test step:

> (#180) and `scripts/glossary-check.ps1` (#200) over the pull request's commits, each with its
> self-test, and the download hook's self-test (#194). Git

And as it stood from #207 until 2026-10-10, when #217 left what the workflow runs to the
workflow's header:

> A pull request gets the check whether or not
> its clone opted in: `.github/workflows/check.yml` runs this check and the Markdown check below
> (#180) and `scripts/glossary-check.ps1` (#200) over the pull request's commits, each with its
> self-test. Its self-test step lists the other self-tests it runs. Git

**The Markdown check's range**, under *Commit messages*, as it stood until 2026-10-09, when #204
gave it three dots and the sentence that says why the commit check keeps two:

> `-Range origin/main..HEAD` checks what a branch changed.

And as it stood from then until #206, also on 2026-10-09, left the reason to the header of
`.github/workflows/check.yml` and kept a pointer here:

> `-Range origin/main...HEAD` checks what a branch changed. Three dots here and for
> `scripts/glossary-check.ps1`, two for the commit check: the Markdown and glossary checks hand
> the range to `git diff`, where two dots compare the two tips, and the commit check hands it to
> `git rev-list`, where three would add the commits of `main`.

**The `pre-commit` paragraph**, under *Commit messages*, as it stood until 2026-10-10, when #217
left what the hook checks to the hook's header. Its last sentence was added on 2026-10-09 by
PR #216, and the range sentence now names the script it speaks of:

> **`.githooks/pre-commit` checks the staged Markdown** with `scripts/markdown-check.ps1`: emphasis
> or a code span left open, a ragged table row, a link to a file git does not track.
> `-Range origin/main...HEAD` checks what a branch changed. Three dots here and for
> `scripts/glossary-check.ps1`, two for the commit check: why is in the header of
> `.github/workflows/check.yml`. The hook and the workflow run more than this section names, and
> each one's own header says what.

**The Markdown check's path**, in the range sentence under *Commit messages*, as it stood from
#217 until 2026-10-11, when #182 deleted this repository's copy of the script and ran the shared
one from the tools submodule, and #209 handed that one a line limit of 100:

> `scripts/markdown-check.ps1 -Range origin/main...HEAD` checks the Markdown a branch changed.

**What a body has to cite**, under *Commit messages*, its last two sentences, as they stood from
#195 (2026-10-09) until 2026-10-11. Truls ruled on 2026-10-09 that the rule is stated once, in
the shared commit convention, and #202 took it from there: it is under *Body* in
`vendor/grado-factorio-tools/docs/commit-convention.md` as pinned.

> A body says what changed and why, and cites its
> ticket where it has one. What happened on an earlier pull request or in the session is the
> ticket's to tell (#195).

**The example commit**, under *Commit messages*, its body as it stood from 2026-09-20 until
2026-10-11, when #226 gave the body its day. The day is the catalogue's: the
`miniloader-redux` entry of `docs/mod-catalogue.md` has the same count, read on 2026-09-20.

> The 1.1 miniloader has no 2.0 release. miniloader-redux (hgschmie,
> 22,472 downloads) is the maintained successor. Not yet loaded in game.

**The issue-tracker pointer**, under *Agent skills*, as it stood until 2026-10-12, when #235 put
the command that reads a ticket in it:

> GitHub Issues on `trulsjo/grado-factorio-modpack`, via the `gh` CLI. See
> `docs/agents/issue-tracker.md`.

**The oh-my-claudecode bullet**, under *Conventions*, its second sentence as it stood from
2026-10-12 (#160) until later that day, when #249 narrowed it to a condition. The measurement
behind that is in the #160 entry of `docs/decisions.md`.

> The oh-my-claudecode section of a global `CLAUDE.md` still loads: do not act on its agents,
> skills or keywords here, and its review rule is replaced by `docs/agents/code-review.md`.

**The batch bullet**, under *Conventions*, the end of its last sentence as it stood from
2026-10-11 (#159) until 2026-10-13, when #243 gave a session with no branch a clearing point of
its own:

> plugin pass or a confirmation of it runs, and a session is cleared only at the two points
> `docs/agents/code-review.md` names (#159).

**The one-mod-per-branch rule**, under *The chain*, the fourth sentence of its paragraph
as it stood until 2026-10-20, when #31 counted it by what a player installs and let a branch carry
a coexistence fix beside its end-game. The ruling is the #31 entry of `docs/decisions.md`.

> **Anything both branches need goes in ABC**, and each branch adds exactly one thing.

**Three documents, three jobs**, under *Conventions*, as it stood until 2026-10-20, when Truls
ruled on the pre-PR review of the #331 branch that the line names `docs/traces/` too. The ruling
is the #331 entry of `docs/decisions.md`.

> - **Three documents, three jobs.** `docs/porting-notes.md` records what happened to the 1.1
>   packs; `docs/catalogue/<pack>.md` records what is in each pack now and why, one entry per mod,
>   in the format of `docs/mod-catalogue.md`; `docs/loads/<pack>-<date>.md` records one load and
>   its play session - the build, the bundled mods and every resolved member version, so the next
>   load can be compared with it. The first load record is the template. A fact about the port
>   goes in the notes, a fact about a mod goes in its catalogue entry.

**The portal's endpoints and sweep counts**, under *Checking the mod portal*, as they stood
until 2026-10-27, when #401 moved them word for word to the `mod-portal` project skill and left
a pointer to it. The three rules below them stay.

> The portal API is the primary source for what exists and at what version. No key needed:
>
> - `https://mods.factorio.com/api/mods/<name>` — one mod, with its release list.
> - `https://mods.factorio.com/api/mods/<name>/full` — adds each release's `info_json`, which is where
>   `factorio_version` and the dependency list live.
> - `https://mods.factorio.com/api/mods?page_size=max&version=2.0` — 9,791 entries — and
>   `&version=2.1` — 4,334. **The full sweep is the union of both, 10,845 distinct mods**; neither
>   listing alone is complete. 1,054 mods are in the 2.1 listing only, so a sweep of the 2.0 listing
>   misses them. Counts read 2026-10-01; they move. (#44, which measured 977 missed on 2026-09-22.)

**The download hook's path**, under *Conventions*, as it stood from #179 (2026-10-08) until
2026-11-14, when #414 wired the shared script from the pin in its place and deleted this
repository's copy:

> say the same in a brief written for a subagent. `scripts/ask-before-download.ps1` is a hook
> that refuses a package install or a fetched program, which Truls runs himself with `!` once
> he has said yes; its header says what it cannot see.

**The scope vocabulary**, under *Commit messages*, as it stood from 2026-09-21, its list
from 2026-09-20, until 2026-11-14, when #415 moved the list to `commit-scopes.txt`, which the
commit check reads, and kept here what a scope is:

> - **Scope vocabulary.** Use the pack (`nonchanging`, `changingbase`, `abc`, `abcx`, `abcs`) or the
>   area (`docs`, `repo`).

**The pin hooks' header**, under *Commit messages*, the last sentence of its paragraph as it stood
from #391 (2026-10-31) until 2026-11-14, when #415 made the three hooks `follow-pin.ps1`'s
`.EXAMPLE` word for word, which carries no reason of its own:

> Why, and what they leave alone, is in the header of `.githooks/post-checkout` and of that
> script.

**The glossary check's path**, in the range sentence under *Commit messages*, as it stood from
2026-10-11 (#182, #209) until 2026-11-14, when #416 ran the shared script in place of this
repository's copy:

> lines to 100 characters. Three dots here and for `scripts/glossary-check.ps1`, two for the commit
> check: why is in the header of `.github/workflows/check.yml`.

**Factorio specifics**, its first three bullets, as they stood until 2026-11-14, when #417 put
the facts every repository works by on the shared `factorio-facts.md` and left a one-line form
and the link. The fourth bullet stays:

> - Mods are **Lua**. The API has **three stages**: `settings` and `prototype` run at start-up,
>   `runtime` runs during gameplay. Know which stage code belongs to before writing it.
>   A modpack <!-- deliberate: modpack -->
>   normally touches none of them.
> - API docs are published **per game version** at <https://lua-api.factorio.com/>. Check claims
>   against the version being targeted rather than from memory.
> - `/stable/` and `/latest/` both move, and `latest` is the **experimental** build. Pin an
>   explicit version when recording a fact.

**Checking the mod portal**, the skill pointer as it stood from 2026-10-27 (#401), and its last
two rules as they stood from 2026-09-20, until 2026-11-14, when #417 put the portal facts every
repository works by on the shared `mod-portal.md` and linked it. The pointer stands beside the
link. The Picker sentence went with the rule it ends, as all twenty port drops are closed (#7,
#8, #9). The rule on the major version a mod declares
stays:

> Querying the portal - its endpoints, the full sweep and its counts - is the `mod-portal` skill,
> in `.claude/skills/mod-portal/SKILL.md`.

> **A mod missing under one name is not a mod that does not exist.** Learned the expensive way on
> 2026-09-20: `SpaceMod` has no 2.0 release, and reporting "SpaceX is dead" from that was wrong —
> `SpaceModFeorasFork` is a live fork on 2.1. Search titles and summaries, not just names, before
> concluding anything is gone. The same trap may be hiding successors for the seven dropped Picker
> mods.

> **Check `factorio_version` for any `2.x`, not `== "2.0"` exactly.** A mod that has moved to 2.1
> is not missing.

**The issue-tracker pointer**, under *Agent skills*, its last sentence as it stood from
2026-10-12 (#235) until 2026-11-14, when #417 made the page a stub and linked the shared page:

> `gh issue view <n> --json title,body,labels,comments`. See `docs/agents/issue-tracker.md`.

**The range the commit check reads a branch with**, under *Commit messages*, as it stood from
2026-09-20 until 2026-11-14, when #415's commit-scopes.txt was handed to it, as the hook and the
pull request check hand it:

> predate it. The hook stops the failures growing; `-Range origin/main..HEAD` checks a branch
> before a push, and `-SelfTest` proves the check can still fail.

**When a pull request is not merged**, under *Conventions*, as it stood until 2026-12-25, when Truls
ruled that the rule names the review panel too:

> A pull request is not merged while a
> plugin pass or a confirmation of it runs, and a session is cleared only where
> `docs/agents/code-review.md` says (#159).
