# Demo: watch the noise change, with dynamic Allan variance

*DRAFT, not yet seen by Sean. Script `DemoScripts/script_demo_AVAR_noiseChange.m`; it shows `fcn_AVAR_dFavar`. Menu option 4 of `script_demo_AVAR`.*

The signal is in volts, the example's own choice; the functions take any unit.

## How to run it

After `script_demo_AVAR` has run once (it sets the path), type:
```
script_demo_AVAR_noiseChange
```
To open it at the animation, panel 3:
```
demoStartPanel = 3; script_demo_AVAR_noiseChange
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 5 | The goal: notice when a sensor gets noisier | Empty axes |
| 2 of 5 | White noise whose power grows 4 times at 150 s | The black line marks the change |
| 3 of 5 (56 steps) | A window sliding along the signal, its Allan variance below | An animation; the blue tick on the progress bar is the noise change |
| 4 of 5 | The whole curve | It is halfway between the two levels about 7 s after the change |
| 5 of 5 | The summary | The updates still match a full calculation |

## The idea

When the window moves on by one sample, only its two ends change. So the Allan variance is updated by adding what enters and taking away what leaves, instead of computing it all again.

```
clear fcn_AVAR_dFavar                                           % forget any earlier signal
avarNow = fcn_AVAR_dFavar(firstWindow, listOfIntervals);        % 2^p+1 samples
avarNow = fcn_AVAR_dFavar([leavingSample; nextWindow], listOfIntervals); % then 2^p+2
```

The function remembers its last result between calls, so `clear fcn_AVAR_dFavar` before each new signal.

## The last panel

![The last panel of the demo: above, a signal whose noise grows at 150 s; below, its dynamic Allan variance climbing from one true value to the other](../Images/DemoExplanation_noiseChange_lastPanel.png)

## Try this

- Change `windowLength` to `2^7+1`: the change is seen sooner, and the curve is rougher.
- Change `whiteNoisePSDs` to `[0.0025 0.003]`: is so small a change still visible?

## Where it is tested

`script_test_fcn_AVAR_dFavar` compares it with the standard algorithm on every kind of interval list.
