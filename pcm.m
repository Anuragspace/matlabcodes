clc;
clear all;
close all;
fs=1000;
f=10;
t1=0:1/fs:(2/f-1/fs);
p=2*sin(2*pi*10*t1);
subplot(7,1,1);
plot(t1,p);
x=2+2*sin(2*pi*10*t1);
subplot(7,1,2);
plot(t1,x);
subplot(7,1,3);
stem(t1,x);
title('Sampled signal')
partition=[0:0.5:4];
codebook=[0:0.5:5];
q=quantiz(x,partition,codebook);
subplot(7,1,4);
y=dec2bin(q);
stairs(t1,q);
title('Quantized Signal');
z=bin2dec(y);
[b,a]=butter(2,0.02,'low');
k=filter(b,a,z);
subplot(7,1,5)
plot(t1,z)
subplot(7,1,6)
plot(t1,k);