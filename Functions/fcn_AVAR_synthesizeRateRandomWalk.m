function [bias_instability,random_walk,time_vector] = ...
    fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,...
    sampling_frequency,number_of_time_steps,varargin)
%% fcn_AVAR_synthesizeRateRandomWalk
%   This function synthesizes rate random walk noise characterized by 
%   'rate_random_walk_coefficient'. Random walk in measurement rate results 
%   bias instability in measurement.
%
% FORMAT:
%   [bias_instability,random_walk,time_vector] = ...
%   fcn_AVAR_synthesizeRateRandomWalk(rate_random_walk_coefficient,...
%   sampling_frequency,number_of_time_steps,varargin)
%
% INPUTS:
%   rate_random_walk_coefficient: Noise coefficient for rate random walk [unit/s^(3/2)].
%   sampling_frequency: Sampling frequency of the output [Hz].
%   number_of_time_steps: Desired length of output.
%   varargin: figure number for debugging. 'non-positive' means no debugging.
%
% OUTPUTS:
%   bias_instability: A 'number_of_time_steps x 1' vector of bias instability.
%   random_walk: A 'number_of_time_steps x 1' vector of random walk.
%   time_vector: time stamp for 'bias_instability' and 'random_walk'.
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_synthesizeRateRandomWalk.m for a full test suite.
%
% Author: Satya Prasad (szm888@psu.edu)
% Updated: 2025/08/22

MIN_NARGIN = 3;
MAX_NARGIN = 4;

% Are there the right number of inputs?
if MIN_NARGIN>nargin || MAX_NARGIN<nargin
    error('Incorrect number of input arguments')
end % NOTE: END IF statement 'MIN_NARGIN>nargin || MAX_NARGIN<nargin'

if MAX_NARGIN==nargin && 0<varargin{end}
    flag_do_debug = 1; % Flag to plot the results for debugging
    flag_do_plot  = 1; % Flag to plot the results
    flag_check_inputs = 1; % Flag to perform input checking
    
    fig_num = varargin{end};
else
    flag_do_debug = 0; % Flag to plot the results for debugging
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
end % NOTE: END IF statement 'flag_check_inputs'

%% Synthesize Bias Instability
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

%% Noise synthesis: Bias Instability
mean_white_noise = 0; % default value
% vector of measurement acceleration
white_noise = normrnd(mean_white_noise,sqrt(variance_white_noise),...
                      number_of_time_steps,1);
random_walk = cumsum(white_noise*sampling_interval); % random walk
bias_instability = cumsum(random_walk*sampling_interval); % bias instability
time_vector = sampling_interval*(0:number_of_time_steps-1)';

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
    mag_lb = min(bias_instability);
    mag_ub = max(bias_instability);
    mag_range = mag_ub-mag_lb;
    
    figure(fig_num)
    clf
    width = 540; height = 600; right = 100; bottom = 100;
    set(gcf, 'position', [right, bottom, width, height])
    subplot(2,1,1)
    hold on
    grid on
    plot(time_vector,bias_instability,'b','Linewidth',1.2)
    set(gca,'FontSize',13)
    ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
    xlim([time_vector(1) time_vector(end)])
    ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
    
    mag_lb = min(random_walk);
    mag_ub = max(random_walk);
    mag_range = mag_ub-mag_lb;
    subplot(2,1,2)
    hold on
    grid on
    plot(time_vector,random_walk,'b','Linewidth',1.2)
    set(gca,'FontSize',13)
    ylabel('Measurement Rate $[Unit/s]$','Interpreter','latex','FontSize',18)
    xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
    xlim([time_vector(1) time_vector(end)])
    ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
end % NOTE: END IF statement 'flag_do_plot'

if flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end % NOTE: END IF statement 'flag_do_debug'

end % NOTE: END function 'fcn_AVAR_synthesizeRateRandomWalk'