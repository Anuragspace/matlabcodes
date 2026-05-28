clc
close all 

fs=200;
f0=60;
x=load("D:\Matlab Codes\ecg_noise.txt");
N=length(x);
t=(1:N)/fs;

figure;
plot(t,x);
xlabel("TIME");
ylabel("AMPLITUDE");
title("ECG CORRUPTED BY 60 Hz NOISE [22bml0024]");
%notch filter design with only zeros
w0=f0/fs*2*pi;
z1=1*exp(1i*w0);
z2=1*exp(-i*w0);

%transfer function
b=[1,-(z1+z2),z1*z2];
a=[1,0,0];
%divide H(z) by H(z=1) to make DC gain = 1
b=b/sum(b);
a=a/sum(a);

%frequency response
[h,~]=freqz(b,a,N,fs);
[ph,f]=phasez(b,a,N,fs);
t1=tf(b,a,1/fs);
figure;
subplot(311);
pzplot(t1);
subplot(312);
plot(f,abs(h));
xlabel("frequency");
ylabel("magnitude");
subplot(313);
plot(f,ph);
xlabel("frequency");
ylabel("phase");
%filter the signal
out = filter(b,a,x);
figure;
subplot(211);
plot(t,x);
xlabel("TIME");
ylabel("AMPLITUDE");
subplot(212);
plot(t,out);
xlabel("TIME");
ylabel("AMPLITUDE");