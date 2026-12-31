# Demo: the fast algorithm gives the same answer, sooner

*DRAFT, not yet seen by Sean. Script `DemoScripts/script_demo_AVAR_compareFastAndStandard.m`; it compares `fcn_AVAR_favar` with `fcn_AVAR_avar`. Menu option 2 of `script_demo_AVAR`.*

The signal is in volts, the example's own choice; the functions take any unit.

## How to run it

After `script_demo_AVAR` has run once (it sets the path), type:
```
script_demo_AVAR_compareFastAndStandard
```
To open it at panel 4:
```
demoStartPanel = 4; script_demo_AVAR_compareFastAndStandard
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: the Allan variance of a long signal, without a long wait | Empty axes |
| 2 of 6 | A signal of white noise plus a random walk | 8193 samples, 2^13+1 |
| 3 of 6 | The standard algorithm's Allan variance | Circles |
| 4 of 6 | The fast algorithm's, on top | Every cross sits in its circle |
| 5 of 6 | The time each takes, for longer and longer signals | Both scales are logarithmic |
| 6 of 6 | The summary | The times are measured, so they differ from run to run |

## The idea

The standard algorithm averages every stretch of the signal from the start, for every stretch length. The fast one notes that the average of 4 samples is the average of two averages of 2 samples, which are already known. So each longer length costs only one more addition per sample.

```
standardAvar = fcn_AVAR_avar(signalValues, listOfIntervals, -1);
fastAvar     = fcn_AVAR_favar(signalValues, listOfIntervals, -1);
```

That is why the fast one needs intervals that double (1, 2, 4, ...) and 2^p+1 samples. Other lengths are trimmed, with a warning.

The speed-up compares these two MATLAB functions, the standard one written with loops. A standard algorithm written with cumulative sums would narrow the gap; that was not measured.

## The last panel

![The last panel of the demo: the time to compute, in milliseconds, against the samples in the signal; the fast algorithm is hundreds of times faster at 8193 samples](../Images/DemoExplanation_compareFastAndStandard_lastPanel.png)

## Try this

- Change `listOfPowers` to `8:14`: twice as many samples, and a longer wait for the standard algorithm.

## Where it is tested

`script_test_fcn_AVAR_favar` compares the two on lists that start at 1, 2, 4, 8 and 16.
