clc; 
Hte=40:20:160;
Hre=input('Enter Mobile Station Antenna Height (hre) in metre: ');
d=input('Enter distance from base station in km: ');
f=input('Enter the frequency in MHz: ');
Amu = input('Enter the Median attenuation value in dB: ');
Kcor =input('Enter the Correction factor value in dB: ');
c=3*10^8;
lamda=(c)/(f*10^6);
Lf =-10*log10((lamda^2)/(((4*pi)^2)*(d*1000)^2))
Ghte= 20*log10(Hte/200)
if(Hre<=3)
Ghre =10*log10(Hre/3)
else
Ghre =20*log10(Hre/3)
end
L50_Okumura = Lf + Amu -Ghte -Ghre - Kcor
disp(sprintf('%s %f %s','The median path loss the given data using Okumura model:', L50_Okumura, 'dB'))
plot(Hte, L50_Okumura, 'LineWidth', 1.5);
title('Okumura Model Analysis');
xlabel('Transmitter antenna Height (Km)');
ylabel('Propagation Path loss (dB) at 50 Km');
grid on;