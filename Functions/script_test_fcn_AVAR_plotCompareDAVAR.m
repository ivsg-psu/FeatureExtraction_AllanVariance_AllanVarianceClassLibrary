%% script_test_fcn_AVAR_plotCompareDAVAR.m
% This script tests 'fcn_AVAR_plotCompareDAVAR', which draws two dynamic
% AVAR surfaces, one above the other.
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_plotCompareDAVAR
%   % * Wrote the script
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_plotCompareDAVAR
%   % * Sections as in IVSG template v1.11 (test script v1.3)

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

%% Set up the workspace
close all

% With the input checks off, this function needs no DebugTools
oldCheckFlag = getenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS');
oldDebugFlag = getenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG');
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 1

fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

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

%% Check assertions for basic path operations and function testing
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                              _   _                 
%      /\                     | | (_)                
%     /  \   ___ ___  ___ _ __| |_ _  ___  _ __  ___ 
%    / /\ \ / __/ __|/ _ \ '__| __| |/ _ \| '_ \/ __|
%   / ____ \\__ \__ \  __/ |  | |_| | (_) | | | \__ \
%  /_/    \_\___/___/\___|_|   \__|_|\___/|_| |_|___/
%                                                    
%                                                    
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Assertions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

fprintf(1,'Figure: 2XXXXXX: TEST cases\n');

%% TEST case 20001: plotting again into the same figure replaces the surfaces
fprintf(1,'TEST case 20001: the same figure again\n');
fcn_AVAR_plotCompareDAVAR('First', davarFirst, 'Second', davarSecond, ...
    correlationTimes, timeSteps, figNum);
figureHandle = findall(groot,'Type','figure','Number',figNum);
assert(numel(findall(figureHandle,'Type','axes'))==2);

%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 8

fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% FAST case: none. With -1 this function still draws, into a new figure.


%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
