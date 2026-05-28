clc;
clear all;
close all;
fs=6000;
t=0:1/fs:2;

fa = input("entre the first frequency");
fb = input("entre the second frequency");
fc = input("entre the third frequency");
fd = input("entre the fourth frequency");

x1= sin(2*pi*fa*t);
x2= sin(2*pi*fb*t);
x3= sin(2*pi*fc*t);
x4= sin(2*pi*fd*t);

x=x1+x2+x3+x4;
subplot(2,1,1);
plot(t ,x);
title("sine wave");
xlabel("time in sec");
ylabel("amplitude");
xlim([0,2]);
ylim([-4,4]);

%magnitude response
n=4096;
k=0:n-1
fo=(fs*k)/n;
y=fft(x,n);
subplot(2,1,2);
plot(fo,20*log10(abs(y)));
title("magnitude response in db");
xlabel("frequency in Hz");
ylabel("Amplitude");
xlim([0,fs/2]);
grid on
