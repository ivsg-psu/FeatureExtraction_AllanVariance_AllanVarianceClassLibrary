function [bias_instability,flicker_noise] = fcn_AVAR_generateFlicker(...
                                            flicker_noise_coefficient,...
                                            flicker_frequency,...
                                            sampling_frequency,...
                                            number_of_time_steps,varargin)
%% fcn_AVAR_generateFlicker
%   This function generates flicker noise characterized by 
%   'flicker_noise_coefficient'. Flicker noise in measurement rate results 
%   bias instability in measurement.
%
% FORMAT:
%
%   [bias_instability,flicker_noise] = fcn_AVAR_generateFlicker(...
%                                      flicker_noise_coefficient,...
%                                      flicker_frequency,...
%                                      sampling_frequency,...
%                                      number_of_time_steps)
%
% INPUTS:
%
%   flicker_noise_coefficient: Noise coefficient for flicker [unit/s].
%   flicker_frequency: Flicker frequency [Hz].
%   sampling_frequency: Sampling frequency of the output [Hz].
%   number_of_time_steps: Desired length of ouput.
%   varargin: figure number for debugging.
%
% OUTPUTS:
%
%   bias_instability: A 'number_of_time_steps x 1' vector of bias instability.
%   flicker_noise: A 'number_of_time_steps x 1' vector of flicker noise.
%
% EXAMPLES:
%
%   See the script:
%       script_test_fcn_AVAR_generateFlicker.m for a full test suite.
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
    if 4>nargin || 5<nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(flicker_noise_coefficient,'positive');
    catch ME
        assert(strcmp(ME.message,...
            'The flicker_noise_coefficient input must be a positive number'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(flicker_frequency,'positive');
    catch ME
        assert(strcmp(ME.message,...
            'The flicker_frequency input must be a positive number'));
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
end

% Does the user want to make a plot at the end?
if 5 == nargin
    fig_num = varargin{end};
    flag_do_plot = 1;
else
    if flag_do_debug
        fig = figure;
        fig_for_debug = fig.Number;
        flag_do_plot = 1;
    end
end

%% Generate Flicker
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Default parameters
% power-coefficient for power-spectral density.
% alpha must be lie between 0 and 2.
% This function works only for alpha equals 1.
alpha = 1;

%% Derived parameters
number_of_terms        = floor(sampling_frequency/flicker_frequency);
power_spectral_density = flicker_noise_coefficient^2;
variance_white_noise   = power_spectral_density; % variance of white noise
sampling_interval      = 1/sampling_frequency; % [seconds]

%% Noise generation: Flicker Noise
a_vector = zeros(number_of_terms,1);
for k = 1:number_of_terms
    if 1 == k
        a_vector(k) = (k-1-alpha/2)*(1/k); % a_1
    else
        a_vector(k) = (k-1-alpha/2)*(a_vector(k-1)/k); % a_2, a_3, ....
    end
end

mean_white_noise = 0; % default value
white_noise_vector = normrnd(mean_white_noise,sqrt(variance_white_noise),...
                             number_of_time_steps+number_of_terms,1); % white noise
temp_flicker_noise = zeros(number_of_time_steps+number_of_terms,1); % initialize variable to store flicker 
for i = number_of_terms+1:number_of_time_steps+number_of_terms
    temp_flicker_noise(i) = ...
        -sum(a_vector.*temp_flicker_noise(i-1:-1:i-number_of_terms))+...
        white_noise_vector(i); % flicker noise
end
flicker_noise = temp_flicker_noise(number_of_terms+1:end); % flicker noise of desired length
bias_instability = cumsum([0; flicker_noise(1:number_of_time_steps-1)]...
                          *sampling_interval); % bias instability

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
    time_vector = sampling_interval*(0:(number_of_time_steps-1))';
    mag_lb = min(bias_instability);
    mag_ub = max(bias_instability);
    mag_range = mag_ub-mag_lb;
    
    figure(fig_num)
    clf
    subplot(2,1,1)
    plot(time_vector,bias_instability,'b','Linewidth',1.2)
    grid on
    ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',11)
    % Get handle to current axes.
    ax = gca;
    % Set x and y font sizes.
    ax.XAxis.FontSize = 11;
    ax.YAxis.FontSize = 11;
    xlim([time_vector(1) time_vector(end)])
    ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
    
    mag_lb = min(flicker_noise);
    mag_ub = max(flicker_noise);
    mag_range = mag_ub-mag_lb;
    subplot(2,1,2)
    plot(time_vector,flicker_noise,'b','Linewidth',1.2)
    grid on
    ylabel('Measurement Rate $[Unit/s]$','Interpreter','latex','FontSize',11)
    xlabel('Time $[s]$','Interpreter','latex','FontSize',11)
    % Get handle to current axes.
    ax = gca;
    % Set x and y font sizes.
    ax.XAxis.FontSize = 11;
    ax.YAxis.FontSize = 11;
    xlim([time_vector(1) time_vector(end)])
    ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
    
end

if flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end

end