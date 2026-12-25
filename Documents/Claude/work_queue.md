# Work queue: AllanVarianceClassLibrary   (updated 2026-12-24)
Next IDs: Q004 · S001 · W006 · D002 · T001 · B001 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms.*
- **G1 (draft) The library's functions give correct Allan variance results, or a clear error, for every input they accept.** Done when: each function has a test that checks numbers, and all tests pass.
- **G2 (draft) A new user can install and run the library from the README alone.** Done when: every README statement matches the code.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **AVAR**: Allan variance, a measure of how noise depends on averaging time.
- **FAVAR**: the fast, recursive way this library computes AVAR (`fcn_AVAR_favar`; `fcn_AVAR_favarI` for irregularly sampled data).
- **DAVAR**: dynamic AVAR, updated as a window slides over the data (`fcn_AVAR_dFavar`, `fcn_AVAR_dFavarI`).
- **DebugTools**: the IVSG library this one installs and uses for input checks.
- **The checker**: `fcn_AVAR_checkInputsToFunctions`, which tests inputs and gives the error messages.

## Priorities
*As of: 2026-12-24 23:19*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*
*All five come from reading the code during setup; nothing was run. The order is Claude's proposal.*

### #1 The fast AVAR functions never return wrong numbers for an accepted interval list
*The functions build each interval from the one before it. A list that starts at 4 or higher passes the input check, but the first averages are then built from the raw data as if they were averages of 2 or more. This is suspected from reading.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Find out whether `fcn_AVAR_favar` and `fcn_AVAR_favarI` are wrong for lists starting above 2, and fix or refuse such lists.
- **Why:** The result would be a wrong number with no error or warning.
- **How:** One small test: 1025 points of white noise, intervals `[4;8;16]`, compare `fcn_AVAR_favar` with `fcn_AVAR_avar`. Equal within rounding: close this card. Different: it becomes a bug. Code: `Functions/fcn_AVAR_favar.m:132-136`, `Functions/fcn_AVAR_favarI.m:149-161`; the check that lets it through: `Functions/fcn_AVAR_checkInputsToFunctions.m:257-264`.
- **Then:** Claude proposes the fix; Sean reviews it.
- **Next by:** Sean
- **Next:** Give the first goal for this repo (Q003); then Claude runs the small test.
- **Sean's part:** Light: say go, review the fix.
- **Duration:** Claude 5 min, Sean 5 min
- **Can start:** when Sean gives the first goal
- **Waits on:** Q003
- **As of:** 2026-12-24 23:19
- **ID:** W001

### #2 The caller's interval list is never replaced without the caller knowing
*When the data length is not a power of 2 plus 1, four functions trim the data and also replace the caller's interval list with their own. The returned values can then be a different number than the caller asked for.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Decide what should happen to the interval list when data is trimmed, and make the code and headers say so.
- **Why:** A caller who plots the result against their own list gets a size error or mismatched points; only a warning about trimmed data is shown.
- **How:** Small test: 1000 points and intervals `[1;2;4]` returns 8 values instead of 3 (expected from reading). Code: `Functions/fcn_AVAR_favar.m:102-107`, `fcn_AVAR_favarI.m:115-121`, `fcn_AVAR_avarEmpiricalConfidenceCurves.m:129-134`, and line 138 of `fcn_AVAR_avarNumericalConfidenceCurves.m`.
- **Then:** Sean picks the behavior; Claude changes the four functions.
- **Next by:** Sean
- **Next:** Give the first goal for this repo (Q003).
- **Sean's part:** Light: choose the behavior.
- **Duration:** Claude 5 min, Sean 5 min
- **Can start:** when Sean gives the first goal
- **Waits on:** Q003
- **As of:** 2026-12-24 23:19
- **ID:** W002

