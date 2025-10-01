% Matlab code gecp.m
% For "Applied Numerical Linear Algebra",  Question 2.14
% Written by James Demmel, Modified, Jun  8 1997, Sept 25 2004
%
% Gaussian elimination with complete pivoting
%
% function [pr,l,u,pc]=gecp(a)
%
% inputs:
%   a - square matrix
%
% outputs:
%   pr - permutation matrix
%   l - unit lower triangular matrix
%   u - upper triangular matrix
%   pc - permutation matrix
%       (on output pr*l*u*pc' = a, modulo roundoff)

function [pr,l,u,pc]=gecp(a)

[n,m] = size(a);
if n ~= m
    error('Matrix must be square');
end

% Initialize permutation matrices as identity matrices
pr = eye(n);
pc = eye(n);

% Initialize L and U matrices
l = eye(n);
u = a;

% Perform Gaussian elimination with complete pivoting
for k = 1:n-1
    % Find the largest element in the remaining submatrix
    % (from position (k,k) to (n,n))
    submatrix = u(k:n, k:n);
    
    % Find the maximum element and its position
    [max_val, max_idx] = max(abs(submatrix(:)));
    [i_local, j_local] = ind2sub(size(submatrix), max_idx);
    
    % Convert to global indices
    i_global = k + i_local - 1;
    j_global = k + j_local - 1;
    
    % Swap rows if necessary
    if i_global ~= k
        % Swap rows in U
        u([k, i_global], :) = u([i_global, k], :);
        % Swap rows in L (only the part that's been computed)
        l([k, i_global], 1:k-1) = l([i_global, k], 1:k-1);
        % Update row permutation matrix
        pr([k, i_global], :) = pr([i_global, k], :);
    end
    
    % Swap columns if necessary
    if j_global ~= k
        % Swap columns in U
        u(:, [k, j_global]) = u(:, [j_global, k]);
        % Update column permutation matrix
        pc(:, [k, j_global]) = pc(:, [j_global, k]);
    end
    
    % Check if pivot is zero (singular matrix)
    if abs(u(k,k)) < eps
        warning('Matrix is singular or nearly singular');
        break;
    end
    
    % Perform elimination
    for i = k+1:n
        % Compute multiplier
        l(i,k) = u(i,k) / u(k,k);
        
        % Eliminate entries below the pivot
        u(i,k:n) = u(i,k:n) - l(i,k) * u(k,k:n);
    end
end
