# Matrix Generation Methods - Detailed Explanation

## Overview
This document explains the specific methods used to generate test matrices for comparing Gaussian elimination with partial pivoting (GEPP) and complete pivoting (GECP).

## Test Matrix Categories

### 1. Random Matrices with Controlled Condition Numbers (Testcases 1-15)

**Method**: Using `randmatgen(logcond, n)` function
- **Purpose**: Test algorithms on matrices with known condition numbers
- **Implementation**: 
  ```matlab
  [q1,r1] = qr(randn(n,n));  % Generate random orthogonal matrices
  [q2,r2] = qr(randn(n,n));
  d = diag(10.^((0:n-1)*logcond/(n-1)));  % Create diagonal with geometric progression
  A = q1*d*q2;  % Form A = Q1*D*Q2
  ```
- **Condition Numbers**: 10^1, 10^4, 10^7, 10^10, 10^13
- **Dimensions**: n = 20, 60, 100
- **Rationale**: These matrices test the algorithms' behavior across a wide range of conditioning, from well-conditioned to severely ill-conditioned

### 2. Special Ill-Conditioned Matrices (Testcases 16-21)

**Method**: Modified staircase pattern
- **Purpose**: Create matrices that specifically challenge partial pivoting
- **Implementation**:
  ```matlab
  A = diag(ones(n,1)+rand(n,1)*1e-6) - tril(ones(n,n),-1);
  A(:,n) = ones(n,1) + rand(n,1)*1e-6;
  ```
- **Structure**: 
  - Diagonal elements: 1 + small random perturbation (~10^-6)
  - Lower triangular: -1
  - Last column: 1 + small random perturbation
- **Dimensions**: n = 30, 40, 50, 60, 70, 80
- **Rationale**: This pattern creates matrices where partial pivoting can fail due to poor pivot selection, while complete pivoting should perform better

### 3. Specific Matrix Pattern from Requirements (Additional Testing)

**Method**: The exact pattern specified in the assignment
- **Purpose**: Test the specific n×n matrix pattern mentioned in the requirements
- **Implementation**:
  ```matlab
  for i = 1:n
      for j = 1:n
          if i == j
              A(i,j) = 1;      % Diagonal = 1
          elseif j < i
              A(i,j) = -1;     % Lower triangular = -1
          else
              A(i,j) = 0;      % Upper triangular = 0
          end
      end
      A(i,n) = 1;              % Last column = 1
  end
  ```
- **Dimensions**: n = 1 to 30
- **Rationale**: This creates a specific class of matrices that become increasingly ill-conditioned as n grows

## Matrix Generation Rationale

### Well-Conditioned Matrices
- **Random matrices with condition number 10^1**: These represent "easy" problems where both algorithms should perform well
- **Small perturbations**: The random orthogonal matrices Q1, Q2 ensure the matrices are well-distributed in the space of matrices with the given condition number

### Ill-Conditioned Matrices
- **High condition numbers (10^10 to 10^13)**: These test the algorithms' robustness under extreme conditioning
- **Special patterns**: The staircase and specific patterns create matrices where partial pivoting's column-wise search can select poor pivots

### Why These Methods?

1. **Controlled Conditioning**: The `randmatgen` method allows precise control over condition numbers
2. **Realistic Problems**: Random orthogonal matrices create realistic test cases
3. **Pathological Cases**: Special patterns expose weaknesses in partial pivoting
4. **Scalability**: Testing across different dimensions shows how algorithms scale

## Expected Behavior

### Partial Pivoting (GEPP)
- **Well-conditioned matrices**: Should perform excellently
- **Moderately ill-conditioned**: May show some degradation
- **Severely ill-conditioned**: Likely to fail or produce poor results
- **Special patterns**: May select poor pivots leading to large growth factors

### Complete Pivoting (GECP)
- **All matrices**: Should maintain better stability
- **Pivot growth**: Should be better controlled
- **Error bounds**: Should be more reliable
- **Computational cost**: Higher due to O(n³) pivot search

## Test Case Mapping

| Testcase Range | Matrix Type | Condition Number | Dimensions | Purpose |
|----------------|-------------|------------------|------------|---------|
| 1-3 | Random | 10^1 | 20, 60, 100 | Well-conditioned baseline |
| 4-6 | Random | 10^4 | 20, 60, 100 | Moderate conditioning |
| 7-9 | Random | 10^7 | 20, 60, 100 | Ill-conditioned |
| 10-12 | Random | 10^10 | 20, 60, 100 | Very ill-conditioned |
| 13-15 | Random | 10^13 | 20, 60, 100 | Extremely ill-conditioned |
| 16-21 | Special | Variable | 30-80 | Pathological cases |

This comprehensive test suite allows us to evaluate both algorithms across the full spectrum of matrix conditioning, from trivial to extremely challenging problems.
