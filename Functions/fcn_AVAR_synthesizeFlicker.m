function [bias_instability,flicker_noise,time_vector] = ...
    fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
    sampling_frequency,number_of_time_steps,fig_num,options)
%% fcn_AVAR_synthesizeFlicker
%   This function synthesizes flicker noise characterized by 
%   'flicker_noise_coefficient'. Flicker noise in measurement rate results 
%   bias instability in measurement.
%
% FORMAT:
%   [bias_instability,flicker_noise,time_vector] = ...
%   fcn_AVAR_synthesizeFlicker(flicker_noise_coefficient,flicker_frequency,...
%   sampling_frequency,number_of_time_steps,Seed=5,FigNum=1)
%
% INPUTS:
%   flicker_noise_coefficient: Noise coefficient for flicker [unit/s].
%   flicker_frequency: Flicker frequency [Hz].
%   sampling_frequency: Sampling frequency of the output [Hz].
%   number_of_time_steps: Desired length of ouput.
%
%   (OPTIONAL INPUTS, by name, in any order)
%
%   Seed: a whole number, 0 or larger. The same seed gives the same random
%   numbers at every call, and MATLAB's own random numbers are left alone.
%   Default, or []: the numbers come from MATLAB's current random stream.
%   WARNING: two functions given the same seed draw the SAME random numbers.
%   White noise and a random walk made with one seed and then added are not
%   independent, and that changes the Allan variance of the sum. Use a
%   different seed for each signal, and for each repetition in a loop.
%
%   FigNum: figure number to plot into. [] (the default) makes no plot; -1
%   also skips the input checks (fast mode). The figure number may still be
%   given without its name as the last input, for existing callers.
%
% OUTPUTS:
%   bias_instability: A 'number_of_time_steps x 1' vector of bias instability.
%   flicker_noise: A 'number_of_time_steps x 1' vector of flicker noise.
%   time_vector: time stamp for 'bias_instability' and 'flicker_noise'.
%
% DEPENDENCIES:
%   fcn_DebugTools_checkInputsToFunctions
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_synthesizeFlicker.m for a full test suite.
%
% This function was written on or before 2026_01_19 by Satya Prasad
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_synthesizeFlicker
%   % * Type texts for DebugTools' input check written as its list gives
%   %   % them: same checks, no more warnings
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_synthesizeFlicker
%   % * Plotting calls name their figure and axes; the plot is unchanged
%   % * New options by name, Seed and FigNum. Calls without them give the
%   %   % same numbers as before
%   % * Layout as in IVSG template v1.11: section titles, header, flag names

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

arguments
    flicker_noise_coefficient
    flicker_frequency
    sampling_frequency
    number_of_time_steps
    fig_num = []        % the figure number in its old place, for existing callers
    options.Seed = []   % for the same random numbers at every call
    options.FigNum = []
end

%% Debugging and Input checks

% The figure number can come in two ways; use the one that was given
if ~isempty(options.FigNum)
    if ~isempty(fig_num)
        error('AVAR:synthesizeFlicker:figNumTwice', ...
            'The figure number is given twice, by name and as the last input. Give it once.');
    end % NOTE: END IF statement '~isempty(fig_num)'
    fig_num = options.FigNum;
end % NOTE: END IF statement '~isempty(options.FigNum)'

% Check if flag_max_speed set. This occurs if the figure number is -1,
% which is not a valid figure number.
flag_max_speed = 0; % The default. This runs code with all error checking
flag_do_debug  = 0; % The default. This runs code with no plotting
if isequal(fig_num,-1)
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_AVAR_FLAG_DO_DEBUG = getenv("MATLABFLAG_AVAR_FLAG_DO_DEBUG");
    MATLABFLAG_AVAR_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_AVAR_FLAG_CHECK_INPUTS");
    if ~isempty(MATLABFLAG_AVAR_FLAG_DO_DEBUG) && ~isempty(MATLABFLAG_AVAR_FLAG_CHECK_INPUTS)
        flag_do_debug = str2double(MATLABFLAG_AVAR_FLAG_DO_DEBUG);
        flag_check_inputs = str2double(MATLABFLAG_AVAR_FLAG_CHECK_INPUTS);
    end % NOTE: END IF statment '~isempty(MATLABFLAG_AVAR_FLAG_DO_DEBUG) && ~isempty(MATLABFLAG_AVAR_FLAG_CHECK_INPUTS)'
end % NOTE: END IF statment 'isequal(fig_num,-1)'

if 1==flag_do_debug % If debugging is on, print on entry/exit to the function
    st = dbstack; %#ok<*UNRCH>
    fprintf(1, 'STARTING function: %s, in file: %s\n', st(1).name, st(1).file);
end % NOTE: END IF statment 'flag_do_debug'

