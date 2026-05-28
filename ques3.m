clc 
clear all;
close all;

b=[1,-1,3];
a=[1,2/3,5/6,2/3];

%obtain pole zero plot
subplot(4,1,1);
zplane(b,a);
title('pole zero plot');

% obtain frequency response using freqz
[H,w]=freqz(b,a);

%magnitude response in dB
magnitude_dB=20*log10(abs(H));

%Phase response in radian
phase_rad= angle(H);

%plot magnitude response
subplot(4,1,2);
plot(w,magnitude_dB);
title('Magnitude Response (dB)');
xlabel('Frequency (rad/sample)');
ylabel('Magnitude (dB)');
grid on;

%plot phase response
subplot(4,1,3);
plot(w,phase_rad);
title('Phase Response (radian)');
xlabel('Frequency (rad/sample)');
ylabel('Phase (radian)');
grid on;

%impulse response of LTI system
n=0:9; %first 10 sample
impulse=[1,zeros(1,length(n)-1)];
h=filter(b,a,impulse);

%plot starting 10 sample

subplot(4,1,4);
stem(n,h(1:length(n)));
title("Impulse Response (First 10 Samples)");
xlabel('Sample');
ylabel('Amplitude');
grid on;



