# Work queue: AllanVarianceClassLibrary   (updated 2027-01-01)
Next IDs: Q011 · S001 · W021 · D011 · T002 · B007 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Accepted by Sean, 2026-12-24 (D002).*
- **G1 The library's functions give correct Allan variance results, or a clear error, for every input they accept.** Done when: each function has a test that checks numbers, and all tests pass.
- **G2 A new user can install and run the library from the README alone.** Done when: every README statement matches the code.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **AVAR**: Allan variance, a measure of how noise depends on averaging time.
- **FAVAR**: the fast, recursive way this library computes AVAR (`fcn_AVAR_favar`; `fcn_AVAR_favarI` for irregularly sampled data). Also the name of a sibling repo.
- **DAVAR**: dynamic AVAR, updated as a window slides over the data (`fcn_AVAR_dFavar`, `fcn_AVAR_dFavarI`).
- **DebugTools**: the IVSG library this one installs and uses for input checks.
- **The checker**: `fcn_AVAR_checkInputsToFunctions`, which tests inputs and gives the error messages.
- **The review page**: `Documents/Documentation_AllanVarianceClassLibrary_review_2026-12-25.md`.

## Priorities
*As of: 2027-01-01 03:21*
*One card per topic, its open W- and T-items inside, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name or Claude. Fields and rules: skill session-handoff, cards.md.*

### #1 The demos and the repo's layout are ready for users
*The branch follows the steps of template v1.11 (W015, not released yet). The four demos are still drafts: no person has judged their pace and words. Functions and test scripts have the template's layout (W017).*
- **Status:** Now
- **Goal:** G2
- **What:** Sean looks at the demos, and Claude changes what Sean asks for; Sean decides about three script names.
- **Why:** The demos are the first thing a new user sees, and Claude only ran them hidden.
- **How:** T001 on the review page; the kit's template check lists what is left. No release and no merge request yet: more goes into the same release.
- **Then:** The word "draft" goes (W013).
- **Next by:** Sean
- **Next:** Play the four demos (T001).
- **Sean's part:** Light: about 10 min.
- **Duration:** Claude 60 min, Sean 10 min
- **Can start:** now
- **As of:** 2027-01-01 03:21
- **W-items:**
  - W020 (Claude, waiting): the library becomes the home of `fcn_AVAR_mseMA`, `fcn_AVAR_RDeltaRandomWalk` and `fcn_AVAR_RDeltaWhiteNoise`, with their tests (AVRT-D008, REQ_0_AllanVarianceRoot_W009); Resumes when: the six files are in this repo's requests folder
  - W019 (Sean, light): three script names still break the template's naming rule; the two `script_compare_...` now live in `ComparisonScripts/` (AVRT-D009) with their names unchanged, and a new name for `script_test_AVAR_runAllTests` is being discussed; the coordinating agent asks Sean; the next release needs it
  - T001 (Sean, light): the pace, words and order of the four draft demos; ready to watch
  - W013 (Claude, waiting): the demos lose the word "draft"; Resumes when: T001 is answered

### #2 The library's figures, formulas and checks can be traced
*Three improvements that change no result. None is urgent, and each needs one word or one page from Sean.*
- **Status:** Someday
- **Goal:** G1
- **What:** Make four README figures reproducible, compare the degrees-of-freedom formulas with their printed source, and replace DebugTools' input checks with MATLAB's own.
- **Why:** A reader cannot redraw those figures; a small error in a formula's constant would pass the tests; the DebugTools checks are slow.
- **How:** The three items' old cards are under Item notes.
- **Then:** Claude does the item Sean picks.
- **Next by:** Sean
- **Next:** Say which of the three is worth doing.
- **Sean's part:** Light: a yes or no each, and a picture of the NIST table for W007.
- **Duration:** Claude 45 min, Sean 10 min
- **Can start:** someday
- **As of:** 2026-12-30 15:08
- **W-items:**
  - W014 (Sean, light): the four README figures of white noise plus a random walk may be replaced by new ones from a script
  - W007 (Sean, light): the formulas are compared with NIST SP 1065, section 5.4; next: a picture or the text of that table
  - W011 (Sean, light): the 61 calls to DebugTools' input check are replaced by MATLAB's own checks

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- Q010 May Claude correct three places in this repo's `CLAUDE.md` after the two comparison scripts moved to `ComparisonScripts/`? "Commands" gives their old path, "Layout" says they are in `Functions/`, and the new folder is not listed. A: Yes (recommended). B: Sean edits it. Until then `CLAUDE.md` names the old folder.

