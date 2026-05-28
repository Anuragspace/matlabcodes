n= -5:1:5;
x=[zeros(1,5),ones(1,2),zeros(1,4)];
h=[zeros(1,2), ones(1,8),zeros(1,1)];

y=conv(x,h,'same')

% Plot the sequences in 3x1 panels
subplot(3,1,1);
stem(n, x, 'filled');
xlabel('n');
ylabel('x[n]');
title('Sequence x[n]');
xlim([min(n), max(n)]);
ylim([-0.2, 1.2]);
grid on;

subplot(3,1,2);
stem(n, h, 'filled');
xlabel('n');
ylabel('h[n]');
title('Sequence h[n]');
xlim([min(n), max(n)]);
ylim([-0.2, 1.2]);
grid on;

subplot(3,1,3);
stem(n, y, 'filled');
xlabel('n');
ylabel('y[n]');
title('Convolution Result y[n]');
xlim([min(n), max(n)]);
grid on;