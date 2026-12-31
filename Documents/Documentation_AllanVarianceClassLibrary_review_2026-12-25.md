# Review: the night of 2026-12-25

*Work done unattended by Claude on branch `claude/2026-12-25-avar-template`, for Sean to review before the merge.*

## Review now

1. The four draft demos (section 1): T001 below.
2. One change beyond what was agreed (section 2, item 3): an interval too long for the data gives NaN in every function.
3. Then the merge, and a release: the sibling repos have only AVAR_2026_12_25, without the fixes of section 2.

## 1. The draft demos

`script_demo_AVAR` now opens a menu of four demos. Each has an explanation file.

**1. Find the noise in a measured signal** ([explanation](Documentation_AVAR_DemoExplanation_characterizeNoise.md)). The old main demo's analysis, with the same results: white noise 2.499656e-03, random walk 2.266205e-02.

![Allan variance of the measured and the new signal](../Images/DemoExplanation_characterizeNoise_lastPanel.png)

**2. The fast algorithm gives the same answer, sooner** ([explanation](Documentation_AVAR_DemoExplanation_compareFastAndStandard.md)).

![Time to compute against signal length for both algorithms](../Images/DemoExplanation_compareFastAndStandard_lastPanel.png)

**3. Samples taken at uneven times** ([explanation](Documentation_AVAR_DemoExplanation_irregularSamples.md)).

![Allan variance of an unevenly sampled random walk, two ways](../Images/DemoExplanation_irregularSamples_lastPanel.png)

**4. Watch the noise change** ([explanation](Documentation_AVAR_DemoExplanation_noiseChange.md)). Panel 3 is an animation.

![A signal whose noise grows, and its dynamic Allan variance](../Images/DemoExplanation_noiseChange_lastPanel.png)

## 2. What changed in the functions

No function name or input changed. Outputs change only in the cases below; each has a test that failed before the fix.

| | Case | Before | Now |
|---|---|---|---|
| 1 | Data length is not 2^p+1, in `favar`, `favarI` and the two confidence-curve functions | The caller's interval list was replaced: 8 values for 3 intervals | The caller's list is kept (Sean, D005) |
| 2 | Correlation times that do not increase, such as [2;1] | Accepted | Refused, as the message always said (FIRandIIRfilters' request) |
| 3 | An interval so long that no two fit in the data, in `avar`, `favar`, `favarI` and what uses them | 0, with no message | NaN |
| 4 | The same in `dFavar` and `dFavarI` | Stopped at the second call | NaN |

RepoCensus' list was read first: every caller it found uses its own repo's copy, so nothing outside changes until a repo takes the next release.

## 3. What was checked

- **Tests:** 37 of 37 test scripts run to their end, examples included, with DebugTools_2026_12_24.
- **Dynamic against full calculation:** regular data, 32769 windows: largest relative difference 2.3e-14. Irregular data, 16385 windows: 1.5e-14 at 13 of 14 intervals; 3e-06 at the longest, where the value itself falls to 1.5e-08 of its usual size.
- **The main demo:** installs, sets the path and runs all four demos from its menu, hidden. The buttons and the pace were not seen by a person.
- **README figures:** all 22 were redrawn in a scratch folder and compared by eye.
  - 18 show the same curves as their scripts. Two of these (random walk, rate ramp) were compared with a sister figure of the same script, so only the shape was checked.
  - `fcn_AVAR_avar.png` and `fcn_AVAR_favar.png` show white noise plus a random walk, which no test script draws. Redrawn from the scripts' coefficients, they agree.
  - `fcn_AVAR_avarI.png` and `fcn_AVAR_favarI.png` agree with each other, but not with the scripts' coefficients: they fit a random walk of about 0.05 (an estimate) instead of 0.025. Their captions give no coefficient, so nothing is wrong, but they cannot be reproduced (W014).
- **README number:** "Estimated noise coefficient is 2.402428e-03" comes out the same.

**Not checked:** other MATLAB releases than R2025b; the printed source of the degrees-of-freedom formulas (W007); the slides, which were not opened.

## Tests for the user

**T001. The draft demos.** Setup: run `script_demo_AVAR` from the repo folder.
- Is the pace right, and are the words clear to a student?
- Is the order of the four right, and is one missing?

## Open questions

None.

## Change log

- 2026-12-25 01:23, Claude: first version.
- 2026-12-30, Claude: the four demos and their pictures follow template v1.11: solid lines only, axis labels as "Time [s]", a unit on every measured number. The results are the same.
