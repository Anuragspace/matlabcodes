% Reg. No.: 22BML0024
clc;
clear;
close all;
% Define discrete time vector
n = -20:20;
% 1. Sinusoidal Signal x(n) = A*cos(w*n + phi)
A = 2; % Amplitude
omega = pi/6; 
phi = pi/4;
sin_signal = A * cos(omega * n + phi);

% 2. Real-Valued Exponential Sequence x(n) = A*exp(alpha*n)
alpha = 0.1; 
exp_real = A * exp(alpha * n);

% 3. Complex Exponential Sequence x(n) = A*exp(j*omega*n)
complex_exp = A * exp(1j * omega * n);
complex_exp_real = real(complex_exp); 
complex_exp_imag = imag(complex_exp);

% 4. Unit Step Sequence with Delay of 15 samples
unit_step_delay = double(n >= 15);
% Plotting
figure;
subplot(3,2,1);
stem(n, sin_signal, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Sinusoidal Signal x(n) = A cos(\omega n + \phi)');
subplot(3,2,2);
stem(n, exp_real, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Real Exponential x(n) = A e^{\alpha n}');
subplot(3,2,3);
stem(n, complex_exp_real, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Complex Exponential Real Part');
subplot(3,2,4);
stem(n, complex_exp_imag, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Complex Exponential Imaginary Part');
subplot(3,2,5);
stem(n, unit_step_delay, 'filled');
xlabel('n');
ylabel('Amplitude');
title('Unit Step Sequence with Delay of 15 samples');
sgtitle('Discrete Signal Generation - Reg. No.: 22BML0024');