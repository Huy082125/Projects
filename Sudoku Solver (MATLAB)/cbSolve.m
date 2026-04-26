function cbSolve(src, event, h, A)
    sudokuGUI = get(h, "UserData");

    markGrid=zeros(3,3,9); % markGrid(i,j,k)=1 if at the 3x3 subgrid (i,j), there exists a value k
    markRow=zeros(9,9); % markRow(i,j)=1 if at row i, there exists a value j
    markCol=zeros(9,9); % markCol(i,j)=1 if at column i, there exists a value j

    for i = 1:9
        for j = 1:9
            if (A(i, j)~=0)
                markRow(i, A(i, j))=true;
                markCol(j, A(i, j))=true;
                markGrid(floor((i-1)/3)+1, floor((j-1)/3)+1, A(i, j))=true;
            end
        end
    end

    % A_sol contains the solution of the board
    A_sol = sudokuBackTrack(A, 1, 1, markGrid, markRow, markCol);
    
    % Tell the user that the Sudoku board is solved via the status bar
    set(sudokuGUI.status, "string", "The Sudoku board is solved! Click on Main Menu to continue!");
    
    % Display A_sol on the 9x9 board
    for i = 1:9
        for j = 1:9
            set(sudokuGUI.X(i, j), "string", num2str(A_sol(i, j)));
            set(sudokuGUI.X(i, j), "fontweight", "normal");
        end
    end
end