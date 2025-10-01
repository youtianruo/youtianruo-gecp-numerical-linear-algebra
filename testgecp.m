% Matlab code testgecp.m
% For "Applied Numerical Linear Algebra",  Question 2.14
% Written by James Demmel, Sept 25 2004
%
% Test Gaussian elimination with complete pivoting
%
testcase = 0; clear results;
% reset random number generator to initial state
% this ensures that same matrices are tested each time.
randn('state',0);
%
% generate random matrices with condition number 10^logcond
for logcond = 1:3:13;
   % generate random matrices with dimensions n
   for n = 20:40:100
      % generate one random matrix of each condition number and dimension
      A = randmatgen(logcond,n);
      % generate random solution x to A*x=b
      x = randn(n,1);
      b = A*x;
      % test it
      testcase = testcase + 1;
      results(testcase,:) = testge(A,x,b);
   end
end
%
% generate special matrices with large pivot growth
for n = 30:10:80
   A = diag(ones(n,1)+rand(n,1)*1e-6) - tril(ones(n,n),-1);
   A(:,n) = ones(n,1) + rand(n,1)*1e-6;
   % generate random solution x = A*x=b
   x = randn(n,1);
   b = A*x;
   % test it
   testcase = testcase + 1;
   results(testcase,:) = testge(A,x,b);
end
format short e
disp('See documention of testge.m for more complete description of results')
disp(' ')
disp('Results(1) = dimension of A')
disp('Results(2) = log10(cond(A))')
disp('     Testcase   Results(1)   Results(2)')
[(1:testcase)',results(:,1:2)]
disp(' ')
disp('Results(3) = backward error of factorization from gepp')
disp('Results(4) = pivot growth from gepp')
disp('Results(5) = backward error of factorization from gecp')
disp('Results(6) = pivot growth from gecp')
disp('Results(7) = backward error of solution from gepp')
disp('Results(8) = backward error of solution from gecp')
disp('     Testcase   Results(3)   Results(4)   Results(5)   Results(6)   Results(7)   Results(8)')
[(1:testcase)',results(:,3:8)]
disp(' ')
disp('Results(9)  = condition estimate from gepp')
disp('Results(10) = condition estimate from gecp')
disp('Results(11) = explicit computation of condition number')
disp('     Testcase   Results(9)  Results(10)  Results(11)')
[(1:testcase)',results(:,9:11)]
disp(' ')
disp('Results(12) = true error in x computed by  gepp')
disp('Results(13) = error bound on x computed by gepp')
disp('Results(14) = true error in x computed by gecp')
disp('Results(15) = error bound on x computed by gecp')
disp('Results(16) = scaled backward error R/ε for gepp')
disp('Results(17) = scaled backward error R/ε for gecp')
disp('Results(18) = run time (seconds) for gepp')
disp('Results(19) = run time (seconds) for gecp')
disp('     Testcase  Results(12)  Results(13)  Results(14)  Results(15)  Results(16)  Results(17)  Results(18)  Results(19)')
[(1:testcase)',results(:,12:19)]

% Create comprehensive analysis table
fprintf('\n\nCOMPREHENSIVE ANALYSIS TABLE\n');
fprintf('============================\n\n');

fprintf('Test Matrix Generation:\n');
fprintf('Testcases 1-15: Random matrices with condition numbers 10^1 to 10^13\n');
fprintf('Testcases 16-21: Special ill-conditioned matrices with large pivot growth\n\n');

fprintf('Column Descriptions:\n');
fprintf('Col 1: Test matrix number\n');
fprintf('Col 2: Matrix dimension\n');
fprintf('Col 3: log10(condition number)\n');
fprintf('Col 4: GEPP pivot growth factor\n');
fprintf('Col 5: GECP pivot growth factor\n');
fprintf('Col 6: GEPP condition estimate (1/RCOND)\n');
fprintf('Col 7: GECP condition estimate (1/RCOND)\n');
fprintf('Col 8: Exact condition number\n');
fprintf('Col 9: GEPP true error\n');
fprintf('Col 10: GEPP error bound\n');
fprintf('Col 11: GECP true error\n');
fprintf('Col 12: GECP error bound\n');
fprintf('Col 13: GEPP scaled backward error R/ε\n');
fprintf('Col 14: GECP scaled backward error R/ε\n');
fprintf('Col 15: GEPP run time (seconds)\n');
fprintf('Col 16: GECP run time (seconds)\n\n');

% Format results to one decimal place as requested
results_formatted = round(results, 1);

fprintf('COMPREHENSIVE RESULTS TABLE (values rounded to 1 decimal place):\n');
fprintf('==================================================================\n');
fprintf('%3s %3s %6s %6s %6s %8s %8s %8s %8s %8s %8s %8s %8s %8s %8s %8s\n', ...
    'TC', 'Dim', 'logC', 'PGpp', 'PGcp', 'Condpp', 'Condcp', 'CondEx', ...
    'Errpp', 'Bndpp', 'Errcp', 'Bndcp', 'Rpp', 'Rcp', 'Tpp', 'Tcp');
fprintf('==================================================================\n');

for i = 1:testcase
    fprintf('%3d %3d %6.1f %6.1f %6.1f %8.1e %8.1e %8.1e %8.1e %8.1e %8.1e %8.1e %8.1e %8.1e %8.1e %8.1e\n', ...
        i, results_formatted(i,1), results_formatted(i,2), results_formatted(i,4), ...
        results_formatted(i,6), results_formatted(i,9), results_formatted(i,10), ...
        results_formatted(i,11), results_formatted(i,12), results_formatted(i,13), ...
        results_formatted(i,14), results_formatted(i,15), results_formatted(i,16), ...
        results_formatted(i,17), results_formatted(i,18), results_formatted(i,19));
end
