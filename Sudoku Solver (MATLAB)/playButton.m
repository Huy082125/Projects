function playButton(src, event, h)

    clear all;
    close all;
    clc;
    
    window = figure("position",[0 0 400 500],...
        "unit", "pixels",...
        "name", "Sudoku",...
        "visible", "on");
    
    movegui(window, "center");
    
    % Create Sudoku cells
    CornerX = 25;
    CornerY = 410;
    dx = 35;
    dy = 35;

    rng("shuffle");
    permutationType = randi([1,3]); % Permutation type: 1 - on a row; 2 - on a column; 3 - on a 3x3 subgrid
    
    initials = zeros(9,9);
    permutationVals = randperm(9);
    
    switch(permutationType)
        case 1
            % Choose a random row
            rowNum = randi([1, 9]);
            for i = 1:9
                initials(rowNum, i)=permutationVals(i);
            end
        case 2
            % Choose a random column
            colNum = randi([1, 9]);
            for i = 1:9
                initials(i, colNum)=permutationVals(i);
            end
        case 3
            % Choose a random 3x3 grid
            gridNum = randi([1, 9]);
            leftrow=3*floor((gridNum-1)/3)+1;
            leftcol=3*mod(gridNum-1,3)+1;
            cnt = 1;
            for i = leftrow:leftrow+2
                for j = leftcol:leftcol+2
                    initials(i, j)=permutationVals(cnt);
                    cnt = cnt+1;
                end
            end
    end
    
    % Generate the solution board first
    markGrid=zeros(3,3,9);
    markRow=zeros(9,9);
    markCol=zeros(9,9);
    
    for i = 1:9
        for j = 1:9
            if (initials(i, j)~=0)
                markRow(i, initials(i, j))=true;
                markCol(j, initials(i, j))=true;
                markGrid(floor((i-1)/3)+1, floor((j-1)/3)+1, initials(i, j))=true;
            end
        end
    end
    
    A_sol = sudokuBackTrack(initials, 1, 1, markGrid, markRow, markCol);
    
    % Then hide some tiles, leaving about 31-35 tiles on the screen
    numVisibleTiles = 81-randi([31,35]);
    
    initBoard = A_sol;
    
    hidden=zeros(9,9);
    
    num = 1;
    while (num<=numVisibleTiles)
        i=randi([1,9]);
        j=randi([1,9]);
        if (~hidden(i,j))
            initBoard(i,j)=0;
            num = num+1;
            hidden(i,j)=true;
        end
    end
    
    % Display them on the screen
    for i = 1:9
        for j = 1:9
            % Get the position for the tile (i,j)
            xPos = CornerX+(j-1)*dx;
            yPos = CornerY-(i-1)*dy;
            % If tile (i,j) is hidden, then it is available for the user to
            % enter some value. We set "enable" to be "on". Otherwise,
            % "enable" is set "off"
            if (hidden(i, j))
                sudokuGUI.X(i, j) = uicontrol("unit", "pixels",...
                    "background", "w",...
                    "style", "edit",...
                    "visible", "on",...
                    "position", [xPos yPos dx dy],...
                    "fontsize", 14,...
                    "fontweight", "normal",...
                    "foreground", "black",...
                    "enable", "on",...
                    "keypressfcn", {@cbEntry, window, i, j});
            else
                sudokuGUI.X(i, j) = uicontrol("unit", "pixels",...
                    "background", "w",...
                    "style", "edit",...
                    "visible", "on",...
                    "position", [xPos yPos dx dy],...
                    "fontsize", 14,...
                    "fontweight", "normal",...
                    "foreground", "black",...
                    "enable", "off",...
                    "keypressfcn", {@cbEntry, window, i, j},...
                    "string", num2str(initBoard(i, j)));
        end
    end
    
    % Solve Button: When the user clicks on this button, the program will
    % solve the Sudoku board automatically
    sudokuGUI.solve = uicontrol("Style", "pushbutton",...
        "callback", {@cbSolve, window, initBoard},...
        "string", "Solve",...
        "Position", [150 15 100 30],...
        "backgroundcolor", [0.15 0.5 0.15],...
        "foregroundcolor", [1 1 1]);
    
    % Status bar. This will show whether the user filled in the correct
    % value or when the user click on "Solve"
    sudokuGUI.status = uicontrol("Style", "text",...
        "unit", "pixels",...
        "string", "",...
        "backgroundcolor", [0.7 0.7 0.7],...
        "fontsize", 10,...
        "position", [25 75 350 50],...
        "horizontalalignment", "left");

    % Main Menu button: when the user clicks the button, it will return to
    % the main menu
    sudokuGUI.menuButton = uicontrol("Style", "pushbutton",...
        "callback", {@mainMenu, window},...
        "string", "Main Menu",...
        "Position", [275 15 100 30],...
        "backgroundcolor", [0.15 0.5 0.15],...
        "foregroundcolor", [1 1 1]);
    
    % This button is to check if the user has entered correct values so far
    sudokuGUI.check = uicontrol("Style", "pushbutton",...
        "callback", {@cbCheck, window, A_sol},...
        "string", "Check",...
        "Position", [25 15 100 30],...
        "backgroundcolor", [0.15 0.5 0.15],...
        "foregroundcolor", [1 1 1]);

    set(window, "UserData", sudokuGUI);
end