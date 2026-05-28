clc;
clear all;
close all;

x=[1,2,2,1,6,9,9];
y=[1,2,4,4];

n1=length(x);
n2=length(y);

%zero padder - equal lenght
N=n1+n2-1;
x1=[x,zeros(1,N-n1)];
x2=[y,zeros(1,N-n2)];

conv_result=cconv(x1,x2,N);
disp(conv_result);

%plot figure
n_conv=0:N-1;
stem(n_conv,conv_result);
grid on;
title("convolution");
xlabel("n");
ylabel("conv reslut");




