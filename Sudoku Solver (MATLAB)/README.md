# Sudoku Solver (MATLAB)

A fully functional Sudoku game and solver implemented in MATLAB using a graphical user interface. The project includes interactive gameplay, input validation, and an automatic solving algorithm based on backtracking.

## Overview

This project is a Sudoku application that allows users to play a standard 9x9 Sudoku puzzle or automatically solve it using an algorithmic solver. It was built using MATLAB’s GUI system with multiple interconnected components.

## Features

- Interactive 9x9 Sudoku game interface
- Editable and fixed grid cells
- Input validation with real-time feedback
- Automatic Sudoku solver using backtracking
- Game controls including:
  - Play new game
  - Check current progress
  - Solve puzzle automatically
  - Return to main menu
  - Exit application
  - Instructions screen
 
## Algorithm

The solver uses a recursive backtracking algorithm:

- Checks constraints for rows, columns, and 3x3 subgrids
- Attempts valid number placements sequentially
- Backtracks when a conflict is detected
- Continues until a complete valid solution is found

## Project Structure

- `main.m` – Program entry point with loading screen
- `mainMenu.m` – Main menu interface
- `playButton.m` – Game generation and board setup
- `cbSolve.m` – Automatic solver functionality
- `cbCheck.m` – User input validation
- `cbEntry.m` – Cell input handling
- `howToPlay.m` – Instructions screen
- `exitButton.m` – Exit function
- `sudokuBackTrack.m` – Backtracking solver implementation

## Requirements

- MATLAB

## How to Run

1. Open MATLAB
2. Navigate to the project folder containing `main.m`
3. Run the program:

```matlab
main
