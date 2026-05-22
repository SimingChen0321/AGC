%% 关键特征值轨迹主程序
clc;
clear;

Start_range = [0:0.01:0.5, 0.6:0.1:3];
eigen_key = zeros(numel(Start_range), 4);

for x = 1:numel(Start_range)
    case_Area2;
    Start_B = Start_range(x);
    fprintf('Start_B = %.2f\n', Start_B);

    model_Area2;
    solve_Area2;

    keyEigenvalues = area2_key_eigenvalues(eig_sim, 2, 1e-8);
    eigen_key(x, :) = [ ...
        real(keyEigenvalues(1)), imag(keyEigenvalues(1)), ...
        real(keyEigenvalues(2)), imag(keyEigenvalues(2))];
end

figure;
plot(eigen_key(:, 1), eigen_key(:, 2), '-', 'Color', [0, 0, 1], 'LineWidth', 2.5);
hold on;
plot(eigen_key(:, 3), eigen_key(:, 4), '-', 'Color', [0, 0, 1], 'LineWidth', 2.5);
plot(eigen_key(1, 1), eigen_key(1, 2), 's', 'Color', [1, 0, 0], 'LineWidth', 2.5);
plot(eigen_key(1, 3), eigen_key(1, 4), 's', 'Color', [1, 0, 0], 'LineWidth', 2.5);
plot(eigen_key(end, 1), eigen_key(end, 2), 'o', 'Color', [0, 0, 1], 'LineWidth', 1.5);
plot(eigen_key(end, 3), eigen_key(end, 4), 'o', 'Color', [0, 0, 1], 'LineWidth', 1.5);

theta = 0:pi / 1000:2 * pi;
plot(cos(theta), sin(theta), '--', 'Color', [0, 0, 0]);
