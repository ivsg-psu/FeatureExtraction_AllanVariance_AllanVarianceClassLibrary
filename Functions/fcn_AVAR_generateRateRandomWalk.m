function [bias_instability,random_walk] = fcn_AVAR_generateRateRandomWalk(...
                                          rate_random_walk_coefficient,...
                                          sampling_frequency,...
                                          number_of_time_steps,varargin)
%% fcn_AVAR_generateRateRandomWalk
%   This function generates rate random walk noise characterized by 
%   'rate_random_walk_coefficient'. Random walk in measurement rate results 
%   bias instability in measurement.
%
% FORMAT:
%
%   [bias_instability,random_walk] = fcn_AVAR_generateRateRandomWalk(...
%                                    rate_random_walk_coefficient,...
%                                    sampling_frequency,...
%                                    number_of_time_steps)
%
% INPUTS:
%
%   rate_random_walk_coefficient: Noise coefficient for rate random walk [unit/s^(3/2)].
%   sampling_frequency: Sampling frequency of the output [Hz].
%   number_of_time_steps: Desired length of output.
%   varargin: figure number for debugging.
%
% OUTPUTS:
%
%   bias_instability: A 'number_of_time_steps x 1' vector of bias instability.
%   random_walk: A 'number_of_time_steps x 1' vector of random walk.
%
% EXAMPLES:
%
%   See the script:
%       script_test_fcn_AVAR_generateRateRandomWalk.m for a full test suite.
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
    if 3>nargin || 4<nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(rate_random_walk_coefficient,'positive');
    catch ME
        assert(strcmp(ME.message,...
            'The rate_random_walk_coefficient input must be a positive number'));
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
if 4 == nargin
    fig_num = varargin{end};
    flag_do_plot = 1;
else
    if flag_do_debug
        fig = figure;
        fig_for_debug = fig.Number;
        flag_do_plot = 1;
    end
end

%% Generate Rate Random Walk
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
power_spectral_density = rate_random_walk_coefficient^2;
% variance of white noise
variance_white_noise   = power_spectral_density*sampling_frequency;
sampling_interval      = 1/sampling_frequency; % [seconds]

%% Noise generation: Rate Random Walk
mean_white_noise = 0; % default value
% vector of measurement acceleration
measurement_acceleration = normrnd(mean_white_noise,...
                                   sqrt(variance_white_noise),...
                                   number_of_time_steps,1);
random_walk = cumsum([0; measurement_acceleration(1:number_of_time_steps-1)]...
                     *sampling_interval); % random walk
bias_instability = cumsum([0; random_walk(1:number_of_time_steps-1)]...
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
    
    mag_lb = min(random_walk);
    mag_ub = max(random_walk);
    mag_range = mag_ub-mag_lb;
    subplot(2,1,2)
    plot(time_vector,random_walk,'b','Linewidth',0.7)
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