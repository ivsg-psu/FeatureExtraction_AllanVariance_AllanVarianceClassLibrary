%% script_test_fcn_AVAR_dFavarI.m
% This script tests 'fcn_AVAR_dFavarI', which updates AVAR of weighted data
% as a window slides by one sample. Results are compared with
% fcn_AVAR_favarI on the same window and, when all weights are 1, with
% fcn_AVAR_avar, the standard algorithm.

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_dFavarI
%   % * Wrote the script
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_dFavarI
%   % * Added cases for trimmed data, too long intervals or bad times

%% Set up the workspace
close all

oldCheckFlag = getenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS');
oldDebugFlag = getenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG');
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');
rng('default')

%% DEMO case 10001: slide a window along weighted data
fprintf(1,'DEMO case 10001: slide a window along weighted data\n');
signal       = randn(276,1);       % mean value in each time step
weights      = randi([0 3],276,1); % samples that fell in each time step
signal(0==weights) = 0;            % an empty time step holds 0
windowLength = 257;                % points in the window, 2^p+1
listOfIntervals = [1; 2; 4; 8];    % correlation intervals, in samples

clear fcn_AVAR_dFavarI % forget the result of any earlier signal

% First call: a full window
dynamicAvar = fcn_AVAR_dFavarI(signal(1:windowLength), weights(1:windowLength), listOfIntervals);

% Later calls: the window plus the one point that is leaving it
for ithEnd = windowLength+1:numel(signal)
    windowRows  = ithEnd-windowLength:ithEnd;
    dynamicAvar = fcn_AVAR_dFavarI(signal(windowRows), weights(windowRows), listOfIntervals);
end

lastRows = numel(signal)-windowLength+1:numel(signal);
expected = fcn_AVAR_favarI(signal(lastRows), weights(lastRows), listOfIntervals);
assert(isequal(size(dynamicAvar),[4 1]));
assert(max(abs(dynamicAvar-expected)./expected)<1e-10);

%% TEST case 20001: with all weights 1 it equals the standard algorithm
fprintf(1,'TEST case 20001: all weights 1\n');
onesWeights = ones(windowLength+1,1);
clear fcn_AVAR_dFavarI
fcn_AVAR_dFavarI(signal(1:windowLength), onesWeights(1:windowLength), listOfIntervals);
dynamicAvar = fcn_AVAR_dFavarI(signal(1:windowLength+1), onesWeights, listOfIntervals);
expected = fcn_AVAR_avar(signal(2:windowLength+1), listOfIntervals, -1);
assert(max(abs(dynamicAvar-expected)./expected)<1e-10);

%% FAST case 80001: fast mode gives the same values
fprintf(1,'FAST case 80001: fast mode\n');
clear fcn_AVAR_dFavarI
fcn_AVAR_dFavarI(signal(1:windowLength), onesWeights(1:windowLength), listOfIntervals, -1);
fastAvar = fcn_AVAR_dFavarI(signal(1:windowLength+1), onesWeights, listOfIntervals, -1);
assert(max(abs(fastAvar-expected)./expected)<1e-10);

%% BUG case: a list that does not start at 1 stopped at the second call
fprintf(1,'BUG case: lists that start above 1\n');
for firstInterval = [2 4 8]
    listFromFirst = firstInterval*[1; 2; 4];
    clear fcn_AVAR_dFavarI
    fcn_AVAR_dFavarI(signal(1:windowLength), onesWeights(1:windowLength), listFromFirst);
    dynamicAvar = fcn_AVAR_dFavarI(signal(1:windowLength+1), onesWeights, listFromFirst);
    expected = fcn_AVAR_avar(signal(2:windowLength+1), listFromFirst, -1);
    assert(max(abs(dynamicAvar-expected)./expected)<1e-10);
end

%% BUG case: an interval too long for the window stopped the second call
fprintf(1,'BUG case: an interval too long for the window\n');
longList = 2.^(0:8)';
clear fcn_AVAR_dFavarI
fcn_AVAR_dFavarI(signal(1:windowLength), onesWeights(1:windowLength), longList);
dynamicAvar = fcn_AVAR_dFavarI(signal(1:windowLength+1), onesWeights, longList);
assert(isequal(isnan(dynamicAvar),2*longList>=windowLength)); % NaN only where it does not fit

%% Fail conditions
if 1==0
    % Data and weights of different length
    fcn_AVAR_dFavarI(signal(1:windowLength+1), weights(1:windowLength), listOfIntervals);
end

%% Put back the settings
clear fcn_AVAR_dFavarI
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS',oldCheckFlag);
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG',oldDebugFlag);

%% Functions follow
