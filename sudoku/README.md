# Prolog Sudoku Solver (sudoku.pl)

This directory contains a Prolog program to solve Sudoku puzzles using constraint logic programming.

## File: `sudoku.pl`

### Overview
- Implements a Sudoku solver in Prolog using the CLP(FD) (Constraint Logic Programming over Finite Domains) library.
- The puzzle is hard-coded as a 9x9 grid, with zeros representing empty cells.

### Main Components

#### 1. Puzzle Representation
- The puzzle is defined as a list of lists, each representing a row.
- Example:
  ```prolog
  puzzle([
   [5,3,0,0,7,0,0,0,0],
   [6,0,0,1,9,5,0,0,0],
   ...
  ]).
  ```

#### 2. Entry Point
- `solve.` predicate:
  - Loads the puzzle.
  - Converts zeros to Prolog variables.
  - Applies Sudoku constraints.
  - Prints the solved grid.

#### 3. Constraint Logic
- Uses CLP(FD) to ensure:
  - Each row contains distinct values 1..9.
  - Each column contains distinct values 1..9.
  - Each 3x3 block contains distinct values 1..9.
- Zeros are replaced with variables that can take values 1..9.
- The `label/1` predicate searches for a valid assignment.

#### 4. Helper Predicates
- `prepare_rows/2`: Converts zeros to variables.
- `zero_to_var/2`: Maps 0 to a variable, nonzero to itself.
- `blocks/2`, `rows_to_blocks/6`: Extracts 3x3 blocks from the grid.
- `print_grid/1`: Prints the solution row by row.

### How to Run
1. Make sure you have SWI-Prolog installed.
2. Open a terminal and run:
   ```bash
   swipl
   ?- [sudoku].
   ?- solve.
   ```
3. The solved Sudoku grid will be printed.

### Example Output
```
Solved Sudoku:
[5,3,4,6,7,8,9,1,2]
[6,7,2,1,9,5,3,4,8]
...
```

### Key Concepts
- **Constraint Logic Programming:** Declarative paradigm for solving combinatorial problems.
- **CLP(FD):** Prolog library for finite domain constraints.
- **Sudoku Constraints:** Each row, column, and block must contain all digits 1..9 exactly once.

### Explaining to TA
- Walk through the puzzle representation and how zeros are handled.
- Explain the use of CLP(FD) and constraints for rows, columns, and blocks.
- Show how the solution is printed and how the code is structured.
- Discuss how Prolog's search and backtracking finds the solution.
- Mention how this approach can be extended to other constraint problems.

---

For more details, see the comments in `sudoku.pl`.
