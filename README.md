# FeatureExtraction_AllanVariance_AllanVarianceClassLibrary

***

<!-- TABLE OF CONTENTS -->
<details open="open">
  <summary><h2 style="display: inline-block">Table of Contents</h2></summary>
  <ol>
    <li>
      <a href="#getting-started">Getting Started</a>
      <ul>
        <li><a href="#installation">Installation</a></li>
        <li><a href="#directories">Directories</li>
        <li><a href="#dependencies">Dependencies</li>
      </ul>
    </li>
    <li>
      <a href="#allan-variance">Allan Variance</a>
      <ul>
        <li><a href="#fcn_avar_avar">fcn_AVAR_avar - Estimates AVAR of regularly sampled data using standard algorithm</li>
        <li><a href="#fcn_avar_avari">fcn_AVAR_avarI - Estimates AVAR of irregularly sampled data using standard algorithm</li>
        <li><a href="#fcn_avar_favar">fcn_AVAR_favar - Estimates AVAR of regularly sampled data using fast algorithm</li>
        <li><a href="#fcn_avar_favari">fcn_AVAR_favarI - Estimates AVAR of irregularly sampled data using fast algorithm</li>
        <ul>
          <li><a href="#fcn_avar_irregular2regularweighteddata">fcn_AVAR_irregular2regularWeightedData - Converts irregularly sampled data into weighted regularly sampled data</li>
        </ul>
      </ul>
    </li>
    <li>
      <a href="#noise-characterization">Noise Characterization</a>
      <ul>
        <li><a href="#fcn_avar_characterizewhitenoise">fcn_AVAR_characterizeWhiteNoise - Estimates PSD of white noise</li>
        <li><a href="#fcn_avar_characterizerandomwalk">fcn_AVAR_characterizeRandomWalk - Estimates noise coefficient of random walk</li>
        <li><a href="#fcn_avar_characterizeraterandomwalk">fcn_AVAR_characterizeRateRandomWalk - Estimates noise coefficient of rate random walk</li>
        <li><a href="#fcn_avar_characterizeflicker">fcn_AVAR_characterizeFlicker - Estimates noise coefficient of flicker noise</li>
        <li><a href="#fcn_avar_characterizequantization">fcn_AVAR_characterizeQuantization - Estimates noise coefficient of quantization noise</li>
        <li><a href="#fcn_avar_characterizerateramp">fcn_AVAR_characterizeRateRamp - Estimates noise coefficient of rate ramp</li>
      </ul>
    </li>
    <li>
      <a href="#avar-from-noise-coefficients">AVAR from Noise Coefficients</a>
      <ul>
        <li><a href="#fcn_avar_avarwhitenoise">fcn_AVAR_avarWhiteNoise - Estimates AVAR from PSD for white noise</li>
        <li><a href="#fcn_avar_avarrandomwalk">fcn_AVAR_avarRandomWalk - Estimates AVAR from random walk coefficient</li>
        <li><a href="#fcn_avar_avarflickernoise">fcn_AVAR_avarFlickerNoise - Estimates AVAR from flicker noise coefficient</li>
        <li><a href="#fcn_avar_avarquantization">fcn_AVAR_avarQuantization - Estimates AVAR from quantization noise coefficient</li>
        <li><a href="#fcn_avar_avarrateramp">fcn_AVAR_avarRateRamp - Estimates AVAR from rate ramp coefficient</li>
      </ul>
    </li>
    <li>
      <a href="#correlation-and-filter-error-from-noise-coefficients">Correlation and Filter Error from Noise Coefficients</a>
      <ul>
        <li><a href="#fcn_avar_rdeltawhitenoise">fcn_AVAR_RDeltaWhiteNoise - Auto-correlation of the differences between averages, for white noise</li>
        <li><a href="#fcn_avar_rdeltarandomwalk">fcn_AVAR_RDeltaRandomWalk - Auto-correlation of the differences between averages, for random walk</li>
        <li><a href="#fcn_avar_msema">fcn_AVAR_mseMA - Mean squared error of a moving average filter</li>
      </ul>
    </li>
    <li>
      <a href="#noise-synthesis">Noise Synthesis</a>
      <ul>
        <li><a href="#fcn_avar_synthesizewhitenoise">fcn_AVAR_synthesizeWhiteNoise - Synthesizes white noise</li>
        <li><a href="#fcn_avar_synthesizerandomwalk">fcn_AVAR_synthesizeRandomWalk - Synthesizes random walk</li>
        <li><a href="#fcn_avar_synthesizeraterandomwalk">fcn_AVAR_synthesizeRateRandomWalk - Synthesizes rate random walk</li>
        <li><a href="#fcn_avar_synthesizeflicker">fcn_AVAR_synthesizeFlicker - Synthesizes flicker noise</li>
        <li><a href="#fcn_avar_synthesizequantization">fcn_AVAR_synthesizeQuantization - Synthesizes quantization noise</li>
        <li><a href="#fcn_avar_synthesizerateramp">fcn_AVAR_synthesizeRateRamp - Synthesizes rate ramp</li>
        <li><a href="#fcn_avar_synthesizemeanrevertingrw">fcn_AVAR_synthesizeMeanRevertingRW - Synthesizes mean reverting random walk</li>
        <li><a href="#fcn_avar_synthesizeirregularwhitenoise">fcn_AVAR_synthesizeIrregularWhiteNoise - Synthesizes irregularly sampled white noise</li>
        <li><a href="#fcn_avar_synthesizeirregularrandomwalk">fcn_AVAR_synthesizeIrregularRandomWalk - Synthesizes irregularly sampled random walk</li>
      </ul>
    </li>
    <li>
      <a href="#avar-confidence-bounds">AVAR Confidence Bounds</a>
      <ul>
        <li><a href="#fcn_avar_avarnumericalconfidencecurves">fcn_AVAR_avarNumericalConfidenceCurves - Estimates confidence bounds based on simulated degrees of freedom</li>
        <ul>
          <li><a href="#fcn_avar_numericaldofofavarofnoise">fcn_AVAR_numericalDOFofAVARofNoise - Estimates degrees of freedom from simulations</li>
        </ul>
        <li><a href="#fcn_avar_avarempiricalconfidencecurves">fcn_AVAR_avarEmpiricalConfidenceCurves - Estimates confidence bounds based on empirical degrees of freedom</li>
        <ul>
          <li><a href="#fcn_avar_empiricaldofofavarofnoise">fcn_AVAR_empiricalDOFofAVARofNoise - Estimates empirical degrees of freedom</li>
        </ul>
      </ul>
    </li>
    <li>
      <a href="#dynamic-allan-variance">Dynamic Allan Variance</a>
      <ul>
        <li><a href="#fcn_avar_dfavar">fcn_AVAR_dFavar - Estimates DAVAR of regularly sampled data using fast algorithm</li>
        <li><a href="#fcn_avar_dfavari">fcn_AVAR_dFavarI - Estimates DAVAR of irregularly sampled data using fast algorithm</li>
      </ul>
    </li>
    <li><a href="#license">License</a></li>
    <li><a href="#contact">Contact</a></li>
  </ol>
