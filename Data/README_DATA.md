# README_DATA.md
Last update: 2026-12-25 by S. Brennan (drafted with Claude)

IVSG template: README_DATA v1.0 (2026-11-29)

## Description

* **sample_data.mat**: a structure `sample_data` with two fields, `time` [s] and `noise`: 32769 samples, 20 per second. The unit of `noise` and the origin of the data (measured or synthesized) are not recorded; waiting on Sean.

## Getting Started

* See how the data is used: DemoScripts/script_demo_AVAR_characterizeNoise.m, run from the menu of script_demo_AVAR.m.

### Dependencies

* Only that demo uses this data.
* MATLAB; nothing else is needed to open it.

### Confirming the data

* Run the demo: panel 4 must give a white noise of 0.0025 unit^2 s and a random walk of 0.0227 unit/sqrt(s).

## Not in git

* `answersSoFar_AVAR_demo.mat`: the demo menu's memory of which demos were shown on this computer. Safe to delete.
