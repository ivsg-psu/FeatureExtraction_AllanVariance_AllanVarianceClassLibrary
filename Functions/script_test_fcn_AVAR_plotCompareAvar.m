%% script_test_fcn_AVAR_plotCompareAvar.m
% This script tests 'fcn_AVAR_plotCompareAvar', which draws two AVAR curves
% in one figure.

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_plotCompareAvar
%   % * Wrote the script

%% Set up the workspace
close all

% With the input checks off, this function needs no DebugTools
oldCheckFlag = getenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS');
oldDebugFlag = getenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG');
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');

%% DEMO case 10001: two curves
fprintf(1,'DEMO case 10001: two curves\n');
figNum = 10001;
correlationTimes = [0.05; 0.1; 0.2; 0.4]; % [s]
avarFirst  = 1./correlationTimes;         % falls with time, as white noise does
avarSecond = 2*correlationTimes;          % rises with time, as a random walk does
fcn_AVAR_plotCompareAvar('White noise', avarFirst, 'Random walk', avarSecond, ...
    correlationTimes, figNum);

% The figure is found by its number, never by gcf, which can be another one
figureHandle = findall(groot,'Type','figure','Number',figNum);
assert(isscalar(figureHandle));
axesHandle   = findall(figureHandle,'Type','axes');
curves       = findall(axesHandle,'Type','line');
assert(isscalar(axesHandle) && numel(curves)==2);
assert(strcmp(axesHandle.XScale,'log') && strcmp(axesHandle.YScale,'log'));

% One curve holds the first AVAR, the other the second
curveValues = get(curves,'YData');
assert(any(cellfun(@(y) isequal(y(:),avarFirst),curveValues)));
assert(any(cellfun(@(y) isequal(y(:),avarSecond),curveValues)));

%% TEST case 20001: plotting again into the same figure replaces the curves
fprintf(1,'TEST case 20001: the same figure again\n');
fcn_AVAR_plotCompareAvar('A', avarSecond, 'B', avarFirst, correlationTimes, figNum);
figureHandle = findall(groot,'Type','figure','Number',figNum);
assert(numel(findall(figureHandle,'Type','line'))==2);

%% FAST case: none. With -1 this function still draws, into a new figure.

%% BUG case: none so far

%% Fail conditions
if 1==0
    % Curves and times of different length
    fcn_AVAR_plotCompareAvar('A', avarFirst(1:3), 'B', avarSecond, correlationTimes, figNum);
end

%% Put back the settings
close all
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS',oldCheckFlag);
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG',oldDebugFlag);

%% Functions follow
