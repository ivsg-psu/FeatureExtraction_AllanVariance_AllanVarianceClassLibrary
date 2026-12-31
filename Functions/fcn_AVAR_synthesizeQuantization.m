function [quantization_noise,rate_quantization_noise,quantization_noise_coefficient,time_vector] = ...
            fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frequency,...
            power_spectral_density,sampling_frequency,number_of_time_steps,varargin)
%% fcn_AVAR_synthesizeQuantization
%   This function synthesizes quantization by modeling it as white noise.
%
% FORMAT:
%   [quantization_noise,rate_quantization_noise,quantization_noise_coefficient,time_vector] = ...
%   fcn_AVAR_synthesizeQuantization(K,signal_amplitude,signal_frquency,...
%   power_spectral_density,sampling_frequency,number_of_time_steps);
%
% INPUTS:
%   K: A constant in the interval (1,2)
%   signal_amplitude: Amplitude of sine wave [Hz].
%   signal_frequency: Frequency of sine wave [Hz].
%   power_spectral_density: Power spectral density of white noise [unit^2 s].
%   sampling_frequency: Sampling frequency of the output [Hz].
%   number_of_time_steps: Desired length of ouput.
%   varargin: figure number for debugging.
%
% OUTPUTS:
%   quantization_noise: A 'number_of_time_stepsx1' vector of quantization noise.
%   rate_quantization_noise: A 'number_of_time_stepsx1' vector of rate of quantization noise.
%   quantization_noise_coefficient: Quantization noise coefficient.
%   time_vector: time stamp for 'quantization_noise'.
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_synthesizeQuantization.m for a full test suite.
%
% Author:  Satya Prasad (spmaddipatla@gmail.com)
% Updated: 2026/01/19

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_synthesizeQuantization
%   % * Type texts for DebugTools' input check written as its list gives
%   %   % them: same checks, no more warnings
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_AVAR_synthesizeQuantization
%   % * Plotting calls name their figure and axes; the plot is unchanged

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the fig_num variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
MIN_NARGIN = 6; % The smallest Number of argument inputs to the function
MAX_NARGIN = 7; % The largest Number of argument inputs to the function
flag_max_speed = 0; % The default. This runs code with all error checking
flag_do_debug  = 0; % The default. This runs code with no plotting
if (nargin==MAX_NARGIN && isequal(varargin{end},-1))
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_LAPS_FLAG_DO_DEBUG = getenv("MATLABFLAG_AVAR_FLAG_DO_DEBUG");
    MATLABFLAG_LAPS_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_AVAR_FLAG_CHECK_INPUTS");
    if ~isempty(MATLABFLAG_LAPS_FLAG_DO_DEBUG) && ~isempty(MATLABFLAG_LAPS_FLAG_CHECK_INPUTS)
        flag_do_debug = str2double(MATLABFLAG_LAPS_FLAG_DO_DEBUG);
        flag_check_inputs = str2double(MATLABFLAG_LAPS_FLAG_CHECK_INPUTS);
    end % NOTE: END IF statment '~isempty(MATLABFLAG_LAPS_FLAG_DO_DEBUG) && ~isempty(MATLABFLAG_LAPS_FLAG_CHECK_INPUTS)'
end % NOTE: END IF statment '(nargin==MAX_NARGIN && isequal(varargin{end},-1))'

if 1==flag_do_debug % If debugging is on, print on entry/exit to the function
    st = dbstack; %#ok<*UNRCH>
    fprintf(1, 'STARTING function: %s, in file: %s\n', st(1).name, st(1).file);
end % NOTE: END IF statment 'flag_do_debug'

