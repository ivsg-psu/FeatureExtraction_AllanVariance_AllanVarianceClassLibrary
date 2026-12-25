# Work queue: AllanVarianceClassLibrary   (updated 2026-12-24)
Next IDs: Q006 · S001 · W008 · D005 · T001 · B005 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Accepted by Sean, 2026-12-24 (D002).*
- **G1 The library's functions give correct Allan variance results, or a clear error, for every input they accept.** Done when: each function has a test that checks numbers, and all tests pass.
- **G2 A new user can install and run the library from the README alone.** Done when: every README statement matches the code.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **AVAR**: Allan variance, a measure of how noise depends on averaging time.
- **FAVAR**: the fast, recursive way this library computes AVAR (`fcn_AVAR_favar`; `fcn_AVAR_favarI` for irregularly sampled data).
- **DAVAR**: dynamic AVAR, updated as a window slides over the data (`fcn_AVAR_dFavar`, `fcn_AVAR_dFavarI`).
- **DebugTools**: the IVSG library this one installs and uses for input checks.
- **The checker**: `fcn_AVAR_checkInputsToFunctions`, which tests inputs and gives the error messages.
- **RepoCensus**: the project that lists which repos call which functions.

## Priorities
*As of: 2026-12-24 23:35*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*

### #1 The test scripts run to their end, examples included
*Every function now has a test that checks numbers, and one runner runs them all (34 of 34 pass). The older scripts also hold examples, which need DebugTools; those were not run. In 13 of these scripts, 46 examples pass a wrong input on purpose, and most of them probably stop the script.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Run the examples and the two compare scripts, and turn each wrong-input example into a check that the right error appears.
- **Why:** Until then, nothing after the first stopping example runs, and the input checks that use DebugTools are untested.
- **How:** Install DebugTools by running the demo in a separate hidden MATLAB; set `flagRunExamples = true` in `Functions/script_test_AVAR_runAllTests.m`; wrap each example marked "Error in".
- **Then:** Claude asks Sean for the one merge of this batch.
- **Next by:** Sean
- **Next:** Allow or refuse the DebugTools download (Q005).
- **Sean's part:** Light: one click.
- **Duration:** Claude 30 min, Sean 1 min
- **Can start:** when Q005 is answered
- **Waits on:** Q005
- **As of:** 2026-12-24 23:35
- **ID:** W004

### #2 The caller's interval list is never replaced without the caller knowing
*Confirmed by a test: 1000 points and intervals [1;2;4] return 8 values instead of 3, because four functions trim the data to 2^p+1 points and then use their own interval list.*
- **Status:** Blocked
- **Goal:** G1
- **What:** Decide what happens to the interval list when data is trimmed, then change the four functions.
- **Why:** A caller who plots the result against their own list gets a size error or mismatched points.
- **How:** Code: the lines above "Data is trimmed" in `fcn_AVAR_favar.m`, `fcn_AVAR_favarI.m`, `fcn_AVAR_avarEmpiricalConfidenceCurves.m` and `fcn_AVAR_avarNumericalConfidenceCurves.m`. This changes an output's size, so the callers are listed first (D004). Bug record: B004.
- **Then:** Claude writes the failing test and the fix.
- **Next by:** RepoCensus
- **Next:** Answer the request for the list of callers (W006); Sean chooses the behavior (Q004).
- **Sean's part:** Light: one click.
- **Duration:** Claude 10 min, Sean 1 min
- **Can start:** when RepoCensus has answered
- **Waits on:** W006 and Q004
- **As of:** 2026-12-24 23:35
- **ID:** W002

### #3 The callers and copies of the shared functions are known
*This repo is the home of the `fcn_AVAR_` functions, and three other repos seem to hold copies. A request to RepoCensus was written at 11:35 PM.*
- **Status:** Blocked
- **Goal:** G1
- **What:** Waiting on RepoCensus: REQ_AllanVarianceClassLibrary_W006.
- **Why:** No name, input or output may change before the callers are listed (D004).
- **How:** The receipt arrives in this repo's requests mailbox; the start-up hook shows it.
- **Then:** Claude writes the list of dependents into CLAUDE.md and starts W002.
- **Next by:** RepoCensus
- **Next:** Take the request.
- **Sean's part:** Unattended
- **Duration:** Claude 5 min
- **Can start:** when the receipt arrives
- **Waits on:** RepoCensus
- **As of:** 2026-12-24 23:35
- **ID:** W006

