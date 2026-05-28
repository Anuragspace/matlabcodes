clc; clear;

% Input starts here
Hte = 3:1:10; % Transmitter antenna height (range)
t = input('Enter type of city (1 - small or medium city, 2 - large city): ');
u = input('Enter type of area (1 - urban, 2 - suburban, 3 - rural): ');
Hre = input('Enter height of receiving antenna in metre: ');
d = input('Enter distance from base station in km: ');
f = input('Enter frequency in MHz: ');

% Calculation of A_hre based on city type
if t == 1
    Ahre = (1.1 * log10(f) - 0.7) * Hre - (1.56 * log10(f) - 0.8);
elseif t == 2 && f <= 300
    Ahre = 8.29 * (log10(1.54 * Hre))^2 - 1.1;
else
    Ahre = 3.2 * (log10(11.75 * Hre))^2 - 4.97;
end

% Calculation of median path loss using Hata model
L50_Hata = 69.55 + 26.16 * log10(f) - 13.82 * log10(Hte) - Ahre + (44.9 - 6.55 * log10(Hte)) .* log10(d);

% Adjustments based on area type
if u == 2
    L50_Hata = L50_Hata - (2 * (log10(f / 28))^2) - 5.4;
elseif u == 3
    L50_Hata = L50_Hata - (4.78 * (log10(f))^2) + 18.33 * log10(f) - 40.94;
end

% Display output
fprintf('The median path loss for the given data using Hata model is: %.2f dB\n', L50_Hata(end));

% Plot the results
plot(Hte, L50_Hata, 'LineWidth', 1.5);
title('Hata Model Analysis');
xlabel('Transmitter Antenna Height (m)');
ylabel('Propagation Path Loss (dB)');
grid on;
