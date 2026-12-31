# Demo: find the noise in a measured signal, and make more of it

*DRAFT, not yet seen by Sean. Script `DemoScripts/script_demo_AVAR_characterizeNoise.m`; it shows `fcn_AVAR_favar`, `fcn_AVAR_characterizeWhiteNoise`, `fcn_AVAR_characterizeRateRandomWalk` and the synthesis functions. Menu option 1 of `script_demo_AVAR`. The analysis is the one the main demo ran before template v1.10, by Satya Prasad.*

The unit of the sample data is not recorded, so the demo writes it as "unit".

## How to run it

After `script_demo_AVAR` has run once (it sets the path), type:
```
script_demo_AVAR_characterizeNoise
```
To open it at panel 4:
```
demoStartPanel = 4; script_demo_AVAR_characterizeNoise
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 7 | The goal: how much white noise, how much random walk? | Empty axes: signal against time |
| 2 of 7 | The measured signal, 32769 samples at 20 per second | The fuzz is white noise; the slow wander is a random walk |
| 3 of 7 | Its Allan variance | It falls, then rises: one side for each noise |
| 4 of 7 | The Allan variance of each noise alone | White noise 0.0025 unit^2 s; random walk 0.0227 unit/sqrt(s) |
| 5 of 7 | The two added together | The sum follows the measured curve |
| 6 of 7 | A new signal with the same two coefficients | Same fuzz, a different wander |
| 7 of 7 | The Allan variance of both signals | They differ most at long times |

## The idea

Average a signal over stretches of a chosen length, and look at how much the average changes from one stretch to the next: half the mean square of that change is the Allan variance. Averaging removes white noise, so its Allan variance falls as 1/time. A random walk drifts further the longer one waits, so its Allan variance rises in proportion to time. Fitting those two lines gives the two coefficients.

```
allanVariance         = fcn_AVAR_favar(measuredSignal(1:2^p+1), listOfIntervals);
whiteNoisePSD         = fcn_AVAR_characterizeWhiteNoise(allanVariance, listOfTimes);
randomWalkCoefficient = fcn_AVAR_characterizeRateRandomWalk(allanVariance, listOfTimes);
```

The function for this random walk is the one named *Rate*RandomWalk: `fcn_AVAR_characterizeRandomWalk` expects the Allan variance of the *rate* of a random walk, which falls as 1/time.

## The last panel

![The last panel of the demo: the Allan variance of the measured signal and of the new signal, nearly the same up to 100 s](../Images/DemoExplanation_characterizeNoise_lastPanel.png)

## Try this

- Change `rng(1)` to `rng(2)`: another new signal, with another wander and nearly the same Allan variance.

## Where it is tested

`script_test_fcn_AVAR_favar`, `script_test_fcn_AVAR_characterizeWhiteNoise`, `script_test_fcn_AVAR_characterizeRateRandomWalk`.
