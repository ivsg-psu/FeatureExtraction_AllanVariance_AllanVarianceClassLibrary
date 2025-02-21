function [change_point,squared_error] = fcn_AVAR_CDwithSquaredError(...
                                        input_signal,list_of_change_points)
%% fcn_AVAR_CDwithSquaredError
%   This function estimates change point in the 'input_signal' using 
%   squared error.
% 
% FORMAT:
%   [change_point,squared_error] = fcn_AVAR_CDwithSquaredError(...
%                                  input_signal,list_of_change_points)
% 
% INPUTS:
%   input_signal: A 'Nx1' vector of input signal.
%   list_of_change_points: A 'Mx1' vector of possible change points.
% 
% OUTPUTS:
%   change_point: 'input_signal' changes at the index 'change_point'.
%   squared_error: A 'Mx1' vector of squared error at all possible change
%   points.
% 
% Examples:
%   script_test_fcn_AVAR_CDwithSquaredError_ChMeanNonChVar.m
%   script_test_fcn_AVAR_CDwithSquaredError_NonChMeanChVarFail.m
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
        fcn_AVAR_checkInputsToFunctions(list_of_change_points,'avar interval');
    catch ME
        assert(strcmp(ME.message,...
            'The list_of_change_points input must be a M x 1 vector of increasing integers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end

%% Estimate change point using squared error
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
squared_error = zeros(numel(list_of_change_points),1);
for i = 1:numel(list_of_change_points)
    possible_change_point = list_of_change_points(i);
    % Estimate mean of the input signal about the change point
    change_point_MA       = fcn_AVAR_estimateMeanWRTChangePoint(input_signal,...
                            possible_change_point);
    % Estimate squared error
    squared_error(i)      = sum((input_signal-change_point_MA).^2);
end % NOTE: END FOR loop 'numel(list_of_change_points)'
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

end % NOTE: END function 'fcn_AVAR_CDwithSquaredError'