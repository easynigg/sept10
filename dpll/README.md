# DPLL SAT Solver (sat.py)

This directory contains an implementation of the DPLL (Davis-Putnam-Logemann-Loveland) algorithm for solving SAT (Boolean Satisfiability) problems in Python.

## File: `sat.py`

### Overview
- Implements a SAT solver using the DPLL algorithm.
- Works on CNF (Conjunctive Normal Form) formulas, represented as lists of clauses.
- Each clause is a list of integers, where positive means the variable is True, negative means False.

### Main Components

#### 1. `DPLL` Class
- **Purpose:** Encapsulates the SAT solving logic.
- **Constructor:**
  - `__init__(self, clauses)`: Initializes with a list of clauses and extracts all variables.
- **Methods:**
  - `solve(self)`: Entry point. Returns `(True, assignment)` if SAT, else `(False, None)`.
  - `_dpll(self, clauses, assignment)`: Recursive DPLL algorithm. Applies unit propagation, pure literal elimination, and branching.
  - `_simplify_clauses(self, clauses, assignment)`: Removes satisfied clauses and assigned literals.
  - `_find_unit_literal(self, clauses)`: Finds a clause with only one literal (unit clause).
  - `_find_pure_literal(self, clauses)`: Finds a literal that appears only as positive or only as negative (pure literal).

#### 2. Helper Functions
- `format_assignment(assignment)`: Formats the assignment dictionary for display.
- `verify_solution(clauses, assignment)`: Verifies that the assignment satisfies all clauses.

#### 3. Test Cases
- Three example SAT problems are provided in the `__main__` block.
- Each test prints the clauses, result (SAT/UNSAT), assignment, and verification.

### How to Run
1. Make sure you have Python 3 installed.
2. Run the file:
   ```bash
   python3 sat.py
   ```
3. Observe the output for each test case.

### Example Output
```
Test Case 1:
Clauses: [[1, -2, 3], [-1, 2, -3], [1, 2, 3]]
Result: SATISFIABLE
Assignment: x1=T, x2=F, x3=T
Verification: True
...
```

### Key Concepts
- **SAT Problem:** Given a Boolean formula, determine if there exists an assignment to variables that makes the formula true.
- **DPLL Algorithm:** Efficient recursive procedure for SAT, using unit propagation, pure literal elimination, and backtracking.
- **Unit Propagation:** If a clause has only one literal, that literal must be assigned to satisfy the clause.
- **Pure Literal Elimination:** If a variable appears only as positive or only as negative, it can be assigned accordingly.
- **Backtracking:** If a decision leads to a conflict, the algorithm tries the opposite assignment.

### Explaining to TA
- Walk through the code structure: class, methods, helper functions.
- Explain how clauses are represented and processed.
- Discuss the DPLL steps: simplification, unit propagation, pure literal, branching.
- Show the test cases and how the output verifies correctness.
- Mention how the algorithm is used in real-world SAT solvers and applications (e.g., verification, AI, planning).

---

For any questions, refer to the comments in `sat.py` for line-by-line explanations.