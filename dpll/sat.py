class DPLL:
    # DPLL SAT Solver class
    def __init__(self, clauses):
        # Initialize with a list of clauses (CNF)
        self.original_clauses = clauses  # Store original clauses
        self.variables = set()           # Set of all variables
        for clause in clauses:
            for literal in clause:
                self.variables.add(abs(literal))  # Extract variable numbers

    def solve(self):
        # Main entry point: tries to solve SAT and returns (is_sat, assignment)
        assignment = {}  # Variable assignments
        clauses = [clause[:] for clause in self.original_clauses]  # Deep copy
        result = self._dpll(clauses, assignment)
        if result:
            return True, assignment  # SATISFIABLE
        else:
            return False, None      # UNSATISFIABLE

    def _dpll(self, clauses, assignment):
        # Recursive DPLL algorithm
    clauses = self._simplify_clauses(clauses, assignment)  # Simplify clauses

        if not clauses:
            return True  # All clauses satisfied
        if any(len(clause) == 0 for clause in clauses):
            return False  # Found empty clause → conflict

        # Unit propagation: If a clause has only one literal, assign it
        unit_literal = self._find_unit_literal(clauses)
        if unit_literal is not None:
            var = abs(unit_literal)
            value = unit_literal > 0
            assignment[var] = value
            return self._dpll(clauses, assignment)

        # Pure literal elimination: Assign variables that appear with only one polarity
        pure_literal = self._find_pure_literal(clauses)
        if pure_literal is not None:
            var = abs(pure_literal)
            value = pure_literal > 0
            assignment[var] = value
            return self._dpll(clauses, assignment)

        # Choose variable for branching (try True then False)
        unassigned_vars = self.variables - set(assignment.keys())
        if not unassigned_vars:
            return True  # All variables assigned

        chosen_var = min(unassigned_vars)  # Pick smallest unassigned variable
        assignment[chosen_var] = True
        if self._dpll(clauses, assignment):
            return True

        assignment[chosen_var] = False
        if self._dpll(clauses, assignment):
            return True

        del assignment[chosen_var]  # Backtrack
        return False

    def _simplify_clauses(self, clauses, assignment):
        # Remove satisfied clauses and assigned literals
        simplified = []
        for clause in clauses:
            satisfied = False  # Is clause already satisfied?
            new_clause = []    # Clause after removing assigned literals
            for literal in clause:
                var = abs(literal)
                if var in assignment:
                    # If literal is satisfied, skip clause
                    if (literal > 0 and assignment[var]) or (literal < 0 and not assignment[var]):
                        satisfied = True
                        break
                else:
                    # Keep unassigned literals
                    new_clause.append(literal)
            if not satisfied:
                simplified.append(new_clause)
        return simplified

    def _find_unit_literal(self, clauses):
        # Find a clause with only one literal (unit clause)
        for clause in clauses:
            if len(clause) == 1:
                return clause[0]
        return None

    def _find_pure_literal(self, clauses):
        # Find a literal that appears only as positive or only as negative
        literal_count = {}  # Count occurrences of each literal
        for clause in clauses:
            for literal in clause:
                if literal in literal_count:
                    literal_count[literal] += 1
                else:
                    literal_count[literal] = 1

        for literal in literal_count:
            var = abs(literal)
            positive_count = literal_count.get(var, 0)
            negative_count = literal_count.get(-var, 0)
            if positive_count > 0 and negative_count == 0:
                return var  # Pure positive
            elif negative_count > 0 and positive_count == 0:
                return -var  # Pure negative
        return None


def format_assignment(assignment):
    # Format assignment dict for display
    if assignment is None:
        return "UNSATISFIABLE"
    result = []
    for var in sorted(assignment.keys()):
        if assignment[var]:
            result.append(f"x{var}=T")  # True assignment
        else:
            result.append(f"x{var}=F")  # False assignment
    return ", ".join(result)


def verify_solution(clauses, assignment):
    # Check if assignment satisfies all clauses
    if assignment is None:
        return False
    for clause in clauses:
        clause_satisfied = False
        for literal in clause:
            var = abs(literal)
            if var in assignment:
                if (literal > 0 and assignment[var]) or (literal < 0 and not assignment[var]):
                    clause_satisfied = True
                    break
        if not clause_satisfied:
            return False
    return True


if __name__ == "__main__":
    # Example test cases for the DPLL SAT solver
    clauses1 = [
        [1, -2, 3],      # (x1 OR NOT x2 OR x3)
        [-1, 2, -3],     # (NOT x1 OR x2 OR NOT x3)
        [1, 2, 3]        # (x1 OR x2 OR x3)
    ]
    print("Test Case 1:")
    print("Clauses:", clauses1)
    solver1 = DPLL(clauses1)
    is_sat1, assignment1 = solver1.solve()
    print("Result:", "SATISFIABLE" if is_sat1 else "UNSATISFIABLE")
    print("Assignment:", format_assignment(assignment1))
    if is_sat1:
        print("Verification:", verify_solution(clauses1, assignment1))
    print()

    clauses2 = [
        [1, 2, 3],       # All possible combinations for 3 variables
        [-1, 2, 3],
        [1, -2, 3],
        [-1, -2, 3],
        [1, 2, -3],
        [-1, 2, -3],
        [1, -2, -3],
        [-1, -2, -3]
    ]
    print("Test Case 2:")
    print("Clauses:", clauses2)
    solver2 = DPLL(clauses2)
    is_sat2, assignment2 = solver2.solve()
    print("Result:", "SATISFIABLE" if is_sat2 else "UNSATISFIABLE")
    print("Assignment:", format_assignment(assignment2))
    print()

    clauses3 = [
        [1, 2],          # (x1 OR x2)
        [-1, 3],         # (NOT x1 OR x3)
        [-2, -3]         # (NOT x2 OR NOT x3)
    ]
    print("Test Case 3:")
    print("Clauses:", clauses3)
    solver3 = DPLL(clauses3)
    is_sat3, assignment3 = solver3.solve()
    print("Result:", "SATISFIABLE" if is_sat3 else "UNSATISFIABLE")
    print("Assignment:", format_assignment(assignment3))
    if is_sat3:
        print("Verification:", verify_solution(clauses3, assignment3))