</details>

***

AVAR is a technique developed in 1966 to study the frequency stability of atomic clocks by Allan and Barnes for noise types like white noise phase modulation, flicker noise phase modulation, white noise frequency modulation, and flicker noise frequency modulation at National Bureau of Standards, Boulder, Colorado. The advantage of AVAR over variance is its invariability to data length.

***

<!-- GETTING STARTED -->
## Getting Started

To get a local copy up and running follow these simple steps.

### Installation

1. Make sure to run MATLAB R2021a or higher: the demo functions use Name=Value inputs, which came with that release. The library is tested on R2025b, and the demo says so if it finds another release.

2. Clone the repo

   ```sh
   git clone https://github.com/ivsg-psu/FeatureExtraction_AllanVariance_AllanVarianceClassLibrary
   ```

3. Run the main code in the root of the folder (script_demo_AVAR.m), this will download the required utilities for this code, unzip the zip files into a Utilities folder (.\Utilities), and update the MATLAB path to include the Utility locations. The first run needs an internet connection. Later runs check GitHub for a newer DebugTools release and download it if there is one; offline, the newest release already in the Utilities folder is used. Note: to force a new download, delete the Utilities directory.

4. Confirm it works! If the code works, [script_demo_AVAR.m](https://github.com/ivsg-psu/FeatureExtraction_AllanVariance_AllanVarianceClassLibrary/blob/main/script_demo_AVAR.m) runs without errors and opens a menu of demos in its own window. Click a demo to watch it. The first one demonstrates one of the applications of this repository, i.e., noise analysis --> characterization and synthesis.

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

<!-- STRUCTURE OF THE REPO -->
### Directories

The following are the top level directories within the repository:
<ul>
 <li>/ComparisonScripts folder: Two scripts that compare the dynamic functions (fcn_AVAR_dFavar, fcn_AVAR_dFavarI) with repeated runs of the fast ones (fcn_AVAR_favar, fcn_AVAR_favarI). They are run by hand.</li>
 <li>/Data folder: The sample data used by the first demo, described in README_DATA.md.</li>
 <li>/DemoScripts folder: The demos that the menu of script_demo_AVAR.m runs. Each has an explanation file, Documents/Documentation_AVAR_DemoExplanation_&lt;topic&gt;.md.</li>
 <li>/Documents folder: Descriptions of the functionality and usage of the various MATLAB functions and scripts in the repository.</li>
 <li>/Functions folder: The code of the Allan variance library. All functions as well as test scripts are provided. To run all the tests, run script_test_AVAR_runAllTests.m.</li>
 <li>/Images folder: The images used by this README and the documents.</li>
 <li>/Installer folder: The installer function that the demo script uses to download the dependencies. It is a copy from DebugTools, and updates itself.</li>
 <li>/Utilities folder: Dependencies that are utilized but not implemented in this repository are placed in the Utilities directory. These can be single files but are most often folders containing other cloned repositories.</li>
</ul>

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

### Dependencies

* MATLAB's Statistics and Machine Learning Toolbox - used for confidence bounds (icdf). Releases up to AVAR_2026_12_25b also need it to synthesize noise (normrnd).

* [Errata_Tutorials_DebugTools](https://github.com/ivsg-psu/Errata_Tutorials_DebugTools) - The DebugTools repo is used for the initial automated folder setup, and for input checking and general debugging calls within subfunctions. The repo can be found at: <https://github.com/ivsg-psu/Errata_Tutorials_DebugTools>

    The libraries this repo needs are listed in dependencies.json. The demo script installs each into its own folder under ./Utilities, named by library and release date (for example ./Utilities/DebugTools_2026_12_24).

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

### Allan Variance

These functions estimate AVAR of regularly and/or irregularly sampled data using either standard or FAVAR algorithms.

#### fcn_AVAR_avar

The function fcn_AVAR_avar estimates AVAR of regularly sampled data using the standard algorithm.
<pre align="center">
  <img src=".\Images\fcn_AVAR_avar.png" alt="fcn_AVAR_avar picture" width="400" height="300">
  <figcaption>AVAR of white noise added to a random walk.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_avarI

The function fcn_AVAR_avarI estimates AVAR of irregularly sampled data using the standard algorithm.
<pre align="center">
  <img src=".\Images\fcn_AVAR_avarI.png" alt="fcn_AVAR_avarI picture" width="400" height="300">
  <figcaption>AVAR of irregularly sampled white noise added to an irregularly sampled random walk.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_favar

The function fcn_AVAR_favar estimates AVAR of regularly sampled data using the fast AVAR (FAVAR) algorithm.
<pre align="center">
  <img src=".\Images\fcn_AVAR_favar.png" alt="fcn_AVAR_favar picture" width="400" height="300">
  <figcaption>AVAR/FAVAR of white noise added to a random walk.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_favarI

The function fcn_AVAR_favarI estimates AVAR of irregularly sampled data using the fast AVAR (FAVAR) algorithm.
<pre align="center">
  <img src=".\Images\fcn_AVAR_favarI.png" alt="fcn_AVAR_favarI picture" width="400" height="300">
  <figcaption>AVAR/FAVAR-I of irregularly sampled white noise added to an irregularly sampled random walk.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_irregular2regularWeightedData

The function fcn_AVAR_irregular2regularWeightedData converts irregularly sampled data into regularly sampled data with weights: each time step gets the mean of its samples and, as its weight, the number of samples. Its outputs are the inputs of fcn_AVAR_favarI.

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

### Noise Characterization

These functions estimate noise coefficients from the AVAR of noise.

#### fcn_AVAR_characterizeWhiteNoise

The function fcn_AVAR_characterizeWhiteNoise estimates the power spectral density of white noise from its AVAR.
<pre align="center">
  White noise is synthesized using a noise coefficient of 2.500000e-03
  Estimated noise coefficient is 2.402428e-03
</pre>

#### fcn_AVAR_characterizeRandomWalk

The function fcn_AVAR_characterizeRandomWalk estimates the noise coefficient of a random walk from its AVAR.

#### fcn_AVAR_characterizeRateRandomWalk

The function fcn_AVAR_characterizeRateRandomWalk estimates the noise coefficient of a rate random walk from its AVAR.

#### fcn_AVAR_characterizeFlicker

The function fcn_AVAR_characterizeFlicker estimates the noise coefficient of flicker noise from its AVAR.

#### fcn_AVAR_characterizeQuantization

The function fcn_AVAR_characterizeQuantization estimates the noise coefficient of quantization noise from its AVAR.

#### fcn_AVAR_characterizeRateRamp

The function fcn_AVAR_characterizeRateRamp estimates the noise coefficient of rate ramp noise from its AVAR.

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

### AVAR from Noise Coefficients

These functions estimate the AVAR of a noise based on its properties.

#### fcn_AVAR_avarWhiteNoise

The function fcn_AVAR_avarWhiteNoise calculates AVAR of white noise as a function of power spectral density and sampling frequency.
<pre align="center">
  <img src=".\Images\fcn_AVAR_avarWhiteNoise.png" alt="fcn_AVAR_avarWhiteNoise picture" width="400" height="300">
  <figcaption>AVAR of white noise.</figcaption>
</pre>

#### fcn_AVAR_avarRandomWalk

The function fcn_AVAR_avarRandomWalk calculates AVAR of random walk as a function of random walk coefficient and sampling frequency.
<pre align="center">
  <img src=".\Images\fcn_AVAR_avarRandomWalk.png" alt="fcn_AVAR_avarRandomWalk picture" width="400" height="300">
  <figcaption>AVAR of random walk with a random walk coefficient of 0.025 at 20Hz.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_avarFlickerNoise

The function fcn_AVAR_avarFlickerNoise calculates AVAR of flicker noise as a function of flicker noise coefficient, flicker frequency, and sampling frequency.
<pre align="center">
  <img src=".\Images\fcn_AVAR_avarFlickerNoise.png" alt="fcn_AVAR_avarFlickerNoise picture" width="400" height="300">
  <figcaption>AVAR of flicker noise with a flicker noise coefficient of 0.0224 and flicker frequency of 0.01Hz at 200Hz.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_avarQuantization

The function fcn_AVAR_avarQuantization calculates AVAR of quantization noise as a function of quantization noise coefficient and sampling frequency.
<pre align="center">
  <img src=".\Images\fcn_AVAR_avarQuantization.png" alt="fcn_AVAR_avarQuantization picture" width="400" height="300">
  <figcaption>AVAR of quantization noise with a power spectral density of 9e-4, signal amplitude of 3, and signal frequency of 1Hz at 20Hz.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_avarRateRamp

The function fcn_AVAR_avarRateRamp calculates AVAR of rate ramp as a function of rate ramp noise coefficient and sampling frequency.
<pre align="center">
  <img src=".\Images\fcn_AVAR_avarRateRamp.png" alt="fcn_AVAR_avarRateRamp picture" width="400" height="300">
  <figcaption>AVAR of rate ramp with a noise coefficient of 1e-8 at 20Hz.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

### Correlation and Filter Error from Noise Coefficients

These functions calculate other properties of white noise and random walk from their coefficients. They make no plots, so they take no figure number.

#### fcn_AVAR_RDeltaWhiteNoise

The function fcn_AVAR_RDeltaWhiteNoise calculates the auto-correlation, at a given lag, of the difference between successive averages of white noise. At lag 0 it is twice the AVAR.

#### fcn_AVAR_RDeltaRandomWalk

The function fcn_AVAR_RDeltaRandomWalk does the same for random walk.

#### fcn_AVAR_mseMA

The function fcn_AVAR_mseMA calculates the mean squared error of a moving average filter, for a random walk corrupted by white noise (noise model 1) or a constant corrupted by random walk and white noise (noise model 2, which also needs a time vector).

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

### Noise Synthesis

These functions synthesize a noise based on its properties.

Every one that draws random numbers (all but fcn_AVAR_synthesizeRateRamp) takes a seed by name, for the same numbers at every call. A seeded call does not touch MATLAB's own random numbers:

```matlab
whiteNoise = fcn_AVAR_synthesizeWhiteNoise(0.0025, 20, 1000, Seed=5);
randomWalk = fcn_AVAR_synthesizeRandomWalk(0.025, 20, 1000, Seed=6, FigNum=1);
```

Give each signal a seed of its own. Two functions with the same seed draw the same random numbers, so their sum does not have the Allan variance of two independent noises.

#### fcn_AVAR_synthesizeWhiteNoise

The function fcn_AVAR_synthesizeWhiteNoise synthesizes white noise as a function of power spectral density and sampling frequency.
<pre align="center">
  <img src=".\Images\fcn_AVAR_synthesizeWhiteNoise.png" alt="fcn_AVAR_synthesizeWhiteNoise picture" width="400" height="300">
  <figcaption>An example of white noise with a PSD of 0.0025 at 20.3Hz.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_synthesizeRandomWalk

The function fcn_AVAR_synthesizeRandomWalk synthesizes random walk as a function of random walk coefficient and sampling frequency.
<pre align="center">
  <img src=".\Images\fcn_AVAR_synthesizeRandomWalk.png" alt="fcn_AVAR_synthesizeRandomWalk picture" width="400" height="300">
  <figcaption>An example of random walk with a noise coefficient of 0.025 at 20.3Hz.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_synthesizeRateRandomWalk

The function fcn_AVAR_synthesizeRateRandomWalk synthesizes rate random walk as a function of rate random walk coefficient and sampling frequency.
<pre align="center">
  <img src=".\Images\fcn_AVAR_synthesizeRateRandomWalk.png" alt="fcn_AVAR_synthesizeRateRandomWalk picture" width="400" height="300">
  <figcaption>An example of rate random walk with a noise coefficient of 0.0001 at 20.3Hz.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_synthesizeFlicker

The function fcn_AVAR_synthesizeFlicker synthesizes flicker noise as a function of flicker noise coefficient, flicker frequency, and sampling frequency.
<pre align="center">
  <img src=".\Images\fcn_AVAR_synthesizeFlicker.png" alt="fcn_AVAR_synthesizeFlicker picture" width="400" height="300">
  <figcaption>An example of flicker noise with a noise coefficient of 0.0224 and flicker frequency of 0.01Hz at 20.3Hz.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_synthesizeQuantization

The function fcn_AVAR_synthesizeQuantization synthesizes quantization noise as a function of power spectral density, signal amplitude, signal frequency, and sampling frequency.
<pre align="center">
  <img src=".\Images\fcn_AVAR_synthesizeQuantization.png" alt="fcn_AVAR_synthesizeQuantization picture" width="400" height="300">
  <figcaption>An example of quantization noise with a power spectral density of 9e-4, signal amplitude of 3, and signal frequency of 1Hz at 20.3Hz.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_synthesizeRateRamp

The function fcn_AVAR_synthesizeRateRamp synthesizes rate ramp as a function of rate ramp noise coefficient and sampling frequency.
<pre align="center">
  <img src=".\Images\fcn_AVAR_synthesizeRateRamp.png" alt="fcn_AVAR_synthesizeRateRamp picture" width="400" height="300">
  <figcaption>An example of rate ramp with a noise coefficient of 1e-8 at 20.3Hz.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_synthesizeMeanRevertingRW

The function fcn_AVAR_synthesizeMeanRevertingRW synthesizes mean-reverting random walk as a function of diffusion coefficient, drift coefficient, time constant, and sampling frequency. 
<pre align="center">
  <img src=".\Images\fcn_AVAR_synthesizeMeanRevertingRW.png" alt="fcn_AVAR_synthesizeMeanRevertingRW picture" width="400" height="300">
  <figcaption>An example of mean-reverting random walk with a diffusion coefficient of 0.3, drift coefficient of 0.0, and time constant of 1 at 100Hz.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_synthesizeIrregularWhiteNoise

The function fcn_AVAR_synthesizeIrregularWhiteNoise synthesizes irregularly sampled white noise as a function of power spectral density, sampling frequency, and synthesis method/parameters.
<pre align="center">
  <img src=".\Images\fcn_AVAR_synthesizeIrregularWhiteNoise.png" alt="fcn_AVAR_synthesizeIrregularWhiteNoise picture" width="400" height="300">
  <figcaption>An example of irregularly sampled white noise with a PSD of 0.0025 at 20Hz (nonuniform_timestamp method).</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_synthesizeIrregularRandomWalk

The function fcn_AVAR_synthesizeIrregularRandomWalk synthesizes irregularly sampled random walk as a function of random walk coefficient, sampling frequency, and synthesis method/parameters.
<pre align="center">
  <img src=".\Images\fcn_AVAR_synthesizeIrregularRandomWalk.png" alt="fcn_AVAR_synthesizeIrregularRandomWalk picture" width="400" height="300">
  <figcaption>An example of irregularly sampled random walk with a noise coefficient of 0.025 at 20Hz (nonuniform_timestamp method).</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

### AVAR Confidence Bounds

These functions estimate confidence bounds on an AVAR estimate.

#### fcn_AVAR_avarNumericalConfidenceCurves

The function fcn_AVAR_avarNumericalConfidenceCurves estimates confidence bounds on AVAR using numerical simulation-based degrees of freedom.
<pre align="center">
  <img src=".\Images\fcn_AVAR_avarNumericalConfidenceCurves.png" alt="fcn_AVAR_avarNumericalConfidenceCurves picture" width="400" height="300">
  <figcaption>AVAR of white noise along with its numerical confidence bounds.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_numericalDOFofAVARofNoise

The function fcn_AVAR_numericalDOFofAVARofNoise estimates the degrees of freedom of an AVAR estimate from simulated signals. It knows white noise, random walk, flicker noise, rate random walk, and quantization noise.

#### fcn_AVAR_avarEmpiricalConfidenceCurves

The function fcn_AVAR_avarEmpiricalConfidenceCurves estimates confidence bounds on AVAR using formula-based degrees of freedom.
<pre align="center">
  <img src=".\Images\fcn_AVAR_avarEmpiricalConfidenceCurves.png" alt="fcn_AVAR_avarEmpiricalConfidenceCurves picture" width="400" height="300">
  <figcaption>AVAR of white noise along with its empirical confidence bounds.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_empiricalDOFofAVARofNoise

The function fcn_AVAR_empiricalDOFofAVARofNoise calculates the degrees of freedom of an AVAR estimate from formulas. It knows white noise, random walk, and flicker noise.

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

### Dynamic Allan Variance

These functions estimate DAVAR of regularly and/or irregularly sampled data using fast AVAR (FAVAR) algorithms.

#### fcn_AVAR_dFavar

The function fcn_AVAR_dFavar estimates DAVAR of regularly sampled data using the fast AVAR (FAVAR) algorithm.
<pre align="center">
  <img src=".\Images\fcn_AVAR_dFavar.png" alt="fcn_AVAR_dFavar picture" width="400" height="300">
  <figcaption>DAVAR of white noise added to a random walk.</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

#### fcn_AVAR_dFavarI

The function fcn_AVAR_dFavarI estimates DAVAR of irregularly sampled data using the fast AVAR (FAVAR) algorithm.
<pre align="center">
  <img src=".\Images\fcn_AVAR_dFavarI.png" alt="fcn_AVAR_dFavarI picture" width="400" height="300">
  <figcaption>DAVAR of irregularly sampled white noise added to an irregularly sampled random walk..</figcaption>
  <!--font size="-2">Photo by <a href="https://unsplash.com/ko/@samuelchenard?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Samuel Chenard</a> on <a href="https://unsplash.com/photos/Bdc8uzY9EPw?utm_source=unsplash&utm_medium=referral&utm_content=creditCopyText">Unsplash</a></font -->
</pre>

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

<!-- LICENSE -->
## License

Distributed under the MIT License. See `LICENSE` for more information.

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

## Major release versions

This code is still in development (alpha testing)

## Release notes

Releases are listed newest first.

### AVAR_2026_12_25b

Results always match the interval list you ask for, and the library has a menu of demos.

* **Your interval list is kept:** when the data length is not a power of 2 plus 1, fcn_AVAR_favar, fcn_AVAR_favarI and the two confidence-curve functions trim the data, but no longer replace your list of intervals.
* **NaN instead of 0:** an interval so long that no two of them fit in the data gives NaN. It gave 0 with no message, and stopped fcn_AVAR_dFavar and fcn_AVAR_dFavarI at the second call.
* **Correlation times must increase:** a list such as [2;1] is refused, as the message always said.
* **Demos:** script_demo_AVAR.m opens a menu of four draft demos, each with an explanation in Documents. The noise analysis that script used to run is the first of them, with the same data and results.
* **Template v1.10:** dependencies are listed in dependencies.json, and the sample data moved from Datafiles to Data.
* **DebugTools warnings** about type texts are gone; the input checks are the same.

**What may break:** code that relied on the replaced interval list, on 0 for a too long interval, or on correlation times out of order.

### AVAR_2026_12_25

First release. The fast functions give right values for every accepted interval list, and every function has a test that checks numbers.

* **Wrong values, with no error, fixed:** fcn_AVAR_favar and fcn_AVAR_favarI were wrong when the list of correlation intervals started at 4 or higher. Results from such lists should be computed again.
* **Dynamic functions:** fcn_AVAR_dFavar and fcn_AVAR_dFavarI accept interval lists that do not start at 1.
* **Clear messages:** five functions stopped with "Assertion failed" for a wrong input; they now say what is wrong with it.
* **Tests:** script_test_AVAR_runAllTests.m runs the test scripts.
* **Known issues in this release:** when the data length is not a power of 2 plus 1, four functions replace the caller's interval list; an interval too long for the data gives 0 instead of NaN; correlation times that do not increase are accepted. All three are fixed in AVAR_2026_12_25b.

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

<!-- CONTACT -->
## Contact

Sean Brennan - [sbrennan@psu.edu](sbrennan@psu.edu)

Satya Maddipatla - [spmaddipatla@gmail.com](spmaddipatla@gmail.com)

Project Link: [https://github.com/ivsg-psu/FeatureExtraction_AllanVariance_AllanVarianceClassLibrary](https://github.com/ivsg-psu/FeatureExtraction_AllanVariance_AllanVarianceClassLibrary)

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

<!-- MARKDOWN LINKS & IMAGES -->
<!-- https://www.markdownguide.org/basic-syntax/#reference-style-links -->

======================Upcoming Repos==============================

1. Change detection using AVAR
2. B+ tree implementation of FAVAR
3. AVAR analysis of MA filter
4. AVAR analysis of FIR filter
5. AVAR analysis of IIR filter
6. AVAR analysis of PI
7. AVAR analysis of ILC

How to use the above code is presented in Documents/AVAR_Class_Library.
