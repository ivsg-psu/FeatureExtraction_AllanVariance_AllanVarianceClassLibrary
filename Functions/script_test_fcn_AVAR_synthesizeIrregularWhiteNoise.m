%% script_test_fcn_AVAR_synthesizeIrregularWhiteNoise.m
% This script tests the function 'fcn_AVAR_synthesizeIrregularWhiteNoise'
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_synthesizeIrregularWhiteNoise
%   % * Added checks of the numbers, which run before the examples
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_synthesizeIrregularWhiteNoise
%   % * Added checks of the options Seed and FigNum, and an example

%% Prepare workspace
clear all %#ok<CLALL>
close all
clc

%% Set environment flags for input checking
% These are values to set if we want to check inputs or do debugging
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','1');

%% Intialization
rng('default') % set random seeds

%% Number checks
% These run first, in fast mode (-1), so they need no DebugTools.
[checkNoise,checkTime] = fcn_AVAR_synthesizeIrregularWhiteNoise(0.0025,20,1e5,'nonuniform_timestamp',[],[],-1);
assert(isequal(size(checkNoise),[1e5 1]) && isequal(size(checkTime),[1e5 1]));
assert(all(diff(checkTime)>=0));                 % times never go back
assert(abs(var(checkNoise)/(0.0025*20)-1)<0.05); % variance = psd*frequency
% With missing data the noise is made at the higher rate, 25*20 Hz
checkNoise = fcn_AVAR_synthesizeIrregularWhiteNoise(0.0025,20,1e5,'missing_data',25,[],-1);
assert(abs(var(checkNoise)/(0.0025*25*20)-1)<0.05);
% The options Seed and FigNum, by name
checkInputs  = {{0.0025,20,1000,'nonuniform_timestamp',[],[]}, ...
    {0.0025,20,1000,'missing_data',25,[]}};
expectedSums = [177.9351168901611 885.0321552680716]; % from release AVAR_2026_12_25b, with rng(5,'twister')
numOutputs   = 2;
for ithCase = 1:numel(checkInputs)
    theseInputs = checkInputs{ithCase};
    [seeded,seededAgain,otherSeed,seedOldForm,afterRng,emptySeed] = deal(cell(1,numOutputs));
    rng(7,'twister')
    stateBefore = rng;
    [seeded{:}]      = fcn_AVAR_synthesizeIrregularWhiteNoise(theseInputs{:},'Seed',5,'FigNum',-1);
    [seededAgain{:}] = fcn_AVAR_synthesizeIrregularWhiteNoise(theseInputs{:},'FigNum',-1,'Seed',5);
    [seedOldForm{:}] = fcn_AVAR_synthesizeIrregularWhiteNoise(theseInputs{:},-1,'Seed',5);
    [otherSeed{:}]   = fcn_AVAR_synthesizeIrregularWhiteNoise(theseInputs{:},'Seed',6,'FigNum',-1);
    assert(isequal(rng,stateBefore));                % MATLAB's own numbers are left alone
    assert(isequal(seeded,seededAgain,seedOldForm)); % same seed, same numbers
    assert(~isequal(seeded{1},otherSeed{1}));        % another seed, other numbers
    rng(5,'twister')
    [afterRng{:}] = fcn_AVAR_synthesizeIrregularWhiteNoise(theseInputs{:},-1);
    assert(isequal(seeded,afterRng));                % as rng(5) and a call without a seed
    rng(5,'twister')
    [emptySeed{:}] = fcn_AVAR_synthesizeIrregularWhiteNoise(theseInputs{:},'Seed',[],'FigNum',-1);
    assert(isequal(emptySeed,afterRng) && ~isequal(rng,stateBefore));
    assert(abs(sum(abs(afterRng{1}))/expectedSums(ithCase)-1)<1e-12);
end
% Wrong options are errors that say what is wrong
theseInputs = checkInputs{1};
badOptions = {{'Seed',-1},{'Seed',1.5},{'Seed',[1 2]},{'Seed','a'},{'Seed',NaN},{'Seed',2^32}, ...
    {-1,'FigNum',-1},{'Sed',5}};
for ithCase = 1:numel(badOptions)
    errorID = 'no error';
    try
        fcn_AVAR_synthesizeIrregularWhiteNoise(theseInputs{:},badOptions{ithCase}{:});
    catch ME
        errorID = ME.identifier;
    end
    if ithCase<=6
        assert(strcmp(errorID,'AVAR:synthesizeIrregularWhiteNoise:badSeed'));
    elseif 7==ithCase
        assert(strcmp(errorID,'AVAR:synthesizeIrregularWhiteNoise:figNumTwice'));
    else
        assert(~strcmp(errorID,'no error')); % a misspelled name
    end
end
fprintf(1,'Number checks passed.\n');
rng('default') % the examples below use the same random numbers as before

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
% DEMO figures start with 12344

%% Example 1-1: Reference (nonuniform_timestamp)
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'nonuniform_timestamp';
upsampling_factor    = [];
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12344); % synthesize white noise

%% Example 1-2: Reference (missing_data)
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12345); % synthesize white noise

%% Example 2: Increase 'power_spectral_density'
power_spectral_density = 0.005; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12346); % synthesize white noise

%% Example 3: Increase 'upsampling_factor'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 50;
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12347); % synthesize white noise

%% Example 4: Increase 'sampling_frequency'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 40; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12348); % synthesize white noise

%% Example 5: Error in 'power_spectral_density'
power_spectral_density = -0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = [];

messageText = '';
try
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
        number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12349); % synthesize white noise
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The power_spectral_density input must be')); % the error names the input

%% Example 6: Error in 'number_of_time_steps'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000.2;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = [];

messageText = '';
try
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
        number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12349); % synthesize white noise
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The number_of_time_steps input must be')); % the error names the input

%% Example 7: Error in 'upsampling_factor'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = -25;
ireg_time_vector     = [];

messageText = '';
try
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
        number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12349); % synthesize white noise
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The upsampling_factor input must be')); % the error names the input

%% Example 8: Error in 'ireg_time_vector'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = 20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = -1;

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
    number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12349); % synthesize white noise

%% Example 9: Error in 'sampling_frequency'
power_spectral_density = 0.0025; % PSD of white noise [unit^2-s]
sampling_frequency   = -20; % [Hz]
number_of_time_steps = 1000;
synthesis_method     = 'missing_data';
upsampling_factor    = 25;
ireg_time_vector     = [];

messageText = '';
try
    fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density,sampling_frequency,...
        number_of_time_steps,synthesis_method,upsampling_factor,ireg_time_vector,12349); % synthesize white noise
catch ME
    messageText = ME.message;
end
assert(contains(messageText,'The sampling_frequency input must be')); % the error names the input

%% Example: The same numbers at every call, with Seed
% Seed: any whole number, 0 or larger; use another one for each signal.
% FigNum: the figure to plot into
power_spectral_density = 0.0025;
sampling_frequency = 20;
number_of_time_steps = 1000;
synthesis_method = 'nonuniform_timestamp';
upsampling_factor = [];
ireg_time_vector = [];

fcn_AVAR_synthesizeIrregularWhiteNoise(power_spectral_density, sampling_frequency, number_of_time_steps, synthesis_method, upsampling_factor, ireg_time_vector, ...
    Seed=5, FigNum=12360);
assert(~isempty(findobj(findall(groot,'Type','figure','Number',12360),'Type','axes')));