### #3 A wrong input gives the checker's own clear message
*Callers compare the checker's message word for word before printing it. In five functions the expected text no longer matches the checker, so a wrong input would stop with "Assertion failed" instead.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Make the expected messages match the checker, or stop comparing them.
- **Why:** The user is not told what was wrong with the input.
- **How:** Two mismatches. The checker says "N >= 3" (line 220) where `fcn_AVAR_favar.m:78`, `fcn_AVAR_favarI.m:83`, `fcn_AVAR_avarEmpiricalConfidenceCurves.m:95` and `fcn_AVAR_avarNumericalConfidenceCurves.m:99` expect "N >= 5". It says "p >= 0" (line 262) where `fcn_AVAR_dFavar.m:88`, `fcn_AVAR_avarEmpiricalConfidenceCurves.m:103` and `fcn_AVAR_avarNumericalConfidenceCurves.m:107` expect "p >= 1". Small test: `fcn_AVAR_favar([1 2;3 4;5 6],1)`.
- **Then:** Claude fixes the text; Sean reviews.
- **Next by:** Sean
- **Next:** Give the first goal for this repo (Q003).
- **Sean's part:** Light: review.
- **Duration:** Claude 5 min, Sean 5 min
- **Can start:** when Sean gives the first goal
- **Waits on:** Q003
- **As of:** 2026-12-24 23:19
- **ID:** W003

### #4 The tests can fail when a result is wrong
*The 26 test scripts and 2 compare scripts draw figures or print values, but none checks a number. There is no script that runs them all.*
- **Status:** Waiting
- **Goal:** G1
- **What:** Add number checks, the missing tests and one runner script.
- **Why:** A wrong result passes unless a person notices it in a figure.
- **How:** Eight functions have no test script of their own: `checkInputsToFunctions`, `dFavar`, `dFavarI`, `empiricalDOFofAVARofNoise`, `irregular2regularWeightedData`, `numericalDOFofAVARofNoise`, `plotCompareAvar`, `plotCompareDAVAR`. Some examples pass a wrong input on purpose; `script_test_fcn_AVAR_avar.m:97` probably stops there, so line 106 never runs (DebugTools' check was not read).
- **Then:** Sean reviews the test plan before any script changes.
- **Next by:** Sean
- **Next:** Give the first goal for this repo (Q003).
- **Sean's part:** Light: approve the test plan.
- **Duration:** Claude 30 min, Sean 15 min
- **Can start:** when Sean gives the first goal
- **Waits on:** Q003
- **As of:** 2026-12-24 23:19
- **ID:** W004

### #5 The README matches the code
*Five README statements do not match the repo. Nothing in the README was changed.*
- **Status:** Waiting
- **Goal:** G2
- **What:** Correct the lines listed under How.
- **Why:** A new user follows the README first.
- **How:** Line 110 says the install happens only the first time, but the demo clears its flags and repeats the installer's checks at every run (`script_demo_AVAR.m:9, 25-28`). Line 124 describes "point and patch association", another library. Lines 225-228 show the output of the white-noise characterization under `fcn_AVAR_avarWhiteNoise`, whose own figure `Images/fcn_AVAR_avarWhiteNoise.png` is unused. Lines 25, 69 and 73 link to sections that do not exist. The Statistics and Machine Learning Toolbox is needed (`normrnd`, `icdf`) and not named.
- **Then:** Claude edits the lines on a branch; Sean merges.
- **Next by:** Sean
- **Next:** Give the first goal for this repo (Q003).
- **Sean's part:** Light: review.
- **Duration:** Claude 5 min, Sean 5 min
- **Can start:** when Sean gives the first goal
- **Waits on:** Q003
- **As of:** 2026-12-24 23:19
- **ID:** W005

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- **Q001** May the 81 MB slide file `Documents/AVAR_Class_Library.pptx`, already in git and over the 20 MB limit, stay in the AllanVarianceClassLibrary repo? (A) Yes, as an approved exception: Claude records it in `Documents/Claude/style_exceptions.md`. (B) Move it to the git-ignored `LargeData/` folder: new versions stay out of git, the old one stays in the history, and the README line that points to it changes.
- **Q002** How do the six other repos in the AllanVariance folder relate to AllanVarianceClassLibrary? The README (lines 444-452) lists seven planned topics that look like theirs; no code here calls them. (A) They use this library's functions: Claude lists them in `CLAUDE.md` as dependents to check before any function changes. (B) They are separate studies with their own copies: Claude notes that only. (C) Mixed: Sean names which ones use it. Also welcome: who uses this library outside IVSG.
- **Q003** What is the first goal for AllanVarianceClassLibrary? (A) Correct results: test and fix the suspected errors in the fast AVAR functions first (W001 to W003), then the tests (W004). (B) The README first (W005). (C) Another goal, in Sean's words. The answer also confirms or replaces the draft goals G1 (correct results) and G2 (a README that matches the code).

### Tests to run
*T-step ranges and the design file they are in.*
- 

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- 

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- 

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*

## Finished (newest first)
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
