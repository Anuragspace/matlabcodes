clear all;
close all;
clc;

% load and display the signal
ecg=load("D:\Matlab Codes\ecg_hfn.dat");
fs=1000;
N=length(ecg);
t=[1:N]/fs;
figure;
plot(t,ecg);
title("Original ECG Signal"); 
xlabel("Time(sec)");
ylabel("Amplitude");

%crop 1st cycle of ecg
ecg_sel=ecg(1:1700);
figure;plot(ecg_sel);hold on
title("Cropped ECG Cycle(1st Cycle)");
xlabel("Sample Index");
ylabel("Amplitude");

%generating piecewiselinear ECG signal
[x,y]=ginput();
plot(x,y,'r*');
hold off
% generating piecewise linear ecg cycle
linModel=[];
for i=1:length(x)-1
if isequal(y(i+1),y(i))
a=y(i)*ones(1,uint16(x(i+1)-x(i)));
else
a=y(i):(y(i+1)-y(i))/(x(i+1)-x(i)):y(i+1);% for nonzero slope
a=a(1:end-1); % discard last reductant point end
linModel=[linModel,a];
end
end
t1=(1:length(linModel))/fs;
figure;plot(t1,linModel);
title("Plot of Generated Piecewise Linear ECG Signal");
xlabel("Time(sec)");
ylabel("Amplitude");
%psd of the desired signal
nfft=max(256,2^nextpow2(length(linModel)));
[Pxx,F]=periodogram(linModel,[],nfft,fs);
figure;plot(F,10*log10(Pxx)); %title psd of desired signal, freq in hx x axis, power in db y axis
title ('psd of desired signal');
xlabel('Frequency in Hz'); 
ylabel('power in db')';
title ('psd of desired signal');

%psd of noise signal
ECG1=ecg(2776:2776+175);
ECG1=ECG1-mean(ECG1);
[Pxx1,F]=periodogram(linModel,[],nfft,fs);
ECG2=ecg(4205:4205+175);
ECG2=ECG2-mean(ECG2);
[Pxx2,F]=periodogram(linModel,[],nfft,fs);
ECG3=ecg(7051:7051+175);
ECG3=ECG3-mean(ECG3);
[Pxx3,F]=periodogram(ECG3,[],nfft,fs);
Pxx_avg=[Pxx1+Pxx2+Pxx3]/3;
figure,plot(F,10*log10(Pxx_avg));
title('psd of noise');
xlabel('Freq');
ylabel('powewr in db')

%TF of the weiner filter
W=zeros(1,length(F));
for i=1:length(F)
W(i)=1/(1+(Pxx_avg(i)/Pxx(i)));
end
figure
plot(W);
xlabel('Frequency in Hz');
ylabel('Magnitude'); 
title('Frequency response of weiner filter');

% TF in time domain
h=ifftshift(abs(ifft(W)));
output=conv(ecg,h);
figure;
subplot(211);
plot(ecg); 
title('Noisy ECG'); 
ylabel('time in sec'); 
ylabel('amplitude');
subplot(212);plot(output);
title('Filtered ECG'); 
ylabel('time in sec'); 
ylabel('amplitude');