%% check input arguments?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _       
%  |_   _|                 | |      
%    | |  _ __  _ __  _   _| |_ ___ 
%    | | | '_ \| '_ \| | | | __/ __|
%   _| |_| | | | |_) | |_| | |_\__ \
%  |_____|_| |_| .__/ \__,_|\__|___/
%              | |                  
%              |_| 
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if (0==flag_max_speed && 1==flag_check_inputs)
    % Check the 'Seed' option
    if ~isempty(options.Seed) && ~(isnumeric(options.Seed) && ...
            isscalar(options.Seed) && isreal(options.Seed) && ...
            options.Seed>=0 && options.Seed<2^32 && options.Seed==floor(options.Seed))
        error('AVAR:synthesizeFlicker:badSeed', ...
            'The Seed must be one whole number, from 0 to 4294967295.');
    end % NOTE: END IF statement '~isempty(options.Seed)'
    
    % Check the 'flicker_noise_coefficient' input
    fcn_DebugTools_checkInputsToFunctions(flicker_noise_coefficient,'strictlypositive_1column_of_numbers',1)
    % Check the 'flicker_frequency' input
    fcn_DebugTools_checkInputsToFunctions(flicker_frequency,'strictlypositive_1column_of_numbers',1)
    % Check the 'sampling_frequency' input
    fcn_DebugTools_checkInputsToFunctions(sampling_frequency,'strictlypositive_1column_of_numbers',1)
    % Check the 'number_of_time_steps' input
    fcn_DebugTools_checkInputsToFunctions(number_of_time_steps,'strictlypositive_1column_of_integers',1)
end % NOTE: END IF statement '(0==flag_max_speed && 1==flag_check_inputs)'

% Does user want to show the plots?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed && ~isempty(fig_num))
    flag_do_plots = 1;
end % NOTE: END IF statement '(0==flag_max_speed && ~isempty(fig_num))'

%% Main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Synthesize Flicker
% The random numbers: from MATLAB's own stream, or, with a seed, from a
% stream made only for this call
if isempty(options.Seed)
    random_stream = RandStream.getGlobalStream;
else
    random_stream = RandStream('mt19937ar','Seed',double(options.Seed));
end % NOTE: END IF statement 'isempty(options.Seed)'

%% Default parameters
% power-coefficient for power-spectral density.
% alpha lies between 0 and 2. But typically equals 1.
% This function works only for alpha equals 1.
alpha = 1;

%% Derived parameters
number_of_terms        = floor(sampling_frequency/flicker_frequency);
power_spectral_density = flicker_noise_coefficient^2;
variance_white_noise   = power_spectral_density; % variance of white noise
sampling_interval      = 1/sampling_frequency; % [seconds]

%% Noise synthesis: Flicker Noise
% IIR filter coefficients
a_vector = zeros(1,number_of_terms);
for k = 1:number_of_terms
    if 1==k
        a_vector(k) = (k-1-alpha/2)*(1/k); % a_1 with assumption a_0 = 1;
    else
        a_vector(k) = (k-1-alpha/2)*(a_vector(k-1)/k); % a_2, a_3, ....
    end % NOTE: END IF statement '1==k'
end % NOTE: END FOR loop 'number_of_terms'

mean_white_noise = 0; % default value
white_noise   = mean_white_noise + sqrt(variance_white_noise)*randn(random_stream,number_of_time_steps,1); % white noise
flicker_noise = filter(1,[1,a_vector],white_noise); % flicker_noise
bias_instability = cumsum(flicker_noise*sampling_interval); % bias instability
time_vector   = sampling_interval*(0:number_of_time_steps-1)';

%% Plot the results (for debugging)?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _                 
%  |  __ \     | |                
%  | |  | | ___| |__  _   _  __ _ 
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_.__/ \__,_|\__, |
%                            __/ |
%                           |___/ 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if flag_do_plots
    mag_lb = min(bias_instability);
    mag_ub = max(bias_instability);
    mag_range = mag_ub-mag_lb;
    
    plotFigure = figure(fig_num);
    clf(plotFigure);
    width = 540; height = 600; right = 100; bottom = 100;
    set(plotFigure, 'position', [right, bottom, width, height])
    plotAxes = subplot(2,1,1,'Parent',plotFigure);
    hold(plotAxes,'on');
    grid(plotAxes,'on');
    plot(plotAxes,time_vector,bias_instability,'b','Linewidth',1.2)
    set(plotAxes,'FontSize',13)
    ylabel(plotAxes,'Measurement $[Unit]$','Interpreter','latex','FontSize',18)
    xlim(plotAxes,[time_vector(1) time_vector(end)])
    ylim(plotAxes,[mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
    
    mag_lb = min(flicker_noise);
    mag_ub = max(flicker_noise);
    mag_range = mag_ub-mag_lb;
    plotAxes = subplot(2,1,2,'Parent',plotFigure);
    hold(plotAxes,'on');
    grid(plotAxes,'on');
    plot(plotAxes,time_vector,flicker_noise,'b','Linewidth',0.7)
    set(plotAxes,'FontSize',13)
    ylabel(plotAxes,'Measurement Rate $[Unit/s]$','Interpreter','latex','FontSize',18)
    xlabel(plotAxes,'Time $[s]$','Interpreter','latex','FontSize',18)
    xlim(plotAxes,[time_vector(1) time_vector(end)])
    ylim(plotAxes,[mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
end % NOTE: END IF statement 'flag_do_plots'

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % Ends main function
