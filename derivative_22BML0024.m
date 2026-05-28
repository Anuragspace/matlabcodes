clear all;
close all;
clc
x=load("D:\Matlab Codes\ecg_lfn.dat");
fs=1000;
N=length(x);
t=(1:N)/fs;
figure;
plot(t,x);
xlabel('Time in sec');
ylabel('Amplitude');
title('input ECG Signal');
%DERIVATIVE FILTER
b=[1,-1];
a=[1,0];
t1=tf(b,a,(1/fs))
figure;
subplot(3,1,1);
pzplot(t1);
%MAGNITUDE AND PHASE RESPONSE
[h,f]=freqz(b,a,N,fs);
[ph,f]=phasez(b,a,N,fs);
subplot(3,1,2);
plot(f,abs(h));
xlabel("Frequency in Hz");
ylabel('Magnitude');
subplot(3,1,3);
plot(f,ph);
xlabel("Frequency in Hz");
ylabel('Phase');
% Output and it's comparison with original given input
out=filter(b,a,x);
figure;
subplot(2,1,1);
plot(t,x);
xlabel('Time in sec');
ylabel('Amplitude');
title('ECG Signal');
subplot(2,1,2);
plot(t,out);
xlabel('Time in sec');
ylabel('Amplitude');
title('ECG, after applying derivative approach');
% After adding Additional poles
% Additonal poles at r=0.8
b=[1,-1];
a=[1,-0.8];
t1=tf(b,a,(1/fs))
figure;
subplot(3,1,1);
pzplot(t1);title('Additional poles at r=0.8');
%MAGNITUDE AND PHASE RESPONSE
[h,f]=freqz(b,a,N,fs);
[ph,f]=phasez(b,a,N,fs);
subplot(3,1,2);
plot(f,abs(h));
xlabel("Frequency in Hz");
ylabel('Magnitude');
subplot(3,1,3);
plot(f,ph);title('Additional poles at r=0.8');
xlabel("Frequency in Hz");
ylabel('Phase');
% Output and it's comparison with original given input
out=filter(b,a,x);
figure;
subplot(2,1,1);
plot(t,x);
xlabel('Time in sec');
ylabel('Amplitude');
title('ECG Signal');
subplot(2,1,2);
plot(t,out);
xlabel('Time in sec');
ylabel('Amplitude');
title('ECG, after applying derivative approach, additional poles at r=0.8');
% Additonal poles at r=0.90
b=[1,-1];
a=[1,-0.9];
t1=tf(b,a,(1/fs))
figure;
subplot(3,1,1);
pzplot(t1);title('Additional poles at r=0.9');
%MAGNITUDE AND PHASE RESPONSE
[h,f]=freqz(b,a,N,fs);
[ph,f]=phasez(b,a,N,fs);
subplot(3,1,2);
plot(f,abs(h));
xlabel("Frequency in Hz");
ylabel('Magnitude');
subplot(3,1,3);
plot(f,ph);title('Additional poles at r=0.9');
xlabel("Frequency in Hz");
ylabel('Phase');
% Output and it's comparison with original given input
out=filter(b,a,x);
figure;
subplot(2,1,1);
plot(t,x);
xlabel('Time in sec');
ylabel('Amplitude');
title('ECG Signal');
subplot(2,1,2);
plot(t,out);
xlabel('Time in sec');
ylabel('Amplitude');
title('ECG, after applying derivative approach, additonal poles at r=0.9');
% Addtional poles at r=0.95
b=[1,-1];
a=[1,-0.95];
t1=tf(b,a,(1/fs))
figure;
subplot(3,1,1);
pzplot(t1);title('Additional poles at r=0.95');
%MAGNITUDE AND PHASE RESPONSE
[h,f]=freqz(b,a,N,fs);
[ph,f]=phasez(b,a,N,fs);
subplot(3,1,2);
plot(f,abs(h));
xlabel("Frequency in Hz");
ylabel('Magnitude');
subplot(3,1,3);
plot(f,ph);title('Additional poles at r=0.95');
xlabel("Frequency in Hz");
ylabel('Phase');
% Output and it's comparison with original given input
out=filter(b,a,x);
figure;
subplot(2,1,1);
plot(t,x);
xlabel('Time in sec');
ylabel('Amplitude');
title('ECG Signal');
subplot(2,1,2);
plot(t,out);
xlabel('Time in sec');
ylabel('Amplitude');
title('ECG, after applying derivative approach, poles at r=0.95');