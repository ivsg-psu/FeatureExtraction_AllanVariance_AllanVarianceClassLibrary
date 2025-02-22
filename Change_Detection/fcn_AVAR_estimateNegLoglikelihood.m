function neg_loglikelihood = fcn_AVAR_estimateNegLoglikelihood(input_signal,...
                             change_point)
%% fcn_AVAR_estimateNegLoglikelihood
%   This function estimates negative loglikelihood of 'input_signal' wrt
%   the 'change_point'.
% 
% FORMAT:
%   neg_loglikelihood = fcn_AVAR_estimateNegLoglikelihood(input_signal,...
%                       change_point)
% 
% INPUTS:
%   input_signal: A 'Nx1' vector of input signal.
%   change_point: 'input_signal' changes at the index 'change_point'.
% 
% OUTPUTS:
%   neg_loglikelihood: Negative log-likelihood.
% 
% Examples:
%   script_test_fcn_AVAR_CDwithNegativeLogLikelihood_NonChMeanChVar.m
%   script_test_fcn_AVAR_CDwithNegativeLogLikelihood_NonChRWChVarFail.m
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
        fcn_AVAR_checkInputsToFunctions(input_signal,'avar data');
    catch ME
        assert(strcmp(ME.message,...
            'The input_signal input must be a N x 1 vector of real numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(change_point,'positive integer');
    catch ME
        assert(strcmp(ME.message,...
            'The change_point input must be a positive integer'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end

%% Estimate negative log-likelihood
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
neg_loglikelihood = 0.5*(((change_point-1)*log(var(input_signal(1:change_point-1))))+...
                         ((numel(input_signal)-change_point+1)*log(var(input_signal(change_point:end)))));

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

end % NOTE: END function 'fcn_AVAR_estimateNegLoglikelihood'