% Reg. No.: 22BML0024
clc;
clear;
close all;

% Define discrete time vector
n = -10:10;
% 1. Sinusoidal Signal
A = 1; % Amplitude
f = 0.1; % Frequency in Hz
sin_signal = A * sin(2 * pi * f * n);
% 2. Exponential Growing Signal
exp_grow = exp(0.2 * n);
% 3. Exponential Decaying Signal
exp_decay = exp(-0.2 * n);
% 4. Unit Step Signal
unit_step = double(n >= 0);
% 5. Unit Impulse Signal
unit_impulse = double(n == 0);
% Plotting the signals
figure;
subplot(3,2,1);
stem(n, sin_signal, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Sinusoidal Signal');
subplot(3,2,2);
stem(n, exp_grow, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Exponential Growing Signal');
subplot(3,2,3);
stem(n, exp_decay, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Exponential Decaying Signal');
subplot(3,2,4);
stem(n, unit_step, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Unit Step Signal');
subplot(3,2,5);
stem(n, unit_impulse, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Unit Impulse Signal');
sgtitle('Basic Discrete Signals - Reg. No.: 22BML0024');