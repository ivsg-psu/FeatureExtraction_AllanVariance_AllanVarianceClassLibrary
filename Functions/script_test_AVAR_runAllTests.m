%% script_test_AVAR_runAllTests.m
% This script runs every script_test_fcn_AVAR_*.m in this folder, prints one
% line for each, and stops with an error at the end if any of them failed.
%
% As it stands it runs the checks of the numbers: under a minute, no
% DebugTools needed. Set flagRunExamples to true to run each script to its
% end, examples and figures included. That takes much longer and needs
% DebugTools on the path (run script_demo_AVAR.m first).

% REVISION HISTORY:
%
% 2026_12_24 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_AVAR_runAllTests
%   % * Wrote the script
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_AVAR_runAllTests
%   % * The tests of the demo window and menu run only with the examples

%% Settings (EDIT HERE)
flagRunExamples = false;

%% Run the tests
fcn_INTERNAL_runAllTests(fileparts(mfilename('fullpath')),flagRunExamples);

%% Functions follow
function fcn_INTERNAL_runAllTests(functionsFolder,flagRunExamples)
% Runs each test script on its own and reports the result
oldPath = path;
oldCheckFlag = getenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS');
oldDebugFlag = getenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG');
cleanupObject = onCleanup(@() fcn_INTERNAL_putBack(oldPath,oldCheckFlag,oldDebugFlag)); %#ok<NASGU>
addpath(functionsFolder);

testFiles   = dir(fullfile(functionsFolder,'script_test_fcn_AVAR_*.m'));
failedNames = {};

% The tests of the demo window and menu take about 2 minutes and check no
% Allan variance, so they run only with the examples
if ~flagRunExamples
    isDemoTool = contains({testFiles.name},'_demo');
    fprintf(1,'Not run (set flagRunExamples to true): %s\n',strjoin({testFiles(isDemoTool).name},', '));
    testFiles = testFiles(~isDemoTool);
end
for ithFile = 1:numel(testFiles)
    testName = testFiles(ithFile).name(1:end-2);
    testText = fileread(fullfile(functionsFolder,testFiles(ithFile).name));

    % The older scripts keep their number checks in one section, followed by
    % examples. The newer scripts are checks from start to end.
    firstCheck = strfind(testText,'%% Number checks');
    endOfCheck = strfind(testText,'%% Code demos start here');
    flagOnlySection = ~flagRunExamples && ~isempty(firstCheck);

    startTime = tic;
    try
        if flagOnlySection
            setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS','1');
            setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG','0');
            fcn_INTERNAL_runText(testText(firstCheck(1):endOfCheck(1)-1));
        else
            fcn_INTERNAL_runText(testName);
        end
        fprintf(1,'PASS %6.1f s  %s\n',toc(startTime),testName);
    catch ME
        failedNames{end+1} = testName; %#ok<AGROW>
        fprintf(1,'FAIL %6.1f s  %s: %s\n',toc(startTime),testName,ME.message);
    end
end

fprintf(1,'%d of %d test scripts passed.\n',numel(testFiles)-numel(failedNames),numel(testFiles));
if ~isempty(failedNames)
    error('AVAR:runAllTests:failed','Failed: %s',strjoin(failedNames,', '));
end
end % Ends fcn_INTERNAL_runAllTests

function fcn_INTERNAL_runText(textToRun)
% Runs a script name or lines of code in a workspace of its own, so that a
% "clear all" in a test cannot reach the list of tests
rng('default');
evalc(textToRun);
end % Ends fcn_INTERNAL_runText

function fcn_INTERNAL_putBack(oldPath,oldCheckFlag,oldDebugFlag)
% Puts back the path and the settings, also after an error
path(oldPath);
setenv('MATLABFLAG_AVAR_FLAG_CHECK_INPUTS',oldCheckFlag);
setenv('MATLABFLAG_AVAR_FLAG_DO_DEBUG',oldDebugFlag);
end % Ends fcn_INTERNAL_putBack
