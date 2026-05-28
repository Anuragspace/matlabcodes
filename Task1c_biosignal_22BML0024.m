% Reg. No.: 22BML0024
clc;
clear;
close all;
% Time vector
n = -20:20;
% Original  Sinusoidal Signal x(n) = A*cos(w*n + phi)
A = 2;
omega = pi/6;
phi = pi/4;
x_n = A * cos(omega * n + phi);

% 1. Amplitude Scaling (scale by factor 1.5)
amplitude_scaled = 1.5 * x_n;
% 2. Addition (x(n) + 0.5*cos(w*n))
additional_signal = 0.5 * cos(omega * n);
addition_result = x_n + additional_signal;
% 3. Subtraction (x(n) - 0.5*cos(w*n))
subtraction_result = x_n - additional_signal;
% 4. Multiplication (x(n) * 0.5*cos(w*n))
multiplication_result = x_n .* (0.5 * cos(omega * n));
% 5. Time Shifting (Shift by +5 samples)
time_shifted = A * cos(omega * (n - 5) + phi);
% 6. Time Scaling (compress time by factor of 2)
time_scaled = A * cos(omega * (2 * n) + phi);
% 7. Time Reversal
time_reversed = A * cos(omega * (-n) + phi);

% Plotting Results
figure;
subplot(4,2,1);
stem(n, x_n, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Original Sinusoidal Signal x(n)');
subplot(4,2,2);
stem(n, amplitude_scaled, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Amplitude Scaled (1.5 * x(n))');
subplot(4,2,3);
stem(n, addition_result, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Addition (x(n) + 0.5*cos(\omega n))');
subplot(4,2,4);
stem(n, subtraction_result, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Subtraction (x(n) - 0.5*cos(\omega n))');
subplot(4,2,5);
stem(n, multiplication_result, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Multiplication (x(n) * 0.5*cos(\omega n))');
subplot(4,2,6);
stem(n, time_shifted, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Time Shifting (n -> n-5)');
subplot(4,2,7);
stem(n, time_scaled, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Time Scaling (n -> 2n)');
subplot(4,2,8);
stem(n, time_reversed, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Time Reversal (n -> -n)');
sgtitle('Signal Operations - Reg. No.: 22BML0024');