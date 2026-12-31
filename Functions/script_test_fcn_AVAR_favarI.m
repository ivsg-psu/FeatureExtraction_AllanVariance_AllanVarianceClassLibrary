%% script_test_fcn_AVAR_favarI.m
% This script tests the function 'fcn_AVAR_favarI'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_favarI
%   % * Added checks of the numbers, which run before the examples
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_favarI
%   % * Added cases for trimmed data, too long intervals or bad times
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_favarI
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

number_of_time_steps = 2^15+1; % Length of the data
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-3)'; % list of correlation intervals

%% DEMO case: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
synthesis_method       = 'missing_data';
upsampling_factor      = 25;
ireg_time_vector       = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_white_noise, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 12345); % calculate allan variance of irregularly sampled data using FAVAR

%% DEMO case: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency      = 20; % [Hz]
synthesis_method        = 'missing_data';
upsampling_factor       = 25;
ireg_time_vector        = [];
[ireg_random_walk, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize random walk

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_random_walk, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 12346); % calculate allan variance of irregularly sampled data using FAVAR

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
assert(max(abs(fcn_AVAR_favarI(handData,ones(5,1),[1; 2],-1)-[7/3; 8]))<1e-12);
% With 2 samples in the third step, interval 1 has weights 1, 2, 2:
%   0.5*(1*1 + 2*4 + 2*9)/(1+2+2) = 2.7
assert(abs(fcn_AVAR_favarI(handData,[1; 1; 2; 1; 1],1,-1)-2.7)<1e-12);
fprintf(1,'Number checks passed.\n');

%% TEST case: Error in 'data'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
synthesis_method       = 'missing_data';
upsampling_factor      = 25;
ireg_time_vector       = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_white_noise, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
data = [data; 1];
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 22347); % calculate allan variance of irregularly sampled data using FAVAR

%% TEST case: Error in 'weights'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
synthesis_method       = 'missing_data';
upsampling_factor      = 25;
ireg_time_vector       = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_white_noise, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
weights = [weights; 1];
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 22348); % calculate allan variance of irregularly sampled data using FAVAR

%% TEST case: Error in 'list_of_correlation_intervals'
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
synthesis_method       = 'missing_data';
upsampling_factor      = 25;
ireg_time_vector       = [];
[ireg_white_noise, ireg_time_vector] = ...
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps, synthesis_method, ...
    upsampling_factor, ireg_time_vector); % synthesize white noise

min_independent_variable = 0;
max_independent_variable = (number_of_time_steps-1)/sampling_frequency;
[data, weights] = ...
    fcn_AVAR_irregular2regularWeightedData(ireg_white_noise, ...
    ireg_time_vector, 1/sampling_frequency, min_independent_variable, ...
    max_independent_variable);
list_of_correlation_intervals = [list_of_correlation_intervals; 100];
fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, 22349); % calculate allan variance of irregularly sampled data using FAVAR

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

data = randn(1025,1);
weights = ones(1025,1);
list_of_correlation_intervals = [1; 2; 4; 8]; % [samples]
normalResults = cell(1,2); % one cell for each output
rng(1)
[normalResults{:}] = fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, []);
assert(isnumeric(normalResults{1}) && ~isempty(normalResults{1}));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

fastResults = cell(1,2);
rng(1)
[fastResults{:}] = fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, -1);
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
    fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, []);
end
slow_method = toc;

% Fast mode, figNum=-1
tic;
for ith_test = 1:Niterations
    fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, -1);
end
fast_method = toc;

% Input checks turned off by environment variable
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0');
tic;
for ith_test = 1:Niterations
    fcn_AVAR_favarI(data, weights, list_of_correlation_intervals, []);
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

%% BUG case: lists that start above 2 gave wrong values
% Lists that start above 2 gave wrong values, with no warning
checkData = randn(1025,1);
for firstInterval = [1 2 4 8 16]
    checkList = firstInterval*[1; 2; 4];
    expected  = fcn_AVAR_avar(checkData,checkList,-1); % standard algorithm
    fastAvar  = fcn_AVAR_favarI(checkData,ones(1025,1),checkList,-1);
    assert(max(abs(fastAvar-expected)./expected)<1e-10);
end

%% BUG case: trimmed data replaced the caller's interval list
% When data is trimmed (here from 1000 to 513 points), the caller's
% interval list was replaced by another, longer one
savedWarnings = warning('off','all'); % the trimming warning is expected here
checkData = randn(1000,1);
expected  = fcn_AVAR_avar(checkData(1:513),[1; 2; 4],-1);
trimmedAvar = fcn_AVAR_favarI(checkData,ones(1000,1),[1; 2; 4],-1);
assert(isequal(size(trimmedAvar),[3 1]) && max(abs(trimmedAvar-expected)./expected)<1e-10);
% An interval too long for the data gave 0
% An interval so long that no two of them fit in the data must give NaN
checkList = 2.^(0:9)';
assert(isequal(isnan(fcn_AVAR_favarI(checkData,ones(1000,1),checkList,-1)),2*checkList>=513));
warning(savedWarnings);

%% Fail conditions
if 1==0
    % Too few inputs
    fcn_AVAR_favarI();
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
