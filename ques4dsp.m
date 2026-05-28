clear all
close all;
clc;

fs=10000;
t=0:1/fs:1.5;

f1=input("entre 1st frequecy");
f2=input("entre 2st frequecy");
f3=input("entre 3st frequecy");
f4=input("entre 4th frequecy");

x1=2*sin(2*pi*f1*t);
x2=2*sin(2*pi*f2*t);
x3=2*sin(2*pi*f3*t);
x4=2*sin(2*pi*f4*t);

xf=x1+x2+x3+x4;
subplot(2,1,1);
plot(t,xf);
xlim([0,1.5]);
ylim([0,10]);

n=8192;
k=0:n-1;

f0=(fs*k)/n;
y=fft(xf,n);
subplot(2,1,2);
plot(f0,abs(y));
xlim([0,10000]);
ylim([0,10000]);


