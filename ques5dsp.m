clc;clear all; close all; fs = 1000;
fs = 1000;
f = 100;
dur = 1;
x1 = 0:(1/fs):dur;
y1 = sin(2*pi*f*x1);
figure
subplot(4,1,1);plot(x1,y1);xlabel("time(s)");ylabel("Amplitude");title("SineWave");
%Part b Magnitude response after removing fs/2 to fs component
y2 = fft(y1,2048);
x2 = (0:2048-1)*(1000/2048); 
y2(x2> fs/2 & x2<= fs) = 0;
subplot(4,1,2);plot(x2,abs(y2));xlabel("Frequency");ylabel("Magnitude");title("FFT signal");
%part c reconstructed wave
y3 = ifft(y2,2048);
subplot(4,1,3);
plot(x1,y3(1:length(y1)));
xlabel("Frequency");
ylabel("Amplitude");
title("Reconstructed Signal ");axis([0 1 -1 1]);
%part d error signal
y4 = y3([1:length(y1)]); 
y5 = y1 - real(y4); 
subplot(4,1,4);
plot(x1,y5);
xlabel("Time(s)");
ylabel("Amplitude");
title("Error Signal");