%% Check input arguments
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
    % Are there the right number of inputs?
    narginchk(MIN_NARGIN,MAX_NARGIN);
    
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(K,'quantization constant');
    catch ME
        assert(strcmp(ME.message,...
            'The K input must be a number in the interval [1,2]'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    % Check the 'signal_amplitude' input
    fcn_DebugTools_checkInputsToFunctions(signal_amplitude,'strictlypositive_1column_of_numbers',1)
    % Check the 'signal_frequency' input
    fcn_DebugTools_checkInputsToFunctions(signal_frequency,'strictlypositive_1column_of_numbers',1)
    % Check the 'power_spectral_density' input
    fcn_DebugTools_checkInputsToFunctions(power_spectral_density,'strictlypositive_1column_of_numbers',1)
    % Check the 'sampling_frequency' input
    fcn_DebugTools_checkInputsToFunctions(sampling_frequency,'strictlypositive_1column_of_numbers',1)
    % Check the 'number_of_time_steps' input
    fcn_DebugTools_checkInputsToFunctions(number_of_time_steps,'strictlypositive_1column_of_integers',1)
end % NOTE: END IF statement '(0==flag_max_speed && 1==flag_check_inputs)'

% Does user want to show the plots?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed && nargin==MAX_NARGIN)
    temp = varargin{end};
    if ~isempty(temp) % Did the user NOT give an empty figure number?
        fig_num = temp;
        flag_do_plots = 1;
    end % NOTE: END IF statement '~isempty(temp)'
end % NOTE: END IF statement '(0==flag_max_speed && nargin==MAX_NARGIN)'

%% Synthesize Quantization Noise
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Derived parameters
sampling_interval = 1/sampling_frequency; % [seconds]
time_vector       = sampling_interval*(0:number_of_time_steps-1)';
% variance of white noise
variance_white_noise = power_spectral_density*sampling_frequency;

%% Input signal
mean_white_noise = 0; % default value
white_noise  = normrnd(mean_white_noise,sqrt(variance_white_noise),...
                       number_of_time_steps,1); % white noise
input_signal = signal_amplitude*sin(2*pi*signal_frequency*time_vector) + white_noise;

%% Determine "q" based on condition of whiteness
% Model quantization noise as white noise
E = mean(abs(diff(input_signal)/sampling_interval));
q = K*E*sampling_interval; % Quantum step-size

quantization_noise_coefficient = sqrt(q^2/12); % Quantization noise coefficient

%% Noise synthesis: Quantization noise
output_signal      = q*round(input_signal/q);
quantization_noise = input_signal - output_signal;
rate_quantization_noise = [diff(quantization_noise)/sampling_interval; NaN];

%% Any debugging?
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
    mag_lb = min(quantization_noise);
    mag_ub = max(quantization_noise);
    mag_range = mag_ub-mag_lb;
    
    plotFigure = figure(fig_num);
    clf(plotFigure);
    width = 540; height = 600; right = 100; bottom = 100;
    set(plotFigure, 'position', [right, bottom, width, height])
    plotAxes = subplot(2,1,1,'Parent',plotFigure);
    hold(plotAxes,'on');
    grid(plotAxes,'on');
    plot(plotAxes,time_vector,input_signal,'r','Linewidth',1.2)
    plot(plotAxes,time_vector,output_signal,'b--','Linewidth',1.2)
    set(plotAxes,'FontSize',13)
    ylabel(plotAxes,'Sinusoid Signal $[Unit]$','Interpreter','latex','FontSize',18)
    legend(plotAxes,'Input','Output','Interpreter','latex','FontSize',13)
    
    plotAxes = subplot(2,1,2,'Parent',plotFigure);
    hold(plotAxes,'on');
    grid(plotAxes,'on');
    plot(plotAxes,time_vector,quantization_noise,'b.','MarkerSize',8)
    set(plotAxes,'FontSize',13)
    ylabel(plotAxes,'Quantization Noise $[Unit]$','Interpreter','latex','FontSize',18)
    xlabel(plotAxes,'Time $[s]$','Interpreter','latex','FontSize',18)
    xlim(plotAxes,[time_vector(1) time_vector(end)])
    ylim(plotAxes,[mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
end % NOTE: END IF statement 'flag_do_plots'

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % NOTE: END function 'fcn_AVAR_synthesizeQuantization'