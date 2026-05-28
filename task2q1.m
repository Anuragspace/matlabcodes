close all
clear all
clc
n=-20:20;
x=[zeros(1,18) ones(1,7) zeros(1,16)];
subplot(2,2,1);
stem(n,x);
axis([-20 20 0 2]);
xlabel('Discrete Sequence n');
ylabel('Amplitude');
title('x[n]');
grid on;
h=[zeros(1,21) ones(1,6) zeros(1,14)];
w=conv(x,h);
length(x)
subplot(2,2,2);
stem(n,h);
xlabel('Discrete Sequence n');
ylabel('Amplitude');
title('h[n]');
grid on;
axis([-20 20 0 2]);
subplot(2,2,3);
n1=-40:40;
stem(n1,w);
axis([-40 40 0 7]);
xlabel('Discrete Sequence n');
ylabel('Amplitude');
title('w[n]');
grid on;
de15=[zeros(1,15) 1 zeros(1,25)];
subplot(2,2,4);
y=conv(w,de15);
n2=-60:60;
stem(n2,y);
axis([-60 60 0 71]);
xlabel('Discrete Sequence n');
ylabel('Amplitude');
title('y[n]');
grid on
