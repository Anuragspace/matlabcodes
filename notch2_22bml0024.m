clc
close all
ecg_signal=load("D:\Matlab Codes\ecg_noise.txt");
N=length(ecg_signal);
fs=200;
f0=60;
t=(1:N)/fs;
figure;
plot(t,ecg_signal,'r','LineWidth',1);
xlabel('time in sec');
ylabel('Amplitude');
title('ECG Corrupted by 60 Hz noise');
w0=f0/fs*(2*pi);
r=1; %initialize r=1
z1=r*exp(w0*i) %unit circle, so r=1
z2=r*exp(-w0*i)
% Filter Coefficients
b=[1, -(z1+z2), z1*z2];
a=[1, 0, 0];
%divide H(z) and H(z=1) to make DC Gain=1
b=b/sum(b);
a=a/sum(a); %already a is 1
% Transfer function of filter

t1=tf(b,a, (1/fs)); %just printing tranfer func
figure;
subplot (311)
pzplot(t1);
% Frequency Response
[h,f]=freqz(b, a, N, fs);
[ph,f]=phasez(b, a, N, fs);
subplot(312);
plot(f,abs(h));
xlabel('Frequency in Hz');ylabel('Magnitude');
subplot(313);
plot(f,ph);
xlabel('Frequency in Hz');ylabel('Phase');
% Filtering Output
out=filter(b,a,ecg_signal);
figure;
subplot(211);
plot(t,ecg_signal);
xlabel('Time in sec');
ylabel('Amplitude');
title('ECG WITH NOISE');
subplot(212);
plot(t,out);
xlabel('Time in sec');
ylabel('Amplitude');
title('Filtered signal');