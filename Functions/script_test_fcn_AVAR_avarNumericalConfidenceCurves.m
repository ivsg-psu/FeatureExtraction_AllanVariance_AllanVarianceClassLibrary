%% script_test_fcn_AVAR_avarNumericalConfidenceCurves.m
% This script tests 'fcn_AVAR_avarNumericalConfidenceCurves' on different type of noise signals
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/20
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_avarNumericalConfidenceCurves
%   % * Added checks of the numbers, which run before the examples
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_avarNumericalConfidenceCurves
%   % * Added cases for trimmed data, too long intervals or bad times
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_avarNumericalConfidenceCurves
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
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');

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

number_of_time_steps = 16385;
p = floor(log2(number_of_time_steps));
list_of_correlation_intervals = 2.^(0:p-1)'; % list of correlation intervals

%% DEMO case: White Noise
power_spectral_density = 0.0025; % PSD of white noise [unit^2 s]
sampling_frequency     = 20; % [Hz]
confidence_coefficient = 0.95;
noise_type             = 'wn';
noise_properties.power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
noise_properties.sampling_frequency   = 20; % [Hz]
number_of_simulations  = 100;

white_noise = fcn_AVAR_synthesizeWhiteNoise(power_spectral_density, ...
    sampling_frequency, number_of_time_steps); % synthesize white noise
white_noise = white_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_avarNumericalConfidenceCurves(white_noise,list_of_correlation_intervals,...
    confidence_coefficient,noise_type,noise_properties,number_of_simulations,12345);

%% DEMO case: Random Walk
random_walk_coefficient = 0.025; % [unit/sqrt(s)]
sampling_frequency     = 20; % [Hz]
confidence_coefficient = 0.95;
noise_type             = 'rw';
noise_properties.random_walk_coefficient = 0.025; % [unit/sqrt(s)]
noise_properties.sampling_frequency      = 20; % [Hz]
number_of_simulations  = 100;

random_walk = fcn_AVAR_synthesizeRandomWalk(random_walk_coefficient, ...
    sampling_frequency, number_of_time_steps); % synthesize random walk
random_walk = random_walk(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_avarNumericalConfidenceCurves(random_walk,list_of_correlation_intervals,...
    confidence_coefficient,noise_type,noise_properties,number_of_simulations,12346);

%% DEMO case: Flicker
flicker_noise_coefficient = 0.0224; % [unit/s]
flicker_frequency      = 0.01; % [Hz]
sampling_frequency     = 20; % [Hz]
confidence_coefficient = 0.95;
noise_type             = 'fn';
noise_properties.flicker_noise_coefficient = 0.0224; % [unit/s]
noise_properties.flicker_frequency         = 0.01; % [Hz]
noise_properties.sampling_frequency        = 20; % [Hz]
number_of_simulations  = 100;

[~,flicker_noise] = fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient, flicker_frequency, ...
    sampling_frequency, number_of_time_steps);
flicker_noise = flicker_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_avarNumericalConfidenceCurves(flicker_noise,list_of_correlation_intervals,...
    confidence_coefficient,noise_type,noise_properties,number_of_simulations,12347);

%% DEMO case: Rate random walk
rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
sampling_frequency     = 20; % [Hz]
confidence_coefficient = 0.95;
noise_type             = 'rrw';
noise_properties.rate_random_walk_coefficient = 0.0001; % [unit/s^(3/2)]
noise_properties.sampling_frequency           = 20; % [Hz]

[~,random_walk,~] = fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,...
    sampling_frequency,number_of_time_steps);
