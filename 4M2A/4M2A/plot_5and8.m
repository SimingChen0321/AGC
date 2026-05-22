%%图片5and8 暂态仿真图象
% 修改当前打开的Figure为IEEE格式（灰度版+PNG导出+坐标轴纯黑不透明）
clc;

% 1. 获取当前Figure和Axes句柄（作用于已打开的图）
fig = gcf;
ax = gca;

% 2. 全局字体与字号（IEEE标准）
set(0, 'DefaultAxesFontName', 'Times New Roman');
set(0, 'DefaultTextFontName', 'Times New Roman');
ax.FontName = 'Times New Roman';
ax.FontSize = 12;          % 坐标轴刻度/标签字号
ax.XLabel.FontSize = 12;
ax.YLabel.FontSize = 12;
ax.Title.FontSize = 12;

% 3. 核心：灰度线条控制
% lines = findobj(ax, 'Type', 'line');
% gray_levels = [0.7, 0.4, 0]; % 3条曲线：纯黑(0)、深灰(0.4)、浅灰(0.7)
% line_styles = {'-', '-', '-'}; % 实线、虚线、点线
% 
% for i = 1:length(lines)
%     set(lines(i), ...
%         'Color', [gray_levels(i) gray_levels(i) gray_levels(i)], ...% 灰度RGB
%         'LineStyle', line_styles{i}, ...
%         'LineWidth', 1.5); % IEEE线条宽度
% end
lines = findobj(ax, 'Type', 'line');
gray_levels = eye(3); 
line_styles = {'-', '-', '-'};

for i = 1:length(lines)
    set(lines(i), ...
        'Color', [gray_levels(i,1) gray_levels(i,2) gray_levels(i,3)], ...% 灰度RGB
        'LineStyle', line_styles{i}, ...
        'LineWidth', 1.5); % IEEE线条宽度
end

% 4. 关键修改：坐标轴纯黑不透明（核心需求）
ax.XColor = [0 0 0];       % X轴线+X刻度线设为纯黑
ax.YColor = [0 0 0];       % Y轴线+Y刻度线设为纯黑
ax.LineWidth = 0.8;        % 坐标轴边框宽度（保持IEEE规范）

% 5. 坐标轴与标题（适配电力系统场景）
xlabel('Time (s)', 'FontName', 'Times New Roman', 'FontSize', 12);
ylabel('Frequency Difference (pu)', 'FontName', 'Times New Roman', 'FontSize', 12);
% title('System Response with Different Time Delays', 'FontName', 'Times New Roman', 'FontSize', 10);
title off
% 6. 图例（IEEE无框线）
% legend('(0,0)', '(T/3,2T/3)', '(T/2,T/2)', ...
legend('\phi_{(2)}=0', '\phi_{(2)}=T/4', '\phi_{(2)}=T/2', ...
       'Interpreter','tex',...
       'FontName', 'Times New Roman', ...
       'FontSize', 12, ...
       'Box', 'off', ...
       'Location', 'northwest',...
       'TextColor',[0,0,0]);

% 7. 网格设置（完全保持不变）
grid on;
ax.GridLineStyle = ':';               % 点线网格
ax.GridAlpha = 0.5;                   % 网格透明度0.5
ax.GridColor = [0.6 0.6 0.6];         % 中灰网格
ax.Box = 'off';                       % 去除顶部/右侧冗余边框

% 8. 尺寸设置（屏幕清晰显示 + IEEE双栏导出尺寸）
set(fig, 'Units', 'pixels', 'Position', [100 100 800 600]); % 屏幕显示尺寸
set(fig, 'PaperUnits', 'centimeters');
set(fig, 'PaperPositionMode', 'auto'); % 自动匹配显示区域，避免打印区域空白
% 手动适配IEEE双栏尺寸（8.3cm宽），同时保证内容完整
set(fig, 'PaperSize', [8.3 6]); 

% 9. 导出高分辨率PNG（改用更稳定的print函数，避免exportgraphics空白）
print(fig, '5.png', ...
      '-dpng', ...       % 导出PNG格式
      '-r600');% 600 DPI（IEEE标准）