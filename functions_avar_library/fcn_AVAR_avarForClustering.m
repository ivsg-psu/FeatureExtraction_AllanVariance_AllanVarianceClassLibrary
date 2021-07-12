function idx_signal = fcn_AVAR_avarForClustering(noise_signal,...
    minimum_length_of_child_signal,number_of_clusters)
%% fcn_AVAR_avarForClustering
%   This function clusters the input data 'noise_signal' into
%   'number_of_clusters' based on Allan Variance of the data.
%
% FORMAT:
%
%   idx_signal = fcn_AVAR_avarForClustering(noise_signal,...
%                   minimum_length_of_child_signal,number_of_clusters)
%
% INPUTS:
%
%   noise_signal: A N x 1 vector of data points.
%   minimum_length_of_child_signal: Minimum length of the child signal.
%   number_of_clusters: A positive integer indicating number of clusters.
%
% OUTPUTS:
%
%   idx_signal: A N x1 vector containing cluster numbers related to data
%   entries 'noise_signal'.
%
% EXAMPLES:
%
%   See the script:
%       script_test_fcn_AVAR_avarForClustering.m for a full test suite.
%
% This function was written on 2021_07_08 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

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
    if 3~=nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
    fcn_AVAR_checkInputsToFunctions(noise_signal,'avar data');
    fcn_AVAR_checkInputsToFunctions(minimum_length_of_child_signal,'positive integer');
    fcn_AVAR_checkInputsToFunctions(number_of_clusters,'positive integer');
end

%% Cluster based on Allan Variance of the data
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% calculate allan variance of child signals
number_of_child_signals = floor(numel(noise_signal)/minimum_length_of_child_signal); % maximum number of possible child signals in the parent signal
p = floor(log2(minimum_length_of_child_signal));
list_of_correlation_intervals = 2.^(1:min(p-2,number_of_child_signals))'; % possible correlation intervals to calculate avar

matrix_avar = nan(number_of_child_signals,numel(list_of_correlation_intervals)); % initialize variable to store allan variance
for i = 1:number_of_child_signals
    indices_child_signal = ...
        ((i-1)*minimum_length_of_child_signal+1:i*minimum_length_of_child_signal)';
    child_signal = noise_signal(indices_child_signal);
    avar = fcn_AVAR_favar(child_signal,list_of_correlation_intervals);
    matrix_avar(i,:) = avar';
end

% cluster data based on allan variance
idx_avar = kmeans(matrix_avar,number_of_clusters);
% idx_avar = spectralcluster(matrix_avar,number_of_clusters);
idx_signal = nan(size(noise_signal));
for i = 1:number_of_child_signals
    if i~= number_of_child_signals
        target_indices = ((i-1)*minimum_length_of_child_signal+1:i*minimum_length_of_child_signal)';
        idx_signal(target_indices) = idx_avar(i);
    else
        idx_signal((i-1)*minimum_length_of_child_signal+1:end) = idx_avar(i);
    end
end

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