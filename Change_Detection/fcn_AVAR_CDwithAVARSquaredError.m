function [change_point,davar,squared_error,list_of_change_points] = ...
    fcn_AVAR_CDwithAVARSquaredError(input_signal,horizon_length)
%% fcn_AVAR_CDwithAVARSquaredError
%   This function estimates change point in the 'input_signal' by
%   1) Breaking the 'input_signal' into child signals of length
%   'horizon_length'.
%   2) Estimating AVAR of child signals.
%   3) Detecting change in the mean of AVAR of child signals.
% 
% FORMAT:
%   [change_point,davar] = fcn_AVAR_CDwithAVARSquaredError(...
%                          input_signal,horizon_length)
% 
% INPUTS:
%   input_signal: A 'NxM' matrix of input signal.
%   horizon_length: Length of the child signal.
% 
% OUTPUTS:
%   change_point: 'input_signal' changes at the index 'change_point'.
%   davar: DAVAR of the 'input_signal'
%   squared_error:
%   list_of_change_points:
% 
% Examples:
%   script_test_fcn_AVAR_CDwithAVARSquaredError_NonChRWChVar.m
%   script_test_fcn_AVAR_CDwithAVARSquaredError_NonChRWChVar.m
%   script_test_fcn_AVAR_CDwithAVARSquaredError_NonChRWChVarFail.m
% 
% Author:  Satya Prasad
% Created: 2022/06/08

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
        fcn_AVAR_checkInputsToFunctions(input_signal,'avar data');
    catch ME
        assert(strcmp(ME.message,...
            'The input_signal input must be a N x 1 vector of real numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(horizon_length,'positive integer');
    catch ME
        assert(strcmp(ME.message,...
            'The horizon_length input must be a positive integer'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end

%% Estimate change point minimizing squared error of the AVAR of child signals
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
length_of_input_signal = numel(input_signal);
number_of_horizons     = floor(length_of_input_signal/horizon_length);

p = floor(log2(horizon_length-1));
list_of_correlation_intervals = 2.^(0:p-3)'; % list of correlation intervals

davar = NaN(number_of_horizons,p-2);
for horizon_index = 1:number_of_horizons
    temp_data = input_signal((horizon_index-1)*horizon_length+1:...
                             horizon_index*horizon_length);
    davar(horizon_index,:) = fcn_AVAR_favar(temp_data,...
                                            list_of_correlation_intervals)';
end % NOTE: ENDS FOR loop 'horizon_index'

list_of_change_points = (1:number_of_horizons);
squared_error         = zeros(number_of_horizons,1);
for i = 1:number_of_horizons
    possible_change_point = list_of_change_points(i);
    % Estimate mean of the input signal about the change point
    change_point_MA       = fcn_AVAR_estimateMeanWRTChangePoint(davar,...
                            possible_change_point);
    % Estimate squared errorf
    squared_error(i)      = sum((davar-change_point_MA).^2,'all');
end % NOTE: ENDS FOR loop 'number_of_horizons'
list_of_change_points  = (list_of_change_points-1)*horizon_length+1;
% Find the change point as the point at which squared error is minimum
[~,ind]      = min(squared_error);
change_point = list_of_change_points(ind);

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

end % NOTE: END function 'fcn_AVAR_CDwithAVARSquaredError'