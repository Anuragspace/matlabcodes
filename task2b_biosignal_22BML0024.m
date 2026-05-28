clc;
clear all;
close all;

vag1 = load("D:\Matlab Codes\vag2.dat"); 
fs = 2000;
t1 = (1:length(vag1))/fs; 
figure;
subplot(211); 
plot(t1,vag1,"b","LineWidth",1.5) 
title("VAG - 1");
xlabel("Time in seconds") 
ylabel("Amplitude")
vag2 = load("vag2.dat"); 
subplot(212);
t2 = (1:length(vag2))/fs; 
plot(t2,vag2,"b","LineWidth",1.5) 
title("VAG - 2");
xlabel("Time in seconds") 
ylabel("Amplitude")
sgtitle('Reg. No.: 22BML0024');
fft1 = fftshift(fft(vag1,2048)); 
PS1 = (abs(fft1).^2)/2048;
f_axis = (-1024:1023)*(fs/2048); 
figure;
subplot(211); 
plot(f_axis,10*log(PS1)); 
xlabel("Frequency in Hz"); 
ylabel("Power in dB");

title("PSD of VAG1");
fft2 = fftshift(fft(vag2,2048)); 
PS2 = (abs(fft2).^2)/2048; 
subplot(212); 
plot(f_axis,10*log(PS2)); 
xlabel("Frequency in Hz"); 
ylabel("Power in dB"); 
title("PSD of VAG2");
sgtitle('Reg. No.: 22BML0024');
N1 = length(vag1); 
vag1_fft = fft(vag1);
vag1_psd = abs(vag1_fft).^2; 
E1 = sum(vag1_psd);
f1 = (fs/N1)*(0:N1-1);
mean_freq1 = (2/E1)*sum(f1(1:N1/2).*vag1_psd(1:N1/2)')
var_freq1 = (2/E1)*sum(((f1(1:N1/2)-mean_freq1).^2).*vag1_psd(1:N1/2)') 
N2 = length(vag2);
vag2_fft = fft(vag2); 
vag2_psd = abs(vag2_fft).^2; 
E2 = sum(vag2_psd);

f2 = (fs/N2)*(0:N2-1);
mean_freq2 = (2/E2)*sum(f2(1:N2/2).*vag2_psd(1:N2/2)')
var_freq2 = (2/E2)*sum(((f2(1:N2/2)-mean_freq2).^2).*vag2_psd(1:N2/2)')
