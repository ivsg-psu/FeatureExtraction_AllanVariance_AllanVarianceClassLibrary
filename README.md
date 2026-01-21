# FeatureExtraction_AllanVariance_AllanVarianceClassLibrary

***

<!-- TABLE OF CONTENTS -->
<details open="open">
  <summary><h2 style="display: inline-block">Table of Contents</h2></summary>
  <ol>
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
      <a href="#noise-nynthesis">Noise Synthesis</a>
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

<!-- LICENSE -->
## License

Distributed under the MIT License. See `LICENSE` for more information.

<a href="#featureExtraction_allanvariance_allanvarianceclasslibrary">Back to top</a>

***

## Major release versions

This code is still in development (alpha testing)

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

======================Upcoming==============================

6. Detecting change in mean of a signal with no noise using successive differences.
7. Detecting change in mean of a signal with white noise by minimizing squared error.
8. Detecting change in variance of a signal with no change in mean by minimizing negative log-likelihood.
9. Detecting change in noise properties of a signal using Allan variance.
10. Estimating AVAR of large datasets using B+ tree representation of the data.

How to use the above code is presented in Documents/AVAR_Class_Library.
