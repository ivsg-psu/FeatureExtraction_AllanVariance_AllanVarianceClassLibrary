%% script_test_fcn_AVAR_plotCompareDAVAR.m
% This script tests 'fcn_AVAR_plotCompareDAVAR', which draws two dynamic
% AVAR surfaces, one above the other.

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_plotCompareDAVAR
%   % * Wrote the script

%% Set up the workspace
close all

% With the input checks off, this function needs no DebugTools
oldCheckFlag = getenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS');
oldDebugFlag = getenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG');
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');

%% DEMO case 10001: two surfaces
fprintf(1,'DEMO case 10001: two surfaces\n');
figNum = 10001;
correlationTimes = [0.05; 0.1; 0.2; 0.4]; % [s]
timeSteps        = (1:5)';                % when each AVAR was found
davarFirst  = timeSteps*(1./correlationTimes'); % one row per time step
davarSecond = 2*davarFirst;
fcn_AVAR_plotCompareDAVAR('First', davarFirst, 'Second', davarSecond, ...
    correlationTimes, timeSteps, figNum);

% The figure is found by its number, never by gcf, which can be another one
figureHandle = findall(groot,'Type','figure','Number',figNum);
assert(isscalar(figureHandle));
axesHandles = findall(figureHandle,'Type','axes');
assert(numel(axesHandles)==2);

% Each half must show its own title and its own largest value
expectedPeaks = struct('First',max(davarFirst(:)),'Second',max(davarSecond(:)));
for ithAxes = 1:2
    thisAxes  = axesHandles(ithAxes);
    titleText = thisAxes.Title.String;
    surfacePatch = findall(thisAxes,'Type','patch');
    assert(isscalar(surfacePatch));
    assert(abs(max(surfacePatch.ZData(:))-expectedPeaks.(titleText))<1e-12);
end

%% TEST case 20001: plotting again into the same figure replaces the surfaces
fprintf(1,'TEST case 20001: the same figure again\n');
fcn_AVAR_plotCompareDAVAR('First', davarFirst, 'Second', davarSecond, ...
    correlationTimes, timeSteps, figNum);
figureHandle = findall(groot,'Type','figure','Number',figNum);
assert(numel(findall(figureHandle,'Type','axes'))==2);

%% FAST case: none. With -1 this function still draws, into a new figure.

%% BUG case: none so far

%% Fail conditions
if 1==0
    % A surface with a time step missing
    fcn_AVAR_plotCompareDAVAR('First', davarFirst(1:4,:), 'Second', davarSecond, ...
        correlationTimes, timeSteps, figNum);
end

%% Put back the settings
close all
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS',oldCheckFlag);
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG',oldDebugFlag);

%% Functions follow
