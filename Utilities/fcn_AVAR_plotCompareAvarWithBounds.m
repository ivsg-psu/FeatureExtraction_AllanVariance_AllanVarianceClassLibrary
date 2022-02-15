function fcn_AVAR_plotCompareAvarWithBounds(name_method1,avar_method1,...
         lower_confidence_curve,upper_confidence_curve,name_method2,...
         avar_method2,list_of_correlation_time,varargin)
%% fcn_AVAR_plotCompareAvarWithBounds
%   This function plots AVAR of noise signal computed by two different
%   methods or AVAR of two different noise signals. And Confidence bounds
%   of first input.
%
% FORMAT:
%
%   fcn_AVAR_plotCompareAvarWithBounds(name_method1,avar_method1,...
%   lower_confidence_curve,upper_confidence_curve,name_method2,...
%   avar_method2,list_of_correlation_time)
%
% INPUTS:
%
%   name_method1: Name of the signal or Name of the method to compute AVAR.
%   avar_method1: A M x 1 vector of AVAR evaluated at correlation time in
%   'list_of_correlation_time'.
%   lower_confidence_curve: Lower bound on AVAR estimate with a confidence
%   of 'confidence_coefficient'.
%   upper_confidence_curve: Upper bound on AVAR estimate with a confidence
%   of 'confidence_coefficient'.
%   name_method2: Name of the signal or Name of the method to compute AVAR.
%   avar_method2: A M x 1 vector of AVAR evaluated at correlation time in
%   'list_of_correlation_time'.
%   list_of_correlation_time: A M x 1 vector correlation time at which AVAR
%   is evaluated.
%   varargin: figure number.
%
% OUTPUTS:
%
%   A plot to compare two AVAR curves.
%
% This function was written on 2022_02_07 by Satya Prasad
% Questions or comments? szm888@psu.edu
%

flag_check_inputs = 1; % Flag to perform input checking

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
    if 7>nargin || 8<nargin
        error('Incorrect number of input arguments')
    end
    
    % Check input type and domain
    try
        fcn_AVAR_checkInputsToFunctions(name_method1,'string');
    catch ME
        assert(strcmp(ME.message,...
            'The name_method1 input must be string'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(avar_method1,'avar');
    catch ME
        assert(strcmp(ME.message,...
            'The avar_method1 input must be a M x 1 vector of non-negative numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(lower_confidence_curve,'avar');
    catch ME
        assert(strcmp(ME.message,...
            'The lower_confidence_curve input must be a M x 1 vector of non-negative numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(upper_confidence_curve,'avar');
    catch ME
        assert(strcmp(ME.message,...
            'The upper_confidence_curve input must be a M x 1 vector of non-negative numbers'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(name_method2,'string');
    catch ME
        assert(strcmp(ME.message,...
            'The name_method2 input must be string'));
        fprintf(1, '%s\n\n', ME.message)
        return;
    end
    try
        fcn_AVAR_checkInputsToFunctions(avar_method2,'avar');
    catch ME
        assert(strcmp(ME.message,...
            'The avar_method2 input must be a M x 1 vector of non-negative numbers'));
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
    if numel(list_of_correlation_time)~=numel(avar_method1) || ...
            numel(list_of_correlation_time)~=numel(avar_method2)
        error('The %s, %s, and %s inputs must be of same length', ...
              inputname(2), inputname(4), inputname(5));
    end
end

if 8 == nargin
    fig_num = varargin{1};
else
    fig = figure;
    fig_num = fig.Number;
end

%% Plot AVAR of different methods
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _       
%  |  \/  |     (_)      
%  | \  / | __ _ _ _ __  
%  | |\/| |/ _` | | '_ \ 
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure(fig_num)
plot(list_of_correlation_time,avar_method1,'r','Linewidth',1.2)
hold on
plot(list_of_correlation_time,lower_confidence_curve,'g--','Linewidth',1.2)
plot(list_of_correlation_time,upper_confidence_curve,'c-.','Linewidth',1.2)
plot(list_of_correlation_time,avar_method2,'b','Linewidth',1.2)
grid on
set(gca,'XScale','log')
set(gca,'YScale','log')
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',13)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',13)
legend(name_method1,'Lower Bound','Upper Bound',name_method2,...
    'NumColumns',2,'Location','best','Interpreter','latex','FontSize',13)
% Get handle to current axes.
ax = gca;
% Set x and y font sizes.
ax.XAxis.FontSize = 13;
ax.YAxis.FontSize = 13;

end