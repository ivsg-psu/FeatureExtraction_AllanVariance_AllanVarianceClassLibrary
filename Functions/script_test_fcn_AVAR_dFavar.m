%% script_test_fcn_AVAR_dFavar.m
% This script tests 'fcn_AVAR_dFavar', which updates AVAR as a window of
% data slides by one sample. Every result is compared with fcn_AVAR_avar,
% the standard algorithm, on the same window.
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_dFavar
%   % * Wrote the script
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_dFavar
%   % * Added cases for trimmed data, too long intervals or bad times
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_dFavar
%   % * Sections as in IVSG template v1.11 (test script v1.3)

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

%% Set up the workspace
close all

% The functions tested here need no DebugTools when only the AVAR checks run
oldCheckFlag = getenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS');
oldDebugFlag = getenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG');
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');
rng('default')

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

%% TEST case 20001: a bad interval list prints its message and returns
fprintf(1,'TEST case 20001: a bad interval list\n');
printedText = evalc('fcn_AVAR_dFavar(signal(1:windowLength+1), [1; 3]);');
assert(contains(printedText,'increasing numbers of form 2^p (p >= 0)'));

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

%% FAST case 80001: fast mode gives the same values
fprintf(1,'FAST case 80001: fast mode\n');
clear fcn_AVAR_dFavar
fcn_AVAR_dFavar(signal(1:windowLength), listOfIntervals, -1);
fastAvar = fcn_AVAR_dFavar(signal(1:windowLength+1), listOfIntervals, -1);
expected = fcn_AVAR_avar(signal(2:windowLength+1), listOfIntervals, -1);
assert(max(abs(fastAvar-expected)./expected)<1e-10);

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
