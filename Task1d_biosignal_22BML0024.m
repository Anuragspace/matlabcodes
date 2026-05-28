% Reg. No.: 22BML0063
clc;
clear all;
n = -10:20; % Discrete time index
% Base rectangular pulse
rect = (n >= 0 & n <= 5);
% Another pulse for addition/subtraction
rect_shifted_for_ops = (n >= 3 & n <= 7);
% Operations
k = 2;
rect_amp = k * rect; % Amplitude scaling
rect_add = rect + rect_shifted_for_ops; % Addition
rect_sub = rect - rect_shifted_for_ops; % Subtraction
short_win = (n >= 2 & n <= 4);
rect_mul = rect .* short_win; % Multiplication
d = 6;
rect_shift = (n-d >= 0 & n-d <= 5); % Time shifting
rect_scale = (floor(n/2) >= 0 & floor(n/2) <= 5); % Time scaling
rect_rev = (-n >= 0 & -n <= 5); % Time reversal
% Axis limits
xlims = [-10 20];
ylims = [-1 3];
% Plotting
figure;
subplot(3,3,1);
stem(n, rect, 'b', 'LineWidth', 1.5);
title('Original rect[n]', 'FontWeight', 'bold');
xlabel('n'); ylabel('Amp'); grid on;
xlim(xlims); ylim(ylims);
subplot(3,3,2);
stem(n, rect_shifted_for_ops, 'c', 'LineWidth', 1.5);
title('Second Rect[n] (for add/sub)', 'FontWeight', 'bold');
xlabel('n'); ylabel('Amp'); grid on;
xlim(xlims); ylim(ylims);
subplot(3,3,3);
stem(n, rect_amp, 'r', 'LineWidth', 1.5);
title('Amplitude Scaling', 'FontWeight', 'bold');
xlabel('n'); ylabel('Amp'); grid on;
xlim(xlims); ylim(ylims);
subplot(3,3,4);
stem(n, rect_add, 'g', 'LineWidth', 1.5);
title('Addition', 'FontWeight', 'bold');
xlabel('n'); ylabel('Amp'); grid on;
xlim(xlims); ylim(ylims);
subplot(3,3,5);
stem(n, rect_sub, 'm', 'LineWidth', 1.5);
title('Subtraction', 'FontWeight', 'bold');
xlabel('n'); ylabel('Amp'); grid on;
xlim(xlims); ylim(ylims);
subplot(3,3,6);
stem(n, rect_mul, 'k', 'LineWidth', 1.5);
title('Multiplication', 'FontWeight', 'bold');
xlabel('n'); ylabel('Amp'); grid on;
xlim(xlims); ylim(ylims);
subplot(3,3,7);
stem(n, rect_shift, 'y', 'LineWidth', 1.5);
title('Time Shifting', 'FontWeight', 'bold');
xlabel('n'); ylabel('Amp'); grid on;
xlim(xlims); ylim(ylims);
subplot(3,3,8);
stem(n, rect_scale, 'Color', [0.5 0 0.5], 'LineWidth', 1.5);
title('Time Scaling', 'FontWeight', 'bold');
xlabel('n'); ylabel('Amp'); grid on;
xlim(xlims); ylim(ylims);
subplot(3,3,9);
stem(n, rect_rev, 'Color', [0.1 0.6 0.6], 'LineWidth', 1.5);
title('Time Reversal', 'FontWeight', 'bold');
xlabel('n'); ylabel('Amp'); grid on;
xlim(xlims); ylim(ylims);
sgtitle('Rectangular Pulse Operations Visualization (3x3 Grid) - Reg. No.: 22BML0024', ...
'FontSize', 12, 'FontWeight', 'bold');