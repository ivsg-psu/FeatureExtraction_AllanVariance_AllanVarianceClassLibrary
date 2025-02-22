function output_signal = fcn_AVAR_estimateMeanWRTChangePoint(input_signal,...
                         change_point)
%% fcn_AVAR_estimateMeanWRTChangePoint
%   This function estimates mean of the 'input_signal' wrt the 
%   'change_point'.
% 
% FORMAT:
%   output_signal = fcn_AVAR_estimateMeanWRTChangePoint(input_signal,...
%                   change_point)
% 
% INPUTS:
%   input_signal: A 'NxM' vector of input signal.
%   change_point: 'input_signal' changes at the index 'change_point'.
% 
% OUTPUTS:
%   output_signal: A 'NxM' vector of output_signal.
% 
% Examples:
%   script_test_fcn_AVAR_CDwithSquaredError_ChMeanNonChVar.m
%   script_test_fcn_AVAR_CDwithSquaredError_NonChMeanChVarFail.m
% 
% Author:  Satya Prasad
% Created: 2022/06/07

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
        fcn_AVAR_checkInputsToFunctions(change_point,'positive integer');
    catch ME
        assert(strcmp(ME.message,...
            'The change_point input must be a positive integer'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end

%% Estimate average of the signal before and after the change point
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
output_signal = NaN(size(input_signal));
output_signal(1:change_point-1,:) = ...
    repmat(mean(input_signal(1:change_point-1,:),1),change_point-1,1);
output_signal(change_point:end,:) = ...
    repmat(mean(input_signal(change_point:end,:),1),size(input_signal,1)-change_point+1,1);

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

end % NOTE: END function 'fcn_AVAR_estimateMeanWRTChangePoint'