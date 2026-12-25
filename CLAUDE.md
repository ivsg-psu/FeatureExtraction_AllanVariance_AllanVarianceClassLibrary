# AllanVarianceClassLibrary   (project code AVARC)
<!-- Kit v0.9 (DRAFT), roles per KIT-D029. Made from Claude_BrennanStarterKit profiles: core, matlab on 2026-12-24. Fill in every <...>; delete sections that don't apply. Keep under ~100 lines: this file loads in every session in this repo. -->

**Owner: Sean Brennan (sbrennan@psu.edu)**   <!-- The repo owner (KIT-D029): reviews and merges into main (in branch mode Claude makes its own claude/ branches, KIT-D053; in owner-commits mode the owner makes them), approves exceptions, deletions and copies between repos. Skills say "the repo owner" and mean this person. -->

**Session marker: 📉 AllanVarianceClassLibrary**   <!-- One icon per project, from the list in the kit README; no two projects share one (KIT-D022). Every message starts with it, then the time. A second session on this project at the same time adds its role: 📉 AllanVarianceClassLibrary·UI. -->

**This file and `Documents/Claude/` are this project's rules and record.** Nothing else holds project rules (no copies in a Claude app project, no stray how-we-work files). If another document disagrees with this one, say so to the user.

## Never open   <!-- KIT-D042. Files and folders Claude must never read, search, copy or check, even when asked indirectly. Each line here ALSO gets deny rules in .claude/settings.json, so Claude Code enforces it: "Read(/<path>)", "Edit(/<path>)" and "Bash(*<distinctive part of the name>*)" (a single leading / means "from the repo root"; use /<folder>/** for a whole folder). Never "//C:/...": with the colon it matches nothing (sandbox test 2026-12-07). The Read rule stops Claude's file tools and cat; only the Bash rule stops Windows type and Get-Content; the rule in the global CLAUDE.md covers everything else (scripts, MATLAB, wildcard names). Delete this section only if the repo has no such files. -->
- (none: Sean Brennan, 2026-12-24)

## Git
- GitHub: ivsg-psu/FeatureExtraction_AllanVariance_AllanVarianceClassLibrary
- **Git mode: branch mode**   <!-- "branch mode" (default: Claude commits and pushes only claude/… branches; the repo owner merges into main) or "owner commits" (opt-out: Claude never commits). The two modes differ in .claude/settings.json. To switch modes, the repo owner runs the kit's update_repo_kit.ps1 -GitMode branch (or owner): it changes this line and the settings together, keeping the repo's own rules. Details: skill git-workflow. -->
- File sizes: under 20 MB may be committed; over 20 MB goes to `LargeData/` (never committed) unless the repo owner approves an exception, recorded in `Documents/Claude/style_exceptions.md` (KIT-D030). (GitHub warns at 50 MB and refuses 100 MB.) No `LargeData/` folder yet. Already committed over the limit: `Documents/AVAR_Class_Library.pptx`, 81 MB, an approved exception (D003).

