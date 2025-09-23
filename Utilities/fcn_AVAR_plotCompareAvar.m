function fcn_AVAR_plotCompareAvar(name_method1,avar_method1,name_method2,...
                                  avar_method2,list_of_correlation_time,...
                                  varargin)
%% fcn_AVAR_plotCompareAvar
%   This function plots AVAR of noise signal computed by two different
%   methods or AVAR of two different noise signals.
%
% FORMAT:
%   fcn_AVAR_plotCompareAvar(name_method1,avar_method1,name_method2,...
%                            avar_method2,list_of_correlation_time)
%
% INPUTS:
%   name_method1: Name of the signal or Name of the method to compute AVAR.
%   avar_method1: A M x 1 vector of AVAR evaluated at correlation time in
%   'list_of_correlation_time'.
%   name_method2: Name of the signal or Name of the method to compute AVAR.
%   avar_method2: A M x 1 vector of AVAR evaluated at correlation time in
%   'list_of_correlation_time'.
%   list_of_correlation_time: A M x 1 vector correlation time at which AVAR
%   is evaluated.
%   varargin: figure number.
%
% OUTPUTS:
%   A plot to compare two AVAR curves.
%
% Author: Satya Prasad
% Updated: 2025/09/20

MIN_NARGIN = 5;
MAX_NARGIN = 6;

% Are there the right number of inputs?
if MIN_NARGIN>nargin || MAX_NARGIN<nargin
    error('Incorrect number of input arguments')
end % NOTE: END IF statement 'MIN_NARGIN>nargin || MAX_NARGIN<nargin'

if MAX_NARGIN==nargin
    fig_num = varargin{end};
else
    fig = figure;
    fig_num = fig.Number;
end % NOTE: END IF statement 'MAX_NARGIN==nargin'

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
clf
width = 540; height = 400; right = 100; bottom = 200;
set(gcf, 'position', [right, bottom, width, height])
hold on
grid on
plot(list_of_correlation_time,avar_method1,'b','Linewidth',1.2)
plot(list_of_correlation_time,avar_method2,'r--','Linewidth',1.2)
set(gca,'XScale','log','YScale','log','FontSize',13)
ylabel('Allan Variance $[Unit^2]$','Interpreter','latex','FontSize',18)
xlabel('Correlation Time $[s]$','Interpreter','latex','FontSize',18)
legend(name_method1,name_method2,'Location','best','Interpreter','latex','FontSize',13)

end % NOTE: END function 'fcn_AVAR_plotCompareAvar'