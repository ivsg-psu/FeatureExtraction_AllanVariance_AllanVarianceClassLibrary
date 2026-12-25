%% script_test_fcn_AVAR_empiricalDOFofAVARofNoise.m
% This script tests 'fcn_AVAR_empiricalDOFofAVARofNoise', the formulas for
% the degrees of freedom (DOF) of an AVAR estimate. For white noise and
% random walk the formulas are compared with a count made from many
% simulated signals.

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_empiricalDOFofAVARofNoise
%   % * Wrote the script

%% Set up the workspace
close all

% With the input checks off, these functions need no DebugTools
oldCheckFlag = getenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS');
oldDebugFlag = getenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG');
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');
rng('default')

%% DEMO case 10001: DOF of white noise
fprintf(1,'DEMO case 10001: DOF of white noise\n');
listOfIntervals   = [1; 2; 4; 8]; % correlation intervals, in samples
numberOfTimeSteps = 1025;         % length of the signal
noiseType         = 'wn';         % white noise
dofWhiteNoise = fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, noiseType);

assert(isequal(size(dofWhiteNoise),[4 1]));
assert(all(diff(dofWhiteNoise)<0)); % longer intervals leave less information

%% TEST case 20001: the formulas agree with simulated signals
fprintf(1,'TEST case 20001: formulas against 2000 simulated signals\n');
numberOfSimulations = 2000;
simulatedAvar = nan(4,numberOfSimulations,2);
for ithSimulation = 1:numberOfSimulations
    whiteNoise = randn(numberOfTimeSteps,1);
    simulatedAvar(:,ithSimulation,1) = fcn_AVAR_favar(whiteNoise,listOfIntervals,-1);
    simulatedAvar(:,ithSimulation,2) = fcn_AVAR_favar(cumsum(whiteNoise),listOfIntervals,-1);
end
simulatedDof  = 2*mean(simulatedAvar,2).^2./var(simulatedAvar,0,2);
dofRandomWalk = fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, 'rw');
assert(max(abs(dofWhiteNoise./simulatedDof(:,1,1)-1))<0.2);
assert(max(abs(dofRandomWalk./simulatedDof(:,1,2)-1))<0.2);

%% TEST case 20002: flicker noise lies between white noise and random walk
% Flicker noise is the case between the other two, so its DOF at interval 1
% must lie between theirs. Without the square on (N-2) it would be near 0.9.
fprintf(1,'TEST case 20002: flicker noise at interval 1\n');
dofFlicker = fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, 'fn');
assert(dofFlicker(1)>dofWhiteNoise(1) && dofFlicker(1)<dofRandomWalk(1));

%% TEST case 20003: flicker noise at interval 1 against the exact value
% Differences of neighboring flicker samples are white noise passed through
% the filter (1 - 1/z)^(1/2). Their covariance S gives the exact DOF,
% trace(S)^2 / (sum of the squared elements of S). The formula is an
% approximation, about 7 % too high here. (Method: FIRandIIRfilters' W009.)
fprintf(1,'TEST case 20003: flicker noise, exact value\n');
shortLength  = 257; % length of the signal
filterLength = 20000;
filterTerms  = cumprod([1; ((1:filterLength)'-1.5)./(1:filterLength)']);
numDifferences = shortLength-2; % the function that finds AVAR uses this many
covarianceByLag = nan(numDifferences,1);
for ithLag = 1:numDifferences
    covarianceByLag(ithLag) = sum(filterTerms(1:end-ithLag+1).*filterTerms(ithLag:end));
end
covarianceMatrix = toeplitz(covarianceByLag);
exactDof   = trace(covarianceMatrix)^2/sum(covarianceMatrix(:).^2);
formulaDof = fcn_AVAR_empiricalDOFofAVARofNoise(1, shortLength, 'fn');
fprintf(1,'   formula %.1f, exact %.1f\n',formulaDof,exactDof);
assert(abs(formulaDof/exactDof-1)<0.1);

%% FAST case 80001: fast mode gives the same values
fprintf(1,'FAST case 80001: fast mode\n');
fastDof = fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, 'wn', -1);
assert(isequal(fastDof,dofWhiteNoise));

%% BUG case: none so far

%% Fail conditions
if 1==0
    % A noise type the function does not know
    fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, 'rrw');
end

%% Put back the settings
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS',oldCheckFlag);
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG',oldDebugFlag);

%% Functions follow
