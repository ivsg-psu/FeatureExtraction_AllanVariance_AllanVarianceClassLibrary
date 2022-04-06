function noise_coefficients = fcn_AVAR_characterizeNoiseSignal(avar,...
                              list_of_correlation_time,noise_type)
%% fcn_AVAR_characterizeNoiseSignal
%   This function characterizes noise from AVAR of the data.
%
% FORMAT:
%   noise_coefficients = fcn_AVAR_characterizeNoiseSignal(avar,...
%                        list_of_correlation_time,noise_type)
%
% INPUTS:
%   avar: AVAR of the data.
%   list_of_correlation_time: List of correlation time corresponding to 'avar' [s].
%
% OUTPUTS:
%   noise_coefficients: A 3x1 cell of noise coefficients.
%   1) Power spectral density of white noise [unit^2 s].
%   2) Random walk coefficient  % [unit/sqrt(s)].
%   3) Flicker noise coefficient % [unit/s].
%
% This function was written on 2022_04_03 by Satya Prasad
% Questions or comments? szm888@psu.edu

flag_do_debug = 0; % Flag for debugging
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

%% Linear Regression to estimate Noise Coefficient
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
T = [];
index_coeffs = zeros(3,1);
if any(ismember(noise_type,'wn'))
    T = [T, 1./list_of_correlation_time];
    index_coeffs(1) = 1;
end % END: IF Statement for White Noise
if any(ismember(noise_type,'rw'))
    T = [T, list_of_correlation_time];
    index_coeffs(2) = index_coeffs(1)+1;
end % END: IF Statement for Random Walk
if any(ismember(noise_type,'fn'))
    T = [T, ones(size(list_of_correlation_time))];
    if 0==index_coeffs(2)
        index_coeffs(3) = index_coeffs(1)+1;
    else
        index_coeffs(3) = index_coeffs(2)+1;
    end
end % END: IF Statement for Flicker Noise

% Linear regression
sigma_A = avar;
W       = diag(10.^round(log10(sigma_A)));
temp    = (T')*W*T;
C       = (eye(size(temp))/temp)*(T')*W*sigma_A;

if any(ismember(noise_type,'wn'))
    noise_coefficients{1,1} = C(index_coeffs(1));
else
    noise_coefficients{1,1} = 0;
end % END: IF Statement for White Noise

if any(ismember(noise_type,'rw'))
    noise_coefficients{2,1} = sqrt(3*C(index_coeffs(2)));
else
    noise_coefficients{2,1} = 0;
end % END: IF Statement for Random Walk

if any(ismember(noise_type,'fn'))
    noise_coefficients{3,1} = sqrt(C(index_coeffs(3)))/0.6643;
else
    noise_coefficients{3,1} = 0;
end % END: IF Statement for Flicker Noise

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