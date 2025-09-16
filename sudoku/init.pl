% --- Load CLP(FD) library for constraint logic programming over finite domains ---
:- use_module(library(clpfd)).

% --- Hard-coded Sudoku puzzle ---
% 0 represents empty cells that need to be solved
puzzle([
 [5,3,0,0,7,0,0,0,0],
 [6,0,0,1,9,5,0,0,0],
 [0,9,8,0,0,0,0,6,0],
 [8,0,0,0,6,0,0,0,3],
 [4,0,0,8,0,3,0,0,1],
 [7,0,0,0,2,0,0,0,6],
 [0,6,0,0,0,0,2,8,0],
 [0,0,0,4,1,9,0,0,5],
 [0,0,0,0,8,0,0,7,9]
]).

% --- Entry point: solve the puzzle ---
solve :-
    puzzle(Rows),                    % Get the initial puzzle as list of lists
    prepare_rows(Rows, PreparedRows),% Replace 0's with fresh variables (to solve)
    sudoku(PreparedRows),            % Apply Sudoku constraints and solve
    writeln('Solved Sudoku:'),       % Print label
    print_grid(PreparedRows).        % Display the solved grid

% --- Convert all 0s to Prolog variables with domain 1..9 ---
prepare_rows([], []).                % Base case: empty list -> empty list
prepare_rows([Row|Rest], [NewRow|NewRest]) :-
    maplist(zero_to_var, Row, NewRow), % Convert each element of Row
    prepare_rows(Rest, NewRest).      % Recurse for remaining rows

% If element is 0, create a fresh variable with domain 1..9
zero_to_var(0, Var) :- Var in 1..9.
% Otherwise keep number as is (it's a clue)
zero_to_var(N, N) :- N \= 0.

% --- Sudoku solver using constraints ---
sudoku(Rows) :-
    length(Rows, 9),                % Ensure there are exactly 9 rows
    maplist(same_length(Rows), Rows), % Ensure each row has length 9
    append(Rows, Cells),            % Flatten grid to a single list of cells
    Cells ins 1..9,                 % Every cell must be between 1 and 9

    % Row constraints: all elements in each row must be distinct
    maplist(all_distinct, Rows),

    % Column constraints: transpose rows into columns and apply all_distinct
    transpose(Rows, Columns),
    maplist(all_distinct, Columns),

    % 3x3 block constraints: group rows into 3x3 blocks and apply all_distinct
    blocks(Rows, Blocks),
    maplist(all_distinct, Blocks),

    % Search for a solution by assigning values to variables
    label(Cells).

% --- Break grid into 9 separate 3x3 blocks ---
blocks(Rows, Blocks) :-
    Rows = [R1,R2,R3,R4,R5,R6,R7,R8,R9], % Explicitly name all 9 rows
    % Create 3 blocks from first 3 rows, next 3, last 3
    rows_to_blocks(R1,R2,R3,B1,B2,B3),
    rows_to_blocks(R4,R5,R6,B4,B5,B6),
    rows_to_blocks(R7,R8,R9,B7,B8,B9),
    Blocks = [B1,B2,B3,B4,B5,B6,B7,B8,B9].

% --- Extract 3 blocks from 3 rows ---
rows_to_blocks(A,B,C, Block1, Block2, Block3) :-
    % Explicitly deconstruct each row into 9 elements
    A = [A1,A2,A3,A4,A5,A6,A7,A8,A9],
    B = [B1,B2,B3,B4,B5,B6,B7,B8,B9],
    C = [C1,C2,C3,C4,C5,C6,C7,C8,C9],
    % Group 3 cells from each row to form a block
    Block1 = [A1,A2,A3,B1,B2,B3,C1,C2,C3], % left 3x3 block
    Block2 = [A4,A5,A6,B4,B5,B6,C4,C5,C6], % middle 3x3 block
    Block3 = [A7,A8,A9,B7,B8,B9,C7,C8,C9]. % right 3x3 block

% --- Print the solved grid row by row ---
print_grid([]).
print_grid([Row|Rows]) :-
    writeln(Row),
    print_grid(Rows).
