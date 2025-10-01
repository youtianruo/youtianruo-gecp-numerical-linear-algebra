% Script to create graphs of results as requested in the assignment
% Creates plots of each column of data against test matrix number

clear; clc;

% Run the test to get results
testcase = 0; clear results;
randn('state',0);

% Generate random matrices with condition number 10^logcond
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

% Create figure with subplots
figure('Position', [100, 100, 1200, 800]);

% Test matrix numbers
test_nums = 1:testcase;

% Plot 1: Pivot Growth Factors
subplot(2,3,1);
semilogy(test_nums, results(:,4), 'b-o', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
semilogy(test_nums, results(:,6), 'r-s', 'LineWidth', 2, 'MarkerSize', 6);
xlabel('Test Matrix Number');
ylabel('Pivot Growth Factor');
title('Pivot Growth Comparison');
legend('GEPP', 'GECP', 'Location', 'best');
grid on;

% Plot 2: Condition Number Estimates
subplot(2,3,2);
semilogy(test_nums, results(:,9), 'b-o', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
semilogy(test_nums, results(:,10), 'r-s', 'LineWidth', 2, 'MarkerSize', 6);
semilogy(test_nums, results(:,11), 'g-^', 'LineWidth', 2, 'MarkerSize', 6);
xlabel('Test Matrix Number');
ylabel('Condition Number');
title('Condition Number Estimates');
legend('GEPP Est', 'GECP Est', 'Exact', 'Location', 'best');
grid on;

% Plot 3: True Errors
subplot(2,3,3);
semilogy(test_nums, results(:,12), 'b-o', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
semilogy(test_nums, results(:,14), 'r-s', 'LineWidth', 2, 'MarkerSize', 6);
xlabel('Test Matrix Number');
ylabel('True Relative Error');
title('Solution Accuracy');
legend('GEPP', 'GECP', 'Location', 'best');
grid on;

% Plot 4: Error Bounds vs True Errors
subplot(2,3,4);
semilogy(test_nums, results(:,13), 'b-o', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
semilogy(test_nums, results(:,15), 'r-s', 'LineWidth', 2, 'MarkerSize', 6);
xlabel('Test Matrix Number');
ylabel('Error Bound');
title('Error Bounds');
legend('GEPP Bound', 'GECP Bound', 'Location', 'best');
grid on;

% Plot 5: Scaled Backward Errors
subplot(2,3,5);
semilogy(test_nums, results(:,16), 'b-o', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
semilogy(test_nums, results(:,17), 'r-s', 'LineWidth', 2, 'MarkerSize', 6);
xlabel('Test Matrix Number');
ylabel('Scaled Backward Error R/ε');
title('Scaled Backward Errors');
legend('GEPP', 'GECP', 'Location', 'best');
grid on;

% Plot 6: Run Times
subplot(2,3,6);
semilogy(test_nums, results(:,18), 'b-o', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
semilogy(test_nums, results(:,19), 'r-s', 'LineWidth', 2, 'MarkerSize', 6);
xlabel('Test Matrix Number');
ylabel('Run Time (seconds)');
title('Performance Comparison');
legend('GEPP', 'GECP', 'Location', 'best');
grid on;

sgtitle('Gaussian Elimination: Partial vs Complete Pivoting Analysis', 'FontSize', 16, 'FontWeight', 'bold');

% Save the figure
saveas(gcf, 'gecp_analysis_plots.png');
fprintf('Graphs saved as gecp_analysis_plots.png\n');

% Create additional plots showing ratios
figure('Position', [150, 150, 1000, 600]);

% Plot 1: Error Bound Ratios (should be >= 1)
subplot(2,2,1);
ratios_gepp = results(:,13) ./ results(:,12);
ratios_gecp = results(:,15) ./ results(:,14);
semilogy(test_nums, ratios_gepp, 'b-o', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
semilogy(test_nums, ratios_gecp, 'r-s', 'LineWidth', 2, 'MarkerSize', 6);
yline(1, 'k--', 'LineWidth', 1);
xlabel('Test Matrix Number');
ylabel('Error Bound / True Error');
title('Error Bound Validation (should be ≥ 1)');
legend('GEPP Ratio', 'GECP Ratio', 'Threshold', 'Location', 'best');
grid on;

% Plot 2: Condition Number Estimate Ratios
subplot(2,2,2);
ratios_cond_gepp = results(:,9) ./ results(:,11);
ratios_cond_gecp = results(:,10) ./ results(:,11);
semilogy(test_nums, ratios_cond_gepp, 'b-o', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
semilogy(test_nums, ratios_cond_gecp, 'r-s', 'LineWidth', 2, 'MarkerSize', 6);
yline(1, 'k--', 'LineWidth', 1);
xlabel('Test Matrix Number');
ylabel('Estimated / Exact Condition Number');
title('Condition Number Estimate Accuracy');
legend('GEPP Ratio', 'GECP Ratio', 'Perfect', 'Location', 'best');
grid on;

% Plot 3: Speed Ratio (GECP/GEPP)
subplot(2,2,3);
speed_ratios = results(:,19) ./ results(:,18);
semilogy(test_nums, speed_ratios, 'g-o', 'LineWidth', 2, 'MarkerSize', 6);
yline(1, 'k--', 'LineWidth', 1);
xlabel('Test Matrix Number');
ylabel('GECP Time / GEPP Time');
title('Speed Comparison (GECP/GEPP)');
legend('Speed Ratio', 'Equal Speed', 'Location', 'best');
grid on;

% Plot 4: Matrix Dimension vs Performance
subplot(2,2,4);
plot(results(:,1), results(:,18), 'b-o', 'LineWidth', 2, 'MarkerSize', 6);
hold on;
plot(results(:,1), results(:,19), 'r-s', 'LineWidth', 2, 'MarkerSize', 6);
xlabel('Matrix Dimension');
ylabel('Run Time (seconds)');
title('Performance vs Matrix Size');
legend('GEPP', 'GECP', 'Location', 'best');
grid on;

sgtitle('Detailed Analysis: Ratios and Performance Trends', 'FontSize', 16, 'FontWeight', 'bold');

% Save the second figure
saveas(gcf, 'gecp_ratios_plots.png');
fprintf('Ratio analysis graphs saved as gecp_ratios_plots.png\n');

% Print summary statistics
fprintf('\nSUMMARY STATISTICS:\n');
fprintf('==================\n');
fprintf('Average GEPP pivot growth: %.2e\n', mean(results(:,4)));
fprintf('Average GECP pivot growth: %.2e\n', mean(results(:,6)));
fprintf('Average GEPP/GECP speed ratio: %.2f\n', mean(speed_ratios));
fprintf('Average error bound ratio (GEPP): %.2f\n', mean(ratios_gepp));
fprintf('Average error bound ratio (GECP): %.2f\n', mean(ratios_gecp));
fprintf('Average condition estimate ratio (GEPP): %.2f\n', mean(ratios_cond_gepp));
fprintf('Average condition estimate ratio (GECP): %.2f\n', mean(ratios_cond_gecp));
