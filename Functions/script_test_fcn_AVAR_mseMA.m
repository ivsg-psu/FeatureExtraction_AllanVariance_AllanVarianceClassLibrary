%% script_test_fcn_AVAR_mseMA.m
% This script tests 'fcn_AVAR_mseMA'. The expected values do not reuse the
% function's formulas: they are found sample by sample, by adding up how much
% each random step of the noise contributes to the filter's error.
%
% This script was written on 2026_12_24 by Sean Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_mseMA
%   % * First version, in the MAFilter repo
%
% 2027_01_01 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_mseMA
%   % * Moved here from the MAFilter repo, with all its checks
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

%% DEMO case 10001: random walk input corrupted by white noise
fprintf(1,'DEMO case 10001: random walk input corrupted by white noise\n');
power_spectral_density  = 0.0004; % strength of the white noise [unit^2 s]
random_walk_coefficient = 0.02;   % strength of the random walk [unit/sqrt(s)]
window_length           = 64;     % length of the moving average [samples]
sampling_interval       = 0.02;   % time between samples [s]
noise_model             = 1;      % 1: random walk input corrupted by white noise

mean_squared_error = fcn_AVAR_mseMA(power_spectral_density,random_walk_coefficient,window_length,sampling_interval,noise_model);

assert(isnumeric(mean_squared_error) && isscalar(mean_squared_error))
assert(mean_squared_error>0)

%% DEMO case 10002: constant input corrupted by random walk and white noise
fprintf(1,'DEMO case 10002: constant input corrupted by random walk and white noise\n');
time_vector = (0:0.02:100)'; % times at which the error is wanted [s]
noise_model = 2;             % 2: constant input corrupted by random walk and white noise

mean_squared_error = fcn_AVAR_mseMA(power_spectral_density,random_walk_coefficient,window_length,sampling_interval,noise_model,time_vector);

assert(isequal(size(mean_squared_error),size(time_vector)))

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

%% TEST case 20001: model 1 matches the sample by sample value
fprintf(1,'TEST case 20001: model 1 matches the sample by sample value\n');
window_length = 1024;
calculated = fcn_AVAR_mseMA(0.0004,0.02,window_length,0.02,1);
% The error at the newest sample is x(k) minus the window's average, so the
% random step j samples back counts with weight j/window_length
step_weights = (1:window_length-1)'/window_length;
expected = 0.0004/(window_length*0.02) + 0.02^2*0.02*sum(step_weights.^2);
assert(abs(calculated/expected-1)<0.01)

%% TEST case 20002: model 2, window full, matches the sample by sample value
fprintf(1,'TEST case 20002: model 2, window full, matches the sample by sample value\n');
window_length = 1024;
time_step     = 4096;
calculated = fcn_AVAR_mseMA(0.0004,0.02,window_length,0.02,2,time_step*0.02);
expected   = fcn_INTERNAL_expectedConstantInputMSE(0.0004,0.02,window_length,0.02,time_step);
assert(abs(calculated/expected-1)<0.01)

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

%% BUG case: MAFilter W006: at early times, before the window is full, model 2 went negative
% The random walk is zero at time 0 and the filter has samples from before
% time 0, as in MAFilter's script_AVAR_analyzeCONSTANTinMAfilter.
fprintf(1,'BUG case: MAFilter W006, model 2 at early times\n');
window_length = 1024;
for time_step = [0 1 256 512 1023 1024]
    calculated = fcn_AVAR_mseMA(0.0004,0.02,window_length,0.02,2,time_step*0.02);
    expected   = fcn_INTERNAL_expectedConstantInputMSE(0.0004,0.02,window_length,0.02,time_step);
    fprintf(1,'W006 time step %4d: calculated %9.6f, expected %9.6f\n',time_step,calculated,expected);
    assert(calculated>=0)
    assert(abs(calculated/expected-1)<0.01)
end

%% Fail conditions
if 1==0
    % Too few inputs
    fcn_AVAR_mseMA(0.0004,0.02,64,0.02);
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

%% fcn_INTERNAL_expectedConstantInputMSE
function expected = fcn_INTERNAL_expectedConstantInputMSE(power_spectral_density,...
                    random_walk_coefficient,window_length,sampling_interval,time_step)
% Mean of the squared error of the window's average, when the random walk is
% zero at sample 0 and also exists before it.
window_samples = (time_step-window_length+1:time_step)'; % samples in the window
random_steps   = min([window_samples; 0])+1:max([window_samples; 1]); % step s joins samples s-1 and s
% A sample after 0 holds all steps from 1 up to itself; a sample before 0
% holds, with a minus sign, all steps from the next one up to 0
contribution = (random_steps>=1 & window_samples>=random_steps) - ...
               (random_steps<=0 & window_samples<random_steps);
step_weights = mean(contribution,1);
expected = power_spectral_density/(window_length*sampling_interval) + ...
           random_walk_coefficient^2*sampling_interval*sum(step_weights.^2);
end % Ends fcn_INTERNAL_expectedConstantInputMSE
