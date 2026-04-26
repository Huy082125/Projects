
function cbCheck(src, event, h, A_sol)
    
    % gridEmpty is an array to check if a value is empty or not. In the
    % program, I set empty values to be 0, so this array can deal with the
    % case where the user type 0 as an input
    gridEmpty=zeros(9,9);
    sudokuGUI = get(h, "UserData");
    for i = 1:9
        for j = 1:9
            % Get the value of the tile (i,j)
            uicontrol_ij = get(sudokuGUI.X(i, j), "string");
            if (isempty(uicontrol_ij))
                A(i, j)=0;
                gridEmpty(i,j)=true;
            else
                A(i, j)=str2double(uicontrol_ij);
            end
        end
    end
    % Check the sudoku board
    for i = 1:9
        for j = 1:9
            % If the tile is not empty and the user input is not the same
            % as the solution, a message saying that they have entered the
            % wrong value will appear in the status board
            if (~gridEmpty(i,j)&&A(i,j)~=A_sol(i,j))
                set(sudokuGUI.status, "string", "You have entered at least one wrong value. Try again!");
                return;
            end
        end
    end
    % If all values have been filled, gridEmpty==zeros(9,9) and the user
    % has completed the Sudoku board. Otherwise, the user has entered the
    % correct values so far
    if (gridEmpty==zeros(9,9))
        set(sudokuGUI.status, "string", "Congratulations! You completed the Sudoku board!");
    else
        set(sudokuGUI.status, "string", "You have been doing great! Keep going!");
    end
end