function [ratio_of_metric,lb_ratio_of_metric,ub_ratio_of_metric,...
    list_of_correlation_intervals] = ...
    fcn_AVAR_avarEmpiricalFdistributionBounds(data_one,data_two,...
    confidence_coefficient,noise_type,varargin)
%% fcn_AVAR_avarEmpiricalFdistributionBounds
%
% FORMAT:
%
% INPUTS:
%
% OUTPUTS:
%
% EXAMPLES:
%
% This function was written on 2024_01_18 by Satya Prasad
% Questions or comments? szm888@psu.edu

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
    if 4>nargin || 5<nargin
        error('Incorrect number of input arguments')
    end
    
    % Check the input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(data_one,'favar dataT');
    catch ME
        fprintf(1, '%s\n\n', ME.message)
        assert(strcmp(ME.message,...
            'The data input must be a N x 1 vector of real numbers, where N >= 5'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(data_two,'favar dataT');
    catch ME
        fprintf(1, '%s\n\n', ME.message)
        assert(strcmp(ME.message,...
            'The data input must be a N x 1 vector of real numbers, where N >= 5'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(confidence_coefficient,'probability');
    catch ME
        assert(strcmp(ME.message,...
            'The confidence_coefficient input must lie between 0 and 1'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(noise_type,'string');
    catch ME
        assert(strcmp(ME.message,...
            'The noise_type input must be string'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end

%% Calculate ratio of Allan Variance as well as ratio's lower/upper bounds
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
number_of_datapoints = min(numel(data_one),numel(data_two));
p = floor(log2(number_of_datapoints-1));
list_of_correlation_intervals = 2.^(0:p-3)';

p = floor(log2(numel(data_one)-1));
avar_one      = fcn_AVAR_favar(data_one(1:2^p+1),list_of_correlation_intervals);
dof_avar_one  = fcn_AVAR_empiricalDOFofAVARofNoise(list_of_correlation_intervals,...
                2^p+1,noise_type);

p = floor(log2(numel(data_two)-1));
avar_two     = fcn_AVAR_favar(data_two(1:2^p+1),list_of_correlation_intervals);
dof_avar_two = fcn_AVAR_empiricalDOFofAVARofNoise(list_of_correlation_intervals,...
               2^p+1,noise_type);

% Ratio of metrics
ratio_of_metric    = avar_one./avar_two;
% Lower bound on ratio of metrics
% lb_ratio_of_metric = finv(0.5*(1-confidence_coefficient),dof_avar_one,dof_avar_two).*ratio_of_metric;
lb_ratio_of_metric = ratio_of_metric./finv(0.5*(1+confidence_coefficient),dof_avar_one,dof_avar_two);
% Upper bound on ratio of metrics
ub_ratio_of_metric = finv(0.5*(1+confidence_coefficient),dof_avar_two,dof_avar_one).*ratio_of_metric;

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