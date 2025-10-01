% Test script for the specific matrix mentioned in the requirements
% Tests the n-by-n matrix pattern for n=1 to 30

clear; clc;

fprintf('Testing specific matrix pattern from requirements\n');
fprintf('================================================\n\n');

% Test matrices of size 1 to 30
for n = 1:30
    % Create the specific matrix pattern
    A = zeros(n,n);
    
    % Fill the matrix according to the pattern
    for i = 1:n
        for j = 1:n
            if i == j
                A(i,j) = 1;  % Diagonal elements are 1
            elseif j < i
                A(i,j) = -1; % Lower triangular elements are -1
            else
                A(i,j) = 0;  % Upper triangular elements are 0
            end
        end
        A(i,n) = 1; % Last column elements are 1
    end
    
    % Generate random solution
    x_true = randn(n,1);
    b = A * x_true;
    
    % Test with both methods
    try
        % Partial pivoting (MATLAB's built-in)
        x_gepp = A \ b;
        
        % Complete pivoting (our implementation)
        [Pr, L, U, Pc] = gecp(A);
        x_gecp = Pc * (U \ (L \ (Pr' * b)));
        
        % Compute errors
        error_gepp = norm(x_gepp - x_true, 1) / norm(x_true, 1);
        error_gecp = norm(x_gecp - x_true, 1) / norm(x_true, 1);
        
        % Compute condition number
        cond_A = cond(A);
        
        fprintf('n = %2d: cond(A) = %8.2e, GEPP error = %8.2e, GECP error = %8.2e\n', ...
                n, cond_A, error_gepp, error_gecp);
        
    catch ME
        fprintf('n = %2d: Error - %s\n', n, ME.message);
    end
end

fprintf('\nAnalysis:\n');
fprintf('---------\n');
fprintf('This matrix pattern creates increasingly ill-conditioned matrices.\n');
fprintf('As n increases, the condition number grows rapidly, making the\n');
fprintf('problem more challenging for numerical methods.\n');
fprintf('Complete pivoting should show better stability for larger n.\n');
