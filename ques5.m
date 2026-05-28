%parameter

f=300;
fs=2000;
T=1;
N=2048;

%generate time vector
t=linspace(0,T,T*fs);

%GENERATE SINE WAVE
x=sin(2*pi*f*t);

%compute dft
X=fft(x,N);
fq=linspace(0, fs, N);

%reconstrtuct original=
x_recon=ifft(X);

error=x-x_recon(1:length(x));

% Plotting
subplot(4,1,1);
plot(t, x);
title('Time-domain representation of the sine wave');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(4,1,2);
plot(fq, 20*log10(abs(X)));
title('Magnitude Response of the sine wave');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

subplot(4,1,3);
plot(t, real(x_recon(1:length(x))));
title('Reconstructed sine wave');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(4,1,4);
plot(t,error);
title('Error between original and reconstructed sine waves');
xlabel('Time (s)');
ylabel('Error');



