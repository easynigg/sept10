% sudoku.pl
:- use_module(library(clpfd)).

% Hard-coded puzzle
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

% Entry point
solve :-
    puzzle(Rows),
    prepare_rows(Rows, PreparedRows),  % convert 0s to fresh variables
    sudoku(PreparedRows),              % apply sudoku constraints + solve
    writeln('Solved Sudoku:'),
    print_grid(PreparedRows).

% Convert 0 -> Var, keep numbers as is
prepare_rows([], []).
prepare_rows([Row|Rest], [NewRow|NewRest]) :-
    maplist(zero_to_var, Row, NewRow),
    prepare_rows(Rest, NewRest).

zero_to_var(0, Var) :- Var in 1..9.
zero_to_var(N, N) :- N \= 0.

% Sudoku constraints
sudoku(Rows) :-
    length(Rows, 9),
    maplist(same_length(Rows), Rows),
    append(Rows, Cells),
    Cells ins 1..9,

    maplist(all_distinct, Rows),
    transpose(Rows, Columns),
    maplist(all_distinct, Columns),
    blocks(Rows, Blocks),
    maplist(all_distinct, Blocks),

    label(Cells).

blocks(Rows, Blocks) :-
    Rows = [R1,R2,R3,R4,R5,R6,R7,R8,R9],
    rows_to_blocks(R1,R2,R3,B1,B2,B3),
    rows_to_blocks(R4,R5,R6,B4,B5,B6),
    rows_to_blocks(R7,R8,R9,B7,B8,B9),
    Blocks = [B1,B2,B3,B4,B5,B6,B7,B8,B9].

rows_to_blocks(A,B,C, Block1, Block2, Block3) :-
    A = [A1,A2,A3,A4,A5,A6,A7,A8,A9],
    B = [B1,B2,B3,B4,B5,B6,B7,B8,B9],
    C = [C1,C2,C3,C4,C5,C6,C7,C8,C9],
    Block1 = [A1,A2,A3,B1,B2,B3,C1,C2,C3],
    Block2 = [A4,A5,A6,B4,B5,B6,C4,C5,C6],
    Block3 = [A7,A8,A9,B7,B8,B9,C7,C8,C9].

print_grid([]).
print_grid([Row|Rows]) :-
    writeln(Row),
    print_grid(Rows).
