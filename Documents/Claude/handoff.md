# Handoff — 2027-01-01 03:22 ET
Was doing: REQ_0_AllanVarianceRoot_W009. Item 2 (W019): the two script_compare files moved to ComparisonScripts/, on the path, README corrected. Item 1 (W020): three functions from MAFilter; not started, the files are not here.
Files touched (uncommitted): none after the last commit on claude/2026-12-25-release-notes (see git log)
Running now: nothing
Next step: when fcn_AVAR_mseMA, fcn_AVAR_RDeltaRandomWalk, fcn_AVAR_RDeltaWhiteNoise and their three test scripts are in the requests folder AllanVarianceClassLibrary: keep the originals in scratch, give them the layout of template v1.11 (names, inputs, outputs and numbers unchanged), use the checker's 'non negative integer' for the lag (a wrong lag stops with an error), keep all number checks, compare old and new with the same inputs, then the receipt's Done line.
Open questions: Q010 (three places in CLAUDE.md that still name the old folder of the comparison scripts)
Waiting on the user: Q010, T001 (the four draft demos), W019 (the three script names, asked by the coordinating agent), and what Data/sample_data.mat holds
Gotchas found this session: this session may not read MAFilter. Do not rename script_test_AVAR_runAllTests.m yet. No release and no merge request until the coordinating agent says so; at the release the notes of script_demo_AVAR.m (entry 2026_12_30) move to README.md, "Release notes". The template check prints more than a tool result shows: run it in the background and read its output file to the RESULT line. MAFilter's receipt (its W013) gets its Done line with the release.
Commit message ready: none pending after the commit
Context not carried over: the slide file was not opened; the printed NIST formulas were not read (W007).
