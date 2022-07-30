function mean_reverting_rw = fcn_AVAR_generateMeanRevertingRW(time_constant,...
                             diffusion_coeffcient,drift_coefficient,...
                             sampling_frequency,number_of_time_steps,varargin)
%% fcn_AVAR_generateMeanRevertingRW
%   This function generates mean reverting random walk noise.
%
% FORMAT:
%   mean_reverting_rw = fcn_AVAR_generateMeanRevertingRW(time_constant,...
%                       diffusion_coeffcient,drift_coefficient,...
%                       sampling_frequency,number_of_time_steps)
%
% INPUTS:
%   time_constant: Time Constant
%   diffusion_coeffcient: Diffusion coefficient
%   drift_coefficient: Drift coefficient
%   sampling_frequency: Sampling frequency of the output [Hz].
%   number_of_time_steps: Desired length of output.
%   varargin: figure number for debugging.
%
% OUTPUTS:
%   mean_reverting_rw: A 'number_of_time_steps x 1' vector of mean returning random walk.
%
% EXAMPLES:
%   See the script:
%       script_test_fcn_AVAR_generateMeanRevertingRW.m for a full test suite.
%
% This function was written on 2022_03_27 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/03/27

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
    if 5>nargin || 6<nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(time_constant,'positive');
    catch ME
        assert(strcmp(ME.message,'The time_constant input must be a positive number'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(diffusion_coeffcient,'non negative');
    catch ME
        assert(strcmp(ME.message,'The diffusion_coeffcient input must be a positive number'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(drift_coefficient,'number');
    catch ME
        assert(strcmp(ME.message,'The drift_coefficient input must be a real number'));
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
if 6 == nargin
    fig_num = varargin{end};
    flag_do_plot = 1;
else
    if flag_do_debug
        fig = figure;
        fig_for_debug = fig.Number;
        flag_do_plot = 1;
    end
end

%% Generate Mean Reverting Random Walk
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
sampling_interval   = 1/sampling_frequency; % [seconds]
decay_factor        = exp(-sampling_interval/time_constant);
variance_white_noise = (diffusion_coeffcient^2*time_constant/2)*...
                       (1-decay_factor^2);

%% Noise generation: Mean Reverting Random Walk
white_noise = normrnd(0,sqrt(variance_white_noise),number_of_time_steps,1); % white noise
mean_reverting_rw = drift_coefficient*time_constant*ones(number_of_time_steps,1); % variable to store RW
for i = 1:number_of_time_steps-1
    mean_reverting_rw(i+1) = drift_coefficient*time_constant*(1-decay_factor)+...
                             mean_reverting_rw(i)*decay_factor+...
                             white_noise(i);
end % END: FOR loop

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
    mag_lb = min(mean_reverting_rw);
    mag_ub = max(mean_reverting_rw);
    mag_range = mag_ub-mag_lb;
    
    figure(fig_num)
    clf
    width = 540; height = 400; right = 100; bottom = 400;
    set(gcf, 'position', [right, bottom, width, height])
    plot(time_vector,mean_reverting_rw,'b','Linewidth',0.7)
    grid on
    set(gca,'FontSize',13)
    ylabel('Measurement $[Unit]$','Interpreter','latex','FontSize',18)
    xlabel('Time $[s]$','Interpreter','latex','FontSize',18)
    xlim([time_vector(1) time_vector(end)])
    ylim([mag_lb-0.1*mag_range mag_ub+0.1*mag_range])
end

if flag_do_debug
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end

end