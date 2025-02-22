function change_point = fcn_AVAR_CDwithSuccessiveDifferences(input_signal,...
                        threshold)
%% fcn_AVAR_CDwithSuccessiveDifferences
%   This function estimates change point in the 'input_signal' using 
%   successive differences.
% 
% FORMAT:
%   change_point = fcn_AVAR_CDwithSuccessiveDifferences(input_signal,...
%                  threshold)
% 
% INPUTS:
%   input_signal: A 'Nx1' vector of input signal.
%   threshold: A threhold to identify change in the 'input_signal'.
% 
% OUTPUTS:
%   change_point: 'input_signal' changes at the index 'change_point'.
% 
% Examples:
%   script_test_fcn_AVAR_CDwithSuccessiveDifference_ChMeanZVar.m
%   script_test_fcn_AVAR_CDwithSuccessiveDifference_ChMeanNZVar.m
%   script_test_fcn_AVAR_CDwithSuccessiveDifference_ChMeanNZVarFail.m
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
        fcn_AVAR_checkInputsToFunctions(threshold,'non negative');
    catch ME
        assert(strcmp(ME.message,...
            'The threshold input must be a non-negative number'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end

%% Estimate change point using successive differences
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
diff_vector  = abs(diff(input_signal));
change_point = find(diff_vector>threshold,1)+1;
if isempty(change_point)
    change_point = 1;
end % NOTE: END IF statement 'isempty(change_point)'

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

end % NOTE: END function 'fcn_AVAR_CDwithSuccessiveDifferences'