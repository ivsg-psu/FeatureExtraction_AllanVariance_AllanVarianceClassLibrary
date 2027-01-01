# Decisions: AllanVarianceClassLibrary
<!-- Kit v0.9. Append-only: add entries at the bottom; never edit an old one. To change a decision, add a new entry that says "supersedes D###". Decisions in the words of the person who made them. -->

## Entry format

```
## D### · YYYY-MM-DD HH:MM ET · <who decided>
<What was decided.>  ← <Q-ID or S-ID it answers, if any>
Why: <reason>
Affects: <W-IDs, files, skills>
```

---

## D001 · 2026-12-24 · Sean Brennan (sbrennan@psu.edu)
Set up this repo from Claude_BrennanStarterKit with profiles core, matlab.
Why: uniform behavior across projects.
Affects: CLAUDE.md, .claude/, Documents/Claude/.

## D002 · 2026-12-24, before 11:22 PM ET · Sean Brennan (clicked in the Kit's chat, Kit Q322 to Q324; passed on by the Kit's session, in the Kit's words)
First goal: correct results. The draft goals are accepted. For W001 to W003, a small failing test first, and only what the test confirms is fixed, on a claude/ branch; then W004 and W005. One merge when the batch is done.  ← Q003
Why: not given.
Affects: W001 to W005.

## D003 · 2026-12-24, before 11:22 PM ET · Sean Brennan (same route as D002)
The 81 MB slide file `Documents/AVAR_Class_Library.pptx` stays in git, as an approved exception.  ← Q001
Why: not given.
Affects: style_exceptions.md.

## D004 · 2026-12-24, before 11:22 PM ET · Sean Brennan (same route as D002)
This repo is the home of the shared `fcn_AVAR_` functions. Fixes are made and tested here, then released; the other repos follow. No function name, input or output changes until RepoCensus lists the callers.  ← Q002
Why: FAVAR, MAFilter and FIRandIIRfilters seem to hold copies (from reading, not compared).
Affects: W002, W006, CLAUDE.md (Related repos).

## D005 · 2026-12-24, about 11:36 PM ET · Sean Brennan (clicked in this repo's chat)
When data is trimmed to 2^p+1 points, the caller's interval list is kept: the output always has the length the caller asked for, and intervals that no longer fit give NaN.  ← Q004 A
Why: not given.
Affects: W002, B004; waits for W006.

## D006 · 2026-12-24, about 11:36 PM ET · Sean Brennan (clicked in this repo's chat)
Claude may install DebugTools here by running `script_demo_AVAR.m` in a separate hidden MATLAB.  ← Q005 A
Why: the older test scripts' examples need it.
Affects: W004, Installer/, Utilities/.

## D007 · 2026-12-25, about 12:42 AM ET · Sean Brennan (in this repo's chat)
"Sean just made it public": this repo is public on GitHub.  ← Q006
Why: public repos may not depend on a private one, and the six repos that use these functions are public.
Affects: the six repos may list this library in their dependencies.json.

## D008 · 2026-12-25, about 12:42 AM ET · Sean Brennan (clicked in this repo's chat)
Claude may read (never write) the Templates repo from this session tonight.  ← Q007 A
Why: needed for template v1.10 and the demo menu.
Affects: W013. For that night only: the folder is not on the approved list in CLAUDE.local.md.

## D009 · 2026-12-30, about 3:08 PM ET · Sean Brennan (clicked in this repo's chat)
"Yes, from now on": Claude may read, never write, the Templates repo from this repo's sessions; Claude added the folder, read only, to the approved list in CLAUDE.local.md. Supersedes D008.  ← Q008 A
Why: not given.
Affects: W015, and later template moves.

## D010 · 2026-12-30, about 10:09 PM ET · Sean Brennan (clicked in this repo's chat)
"Yes, add it": the eight `synthesize` functions that draw random numbers get an optional input `Seed=5`, and `FigNum=` by name; calls written before keep working with the same results.  ← Q009 A
Why: they replace the `generateWhiteNoise` and `generateRandomWalk` copies in six other repos (the coordinating agent's AVRT-D005, AVRT-D006).
Affects: W018.

## D011 · 2027-01-01, about 3:56 AM ET · Sean Brennan (clicked in this repo's chat)
"Yes, from now on": Claude may read, never write, the MAFilter repo from this repo's sessions; Claude added the folder, read only, to the approved list in CLAUDE.local.md.  ← Q011 A
Why: this library becomes the home of three functions that were in MAFilter (the coordinating agent's AVRT-D008).
Affects: W020, and later comparisons with MAFilter.