### #4 The degrees-of-freedom formulas are checked against a published source
*In this repo's `fcn_AVAR_empiricalDOFofAVARofNoise`, the flicker formula at interval 1 already has the square that MAFilter's copy seems to lack. Simulations support the white-noise and random-walk formulas, and the flicker value lies between those two, as it should. The printed formula was not read.*
- **Status:** Now
- **Goal:** G1
- **What:** Compare lines 108 to 130 with the table in NIST Special Publication 1065 (W. J. Riley, Handbook of Frequency Stability Analysis), section 5.4, around page 38.
- **Why:** The simulations have a tolerance of 20 %, and the flicker check only gives a range; a small error in a constant would pass.
- **How:** The PDF is at nvlpubs.nist.gov; Claude's web tool could not read its text. Check also whether N there counts phase points, which are one more than the data points used here.
- **Then:** Claude notes the page in the function's header, or fixes the constant.
- **Next by:** Sean
- **Next:** Send a picture or the text of that table.
- **Sean's part:** Light: about 5 min.
- **Duration:** Claude 5 min, Sean 5 min
- **Can start:** now
- **As of:** 2026-12-24 23:35
- **ID:** W007

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- **Q004** When data is trimmed to 2^p+1 points, what should `fcn_AVAR_favar` and three related functions do with the caller's interval list? (A) Keep the caller's intervals and return NaN for any that no longer fit: the output always has the length the caller asked for. (B) Keep the present behavior, and say in the warning and the header that the list is replaced. (C) Stop with an error when the data length is not 2^p+1. Any change waits for the list of callers (W006).
- **Q005** May Claude install DebugTools in AllanVarianceClassLibrary by running `script_demo_AVAR.m` in a separate hidden MATLAB? It downloads the newest release zip from github.com/ivsg-psu/Errata_Tutorials_DebugTools (size not known beforehand) into the git-ignored `Utilities/` folder and updates the tracked installer file. (A) Yes: Claude then runs all examples and finishes W004. (B) No: Sean runs the demo, then tells Claude. (C) Not now: the batch is merged with the examples untested.

### Tests to run
*T-step ranges and the design file they are in.*
- none

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- **B004 Trimming replaces the caller's interval list** (found by Claude's test, 2026-12-24). Symptom: 8 values for 3 intervals. Expected: 3 values, or a clear message. Repro: `fcn_AVAR_favar(randn(1000,1),[1;2;4])`. Status: confirmed; the fix waits as W002.

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- none

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*
- **B001 Wrong values for lists that start above 2 (W001).** Cause: each step averaged pairs of the previous means, but the first step assumed means of half the first interval. Measured before the fix, against the standard algorithm: starts at 1 and 2 right to rounding error; starts at 4, 8 and 16 off by up to 1.07, 3.07 and 8.97 times the right value. Fix: `fcn_AVAR_favar.m`, `fcn_AVAR_favarI.m`, averaging doubles up from 1. Guard: BUG cases in their test scripts.
- **B002 The dynamic functions stopped at the second call for lists that do not start at 1.** Cause: the means at interval 1 were set only when 1 was in the list. Fix: `fcn_AVAR_dFavar.m`, `fcn_AVAR_dFavarI.m`. Guard: BUG cases in their new test scripts.
- **B003 "Assertion failed" instead of the clear message (W003).** Cause: callers compared the checker's text with older wording. Fix: the expected text in five functions. Guard: BUG cases in the tests of the checker, `fcn_AVAR_favar` and `fcn_AVAR_dFavar`; the other three were checked once, by a scratch script.
- **The tests can fail:** nine functions were broken on purpose in copies outside the repo; the test of each one failed. The other functions' tests were not tried this way.

## Finished (newest first)
- 2026-12-24 W005 README corrected: install text, a description from another library, a misplaced output block, three missing sections, the toolbox.
- 2026-12-24 W003 Wrong inputs give the checker's message in five functions (B003).
- 2026-12-24 W001 The fast and dynamic AVAR functions are right for lists that start at any power of 2 (B001, B002).
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
