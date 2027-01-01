%% script_test_fcn_AVAR_RDeltaRandomWalk.m
% This script tests 'fcn_AVAR_RDeltaRandomWalk'. Expected values are found
% sample by sample, by adding up how much each random step contributes.
%
% This script was written on 2026_12_25 by Sean Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_RDeltaRandomWalk
%   % * First version, in the MAFilter repo
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_RDeltaRandomWalk
%   % * Moved here from the MAFilter repo, with all its checks
%   % * A wrong lag is known by its error text, no longer by an identifier
%   % * Added a check against fcn_AVAR_avarRandomWalk
%   % * Sections as in IVSG template v1.11 (test script v1.3)

% TO-DO:
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

%% Set up the workspace
close all

% Set environment flags for input checking
% These are values to set if we want to check inputs or do debugging
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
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

%% DEMO case 10001: the auto-correlation at a lag of 3 samples
fprintf(1,'DEMO case 10001: the auto-correlation at a lag of 3 samples\n');
random_walk_coefficient       = 0.02;       % strength of the random walk [unit/sqrt(s)]
list_of_correlation_intervals = 2.^(0:6)';  % averaging lengths [samples]
lag                           = 3;          % distance between the two differences [samples]
sampling_interval             = 0.02;       % time between samples [s]

R_delta = fcn_AVAR_RDeltaRandomWalk(random_walk_coefficient,list_of_correlation_intervals,lag,sampling_interval);

assert(isequal(size(R_delta),size(list_of_correlation_intervals)))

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

%% TEST case 20001: matches the sample by sample value
% The function treats the random walk as continuous in time, so a long
% interval is used, where samples and continuous time nearly agree
fprintf(1,'TEST case 20001: matches the sample by sample value\n');
m = 256;
largest = fcn_AVAR_RDeltaRandomWalk(0.02,m,0,0.02); % the value at lag 0
for lag = [0 1 64 255 256 300 511 512 600]
    calculated = fcn_AVAR_RDeltaRandomWalk(0.02,m,lag,0.02);
    % A random walk is the running sum of its steps, so weights are summed
    weights  = cumsum([ones(1,m) -ones(1,m)]/m);
    expected = 0.02^2*0.02*sum([weights zeros(1,lag)].*[zeros(1,lag) weights]);
    assert(abs(calculated-expected)<1e-3*largest)
end

%% TEST case 20002: at lag 0 it is twice the Allan variance
% The Allan variance is half the mean square of the same differences
fprintf(1,'TEST case 20002: at lag 0 it is twice the Allan variance\n');
list_of_correlation_intervals = 2.^(0:6)';
R_delta       = fcn_AVAR_RDeltaRandomWalk(0.02,list_of_correlation_intervals,0,0.02);
allanVariance = fcn_AVAR_avarRandomWalk(0.02,list_of_correlation_intervals*0.02,-1);
assert(max(abs(R_delta./(2*allanVariance)-1))<1e-12)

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

% (none: this function takes no figure number, so it has no fast mode)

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

%% BUG case: MAFilter W009: a wrong lag must be an error
% It once printed a message and went on
fprintf(1,'BUG case: MAFilter W009, a wrong lag must be an error\n');
for bad_lag = {-1, 1.5, [1 2], 'a'}
    flag_errored = false;
    try
        fcn_AVAR_RDeltaRandomWalk(0.02,[1;2;4],bad_lag{1},0.02);
    catch ME
        flag_errored = strcmp(ME.message,'The lag input must be a non-negative integer');
    end
    assert(flag_errored)
end

%% Fail conditions
if 1==0
    % Too few inputs
    fcn_AVAR_RDeltaRandomWalk(0.02,[1;2;4],0);
end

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
