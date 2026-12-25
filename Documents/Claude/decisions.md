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
