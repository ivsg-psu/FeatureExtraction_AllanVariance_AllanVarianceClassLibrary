%% script_demo_AVAR_compareFastAndStandard
% Demo: the fast algorithm (FAVAR) gives the same Allan variance as the
% standard one, in less time.
%
% DRAFT, not yet seen by Sean.
%
% How to run: first run script_demo_AVAR from the repo root (it puts this
% repo's folders on the path), then either choose this demo from its menu,
% or type:
%       script_demo_AVAR_compareFastAndStandard
% To open it at a chosen panel, set demoStartPanel first:
%       demoStartPanel = 4; script_demo_AVAR_compareFastAndStandard
%
% It shows its work as panels in one figure, played by
% fcn_AVAR_demoPanels. The times are measured on the computer it runs on,
% so they differ a little from run to run.
%
% This script was written on 2026_12_25 by S. Brennan (drafted with Claude)
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.2 (2026-12-28)

% REVISION HISTORY:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write of the script
%
% 2026_12_30 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Template v1.11: axis labels as "Time [s]"; the signal is in volts

% TO-DO:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 2.5;    % how long each panel shows while playing
listOfPowers   = 8:13;   % signal lengths to time: 2^p+1 points
samplingFrequency = 20;  % [Hz]

%% Check that this repo is set up
if ~exist('fcn_AVAR_favar','file') || ~exist('fcn_AVAR_demoPanels','file')
	error('Run script_demo_AVAR first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: the fast algorithm gives the same answer, sooner', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% A signal in volts: white noise, 0.0025 V^2 s, plus a random walk, 0.025
% V/sqrt(s). The random numbers are the same
% at every run, and the user's own random numbers are left as they were.
numTimeSteps = 2^listOfPowers(end)+1;
savedRandomState = rng;
rng(1);
[randomWalk, ~, timeValues] = fcn_AVAR_synthesizeRandomWalk(0.025, samplingFrequency, numTimeSteps);
signalValues = randomWalk + fcn_AVAR_synthesizeWhiteNoise(0.0025, samplingFrequency, numTimeSteps);
rng(savedRandomState);

% Both algorithms on the whole signal. The -1 is fast mode: no input checks,
% so that only the algorithms are compared.
listOfIntervals = 2.^(0:listOfPowers(end)-2)'; % [samples]
standardAvar = fcn_AVAR_avar(signalValues, listOfIntervals, -1);
fastAvar     = fcn_AVAR_favar(signalValues, listOfIntervals, -1);
largestDifference = max(abs(fastAvar-standardAvar)./standardAvar);

% The time each takes, for longer and longer signals: the best of 10 tries.
% A function's first calls in a session are slow, so many are made untimed.
for ithCall = 1:200
	fcn_AVAR_avar(signalValues(1:257), [1; 2; 4], -1);
	fcn_AVAR_favar(signalValues(1:257), [1; 2; 4], -1);
end
numLengths    = numel(listOfPowers);
standardTimes = inf(numLengths,1);
fastTimes     = inf(numLengths,1);
for ithLength = 1:numLengths
	thesePoints    = signalValues(1:2^listOfPowers(ithLength)+1);
	theseIntervals = 2.^(0:listOfPowers(ithLength)-2)';
	for ithTry = 1:10
		startTime = tic;
		fcn_AVAR_avar(thesePoints, theseIntervals, -1);
		standardTimes(ithLength) = min(standardTimes(ithLength), toc(startTime));
		startTime = tic;
		fcn_AVAR_favar(thesePoints, theseIntervals, -1);
		fastTimes(ithLength) = min(fastTimes(ithLength), toc(startTime));
	end
end
speedUp = round(standardTimes(end)/fastTimes(end), 2, 'significant');

% What the drawing function needs, in one structure
sceneData.TimeValues    = timeValues;
sceneData.SignalValues  = signalValues;
sceneData.ListOfTimes   = listOfIntervals/samplingFrequency;
sceneData.StandardAvar  = standardAvar;
sceneData.FastAvar      = fastAvar;
sceneData.SignalLengths = 2.^listOfPowers(:)+1;
sceneData.StandardTimes = standardTimes;
sceneData.FastTimes     = fastTimes;

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): get the Allan variance of a long signal without a long wait'}, ...
	1, secondsPerStep, drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): white noise plus a random walk, %.0f samples', numTimeSteps)}, ...
	1, secondsPerStep, drawStage(2)); ...
	fcn_INTERNAL_makePanel({'Panel 3: the standard algorithm averages every stretch of the signal from the start, for every length'}, ...
	1, secondsPerStep, drawStage(3)); ...
	fcn_INTERNAL_makePanel({'Panel 4: the fast algorithm builds each average from two averages half as long'; ...
	sprintf('Same answer: the largest difference is %.0e of the value (rounding).', largestDifference)}, ...
	1, secondsPerStep, drawStage(4)); ...
	fcn_INTERNAL_makePanel({'Panel 5: the time each takes on this computer, for longer and longer signals'}, ...
	1, secondsPerStep, drawStage(5)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 6 (summary): same values, about %.0f times faster at %.0f samples.', speedUp, numTimeSteps); ...
	'Notice: the fast one needs 2^p+1 samples, and intervals that double (1, 2, 4, ...).'; ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_AVAR_demoPanels(panels, Goal=goalText, FigureTag='script_demo_AVAR_compareFastAndStandard', StartPanel=startPanel);


%% Functions follow

%% fcn_INTERNAL_makePanel
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction)
% One panel, with the fields fcn_AVAR_demoPanels reads
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.DrawFcn = drawFunction;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage)
% Draws one stage into cleared axes: 1 the goal, 2 the signal, 3 the
% standard Allan variance, 4 the fast one on top, 5 the times
stepLines = {};
grid(demoAxes,'on');
colorStandard = [0.2 0.4 0.8];
colorFast     = [0.8 0.2 0.1];

