%% script_test_fcn_AVAR_checkInputsToFunctions.m
% This script tests 'fcn_AVAR_checkInputsToFunctions': for each input type,
% a good value must pass and a bad value must be refused.
%
% IVSG template: test script v1.3 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_checkInputsToFunctions
%   % * Wrote the script
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_checkInputsToFunctions
%   % * Added cases for trimmed data, too long intervals or bad times
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_AVAR_checkInputsToFunctions
%   % * Added cases for an unknown type name and 'non negative integer'
%   % * Sections as in IVSG template v1.11 (test script v1.3)

% TO-DO:
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)

%% Set up the workspace
close all

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 1

fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

%% DEMO case 10001: a good list of intervals passes
fprintf(1,'DEMO case 10001: a good list of intervals\n');
listOfIntervals = [1; 2; 4]; % each interval is twice the one before
fcn_AVAR_checkInputsToFunctions(listOfIntervals, 'favar interval');

%% Check assertions for basic path operations and function testing
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                              _   _                 
%      /\                     | | (_)                
%     /  \   ___ ___  ___ _ __| |_ _  ___  _ __  ___ 
%    / /\ \ / __/ __|/ _ \ '__| __| |/ _ \| '_ \/ __|
%   / ____ \\__ \__ \  __/ |  | |_| | (_) | | | \__ \
%  /_/    \_\___/___/\___|_|   \__|_|\___/|_| |_|___/
%                                                    
%                                                    
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Assertions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

fprintf(1,'Figure: 2XXXXXX: TEST cases\n');

%% TEST case 20001: every type passes a good value and refuses a bad one
fprintf(1,'TEST case 20001: good and bad values of every type\n');
goodAndBad = {
    'string',                'text',         5
    'number',                -2.5,           [1 2]
    'non-negative',          0,              -1
    'positive',              0.1,            0
    'positive integer',      3,              2.5
    'non negative integer',  0,              -2
    'avar',                  [0; 1],         [1; -1]
    'correlation time',      [0.1; 0.2],     [0; 1]
    'avar data',             [1; -2; 3],     [1 2 3]
    'mavar data',            [1 2; 3 4],     'text'
    'avar interval',         [1; 3; 5],      [3; 1]
    'favar data',            (1:5)',         (1:6)'
    'favar dataT',           (1:3)',         (1:2)'
    'mfavar data',           ones(5,2),      ones(6,2)
    'favar weightsT',        (1:5)',         (1:4)'
    'favar weights',         (1:5)',         [1; 1; 1; 1; -1]
    'favar interval',        [4; 8],         [1; 3]
    'dfavar data',           (1:6)',         (1:5)'
    'dfavar weights',        (1:6)',         (1:5)'
    'time vector',           [0; 1; 1],      [1; 0]
    'probability',           0.95,           1.1
    'quantization constant', 1.5,            3};

for ithType = 1:size(goodAndBad,1)
    typeName  = goodAndBad{ithType,1};
    goodValue = goodAndBad{ithType,2};
    badValue  = goodAndBad{ithType,3};

    % The good value must pass, also when the type is written in capitals
    fcn_AVAR_checkInputsToFunctions(goodValue, typeName);
    fcn_AVAR_checkInputsToFunctions(goodValue, upper(typeName));

    % The bad value must be refused, and the message must name the variable
    messageText = '';
    try
        fcn_AVAR_checkInputsToFunctions(badValue, typeName);
    catch ME
        messageText = ME.message;
    end
    if ~contains(messageText,'badValue')
        error('Type "%s" did not refuse its bad value as expected.',typeName);
    end
end

%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 8

fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

% (none: this function takes no figure number, so it has no fast mode)

%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

%% BUG case: the message texts that calling functions compare word for word
% These callers print the message only when it matches what they expect. If a
% text here changes, change it in every caller as well.
fprintf(1,'BUG case: texts the callers expect\n');
data = [1 2; 3 4; 5 6];
try
    fcn_AVAR_checkInputsToFunctions(data, 'favar dataT');
    error('The bad data was accepted.');
catch ME
    assert(strcmp(ME.message,'The data input must be a N x 1 vector of real numbers, where N >= 3'));
end
list_of_correlation_intervals = [1; 3];
try
    fcn_AVAR_checkInputsToFunctions(list_of_correlation_intervals, 'favar interval');
    error('The bad list was accepted.');
catch ME
    assert(strcmp(ME.message,['The list_of_correlation_intervals input must be a M x 1 vector ' ...
        'of increasing numbers of form 2^p (p >= 0)']));
end

%% BUG case: correlation times that do not increase were accepted
% Reported by FIRandIIRfilters (its W009)
fprintf(1,'BUG case: correlation times that do not increase\n');
for badTimes = {[2; 1], [1; 1]}
    correlationTimes = badTimes{1};
    flagRefused = false;
    try
        fcn_AVAR_checkInputsToFunctions(correlationTimes, 'correlation time');
    catch ME
        flagRefused = contains(ME.message,'increasing positive numbers');
    end
    assert(flagRefused);
end

%% BUG case: a type name the function does not know was accepted
% Reported by MAFilter (its W013): the call then checked nothing, so a
% misspelled type passed without a word
fprintf(1,'BUG case: an unknown type name\n');
anyValue = 1;
for unknownType = {'non negative', 'favar intervall', ''}
    flagRefused = false;
    try
        fcn_AVAR_checkInputsToFunctions(anyValue, unknownType{1});
    catch ME
        flagRefused = strcmp(ME.identifier,'AVAR:checkInputsToFunctions:unknownType') && ...
            contains(ME.message,['''' unknownType{1} '''']);
    end
    if ~flagRefused
        error('The unknown type "%s" was not refused as expected.',unknownType{1});
    end
end

%% BUG case: the type 'non negative integer' was missing
% MAFilter's and FIRandIIRfilters' functions ask for it by this name, and
% compare its message word for word
fprintf(1,'BUG case: the type non negative integer\n');
for goodLag = [0 1 7]
    fcn_AVAR_checkInputsToFunctions(goodLag, 'non negative integer');
end
for badLags = {-1, 1.5, [1 2], 'a', NaN}
    lag = badLags{1};
    messageText = '';
    try
        fcn_AVAR_checkInputsToFunctions(lag, 'non negative integer');
    catch ME
        messageText = ME.message;
    end
    assert(strcmp(messageText,'The lag input must be a non-negative integer'));
end

%% Fail conditions
if 1==0
    % The type must be given as text
    fcn_AVAR_checkInputsToFunctions(1, 5);
end

%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
