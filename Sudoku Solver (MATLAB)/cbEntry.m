function cbEntry(src, event, h, i, j)
    sudokuGUI = get(h, "UserData");
    % Set the user input value to be bold
    set(sudokuGUI.X(i, j), "fontweight", "bold");
end