function [quantization_noise,rate_quantization_noise,quantization_noise_coefficient] = ...
            fcn_AVAR_generateQuantization(K,signal_amplitude,signal_frequency,...
            power_spectral_density,sampling_frequency,number_of_time_steps,varargin)
%% fcn_AVAR_generateQuantization
%   This function generates quantization by modeling it as white noise.
%
% FORMAT:
%   [quantization_noise,rate_quantization_noise,quantization_noise_coefficient] = ...
%   fcn_AVAR_generateQuantization(K,signal_amplitude,signal_frquency,...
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
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_generateQuantization.m for a full test suite.
%
% This function was written on 2021_05_14 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

flag_do_debug = 0; % Flag to plot the results for debugging
flag_do_plot  = 0; % Flag to plot the results
flag_check_inputs = 1; % Flag to perform input checking

if flag_do_debug
    st = dbstack; %#ok<*UNRCH>
    fprintf(1, 'STARTING function: %s, in file: %s\n', st(1).name, st(1).file);
end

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
    % Are there the right number of inputs?
    if 6>nargin || 7<nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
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
        fcn_AVAR_checkInputsToFunctions(sampling_frequency,'positive integer');
    catch ME
        assert(strcmp(ME.message,...
            'The sampling_frequency input must be a positive integer'));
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
end

% Does the user want to make a plot at the end?
if 7 == nargin
    fig_num = varargin{end};
    flag_do_plot = 1;
else
    if flag_do_debug
        fig = figure;
        fig_for_debug = fig.Number;
        flag_do_plot = 1;
    end
end

%% Generate Quantization Noise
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

%% Input signal
input_signal = signal_amplitude*sin(2*pi*signal_frequency*time_vector);
white_noise  = fcn_AVAR_generateWhiteNoise(power_spectral_density,...
                sampling_frequency,number_of_time_steps);
input_signal = input_signal + white_noise;

%% Determine "q" based on condition of whiteness
% Model quantization noise as white noise
E = mean(abs(diff(input_signal)/sampling_interval));
q = K*E*sampling_interval; % Quantum step-size

quantization_noise_coefficient = sqrt(q^2/12); % Quantization noise coefficient

%% Synthesis of quantization noise
output_signal      = q.*round(input_signal./q);
quantization_noise = input_signal - output_signal;
rate_quantization_noise = [sampling_frequency*diff(quantization_noise); 0];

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
    plot(time_vector,input_signal,'b--','Linewidth',1.2)
    hold on
    plot(time_vector,output_signal,'r','Linewidth',1.2)
    grid on
    set(gca,'FontSize',13)
    ylabel('Sinusoid Signal $[Unit]$','Interpreter','latex','FontSize',18)
    legend('Input','Output','Interpreter','latex','FontSize',13)
    
    subplot(2,1,2)
    plot(time_vector,quantization_noise,'b','Linewidth',0.7)
    grid on
    set(gca,'FontSize',13)
    ylabel('Quantization Noise $[Unit]$','Interpreter','latex','FontSize',18)
    xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
    xlim([time_vector(1) time_vector(end)])
    ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
end

if flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end

end