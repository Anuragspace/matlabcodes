clear all;
close all;
clc;

eegf3=load("D:\Matlab Codes\eeg2-f3.dat");
fs=100;
N=length(eegf3);
t1=(1:length(eegf3))/fs;
eegc3=load("D:\Matlab Codes\eeg2-c3.dat");
t2=(1:length(eegc3))/fs;

figure;
subplot(321);
plot(t1,eegf3);
title("f3");
subplot(322);
plot(t2,eegc3);
title("c3");

%Select the template
temp_start=46;
N_temp=50;
template=eegf3(temp_start:temp_start+N_temp-1);
t3=(1:N_temp)/fs;
subplot(3,2,3);
plot(t3,template);
title('Template EEG from f3');
xlabel('Time in sec');
ylabel('Magnitude');
% No. of zeros padding
L=floor(N_temp/2);
x1=[zeros(L,1);eegf3;zeros(L,1)];
for i=1:N
 prod=template.*x1(i:i+N_temp-1);

 % normalising
 cross_corr(i)=sum(prod)/(norm(template)*norm(x1(i:i+N_temp-1)));
end
subplot(324);
plot(t1, cross_corr);
title('Normalised cross-correlation (template and f3)'); 
xlabel('Time in sec'); 
ylabel(['Cross-correlation']);

% No. of zeros padding
L=floor(N_temp/2);
x1=[zeros(L,1);eegc3;zeros(L,1)];
for i=1:N
 prod=template.*x1(i:i+N_temp-1);

% normalising
 cross_corr(i)=sum(prod)/(norm(template)*norm(x1(i:i+N_temp-1)));
end
subplot(325);
plot(t1, cross_corr);
title('Normalised cross-correlation (template and c3)'); 
xlabel('Time in sec'); 
ylabel('Cross-correlation');
threshold=0.7;
[peaks, locs]=findpeaks(cross_corr, "MinPeakHeight",threshold);
subplot(326);
plot(t1,cross_corr);
hold on;
plot(t1(locs), peaks, 'r*');