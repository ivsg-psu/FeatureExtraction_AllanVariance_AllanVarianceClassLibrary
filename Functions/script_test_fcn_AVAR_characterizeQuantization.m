%% script_test_fcn_AVAR_characterizeQuantization.m
% This script tests the function 'fcn_AVAR_characterizeQuantization'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_characterizeQuantization
%   % * Added checks of the numbers, which run before the examples
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_characterizeQuantization
%   % * Sections as in IVSG template v1.11 (test script v1.3)

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

%% Set up the workspace
clear all %#ok<CLALL>
close all
clc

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

%% DEMO case: Estimate the coefficient of simulated noise: Quantization Noise
% Define constants and parameters
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frquency  = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20; % [Hz]
number_of_time_steps   = 16385;

% Noise generation: Quantization Noise
[quantization_noise,rate_quantization_noise,quantization_noise_coefficient] = ...
    fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frquency,...
    power_spectral_density,sampling_frequency,number_of_time_steps);

% Allan variance: Quantization Noise
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-2)'; % A vector of correlation intervals
list_of_correlation_time      = list_of_correlation_intervals/sampling_frequency; % A vector of correlation time

avar = fcn_AVAR_avar(rate_quantization_noise(1:end-1),list_of_correlation_intervals); % calculate allan variance

% Noise characterization: Quantization Noise
est_quantization_noise_coefficient = fcn_AVAR_characterizeQuantization(avar, ...
                                     list_of_correlation_time,12345); % estimate noise coefficient

fprintf('True quantization noise coeffecient is %d\n', quantization_noise_coefficient)
fprintf('Estimated quantization noise coefficient is %d\n', est_quantization_noise_coefficient);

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
times = 0.05*2.^(0:6)'; % correlation times [s]
% An exact AVAR, 3*coefficient^2/time^2, must give its own coefficient back
assert(abs(fcn_AVAR_characterizeQuantization(3*0.01^2./times.^2,times,-1)/0.01-1)<1e-10);
fprintf(1,'Number checks passed.\n');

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

avar = 0.0025./(0.05*[1; 2; 4; 8]); % the AVAR of white noise [unit^2]
list_of_correlation_time = 0.05*[1; 2; 4; 8]; % [s]
normalResults = cell(1,1); % one cell for each output
rng(1)
[normalResults{:}] = fcn_AVAR_characterizeQuantization(avar, list_of_correlation_time, []);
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
[fastResults{:}] = fcn_AVAR_characterizeQuantization(avar, list_of_correlation_time, -1);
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
    fcn_AVAR_characterizeQuantization(avar, list_of_correlation_time, []);
end
slow_method = toc;

% Fast mode, figNum=-1
tic;
for ith_test = 1:Niterations
    fcn_AVAR_characterizeQuantization(avar, list_of_correlation_time, -1);
end
fast_method = toc;

% Input checks turned off by environment variable
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0');
tic;
for ith_test = 1:Niterations
    fcn_AVAR_characterizeQuantization(avar, list_of_correlation_time, []);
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
    fcn_AVAR_characterizeQuantization();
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
