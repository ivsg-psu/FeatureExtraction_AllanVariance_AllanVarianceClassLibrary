# Work queue: AllanVarianceClassLibrary   (updated 2026-12-24)
Next IDs: Q006 · S001 · W012 · D007 · T001 · B005 · L001 · R001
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
- **RepoCensus**: the project that lists which repos call which functions.

## Priorities
*As of: 2026-12-24 23:49*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*

### #1 The fixes are merged and released, and the three sibling repos know it
*FAVAR, MAFilter and FIRandIIRfilters asked for fixes that are done here, on the branch only. They may copy from a release, not before.*
- **Status:** Now
- **Goal:** request from FAVAR (its W007) and from MAFilter (its W009, here W010)
- **What:** Merge branch `claude/2026-12-24-kit-add`, make a release, then add "Done" to the receipts.
- **Why:** The siblings' copies still give wrong values for interval lists that start at 4 or higher.
- **How:** Sean merges the pull request and makes the release; Claude prepares the release notes after the merge.
- **Then:** Claude writes the Done lines for FAVAR W007 and MAFilter W009, and notes the released part for FIRandIIRfilters W009.
- **Next by:** Sean
- **Next:** Review and merge the pull request.
- **Sean's part:** Light: review and merge, then make one release.
- **Duration:** Claude 5 min, Sean 15 min
- **Can start:** now
- **As of:** 2026-12-24 23:49
- **ID:** W008

### #2 The caller's interval list is never replaced without the caller knowing
*Confirmed by a test: 1000 points and intervals [1;2;4] return 8 values instead of 3, because four functions trim the data to 2^p+1 points and then use their own interval list. Sean chose the fix.*
- **Status:** Blocked
- **Goal:** G1
- **What:** Keep the caller's intervals; intervals that no longer fit the trimmed data give NaN (D005).
- **Why:** A caller who plots the result against their own list gets a size error or mismatched points.
- **How:** Code: the lines above "trimmed to the nearest power of 2" in `fcn_AVAR_favar.m`, `fcn_AVAR_favarI.m`, `fcn_AVAR_avarEmpiricalConfidenceCurves.m` and `fcn_AVAR_avarNumericalConfidenceCurves.m`. This changes an output's size, so the callers are listed first (D004). Bug record: B004.
- **Then:** Claude writes the failing test and the fix.
- **Next by:** RepoCensus
- **Next:** Answer the request for the list of callers.
- **Sean's part:** Unattended
- **Duration:** Claude 10 min
- **Can start:** when RepoCensus has answered
- **Waits on:** RepoCensus (W006)
- **As of:** 2026-12-24 23:49
- **ID:** W002

### #3 Correlation times that do not increase are refused
*The checker says "increasing positive numbers" but accepts [2;1]. Reported by FIRandIIRfilters; the code here is the same.*
- **Status:** Blocked
- **Goal:** request from FIRandIIRfilters (its W009, item 3)
- **What:** Add the missing test to "correlation time" in the checker.
- **Why:** The message promises a check that is not made.
- **How:** `Functions/fcn_AVAR_checkInputsToFunctions.m:171-177`, as "avar interval" does it. This refuses inputs that pass today, so the callers are listed first (D004).
- **Then:** Claude adds the case to the checker's test script.
- **Next by:** RepoCensus
- **Next:** Answer the request for the list of callers.
- **Sean's part:** Unattended
- **Duration:** Claude 5 min
- **Can start:** when RepoCensus has answered
- **Waits on:** RepoCensus (W006)
- **As of:** 2026-12-24 23:49
- **ID:** W009

### #4 The callers and copies of the shared functions are known
*This repo is the home of the `fcn_AVAR_` functions, and three other repos hold copies. A request to RepoCensus was written on 2026-12-24.*
- **Status:** Blocked
- **Goal:** G1
- **What:** Waiting on RepoCensus: REQ_AllanVarianceClassLibrary_W006.
- **Why:** No name, input or output may change before the callers are listed (D004).
- **How:** The receipt arrives in this repo's requests mailbox; the start-up hook shows it.
- **Then:** Claude writes the list of dependents into CLAUDE.md and starts W002 and W009.
- **Next by:** RepoCensus
- **Next:** Take the request.
- **Sean's part:** Unattended
- **Duration:** Claude 5 min
- **Can start:** when the receipt arrives
- **Waits on:** RepoCensus
- **As of:** 2026-12-24 23:49
- **ID:** W006

