function [bias_instability,flicker_noise] = fcn_AVAR_generateFlicker(...
                                            flicker_noise_coefficient,...
                                            flicker_frequency,...
                                            sampling_frequency,...
                                            mean_white_noise,...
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
%                                      mean_white_noise,...
%                                      number_of_time_steps)
%
% INPUTS:
%
%   flicker_noise_coefficient: Noise coefficient for flicker [unit/s].
%   flicker_frequency: Flicker frequency [Hz].
%   sampling_frequency: Sampling frequency of the output [Hz].
%   mean_white_noise: Mean of white noise.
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
%
% TODO:
% 1) Need to have a fresh look into Flicker Noise.

flag_do_debug = 0; % Flag to plot the results for debugging
flag_check_inputs = 1; % Flag to perform input checking

st = dbstack; %#ok<*UNRCH>
if flag_do_debug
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
    if 5>nargin || 6<nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
    fcn_AVAR_checkInputsToFunctions(flicker_noise_coefficient,'positive');
    fcn_AVAR_checkInputsToFunctions(flicker_frequency,'positive');
    fcn_AVAR_checkInputsToFunctions(sampling_frequency,'positive');
    fcn_AVAR_checkInputsToFunctions(mean_white_noise,'number');
    fcn_AVAR_checkInputsToFunctions(number_of_time_steps,'positive integer');
end

if 6 == nargin
    fig_num = varargin{1};
    flag_do_debug = 1;
elseif 1 == flag_do_debug
    fig = figure;
    fig_num = fig.Number;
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

white_noise_vector = normrnd(mean_white_noise,sqrt(variance_white_noise),...
                             number_of_time_steps,1); % white noise
flicker_noise = white_noise_vector; % initialize variable to store flicker 
for i = 2:number_of_time_steps
    for j = 1:min((i-1), number_of_terms)
        flicker_noise(i) = flicker_noise(i)-...
            a_vector(j)*flicker_noise(i-j); % flicker noise
    end
end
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
if flag_do_debug
    time_vector = sampling_interval*(0:(number_of_time_steps-1))';
    
    figure(fig_num)
    subplot(2,1,1)
    plot(time_vector,bias_instability)
    grid on
    ylabel('Measurement')
    title('Flicker Noise')
    
    subplot(2,1,2)
    plot(time_vector,flicker_noise)
    grid on
    xlabel('Time [s]')
    ylabel('Measurement Rate')
    
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end

end