random_walk = random_walk(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_avarNumericalConfidenceCurves(random_walk,list_of_correlation_intervals,...
    confidence_coefficient,noise_type,noise_properties,number_of_simulations,12348);

%% DEMO case: Quantizatiion noise
K = 1; % Should be in the range (1,2)
signal_amplitude = 3;
signal_frequency = 1;
power_spectral_density = (0.01*signal_amplitude)^2;
sampling_frequency     = 20.3; % [Hz]
confidence_coefficient = 0.95;
noise_type             = 'qn';
noise_properties.K = 1; % Should be in the range (1,2)
noise_properties.signal_amplitude = 3;
noise_properties.signal_frequency = 1;
noise_properties.power_spectral_density = (0.01*signal_amplitude)^2;
noise_properties.sampling_frequency     = 20.3; % [Hz]

[quantization_noise,~,~,~] = fcn_AVAR_synthesizeQuantization(K,signal_amplitude,...
    signal_frequency,power_spectral_density,sampling_frequency,number_of_time_steps);
quantization_noise = quantization_noise(number_of_time_steps-2^p:number_of_time_steps);
fcn_AVAR_avarNumericalConfidenceCurves(quantization_noise,list_of_correlation_intervals,...
    confidence_coefficient,noise_type,noise_properties,number_of_simulations,12349);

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
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0'); % functions called inside read this
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');
% With 1000 simulations the range must be close to the one from formulas
checkList   = [1; 2; 4; 8];
checkSignal = sqrt(0.0025*20)*randn(1025,1);
checkProperties.power_spectral_density = 0.0025; % [unit^2 s]
checkProperties.sampling_frequency     = 20;     % [Hz]
[~,lowerCurve,upperCurve] = fcn_AVAR_avarNumericalConfidenceCurves( ...
    checkSignal,checkList,0.95,'wn',checkProperties,1000,-1);
[~,lowerFormula,upperFormula] = fcn_AVAR_avarEmpiricalConfidenceCurves( ...
    checkSignal,checkList,0.95,'wn',-1);
assert(max(abs(lowerCurve./lowerFormula-1))<0.1 && max(abs(upperCurve./upperFormula-1))<0.1);
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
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

data = randn(1025,1);
list_of_correlation_intervals = [1; 2; 4; 8]; % [samples]
noise_properties.power_spectral_density = 0.0025; % [unit^2 s]
noise_properties.sampling_frequency = 20; % [Hz]
normalResults = cell(1,3); % one cell for each output
rng(1)
[normalResults{:}] = fcn_AVAR_avarNumericalConfidenceCurves(data, list_of_correlation_intervals, 0.95, 'wn', noise_properties, 10, []);
assert(isnumeric(normalResults{1}) && ~isempty(normalResults{1}));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

fastResults = cell(1,3);
rng(1)
[fastResults{:}] = fcn_AVAR_avarNumericalConfidenceCurves(data, list_of_correlation_intervals, 0.95, 'wn', noise_properties, 10, -1);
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
    fcn_AVAR_avarNumericalConfidenceCurves(data, list_of_correlation_intervals, 0.95, 'wn', noise_properties, 10, []);
end
slow_method = toc;

% Fast mode, figNum=-1
tic;
for ith_test = 1:Niterations
    fcn_AVAR_avarNumericalConfidenceCurves(data, list_of_correlation_intervals, 0.95, 'wn', noise_properties, 10, -1);
end
fast_method = toc;

% Input checks turned off by environment variable
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0');
tic;
for ith_test = 1:Niterations
    fcn_AVAR_avarNumericalConfidenceCurves(data, list_of_correlation_intervals, 0.95, 'wn', noise_properties, 10, []);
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

%% BUG case: trimmed data replaced the caller's interval list
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','0'); % functions called inside read this
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');
% When data is trimmed (here from 1000 to 513 points), the caller's
% interval list was replaced by another, longer one
savedWarnings = warning('off','all'); % the trimming warning is expected here
checkList = 2.^(0:9)';
[checkAvar,lowerCurve,upperCurve] = fcn_AVAR_avarNumericalConfidenceCurves( ...
    randn(1000,1),checkList,0.95,'wn',checkProperties,5,-1);
% The outputs match the list; NaN where an interval does not fit
assert(isequal(isnan([checkAvar lowerCurve upperCurve]),repmat(2*checkList>=513,1,3)));
warning(savedWarnings);
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');

%% Fail conditions
if 1==0
    % Too few inputs
    fcn_AVAR_avarNumericalConfidenceCurves();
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
