clc;
clear all;
close all;

x=[1,2,2,1,6,9,9];
h=[1,2,4,4];

n1=length(x);
n2=length(h);
% Zero-padding to make both signals of equal length
N=n1+n2-1;  % Length of the resulting convolution

x1=[x,zeros(1,N-n1)];
x2=[h,zeros(1,N-n2)];

convresult= cconv(x1,x2,N);
%display
disp(convresult);

% Generate the time axis for the convolution result
n_conv = 0:N-1;

% Plot the convolution result
stem(n_conv, convresult, 'filled');
grid on;
xlabel('n');
ylabel('Convolution Result');
title('Convolution of x[n] and h[n]');