%% script_test_fcn_AVAR_dFavar.m
% This script tests 'fcn_AVAR_dFavar', which updates AVAR as a window of
% data slides by one sample. Every result is compared with fcn_AVAR_avar,
% the standard algorithm, on the same window.

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_dFavar
%   % * Wrote the script
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_dFavar
%   % * Added cases for trimmed data, too long intervals or bad times

%% Set up the workspace
close all

% The functions tested here need no DebugTools when only the AVAR checks run
oldCheckFlag = getenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS');
oldDebugFlag = getenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG');
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');
rng('default')

%% DEMO case 10001: slide a window along white noise
fprintf(1,'DEMO case 10001: slide a window along white noise\n');
signal       = randn(276,1); % the whole signal
windowLength = 257;          % points in the window, 2^p+1
listOfIntervals = [1; 2; 4; 8]; % correlation intervals, in samples

clear fcn_AVAR_dFavar % forget the result of any earlier signal

% First call: a full window
dynamicAvar = fcn_AVAR_dFavar(signal(1:windowLength), listOfIntervals);

% Later calls: the window plus the one point that is leaving it
for ithEnd = windowLength+1:numel(signal)
    dynamicAvar = fcn_AVAR_dFavar(signal(ithEnd-windowLength:ithEnd), listOfIntervals);
end

expected = fcn_AVAR_avar(signal(end-windowLength+1:end), listOfIntervals, -1);
assert(isequal(size(dynamicAvar),[4 1]));
assert(max(abs(dynamicAvar-expected)./expected)<1e-10);

%% TEST case 20001: a bad interval list prints its message and returns
fprintf(1,'TEST case 20001: a bad interval list\n');
printedText = evalc('fcn_AVAR_dFavar(signal(1:windowLength+1), [1; 3]);');
assert(contains(printedText,'increasing numbers of form 2^p (p >= 0)'));

%% FAST case 80001: fast mode gives the same values
fprintf(1,'FAST case 80001: fast mode\n');
clear fcn_AVAR_dFavar
fcn_AVAR_dFavar(signal(1:windowLength), listOfIntervals, -1);
fastAvar = fcn_AVAR_dFavar(signal(1:windowLength+1), listOfIntervals, -1);
expected = fcn_AVAR_avar(signal(2:windowLength+1), listOfIntervals, -1);
assert(max(abs(fastAvar-expected)./expected)<1e-10);

%% BUG case: a list that does not start at 1 stopped at the second call
fprintf(1,'BUG case: lists that start above 1\n');
for firstInterval = [2 4 8]
    listFromFirst = firstInterval*[1; 2; 4];
    clear fcn_AVAR_dFavar
    fcn_AVAR_dFavar(signal(1:windowLength), listFromFirst);
    dynamicAvar = fcn_AVAR_dFavar(signal(1:windowLength+1), listFromFirst);
    expected = fcn_AVAR_avar(signal(2:windowLength+1), listFromFirst, -1);
    assert(max(abs(dynamicAvar-expected)./expected)<1e-10);
end

%% BUG case: an interval too long for the window stopped the second call
fprintf(1,'BUG case: an interval too long for the window\n');
longList = 2.^(0:8)';
clear fcn_AVAR_dFavar
fcn_AVAR_dFavar(signal(1:windowLength), longList);
dynamicAvar = fcn_AVAR_dFavar(signal(1:windowLength+1), longList);
assert(isequal(isnan(dynamicAvar),2*longList>=windowLength)); % NaN only where it does not fit

%% Fail conditions
if 1==0
    % Data of the wrong length after the first call
    fcn_AVAR_dFavar(signal(1:windowLength-3), listOfIntervals);
end

%% Put back the settings
clear fcn_AVAR_dFavar
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS',oldCheckFlag);
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG',oldDebugFlag);

%% Functions follow