### Set aside for Sean (unattended night of 2026-12-25)
- What `Data/sample_data.mat` holds: the unit of `noise`, and whether it was measured or synthesized. `Data/README_DATA.md` says "not recorded".
### Tests to run
*T-step ranges and the design file they are in.*
- T001, the four draft demos: the review page, "Tests for the user".

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- none

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- none

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*
- **Change list of the template move (W013).** Taken from the Templates README, releases v1.0 to v1.10: main demo with bootstrap v1.8 (checked identical to the template's); `dependencies.json`; `DemoScripts/` with the menu; the three demo tools with their tests; `Datafiles/` renamed `Data/`; `README_DATA.md`, `README_IMAGES.md`; `.gitignore`; README. Not done, on purpose: older functions keep positional inputs, their `gca`/`gcf` calls and old headers, and older test scripts keep `clear all` (their own work items if wanted).
- **W010 MAFilter's request (its W009):** its item 2 (debug mode) is not present here, tested 2026-12-25; its item 3 (the square) was already right here. MAFilter offers `fcn_AVAR_avarMA` and `fcn_AVAR_mseMA`, which this library does not hold; moving them here would be Sean's decision.
- **B001 Wrong values for lists that start above 2 (W001).** Cause: each step averaged pairs of the previous means, but the first step assumed means of half the first interval. Measured before the fix, against the standard algorithm: starts at 1 and 2 right to rounding error; starts at 4, 8 and 16 off by up to 1.07, 3.07 and 8.97 times the right value. Fix: `fcn_AVAR_favar.m`, `fcn_AVAR_favarI.m`, averaging doubles up from 1. Guard: BUG cases in their test scripts.
- **B002 The dynamic functions stopped at the second call for lists that do not start at 1.** Cause: the means at interval 1 were set only when 1 was in the list. Fix: `fcn_AVAR_dFavar.m`, `fcn_AVAR_dFavarI.m`. Guard: BUG cases in their test scripts.
- **B003 "Assertion failed" instead of the clear message (W003).** Cause: callers compared the checker's text with older wording. Fix: the expected text in five functions. Guard: BUG cases in the tests of the checker, `fcn_AVAR_favar` and `fcn_AVAR_dFavar`; the other three were checked once, by a scratch script.
- **B004 Trimming replaced the caller's interval list (W002).** Symptom: 8 values for 3 intervals. Fix: the list is kept (D005). Guard: BUG cases in the tests of the four functions.
- **B005 An interval too long for the data gave 0, or stopped the dynamic functions** (found 2026-12-25 while testing W002). Cause: a sum over no terms, divided by a negative count. Fix: NaN when 2 x interval >= points, in `avar`, `favar`, `favarI`, `dFavar`, `dFavarI`. Guard: BUG cases in the tests of those and of the two confidence-curve functions.
- **B006 The checker accepted type names it does not know (W016;** reported by MAFilter, its W013). Symptom: a misspelled type checked nothing. Cause: a row of separate tests with no last branch. Fix: an error that lists the known types; the type 'non negative integer', which older copies had, is back. This repo's own calls use only known types (searched 2026-12-30). Guard: two BUG cases in the checker's test script.
- **The tests can fail:** nine functions were broken on purpose in copies outside the repo; the test of each one failed. The other functions' tests were not tried this way.

#### Was #1 The four demos are approved
*The move to template v1.10 is merged and released (AVAR_2026_12_25b). Its four demos are still drafts: no person has judged their pace and words.*
- **Status:** Now
- **Goal:** G2
- **What:** Sean looks at the demos; Claude changes what he asks for and takes the word "draft" out.
- **Why:** The demos are the first thing a new user sees, and Claude only ran them hidden.
- **How:** Run `script_demo_AVAR` and play the four demos; the questions are T001 on the review page.
- **Then:** Claude updates the demos, their explanation files and pictures.
- **Next by:** Sean
- **Next:** Run the demos (T001).
- **Sean's part:** Light: about 10 min.
- **Duration:** Claude 20 min, Sean 10 min
- **Can start:** now
- **As of:** 2026-12-25 01:28
- **ID:** W013

#### Was #2 Every README figure can be drawn again from a script
*18 of the 22 figures match what their scripts draw. The other four show white noise plus a random walk, which no script draws; two of them were made with a coefficient that is not recorded.*
- **Status:** Someday
- **Goal:** G2
- **What:** Add the example "white noise plus random walk" to the tests of `avar`, `avarI`, `favar` and `favarI`, and redraw the four figures from it.
- **Why:** A reader who runs the scripts cannot get the figures the README shows.
- **How:** `Images/fcn_AVAR_avar.png`, `fcn_AVAR_avarI.png`, `fcn_AVAR_favar.png`, `fcn_AVAR_favarI.png`; put the coefficients in the README captions.
- **Then:** Sean looks at the four new figures.
- **Next by:** Sean
- **Next:** Say whether the old figures may be replaced.
- **Sean's part:** Light: yes or no.
- **Duration:** Claude 10 min, Sean 1 min
- **Can start:** someday
- **As of:** 2026-12-25 01:24
- **ID:** W014

#### Was #3 The library needs DebugTools only to install
*The warnings are gone since 2026-12-25: 48 type texts were corrected. The calls themselves stay; the template asks to replace them with MATLAB's own checks where practical.*
- **Status:** Someday
- **Goal:** G1
- **What:** Replace the 61 calls to `fcn_DebugTools_checkInputsToFunctions` with MATLAB's own checks.
- **Why:** The calls are slow, and every repo that uses this library must install DebugTools for them.
- **How:** 23 functions; the 35 wrong-input checks in the test scripts show whether bad inputs are still refused (their texts change with the messages).
- **Then:** `dependencies.json` becomes empty.
- **Next by:** Sean
- **Next:** Say whether this is worth doing.
- **Sean's part:** Light: yes or no.
- **Duration:** Claude 30 min, Sean 1 min
- **Can start:** someday
- **As of:** 2026-12-25 01:24
- **ID:** W011

#### Was #4 The degrees-of-freedom formulas are checked against a published source
*White noise and random walk agree with simulations within 20 %. Flicker noise at interval 1 is 7 % above the exact value for 257 points. The printed formulas were not read.*
- **Status:** Someday
- **Goal:** G1
- **What:** Compare the formulas in `Functions/fcn_AVAR_empiricalDOFofAVARofNoise.m` with NIST Special Publication 1065 (W. J. Riley, Handbook of Frequency Stability Analysis), section 5.4, around page 38.
- **Why:** A small error in a constant would pass the present tests.
- **How:** The PDF is at nvlpubs.nist.gov; Claude's web tool could not read its text. Check also whether N there counts phase points, one more than the data points used here.
- **Then:** Claude notes the page in the function's header, or fixes the constant.
- **Next by:** Sean
- **Next:** Send a picture or the text of that table.
- **Sean's part:** Light: about 5 min.
- **Duration:** Claude 5 min, Sean 5 min
- **Can start:** someday
- **As of:** 2026-12-25 01:24
- **ID:** W007

## Finished (newest first)
- 2026-12-30 W017 Template layout, not released yet: section titles, header parts and flag names in 34 functions; the template's sections in 34 test scripts, with FAST cases in the 26 older ones (REQ_0_AllanVarianceRoot_W008). The three script names became W019.
- 2026-12-30 W018 The eight synthesize functions that draw random numbers take Seed= and FigNum= by name, not released yet (D010; REQ_0_AllanVarianceRoot_W007). Calls without them give the numbers of AVAR_2026_12_25b exactly.
- 2026-12-30 W015 Template v1.11, not released yet: the four demos and the demo tools (28a18b2); plotting calls that name their axes in 24 functions, plots unchanged (the commit after it). The test scripts' sections became W017.
- 2026-12-30 W016 The input checker refuses unknown type names and knows 'non negative integer' (commit e60b357, not released yet; B006).
- 2026-12-30 Receipts: REQ_FAVAR_W011, REQ_AnalysisOfILC_W010 and REQ_BPlusTreeImplementation_W010 were settled by AVAR_2026_12_25b; REQ_MAFilter_W013 is taken, Done with the next release; REQ_0_AllanVarianceRoot_W002 answered.
- 2026-12-25 Release AVAR_2026_12_25b published (fbfc00d): template v1.10, four draft demos, W002, W009, B005. FIRandIIRfilters' receipt is complete.
- 2026-12-25 W002 The caller's interval list is kept when data is trimmed; NaN where an interval does not fit (commit 241669f; B004, B005).
- 2026-12-25 W009 Correlation times that do not increase are refused (241669f; request from FIRandIIRfilters; reaches it with the next release).
- 2026-12-25 W012 Requests from AnalysisOfILC (its W004) and AnalysisOfPID (its W004): the debug fault is not in this library; answered with release AVAR_2026_12_25.
- 2026-12-25 W008, W010 Release AVAR_2026_12_25 published; receipts for FAVAR, MAFilter and FIRandIIRfilters say Done; the released files are in the shared requests folder.
- 2026-12-24 W006 RepoCensus listed the callers: six public repos, each with its own copies.
- 2026-12-24 W004 Every function has a test that checks numbers; all scripts run to their end, examples included; one runner; 35 wrong-input examples are now checks.
- 2026-12-24 W005 README corrected: install text, a description from another library, a misplaced output block, three missing sections, the toolbox.
- 2026-12-24 W003 Wrong inputs give the checker's message in five functions (B003).
- 2026-12-24 W001 The fast and dynamic AVAR functions are right for lists that start at any power of 2 (B001, B002).
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
