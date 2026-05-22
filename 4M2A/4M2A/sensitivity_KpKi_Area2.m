%% sensitivity_KpKi_Area2.m
% Radial sensitivity of KP/KI in the two-area AGC model.

clc;
clear;

scriptDir = fileparts(mfilename('fullpath'));
if ~isempty(scriptDir)
    addpath(scriptDir);
end

run(fullfile(scriptDir, 'case_Area2.m'));

paramNames = {'KP_A', 'KI_A', 'KP_B', 'KI_B'};
relStep = 1e-5;
absStep = 1e-7;
unitCircleTol = 1e-8;

base = area2_workspace_params();

[Phi0, ~] = area2_transition_matrix(base);
[V, D] = eig(Phi0);
lambda = diag(D);

criticalIdx = find(abs(lambda) > 1 + unitCircleTol);
hasUnstableEigenvalue = ~isempty(criticalIdx);
if ~hasUnstableEigenvalue
    [~, criticalIdx] = max(abs(lambda));
end

[Wraw, Draw] = eig(Phi0.');
leftLambda = diag(Draw);

sens = zeros(numel(criticalIdx), numel(paramNames));

for k = 1:numel(paramNames)
    pname = paramNames{k};
    h = max(abs(base.(pname)) * relStep, absStep);

    pPlus = base;
    pMinus = base;
    pPlus.(pname) = base.(pname) + h;
    pMinus.(pname) = base.(pname) - h;

    PhiPlus = area2_transition_matrix(pPlus);
    PhiMinus = area2_transition_matrix(pMinus);
    dPhi = (PhiPlus - PhiMinus) / (2 * h);

    for m = 1:numel(criticalIdx)
        idx = criticalIdx(m);
        lam = lambda(idx);
        v = V(:, idx);

        [~, leftIdx] = min(abs(leftLambda - lam));
        w = Wraw(:, leftIdx);

        dlam = (w.' * dPhi * v) / (w.' * v);
        sens(m, k) = real(conj(lam) / abs(lam) * dlam);
    end
end

sensMean = mean(sens, 1);

if ~hasUnstableEigenvalue
    fprintf('\nNo unstable eigenvalue found; use the largest-radius eigenvalue.\n');
else
    fprintf('\nRadial sensitivity averaged over unstable eigenvalues.\n');
end
fprintf('Area A: d|lambda|/dKP_A = %.8g, d|lambda|/dKI_A = %.8g\n', sensMean(1), sensMean(2));
fprintf('Area B: d|lambda|/dKP_B = %.8g, d|lambda|/dKI_B = %.8g\n\n', sensMean(3), sensMean(4));
