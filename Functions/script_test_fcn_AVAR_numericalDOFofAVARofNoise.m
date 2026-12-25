%% script_test_fcn_AVAR_numericalDOFofAVARofNoise.m
% This script tests 'fcn_AVAR_numericalDOFofAVARofNoise', which finds the
% degrees of freedom (DOF) of an AVAR estimate from simulated signals.

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_numericalDOFofAVARofNoise
%   % * Wrote the script

%% Set up the workspace
close all

% With the input checks off, these functions need no DebugTools
oldCheckFlag = getenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS');
oldDebugFlag = getenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG');
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');
rng('default')

%% DEMO case 10001: DOF of white noise from 1000 simulated signals
fprintf(1,'DEMO case 10001: DOF of white noise\n');
listOfIntervals   = [1; 2; 4; 8]; % correlation intervals, in samples
numberOfTimeSteps = 1025;         % length of each signal, 2^p+1
noiseProperties.power_spectral_density = 0.0025; % [unit^2 s]
noiseProperties.sampling_frequency     = 20;     % [Hz]
numberOfSimulations = 1000;
dofWhiteNoise = fcn_AVAR_numericalDOFofAVARofNoise(listOfIntervals, ...
    numberOfTimeSteps, 'wn', noiseProperties, numberOfSimulations);

expected = fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, 'wn', -1);
assert(isequal(size(dofWhiteNoise),[4 1]));
assert(max(abs(dofWhiteNoise./expected-1))<0.25);

%% TEST case 20001: random walk agrees with the formula
fprintf(1,'TEST case 20001: random walk\n');
walkProperties.random_walk_coefficient = 0.025; % [unit/sqrt(s)]
walkProperties.sampling_frequency      = 20;    % [Hz]
dofRandomWalk = fcn_AVAR_numericalDOFofAVARofNoise(listOfIntervals, ...
    numberOfTimeSteps, 'rw', walkProperties, numberOfSimulations);
expected = fcn_AVAR_empiricalDOFofAVARofNoise(listOfIntervals, numberOfTimeSteps, 'rw', -1);
assert(max(abs(dofRandomWalk./expected-1))<0.25);

%% FAST case 80001: fast mode gives the same values for the same random numbers
fprintf(1,'FAST case 80001: fast mode\n');
rng('default')
slowDof = fcn_AVAR_numericalDOFofAVARofNoise(listOfIntervals, ...
    numberOfTimeSteps, 'wn', noiseProperties, 10);
rng('default')
fastDof = fcn_AVAR_numericalDOFofAVARofNoise(listOfIntervals, ...
    numberOfTimeSteps, 'wn', noiseProperties, 10, -1);
assert(isequal(slowDof,fastDof));

%% BUG case: none so far

%% Fail conditions
if 1==0
    % Properties that belong to another noise type
    fcn_AVAR_numericalDOFofAVARofNoise(listOfIntervals, ...
        numberOfTimeSteps, 'rw', noiseProperties, 10);
end

%% Put back the settings
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS',oldCheckFlag);
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG',oldDebugFlag);

%% Functions follow
