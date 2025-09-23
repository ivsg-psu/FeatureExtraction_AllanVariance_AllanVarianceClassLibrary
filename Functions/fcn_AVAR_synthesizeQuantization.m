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
% Author: Satya Prasad (szm888@psu.edu)
% Updated: 2025/08/23

MIN_NARGIN = 6;
MAX_NARGIN = 7;

% Are there the right number of inputs?
if MIN_NARGIN>nargin || MAX_NARGIN<nargin
    error('Incorrect number of input arguments')
end % NOTE: END IF statement 'MIN_NARGIN>nargin || MAX_NARGIN<nargin'

if MAX_NARGIN==nargin && 0<varargin{end}
    flag_do_debug = 1; % Flag for debugging
    flag_do_plot  = 1; % Flag to plot the results
    flag_check_inputs = 1; % Flag to perform input checking
    
    fig_num = varargin{end};
else
    flag_do_debug = 0; % Flag for debugging
    flag_do_plot  = 0; % Flag to plot the results
    flag_check_inputs = 0; % Flag to perform input checking
end % NOTE: END IF statement 'MAX_NARGIN==nargin && 0<varargin{end}'

if flag_do_debug
    st = dbstack; %#ok<*UNRCH>
    fprintf(1, 'STARTING function: %s, in file: %s\n', st(1).name, st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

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
if flag_check_inputs
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(K,'quantization constant');
    catch ME
        assert(strcmp(ME.message,...
            'The K input must be a number in the interval [1,2]'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(signal_amplitude,'positive');
    catch ME
        assert(strcmp(ME.message,...
            'The signal_amplitude input must be a positive number'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(signal_frequency,'positive');
    catch ME
        assert(strcmp(ME.message,...
            'The signal_frequency input must be a positive number'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(power_spectral_density,'positive');
    catch ME
        assert(strcmp(ME.message,...
            'The power_spectral_density input must be a positive number'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(sampling_frequency,'positive');
    catch ME
        assert(strcmp(ME.message,...
            'The sampling_frequency input must be a positive number'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(number_of_time_steps,'positive integer');
    catch ME
        assert(strcmp(ME.message,...
            'The number_of_time_steps input must be a positive integer'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end % NOTE: END IF statement 'flag_check_inputs'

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
if flag_do_plot
    mag_lb = min(quantization_noise);
    mag_ub = max(quantization_noise);
    mag_range = mag_ub-mag_lb;
    
    figure(fig_num)
    clf
    width = 540; height = 600; right = 100; bottom = 100;
    set(gcf, 'position', [right, bottom, width, height])
    subplot(2,1,1)
    hold on
    grid on
    plot(time_vector,input_signal,'r','Linewidth',1.2)
    plot(time_vector,output_signal,'b--','Linewidth',1.2)
    set(gca,'FontSize',13)
    ylabel('Sinusoid Signal $[Unit]$','Interpreter','latex','FontSize',18)
    legend('Input','Output','Interpreter','latex','FontSize',13)
    
    subplot(2,1,2)
    hold on
    grid on
    plot(time_vector,quantization_noise,'b.','MarkerSize',8)
    set(gca,'FontSize',13)
    ylabel('Quantization Noise $[Unit]$','Interpreter','latex','FontSize',18)
    xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
    xlim([time_vector(1) time_vector(end)])
    ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
end % NOTE: END IF statement 'flag_do_plot'

if flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % NOTE: END function 'fcn_AVAR_synthesizeQuantization'