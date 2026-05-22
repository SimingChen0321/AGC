%图片4 特征值轨迹
% 1. 基础配置（IEEE TPS全局设置）
% clc; clear; close all;
% 设置字体/字号（核心）
set(0,'DefaultAxesFontName','Times New Roman');
set(0,'DefaultTextFontName','Times New Roman');
set(0,'DefaultAxesFontSize',9);       % 坐标轴标签字号
set(0,'DefaultLegendFontSize',8);     % 图例字号
set(0,'DefaultTextFontSize',10);      % 标题字号

% 定义IEEE双栏尺寸（单位：厘米）
fig_width = 16.6;    % 双栏宽度（必设）
fig_height = 12;     % 高度按需调整（建议6–8cm）
fig = figure('Units','centimeters','Position',[1 1 fig_width fig_height]);

% 3. 绘图（符合IEEE线条/样式规范）
ax = axes('Parent',fig);

% 绘制主曲线（线条宽度1.5pt，用线型区分而非彩色）
theta=0:pi/1000:2*pi;
x=cos(theta);
y=sin(theta);
plot(x,y,'--','Color',[0,0,0]);
hold on
plot(eigen_key(:,1), eigen_key(:,2), 'k-', 'LineWidth',1.5,'DisplayName','Sampling Time Difference of Area2');
hold on;
plot(eigen_key(1,1),eigen_key(1,2),'x','Color',[0,0,0],'linewidth',2.5,'MarkerSize',10);
text(eigen_key(1,1)-0.0005, eigen_key(1,2)-0.001, ... % 特定点右侧+上方偏移，无遮挡
     '$\varphi=0$', ... % 标注文字（保留3位小数）
     'FontName','Times New Roman', ... % IEEE标准字体
     'FontSize',12, ... % IEEE标注字号（比坐标轴小1pt）
     'Color','black', ... % 印刷友好，避免彩色
     'HorizontalAlignment','left',... % 文字左对齐，贴合偏移方向
     'Interpreter','latex');% 开启LaTex解释器
hold on
% plot(eigen_key(16,3),eigen_key(16,4),'x','Color',[0,0,0],'linewidth',1.5);
% text(eigen_key(16,3)+0.0005, eigen_key(16,4)-0.001, ... % 特定点右侧+上方偏移，无遮挡
%      'T/4', ... % 标注文字（保留3位小数）
%      'FontName','Times New Roman', ... % IEEE标准字体
%      'FontSize',12, ... % IEEE标注字号（比坐标轴小1pt）
%      'Color','black', ... % 印刷友好，避免彩色
%      'HorizontalAlignment','left'); % 文字左对齐，贴合偏移方向
% hold on
plot(eigen_key(end,1),eigen_key(end,2),'x','Color',[0,0,0],'linewidth',2.5,'MarkerSize',10);
text(eigen_key(end,1)-0.0005, eigen_key(end,2)-0.001, ... % 特定点右侧+上方偏移，无遮挡
     '$\varphi=0.5$', ... % 标注文字（保留3位小数）
     'FontName','Times New Roman', ... % IEEE标准字体
     'FontSize',12, ... % IEEE标注字号（比坐标轴小1pt）
     'Color','black', ... % 印刷友好，避免彩色
     'HorizontalAlignment','left',... % 文字左对齐，贴合偏移方向
     'Interpreter','latex');% 开启LaTex解释器
hold on

% 网格（0.5pt细线条，印刷友好）
grid on;
set(ax,'GridLineStyle',':','GridAlpha',0.8,'GridColor',[0.5 0.5 0.5]);
set(ax,'XGrid','on','YGrid','on');

% 4. 坐标轴/图例/标题（IEEE规范）
% ax = gca;
% ax.Interpreter = 'LaTeX'; % 全局开启LaTeX公式解析
xlabel('real part');
ylabel('imaginary part');
% title('LFC System Frequency Response');

% 图例（内部放置，无框线）
% legend('Location','southeast','Box','off');

% 坐标轴范围与刻度（避免冗余）
xlim([-1.01 -0.99]);
ylim([-0.01 0.01]);
% xticks([0 1.5 3 4.5 6]); % 保留所有节点数字刻度位置
% xticklabels({'0','T/4','T/2','3T/4','T'});

% 添加单位圆说明
text(-1, -0.008, 'Unit Circle', 'BackgroundColor', 'white', 'Color', 'k');

% 去除顶部/右侧边框（精简样式）
% ax.Box = 'off';
% ax.LineWidth = 0.8;  % 坐标轴边框宽度
% ax.TickLength = [0.01 0.01];  % 刻度长度（紧凑）

% 5. 导出（关键！IEEE要求矢量图）
% 导出时强制缩放到IEEE标准8.3cm×6cm
set(fig, 'PaperUnits','centimeters');
set(fig, 'PaperPosition',[0 0 8.3 6]);
set(fig, 'PaperPositionMode','manual');

% 导出代码不变
% print(fig,'IEEE_LFC_Curve','-dpdf','-r600');
exportgraphics(gcf, '4.png', ...
               'Resolution', 600, ... % IEEE标准分辨率
               'BackgroundColor', 'white'); % 避免透明背景在Word中显示异常