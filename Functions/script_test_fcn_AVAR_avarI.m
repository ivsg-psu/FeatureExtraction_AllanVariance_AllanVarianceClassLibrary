%% script_test_fcn_AVAR_avarI.m
% This script tests the function 'fcn_AVAR_avarI'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_avarI
%   % * Added checks of the numbers, which run before the examples
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_avarI
%   % * Sections as in IVSG template v1.11 (test script v1.3)

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

%% Set up the workspace
clear all %#ok<CLALL>
close all
clc

% Set environment flags for input checking
% These are values to set if we want to check inputs or do debugging
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','1');

rng('default') % set random seeds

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

close all;
fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

number_of_time_steps = 2^15+1;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-3)'; % list of correlation intervals
synthesis_method = 'missing_data';

%% DEMO case: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
upsampling_factor      = 25;
ireg_time_vector       = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = ireg_white_noise;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = NaN;
fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 12345); % calculate allan variance of irregularly sampled data

%% DEMO case: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize random walk

data_x = ireg_random_walk;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = NaN;
fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 12346); % calculate allan variance of irregularly sampled data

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

close all;
fprintf(1,'Figure: 2XXXXXX: TEST cases\n');

%% TEST case: Number checks
rng('default') % the same random numbers at every run
% In fast mode (-1), so they need no DebugTools. script_test_AVAR_runAllTests
% runs this section and the BUG cases on their own.
% Worked by hand, for intervals 1 and 2. AVAR is half the mean square of
% the difference between neighboring means; the last point is not used.
%   interval 1: differences 1, 2, 3 -> 0.5*(1+4+9)/3 = 7/3
%   interval 2: means 1.5 and 5.5   -> 0.5*4^2/1     = 8
handData = [1; 2; 4; 7; 0];
% The same data, one point per second, must give the same AVAR
handAvar = fcn_AVAR_avarI(handData,(0:4)',[1; 2],1,0,4,-1);
assert(max(abs(handAvar-[7/3; 8]))<1e-12);
fprintf(1,'Number checks passed.\n');

%% TEST case: Error in 'data_x'
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = [ireg_white_noise, ireg_white_noise];
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = NaN;
messageText = '';
try
    fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
        min_time, max_time, 22347); % calculate allan variance of irregularly sampled data
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The data_x input must have')); % the error names the input

%% TEST case: Error in 'data_t'
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = ireg_white_noise;
data_t = -ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = NaN;
fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 22348); % calculate allan variance of irregularly sampled data

%% TEST case: Error in 'list_of_correlation_time'
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = ireg_white_noise;
data_t = ireg_time_vector;
list_of_correlation_time= [list_of_correlation_intervals, ...
    list_of_correlation_intervals]/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = NaN;
fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
    min_time, max_time, 22349); % calculate allan variance of irregularly sampled data

%% TEST case: Error in 'sampling_interval'
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = ireg_white_noise;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = -1/sampling_frequency;
min_time = NaN;
max_time = NaN;
messageText = '';
try
    fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
        min_time, max_time, 22350); % calculate allan variance of irregularly sampled data
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The sampling_interval input must be')); % the error names the input

%% TEST case: Error in 'min_time'
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = ireg_white_noise;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = -1;
max_time = NaN;
messageText = '';
try
    fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
        min_time, max_time, 22351); % calculate allan variance of irregularly sampled data
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The min_time input must be')); % the error names the input

%% TEST case: Error in 'max_time'
power_spectral_density  = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency      = 20; % [Hz]
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

data_x = ireg_white_noise;
data_t = ireg_time_vector;
list_of_correlation_time = list_of_correlation_intervals/sampling_frequency;
sampling_interval = 1/sampling_frequency;
min_time = NaN;
max_time = -1;
messageText = '';
try
    fcn_AVAR_avarI(data_x, data_t, list_of_correlation_time, sampling_interval, ...
        min_time, max_time, 22352); % calculate allan variance of irregularly sampled data
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The max_time input must be')); % the error names the input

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

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - NO FIGURE
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

data_x = randn(101,1);
data_t = (0:100)'; % [s]
normalResults = cell(1,1); % one cell for each output
rng(1)
[normalResults{:}] = fcn_AVAR_avarI(data_x, data_t, [1; 2], 1, 0, 100, []);
assert(isnumeric(normalResults{1}) && ~isempty(normalResults{1}));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

fastResults = cell(1,1);
rng(1)
[fastResults{:}] = fcn_AVAR_avarI(data_x, data_t, [1; 2], 1, 0, 100, -1);
assert(isequaln(fastResults,normalResults)); % the same numbers

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Compare speeds of normal mode, checks off by environment variable, and fast mode
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum); close(figNum);

Niterations = 20;
fprintf(1,'Timing %.0f calls in each of three modes (about 1 s)...\n', Niterations);

% The settings are put back afterward
old_check_inputs = getenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS');
old_do_debug     = getenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG');
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');

% Normal mode
tic;
for ith_test = 1:Niterations
    fcn_AVAR_avarI(data_x, data_t, [1; 2], 1, 0, 100, []);
end
slow_method = toc;

% Fast mode, figNum=-1
tic;
for ith_test = 1:Niterations
    fcn_AVAR_avarI(data_x, data_t, [1; 2], 1, 0, 100, -1);
end
fast_method = toc;

% Input checks turned off by environment variable
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0');
tic;
for ith_test = 1:Niterations
    fcn_AVAR_avarI(data_x, data_t, [1; 2], 1, 0, 100, []);
end
env_method = toc;

setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS',old_check_inputs);
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG',old_do_debug);

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

% Plot results as bar chart
speedFigure = figure(373737); clf(speedFigure);
speedAxes = axes('Parent',speedFigure);
barLabels = {'Normal mode','Checks off (environment variable)','Fast mode (figNum=-1)'};
X = categorical(barLabels);
X = reordercats(X,barLabels); % Forces bars to appear in this exact order, not alphabetized
Y = [slow_method env_method fast_method]*1000/Niterations;
bar(speedAxes,X,Y)
ylabel(speedAxes,'Execution time [ms]')
fprintf(1,'Average time per call (ms): normal %.3f, checks off %.3f, fast mode %.3f\n',Y(1),Y(2),Y(3));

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

%% BUG
% (none yet)

%% Fail conditions
if 1==0
    % Too few inputs
    fcn_AVAR_avarI();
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
