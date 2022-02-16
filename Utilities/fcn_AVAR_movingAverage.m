function moving_average = fcn_AVAR_movingAverage(data, window_length)
%% fcn_AVAR_movingAverage
%   This function calculates simple average of the data depending on window
%   length.
%
% FORMAT:
%
%   moving_average = fcn_AVAR_movingAverage(data, window_length)
%
% INPUTS:
%
%   data: Input data
%   window_length: Length of the window to calculate moving average.
%
% OUTPUTS:
%
%   moving_average: Moving average of the data.
%
% This function was written on 2022_02_15 by Satya Prasad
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
    if 2~=nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(data,'avar data');
    catch ME
        assert(strcmp(ME.message,...
            'The data input must be a N x 1 vector of real numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(window_length,'positive integer');
    catch ME
        assert(strcmp(ME.message,...
            'The window_length input must be a positive integer'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
end

%% Calculate moving average
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
input_data_length  = numel(data); % length of input data
max_possible_index = window_length*floor(input_data_length/window_length);
moving_average     = NaN(input_data_length,1); % initialize a variable to store the output
if input_data_length <= window_length
    moving_average(:) = mean(data);
else
    temp_moving_average = 0;
    for i = 1:window_length
        temp_moving_average = temp_moving_average+...
            data(i:window_length:max_possible_index);
    end
    temp_moving_average = temp_moving_average/window_length;
    desired_indices     = sort(repmat((1:numel(temp_moving_average))',window_length,1));
    moving_average(1:max_possible_index) = temp_moving_average(desired_indices);
    moving_average(max_possible_index+1:end) = mean(data(max_possible_index+1:end));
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