## Purpose
A MATLAB library for Allan variance (AVAR), a measure of how a signal's noise depends on averaging time. It estimates AVAR of regularly and irregularly sampled data (standard and fast, FAVAR, algorithms) and dynamic AVAR (DAVAR), finds noise coefficients from AVAR, predicts AVAR from those coefficients, synthesizes noise, and gives AVAR confidence bounds. (from README.md)
- State: alpha, "still in development" (from README.md, "Major release versions"). Who uses it beyond IVSG: waiting on Sean.

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (the kit's start-up hook, installed on each computer, shows Claude the top of the handoff and the open work at session start).
- Paths on this computer (where this repo is, Claude's work folder `Project_AllanVarianceClassLibrary`, git, MATLAB version): `CLAUDE.local.md`, one per computer, not committed. If it is missing, ask the user and create it from the kit's template.
- Design and reference docs: `Documents/Documentation_AllanVarianceClassLibrary_<topic>.md`.
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands
- Demo: run `script_demo_AVAR.m` from the repo root (it uses `pwd` and `cd('Installer')`); the first steps need the internet. It installs into `Utilities/` and changes files: see Gotchas. (from script_demo_AVAR.m:14-48)
- Full test suite: `Functions/script_test_AVAR_runAllTests.m`. As it stands it runs the number checks of all 34 test scripts in seconds, without DebugTools; `flagRunExamples = true` also runs the older scripts' examples, which need DebugTools and take about 2.5 minutes (measured 2026-12-24). The two `Functions/script_compare_*.m` are run by hand, under a minute each.
- Rebuild or batch command: none. (from `git ls-files`)
- Needs MATLAB R2020b or newer (from README.md:102) and the Statistics and Machine Learning Toolbox (`normrnd`, from fcn_AVAR_synthesizeWhiteNoise.m:108; `icdf`, from fcn_AVAR_avarEmpiricalConfidenceCurves.m:155).

## Layout (only what differs from the profile's standard)
- `Functions/`: all `fcn_AVAR_*` functions, their test scripts, and two scripts that compare the dynamic functions with repeated FAVAR runs. (from `git ls-files`)
- `Datafiles/`: `sample_data.mat`, the demo's input, with fields `time` and `noise`. (from script_demo_AVAR.m:73-76)
- `Images/`: the README's figures. (from README.md)
- `Installer/`: DebugTools' installer, a copy that updates itself. (from fcn_DebugTools_autoInstallRepos.m, at "copyfile")
- `Documents/`: the slides explaining how to use the code (from README.md:454), and the Claude records.
- `Utilities/`: git-ignored, made by the demo (from .gitignore:38); on this computer since 2026-12-24.

## Single sources ("one list in one place")
- Allowed input types and their error messages: `Functions/fcn_AVAR_checkInputsToFunctions.m`. Callers repeat the message text and compare it word for word, so a changed message means changing every caller. (from fcn_AVAR_favar.m:73-89)
- Dependencies to install: the `dependencyURLs` list in `script_demo_AVAR.m`. (from script_demo_AVAR.m:17-22)
- Noise-type names (`wn`, `rw`, `fn`, `rrw`, `qn`): no single home; `fcn_AVAR_numericalDOFofAVARofNoise.m:115-136` has five, `fcn_AVAR_empiricalDOFofAVARofNoise.m:108-122` only the first three.   <!-- Other files point to the list instead of copying it (example: "what never goes to the student repo: README.md, 'What stays in this repo'"). -->

## Conventions for this repo
- Units: time in s, frequency in Hz, the signal in a generic `[unit]`; white noise PSD `[unit^2 s]`, random walk `[unit/sqrt(s)]`, flicker `[unit/s]`, rate random walk `[unit/s^(3/2)]`, rate ramp `[unit/s^2]`. (from script_test_fcn_AVAR_avar.m:39-73) No spatial axes. The unit of `sample_data.noise`: UNCONFIRMED (the demo labels it "[Unit]").
- Correlation **interval** = a number of samples; correlation **time** = interval / sampling frequency, in s. (from script_demo_AVAR.m:87)
- FAVAR data has 2^p+1 points; DAVAR data after the first call has 2^p+2; intervals are consecutive powers of 2. (from fcn_AVAR_checkInputsToFunctions.m:38-54, 256-264)
- The optional last input is a figure number; `-1` skips checks and plots. (from fcn_AVAR_favar.m:31-50)
- Environment variables `MATLABFLAG_AVAR_FLAG_CHECK_INPUTS` and `MATLABFLAG_AVAR_FLAG_DO_DEBUG` switch checks and debug printing; they are read only when both are set. (from fcn_AVAR_favar.m:44-49)

## Related repos
- Change requests to any repo go to the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<that repo>\`, never into that repo (skill `change-requests`, KIT-D052).   <!-- kit line: update_repo_kit.ps1 keeps it current -->
- Errata_Tutorials_DebugTools: installed into `Utilities/` by the demo; gives the installer, the path set-up and `fcn_DebugTools_checkInputsToFunctions`. (from script_demo_AVAR.m:21, 45)
- **This repo is the home of the shared `fcn_AVAR_` functions** (D004). Fixes are made and tested here, then released; the other repos follow. No function name, input or output changes until RepoCensus has listed the callers (W006).
- Dependents: FAVAR, MAFilter and FIRandIIRfilters seem to hold copies of these functions (from the Kit, not compared). No code here calls the other repos in the AllanVariance folder.

## Glossary
- AVAR: Allan variance. FAVAR: the fast, recursive way to compute it. A final `I` in a name (`avarI`, `favarI`, `dFavarI`): for irregularly sampled data. (from README.md:142-175)
- DAVAR: dynamic AVAR, updated as a window of data slides by one sample. (from fcn_AVAR_dFavarI.m:112-181)
- Weights: how many irregular samples fell in each regular time step. (from fcn_AVAR_irregular2regularWeightedData.m:133-148)
- DOF: degrees of freedom of the AVAR estimate, used for its confidence bounds; "numerical" from simulations, "empirical" from formulas. (from README.md:363-374)
- `characterizeRandomWalk` expects the AVAR of the *rate* of a random walk (slope 1/time). For the AVAR of a random walk itself (slope proportional to time) the demo uses `characterizeRateRandomWalk`, and that is consistent with `avarRandomWalk`. (from fcn_AVAR_characterizeRandomWalk.m:16, 102; fcn_AVAR_characterizeRateRandomWalk.m:102; fcn_AVAR_avarRandomWalk.m:102; script_demo_AVAR.m:91)

## Gotchas
- **Running the demo changes files:** the installer asks GitHub for the newest DebugTools, deletes other DebugTools versions from `Utilities/`, and copies the newest installer over the tracked `Installer/fcn_DebugTools_autoInstallRepos.m`. (from fcn_DebugTools_autoInstallRepos.m, at "findLatestGitHubRelease", "Removing deprecated library" and "copyfile"; its line numbers move with every release) This happens on every run, not only the first: `clearvars` and `clear global FLAG_*` remove the "already installed" flags. (from script_demo_AVAR.m:9, 25-28)
- No script or function in `Functions/` saves files. The 26 older test scripts and the compare scripts start with `clear all`, `close all`, `clc`, so they wipe the MATLAB they run in. (from script_test_fcn_AVAR_avar.m:8-10)
- `fcn_AVAR_dFavar` and `fcn_AVAR_dFavarI` remember the last result between calls: run `clear fcn_AVAR_dFavar` (or `...dFavarI`) before a new signal. (from fcn_AVAR_dFavar.m:28, fcn_AVAR_dFavarI.m:30, script_compare_fcn_AVAR_dFavar_with_fcn_AVAR_favar.m:60)
- Versions before 2026-12-24 of `fcn_AVAR_favar` and `fcn_AVAR_favarI` give wrong values, with no error, for an interval list that starts at 4 or higher; copies in other repos may still do so. B001
- Data that is not 2^p+1 long is trimmed and the caller's interval list is replaced, with only a warning about the data: 1000 points and `[1;2;4]` return 8 values. (measured 2026-12-24) W002, B004
- The check for "correlation time" says "increasing" but accepts `[2;1]`. (from fcn_AVAR_checkInputsToFunctions.m:171-177) W009
- DebugTools (from release 2026_12_23c or earlier on) prints a warning for the type texts this library passes to it (`1column_of_strictlypositive_of_numbers`: "a part that ... does not read: '_of'"). The wrong inputs in the tests are still refused. (seen 2026-12-24) W011
