% Create a loading screen
clear all;
close all;
clc;

% Create a progress bar
progbar = waitbar(0, "1", "Name", "Sudoku",...
    "CreateCancelBtn",...
    "setappdata(gcbf, 'canceling', 1)");
setappdata(progbar, "canceling", 0);

percentage = 100;

for i = 1:percentage
    if getappdata(progbar, "canceling")
        break
    end
    waitbar(i/percentage, progbar, sprintf("Loading..."));
    pause(0.01);
end
delete(progbar);

% Load the main menu
mainMenu();