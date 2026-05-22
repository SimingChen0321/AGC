function keyEigenvalues = area2_key_eigenvalues(eigenvalues, count, unitTol)
    % 取模最大的关键特征值，并排除平凡的单位根。

    if nargin < 2
        count = 2;
    end
    if nargin < 3
        unitTol = 1e-8;
    end

    filtered = eigenvalues(:);
    unitRoot = abs(real(filtered) - 1) <= unitTol & abs(imag(filtered)) <= unitTol;
    filtered(unitRoot) = 0;

    sortTable = [abs(filtered), imag(filtered), filtered];
    sortTable = sortrows(sortTable, [-1, -2]);

    keyEigenvalues = sortTable(1:count, 3);
end