if stage<=2
	xlabel(demoAxes,'Time [s]');
	ylabel(demoAxes,'Signal [V]');
	xlim(demoAxes, sceneData.TimeValues([1 end])');
	ylim(demoAxes, [min(sceneData.SignalValues) max(sceneData.SignalValues)]);
	if 2==stage
		plot(demoAxes, sceneData.TimeValues, sceneData.SignalValues, '-', 'Color', [0.3 0.3 0.3], ...
			'DisplayName', 'Signal');
		legend(demoAxes);
	end
	return
end

set(demoAxes,'XScale','log','YScale','log','XMinorGrid','off','YMinorGrid','off'); % the minor grid is dotted
if stage<=4
	xlabel(demoAxes,'Correlation time: length of each stretch [s]');
	ylabel(demoAxes,'Allan variance [V^2]');
	xlim(demoAxes, [sceneData.ListOfTimes(1)/1.5 sceneData.ListOfTimes(end)*1.5]);
	ylim(demoAxes, [min(sceneData.StandardAvar)/2 max(sceneData.StandardAvar)*2]);
	plot(demoAxes, sceneData.ListOfTimes, sceneData.StandardAvar, 'o-', 'Color', colorStandard, 'LineWidth', 2, ...
		'MarkerSize', 11, 'DisplayName', 'Standard algorithm');
	if 4==stage
		plot(demoAxes, sceneData.ListOfTimes, sceneData.FastAvar, 'x', 'Color', colorFast, 'LineWidth', 2, ...
			'MarkerSize', 11, 'DisplayName', 'Fast algorithm');
	end
else
	xlabel(demoAxes,'Samples in the signal');
	ylabel(demoAxes,'Time to compute [ms]');
	xlim(demoAxes, [sceneData.SignalLengths(1)/1.3 sceneData.SignalLengths(end)*1.3]);
	set(demoAxes,'XTick',sceneData.SignalLengths,'XMinorTick','off');
	plot(demoAxes, sceneData.SignalLengths, 1000*sceneData.StandardTimes, 'o-', 'Color', colorStandard, 'LineWidth', 2, ...
		'MarkerFaceColor', colorStandard, 'DisplayName', 'Standard algorithm');
	plot(demoAxes, sceneData.SignalLengths, 1000*sceneData.FastTimes, 's-', 'Color', colorFast, 'LineWidth', 2, ...
		'MarkerFaceColor', colorFast, 'DisplayName', 'Fast algorithm');
end
legend(demoAxes);
end % Ends fcn_INTERNAL_drawScene
