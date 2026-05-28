clc;
clear all;
close all;

fs=10^3;
t=0:1/fs:10;
x1=cos(2*pi*40*t);
x2=cos(2*pi*45*t);
X=x1+x2;
subplot(3,1,1);
plot(t,x1);
xlim([0 0.5]);
title('Cosine signal with frequency 40');
xlabel('time in seconds');
ylabel('Amplitude');
sgtitle('Reg. No.: 22BML0024');
subplot(3,1,2);plot(t,x2);
xlim([0 0.5]);
title('Cosine signal with frequency 45');
xlabel('time in seconds');
ylabel('Amplitude');
sgtitle('Reg. No.: 22BML0024');
subplot(3,1,3);
plot(t,X);
xlim([0 0.5]);
title("Sum of cosine signals");
xlabel('time in seconds');
ylabel('Amplitude');
sgtitle('Reg. No.: 22BML0024');
%plot hamming and rectangular window
M=250;fs=1000;
Ham_win=hamming(M+1);
Ham_win=[zeros(1,25),Ham_win',zeros(1,25)];
Rect_win=[zeros(1,25),ones(1,M+1),zeros(1,25)];
figure;plot(Ham_win,'r');hold on;plot (Rect_win,'b');
%plot freq,spectrum of hamming and rectangular window
Ham_fft=fftshift(fft(Ham_win)); %fftshift function is used to d
Rect_fft=fftshift(fft(Rect_win));
%freq axis from -pi to +pi or -fs/2 to fs/2
%plot hamming and rect window
f_axis=(-150:150)*(fs/301);
figure;
plot(f_axis,10*log10(abs(Rect_fft)));hold on;
plot(f_axis,10*log10(abs(Ham_fft)));
legend('FFT of rectangular window','FFT of Hamming window');
xlabel('frequency in Hz');
ylabel('Magnitude in dB');
sgtitle('Reg. No.: 22BML0024');
%part a
M1=2*fs+1;
Rect_win1=ones(1,M1);
X_rec1=X(1:M1).*Rect_win1;
fft1=fft(X_rec1,2048);%2048 point fft (2048 for resolution,powers of 2)
PS1= (abs(fft1).^2)/2048;
%part b
M2=2*fs+1;
Ham_win1=hamming(M2);
X_ham1=X(1:M2).*Ham_win1';
fft2=fft(X_ham1,2048);%2048 point fft
PS2= (abs(fft2).^2)/2048;
%part c
M3=0.5*fs+1;
Rect_win3=ones(1,M3);
X_rec3=X(1:M3).*Rect_win3;
fft3=fft(X_rec3,2048);%2048 point fft
PS3= (abs(fft3).^2)/2048;
%part d
M4=0.5*fs+1;
Ham_win4=hamming(M4);
X_ham4=X(1:M4).*Ham_win4';
fft4=fft(X_ham4,2048);%2048 point fft
PS4= (abs(fft4).^2)/2048;
%plot
f_axis= (0:2047)*(fs/2048);
figure;
subplot(4,1,1);plot(f_axis,10*log10(PS1));
xlim([0 100]);
title('2s, Rectangular');
xlabel('frequency in Hz');
ylabel('Magnitude in dB');
sgtitle('Reg. No.: 22BML0024');
subplot(4,1,2);plot(f_axis,10*log10(PS2));
xlim([0 100]);
title('2s, Hamming');
xlabel('frequency in Hz');
ylabel('Magnitude in dB');
sgtitle('Reg. No.: 22BML0024');

subplot(4,1,3);
plot(f_axis,10*log10(PS3));
xlim([0 100]);
title('0.5s, Rectangular');
xlabel('frequency in Hz');
ylabel('Magnitude in dB');
sgtitle('Reg. No.: 22BML0024');
subplot(4,1,4);plot(f_axis,10*log10(PS4));
xlim([0 100]);
title('0.5s, Hamming');
xlabel('frequency in Hz');
ylabel('Magnitude in dB');
sgtitle('Reg. No.: 22BML0024');

