# Demo: Allan variance of samples taken at uneven times

*DRAFT, not yet seen by Sean. Script `DemoScripts/script_demo_AVAR_irregularSamples.m`; it shows `fcn_AVAR_irregular2regularWeightedData` and `fcn_AVAR_favarI`, checked against `fcn_AVAR_avarI`. Menu option 3 of `script_demo_AVAR`.*

The signal is in volts, the example's own choice; the functions take any unit.

## How to run it

After `script_demo_AVAR` has run once (it sets the path), type:
```
script_demo_AVAR_irregularSamples
```
To open it at panel 3:
```
demoStartPanel = 3; script_demo_AVAR_irregularSamples
```

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal: samples that come at uneven times | Empty axes |
| 2 of 6 | A random walk, sampled at random moments | Gaps, and samples close together |
| 3 of 6 | Time cut into equal steps, with the count in each | Grey steps are empty |
| 4 of 6 | The mean of the samples in each step | An empty step has no mean, and weight 0 |
| 5 of 6 | The Allan variance, computed both ways | Every cross sits in its circle |
| 6 of 6 | The summary | The curve rises, as a random walk's must |

## The idea

The fast algorithm needs even time steps. So each step gets the mean of the samples that fell in it, and their number as its weight. Averages are then weighted averages, and a step with no samples counts for nothing.

```
[stepMeans, stepWeights] = fcn_AVAR_irregular2regularWeightedData(sampleValues, ...
    sampleTimes, timeStep, 0, lastTime);
fastAvar = fcn_AVAR_favarI(stepMeans, stepWeights, listOfIntervals);
```

## The last panel

![The last panel of the demo: the Allan variance of an unevenly sampled random walk, the same from the standard and the fast algorithm](../Images/DemoExplanation_irregularSamples_lastPanel.png)

## Try this

- Change `secondsShown` to 2: more steps in panels 2 to 4.

## Where it is tested

`script_test_fcn_AVAR_irregular2regularWeightedData`, `script_test_fcn_AVAR_favarI`.
