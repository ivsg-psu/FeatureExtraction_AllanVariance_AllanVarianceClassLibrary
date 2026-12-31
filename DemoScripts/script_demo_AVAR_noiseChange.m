%% script_demo_AVAR_noiseChange
% Demo: watch the noise of a signal change, with dynamic Allan variance
% (DAVAR), which updates the Allan variance as a window slides along.
%
% DRAFT, not yet seen by Sean.
%
% How to run: first run script_demo_AVAR from the repo root (it puts this
% repo's folders on the path), then either choose this demo from its menu,
% or type:
%       script_demo_AVAR_noiseChange
% To open it at a chosen panel, set demoStartPanel first:
%       demoStartPanel = 3; script_demo_AVAR_noiseChange
%
% It shows its work as panels in one figure, played by
% fcn_AVAR_demoPanels. Panel 3 is an animation: the window slides along the
% signal. The blue tick on the progress bar marks the noise change.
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
% - Template v1.11: solid lines only, axis labels as "Time [s]"; the signal is in volts

% TO-DO:
%
% 2026_12_25 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep    = 2.5;    % how long each still panel shows while playing
secondsPerFrame   = 0.15;   % how long each frame of the animation shows
samplingFrequency = 20;     % [Hz]
numTimeSteps      = 6000;   % samples in the signal
changeIndex       = 3000;   % the sample where the noise grows
whiteNoisePSDs    = [0.0025 0.01]; % white noise before and after [V^2 s]
windowLength      = 2^9+1;  % samples in the sliding window, 2^p+1
frameStride       = 100;    % the animation moves the window this many samples per frame

%% Check that this repo is set up
if ~exist('fcn_AVAR_dFavar','file') || ~exist('fcn_AVAR_demoPanels','file')
	error('Run script_demo_AVAR first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
if exist('demoMenuChoice','var')
	demoLabel = sprintf('Demo %s', demoMenuChoice);
	clear demoMenuChoice
else
	demoLabel = 'Demo';
end
goalText = sprintf('%s: watch the noise change, with dynamic Allan variance', demoLabel);
if exist('demoStartPanel','var')
	startPanel = demoStartPanel;
	clear demoStartPanel
else
	startPanel = 1;
end

%% The work: every result the panels show, computed first
% White noise that grows at one moment. The random numbers are the same at
% every run, and the user's own random numbers are left as they were.
savedRandomState = rng;
rng(1);
signalValues = [fcn_AVAR_synthesizeWhiteNoise(whiteNoisePSDs(1), samplingFrequency, changeIndex); ...
	fcn_AVAR_synthesizeWhiteNoise(whiteNoisePSDs(2), samplingFrequency, numTimeSteps-changeIndex)];
rng(savedRandomState);
timeValues = (0:numTimeSteps-1)'/samplingFrequency; % [s]

% The Allan variance of the window that ends at each sample. The first call
% gets a full window; each later call gets the window plus the one sample
% that is leaving it. "clear" makes the function forget any earlier signal.
listOfIntervals = [1; 2; 4]; % [samples]
clear fcn_AVAR_dFavar
dynamicAvar = nan(numTimeSteps, numel(listOfIntervals));
dynamicAvar(windowLength,:) = fcn_AVAR_dFavar(signalValues(1:windowLength), listOfIntervals, -1)';
for ithEnd = windowLength+1:numTimeSteps
	dynamicAvar(ithEnd,:) = fcn_AVAR_dFavar(signalValues(ithEnd-windowLength:ithEnd), listOfIntervals, -1)';
end
clear fcn_AVAR_dFavar

% Check: the last window, computed from the start
lastAvar = fcn_AVAR_favar(signalValues(end-windowLength+1:end), listOfIntervals, -1);
largestDifference = max(abs(dynamicAvar(end,:)'-lastAvar)./lastAvar);

% The moment the curve is halfway (on the log scale) between the two levels.
% For white noise, the Allan variance at one sample is psd*frequency.
avarLevels  = whiteNoisePSDs*samplingFrequency;
halfwayAvar = sqrt(prod(avarLevels));
detectIndex = find(dynamicAvar(:,1)>halfwayAvar, 1);
secondsToDetect = (detectIndex-changeIndex)/samplingFrequency;

% The frames of the animation: the sample at the window's end in each
frameEnds = unique([windowLength:frameStride:numTimeSteps, numTimeSteps]);
[~, changeFrame] = min(abs(frameEnds-changeIndex));

% What the drawing function needs, in one structure
sceneData.TimeValues   = timeValues;
sceneData.SignalValues = signalValues;
sceneData.DynamicAvar  = dynamicAvar(:,1);
sceneData.AvarLevels   = avarLevels;
sceneData.WindowLength = windowLength;
sceneData.ChangeIndex  = changeIndex;
sceneData.DetectIndex  = detectIndex;
sceneData.FrameEnds    = frameEnds;

%% The panels: one per step of the story
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
	fcn_INTERNAL_makePanel({'Panel 1 (goal): notice when a sensor gets noisier, while it is running'}, ...
	1, secondsPerStep, [], drawStage(1)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): white noise whose power grows %.0f times at %.0f s', ...
	whiteNoisePSDs(2)/whiteNoisePSDs(1), timeValues(changeIndex))}, 1, secondsPerStep, [], drawStage(2)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 3: a window of %.0f samples (%.0f s) slides along; its Allan variance is updated at every sample', ...
	windowLength, (windowLength-1)/samplingFrequency)}, numel(frameEnds), secondsPerFrame, changeFrame, drawStage(3)); ...
	fcn_INTERNAL_makePanel({sprintf('Panel 4: the curve climbs from one level to the other; it is halfway %.0f s after the change', secondsToDetect)}, ...
	1, secondsPerStep, [], drawStage(4)); ...
	fcn_INTERNAL_makePanel({'Panel 5 (summary): each update uses only the ends of the window, not all of it, so it keeps up with live data.'; ...
	sprintf('Notice: after %.0f updates it still matches a full calculation (difference %.0e of the value).', numTimeSteps-windowLength, largestDifference); ...
	['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
	1, secondsPerStep, [], drawStage(4))];

%% Play the panels
fcn_AVAR_demoPanels(panels, Goal=goalText, FigureTag='script_demo_AVAR_noiseChange', StartPanel=startPanel);


%% Functions follow

%% fcn_INTERNAL_makePanel
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, marks, drawFunction)
% One panel, with the fields fcn_AVAR_demoPanels reads
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.Marks = marks;
panel.DrawFcn = drawFunction;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)
% Draws one stage into cleared axes: 1 the goal, 2 the signal, 3 the window
% sliding along with the Allan variance behind it, 4 the whole curve. From
% stage 3 on there are two plots, one above the other: the signal, and the
% Allan variance at an interval of one sample.
stepLines = {};
timeValues  = sceneData.TimeValues;
colorSignal = [0.5 0.6 0.8];
colorAvar   = [0.8 0.2 0.1];

