% Parameters
n = 0:60;             % Discrete time index (0 to 60)
block_size = 15;      % Block size for switching between 0 and 1

% Generate signal
x = zeros(size(n));   % Initialize with zeros

% Determine block index and set value accordingly
block_index = floor(n / block_size);
x(mod(block_index, 2) == 1) = 1;   % Odd blocks get 1, even blocks remain 0

% Plotting
stem(n, x, 'filled');
xlabel('n');
ylabel('x(n)');
title(['Alternating Signal: 0 for 15 samples, then 1 for 15 samples, and so on']);
grid on;