### #5 The library runs without DebugTools' warnings
*DebugTools now warns that it does not read a part ("_of") of the type texts this library passes to it. The wrong inputs in the tests are still refused.*
- **Status:** Someday
- **Goal:** G1
- **What:** Replace the calls to `fcn_DebugTools_checkInputsToFunctions` with MATLAB's own checks, as the kit's MATLAB style asks for files being changed.
- **Why:** The warnings hide real ones, and the calls are slow.
- **How:** 61 calls in 23 functions; the 35 wrong-input checks in the test scripts show whether bad inputs are still refused (their texts change with the messages).
- **Then:** DebugTools is needed only for the demo's installation step.
- **Next by:** Sean
- **Next:** Say whether this is worth doing.
- **Sean's part:** Light: yes or no.
- **Duration:** Claude 30 min, Sean 1 min
- **Can start:** someday
- **As of:** 2026-12-24 23:49
- **ID:** W011

### #6 The degrees-of-freedom formulas are checked against a published source
*White noise and random walk agree with simulations within 20 %. Flicker noise at interval 1 is 7 % above the exact value for 257 points, so the square that older copies lack is right. The printed formulas were not read.*
- **Status:** Someday
- **Goal:** G1
- **What:** Compare lines 108 to 130 of `Functions/fcn_AVAR_empiricalDOFofAVARofNoise.m` with NIST Special Publication 1065 (W. J. Riley, Handbook of Frequency Stability Analysis), section 5.4, around page 38.
- **Why:** A small error in a constant would pass the present tests.
- **How:** The PDF is at nvlpubs.nist.gov; Claude's web tool could not read its text. Check also whether N there counts phase points, one more than the data points used here.
- **Then:** Claude notes the page in the function's header, or fixes the constant.
- **Next by:** Sean
- **Next:** Send a picture or the text of that table.
- **Sean's part:** Light: about 5 min.
- **Duration:** Claude 5 min, Sean 5 min
- **Can start:** someday
- **As of:** 2026-12-24 23:49
- **ID:** W007

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- none (the merge is W008)

### Tests to run
*T-step ranges and the design file they are in.*
- none

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- **B004 Trimming replaces the caller's interval list** (found by Claude's test, 2026-12-24). Symptom: 8 values for 3 intervals. Expected: 3 values (D005). Repro: `fcn_AVAR_favar(randn(1000,1),[1;2;4])`. Status: confirmed; the fix waits as W002.

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- none

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*
- **W010 MAFilter's request (its W009)** is carried by the card W008. Its item 2 (debug mode) is not present here; its item 3 (the square) was already right here. MAFilter offers `fcn_AVAR_avarMA` and `fcn_AVAR_mseMA`, which this library does not hold; moving them here would be Sean's decision.
- **B001 Wrong values for lists that start above 2 (W001).** Cause: each step averaged pairs of the previous means, but the first step assumed means of half the first interval. Measured before the fix, against the standard algorithm: starts at 1 and 2 right to rounding error; starts at 4, 8 and 16 off by up to 1.07, 3.07 and 8.97 times the right value. Fix: `fcn_AVAR_favar.m`, `fcn_AVAR_favarI.m`, averaging doubles up from 1. Guard: BUG cases in their test scripts.
- **B002 The dynamic functions stopped at the second call for lists that do not start at 1.** Cause: the means at interval 1 were set only when 1 was in the list. Fix: `fcn_AVAR_dFavar.m`, `fcn_AVAR_dFavarI.m`. Guard: BUG cases in their new test scripts.
- **B003 "Assertion failed" instead of the clear message (W003).** Cause: callers compared the checker's text with older wording. Fix: the expected text in five functions. Guard: BUG cases in the tests of the checker, `fcn_AVAR_favar` and `fcn_AVAR_dFavar`; the other three were checked once, by a scratch script.
- **The tests can fail:** nine functions were broken on purpose in copies outside the repo; the test of each one failed. The other functions' tests were not tried this way.
- **The compare scripts after the fixes:** dynamic against full calculation, regular data, 32769 windows: largest relative difference 2.3e-14. Irregular data, 16385 windows: 1.5e-14 for 13 of 14 intervals, 3e-06 at the longest, where the value itself falls to 1.5e-08 of its usual size.

## Finished (newest first)
- 2026-12-24 W004 Every function has a test that checks numbers; all 34 scripts run to their end, examples included, with DebugTools_2026_12_24; one runner; 35 wrong-input examples are now checks.
- 2026-12-24 W005 README corrected: install text, a description from another library, a misplaced output block, three missing sections, the toolbox.
- 2026-12-24 W003 Wrong inputs give the checker's message in five functions (B003).
- 2026-12-24 W001 The fast and dynamic AVAR functions are right for lists that start at any power of 2 (B001, B002).
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
