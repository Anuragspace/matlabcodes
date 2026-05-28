clc;
clear all;

% Parameters
A = 2;              % Amplitude
omega = pi/4;       % Digital frequency in rad/sample
phi = pi/6;         % Phase in rad
n = 0:20;           % Discrete time index (samples)

% Generate signal
x = A * cos(omega * n + phi);

% Plotting
stem(n, x, 'filled');
xlabel('n');
ylabel('x(n)');
title('Discrete Cosine Signal: x(n) = A cos(\omega n + \phi)');
grid on;
