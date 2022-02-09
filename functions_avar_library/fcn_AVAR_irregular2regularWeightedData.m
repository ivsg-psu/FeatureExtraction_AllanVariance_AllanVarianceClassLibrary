function [output_data, output_weights] = ...
    fcn_AVAR_irregular2regularWeightedData(dependent_variable, ...
    independent_variable, decimation, min_independent_variable, ...
    max_independent_variable)

%% Convert irregularly sampled data to regularly sampled weighted data
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
if isnan(min_independent_variable)
    min_independent_variable = min(independent_variable);
end
if isnan(max_independent_variable)
    max_independent_variable = max(independent_variable);
end
reg_time_vector = (min_independent_variable:decimation:max_independent_variable)';

length_of_output_data = numel(reg_time_vector); % length of the output data
output_data    = nan(length_of_output_data,1); % initialize output data
output_weights = nan(length_of_output_data,1); % initialize output weights
for i = 1:length_of_output_data
    if i < length_of_output_data
        % `0' is replaced with `-1e-6' to avoid errors due to numerical precision
        temp_data = dependent_variable(independent_variable-reg_time_vector(i)>=-1e-6 & ...
                                       independent_variable-reg_time_vector(i+1)<-1e-6);
    else
        % `0' is replaced with `-1e-6' to avoid errors due to numerical precision
        temp_data = dependent_variable(independent_variable-reg_time_vector(i)>=-1e-6);
    end
    output_weights(i) = numel(temp_data);
    if isempty(temp_data)
        output_data(i) = 0;
    else
        output_data(i) = mean(temp_data);
    end
end % END: for loop over the all the input data

end