if stage<=2
	signalAxes = demoAxes;
else
	% Two tiles in place of the one plot; the navigator deletes them
	demoFigure = ancestor(demoAxes,'figure');
	plotBox = get(demoAxes,'Position');
	plotUnits = get(demoAxes,'Units');
	set(demoAxes,'Visible','off');
	halfHeight = 0.42*plotBox(4);
	signalAxes = axes(demoFigure, 'Units', plotUnits, 'Tag', 'demoPanels_tile', ...
		'Position', [plotBox(1) plotBox(2)+plotBox(4)-halfHeight plotBox(3) halfHeight]);
	avarAxes = axes(demoFigure, 'Units', plotUnits, 'Tag', 'demoPanels_tile', ...
		'Position', [plotBox(1) plotBox(2) plotBox(3) halfHeight]);
	hold(signalAxes,'on');
	hold(avarAxes,'on');
end

% The signal
grid(signalAxes,'on');
xlim(signalAxes, timeValues([1 end])');
signalLimit = 1.05*max(abs(sceneData.SignalValues));
ylim(signalAxes, signalLimit*[-1 1]);
ylabel(signalAxes,'Signal [V]');
if stage<=2
	xlabel(signalAxes,'Time [s]');
end
if stage>=2
	plot(signalAxes, timeValues, sceneData.SignalValues, '-', 'Color', colorSignal);
	xline(signalAxes, timeValues(sceneData.ChangeIndex), 'k-', 'noise grows', ...
		'LabelOrientation', 'horizontal', 'LabelHorizontalAlignment', 'left', 'LabelVerticalAlignment', 'top');
end
if stage<=2
	return
end

% The Allan variance, up to the window's end
if 3==stage
	windowEnd = sceneData.FrameEnds(stepIndex);
else
	windowEnd = numel(timeValues);
end
grid(avarAxes,'on');
set(avarAxes,'YScale','log','YMinorGrid','off'); % the minor grid is dotted
xlim(avarAxes, timeValues([1 end])');
ylim(avarAxes, [sceneData.AvarLevels(1)/2 sceneData.AvarLevels(2)*2]);
xlabel(avarAxes,'Time at the window''s end [s]');
ylabel(avarAxes,'Allan variance [V^2]');
yline(avarAxes, sceneData.AvarLevels, '-', {'true value before','true value after'}, 'Color', [0.6 0.6 0.6], 'LabelColor', [0.2 0.2 0.2]);
plot(avarAxes, timeValues(1:windowEnd), sceneData.DynamicAvar(1:windowEnd), '-', 'Color', colorAvar, 'LineWidth', 2);

if 3==stage
	% The window at this frame
	windowTimes = timeValues([windowEnd-sceneData.WindowLength+1, windowEnd]);
	patch(signalAxes, windowTimes([1 2 2 1]), signalLimit*[-1 -1 1 1], [1 0.8 0.4], ...
		'FaceAlpha', 0.4, 'EdgeColor', 'none');
	plot(avarAxes, timeValues(windowEnd), sceneData.DynamicAvar(windowEnd), 'o', 'Color', colorAvar, 'MarkerFaceColor', colorAvar);
	stepLines = {sprintf('Window from %.1f to %.1f s: Allan variance %.3f V^2', windowTimes(1), windowTimes(2), sceneData.DynamicAvar(windowEnd))};
else
	plot(avarAxes, timeValues(sceneData.DetectIndex), sceneData.DynamicAvar(sceneData.DetectIndex), 'kp', ...
		'MarkerSize', 14, 'MarkerFaceColor', 'y');
	text(avarAxes, timeValues(sceneData.DetectIndex), sceneData.DynamicAvar(sceneData.DetectIndex), '   halfway', ...
		'VerticalAlignment', 'top');
end
end % Ends fcn_INTERNAL_drawScene
