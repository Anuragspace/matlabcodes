clear;
close all;
clc;
fs=1000;
f=10;
t1=0:1/fs:(2/f-1/fs);
x=2+2*sin(2*pi*10*t1);
subplot(5,1,1);
plot(t1,x);
subplot(5,1,2);
stem(t1,x);
title("Sampled Signal");
partition=[0:0.5:4];
codebook=[0:0.5:4.5];
[i,q]=quantiz(x,partition,codebook);
q
subplot(5,1,3);
stairs(t1,q);
title("Quantized Signal");
y=dec2bin(q);
y
%demodulation
z=bin2dec(y);
[b,a]=butter(2,2*f/fs,'low');
k=filter(b,a,z);
subplot(5,1,4);
plot(t1,z);
subplot(5,1,5);
plot(t1,k);