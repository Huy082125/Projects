% Use backtracking to solve the sudoku board

function [A solved] = sudokuBackTrack(A, i, j, markGrid, markRow, markCol)
    % The function stops when i>9, meaning that we already finish the board
    if (i>9)
        solved=true;
        return;
    end
    % If j>9, then we finish a row. We move to the next attempt by setting
    % i=i+1 and j=1
    if (j>9)
        [A solved]=sudokuBackTrack(A, i+1, 1, markGrid, markRow, markCol);
        return;
    end
    % If A(i, j)==0 then no value has been filled
    if (A(i, j)==0)
        for k = 1:9
            % Check if there already exists a value k in a 3x3 subgrid, a row, or a
            % column. If no such value exists, we try that value k
            if (~markGrid(floor((i-1)/3)+1,floor((j-1)/3)+1,k)&&~markRow(i, k)&&~markCol(j, k))
                % Try the value k for position (i, j)
                markGrid(floor((i-1)/3)+1, floor((j-1)/3)+1, k)=true;
                markRow(i, k)=true;
                markCol(j, k)=true;
                A(i, j)=k; % Try value k
                [A solved]=sudokuBackTrack(A, i, j+1, markGrid, markRow, markCol);
                if (solved)
                    return;
                end
                % After trying, set these back to 0 for later attempts
                markGrid(floor((i-1)/3)+1, floor((j-1)/3)+1, k)=false;
                markRow(i, k)=false;
                markCol(j, k)=false;
                A(i, j)=0;
            end
        end
        solved=false;
    else
        % This is the case where A(i, j)~=0. In this case we just move to
        % the next attempt by incrementing j
        [A solved]=sudokuBackTrack(A, i, j+1, markGrid, markRow, markCol);
    end
end