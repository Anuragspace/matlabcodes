clc
clear all;

% Parameters
n = 0:30;             % Discrete time index (0 to 30)
delay = 15;           % Delay in samples

% Generate unit step with delay
u = zeros(size(n));   % Initialize with zeros
u(n >= delay) = 1;    % Set to 1 from n = delay onwards

% Plotting
stem(n, u, 'filled');
xlabel('n');
ylabel('u(n-15)');
title('Unit Step Sequence Delayed by 15 Samples');
grid on;
