function rate_random_walk_coefficient = fcn_AVAR_characterizeRateRandomWalk(...
                                        avar,list_of_correlation_time)
%% fcn_AVAR_characterizeRateRandomWalk
%   This function characterizes rate random walk noise from AVAR of the data.
%
%% Reference:
% Jerath, Kshitij & Brennan, Sean & Lagoa, Constantino. (2017). Bridging the 
% gap between sensor noise modeling and sensor characterization. 
% Measurement. 116. 10.1016/j.measurement.2017.09.012.
% 
% FORMAT:
%
%   rate_random_walk_coefficient = fcn_AVAR_characterizeRateRandomWalk(avar, ...
%                                  list_of_correlation_time)
%
% INPUTS:
%
%   avar: AVAR of the data.
%   list_of_correlation_time: List of correlation time corresponding to 'avar' [s].
%
% OUTPUTS:
%
%   rate_random_walk_coefficient: Noise coefficient for rate random walk [unit/s^(3/2)].
%
% EXAMPLES:
%
%   See the script:
%       script_test_fcn_AVAR_characterizeRateRandomWalk.m for a full test suite.
%
% This function was written on 2021_05_14 by Satya Prasad
% Questions or comments? szm888@psu.edu
% Updated: 2022/02/15

flag_do_debug = 0; % Flag to plot the results for debugging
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
    if 2~=nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(avar,'avar');
    catch ME
        assert(strcmp(ME.message,...
            'The avar input must be a M x 1 vector of non-negative numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(list_of_correlation_time,'correlation time');
    catch ME
        assert(strcmp(ME.message,...
            'The list_of_correlation_time input must be a M x 1 vector of increasing positive numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end

%% Linear Regression to estimate noise coefficient
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
T_RRW   = list_of_correlation_time;
sigma_A = avar;
W       = diag(10.^round(log10(sigma_A)));
temp    = (T_RRW')*W*T_RRW;
C_RRW   = (eye(size(temp))/temp)*(T_RRW')*W*sigma_A;

rate_random_walk_coefficient = sqrt(3*C_RRW);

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
    fprintf(1, 'ENDING function: %s, in file: %s\n\n', st(1).name, st(1).file);
end

end