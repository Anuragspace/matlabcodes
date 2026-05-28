clc;
clear all;
close all;

n=-5:1:5;

u=[zeros(1,5),ones(1,2),zeros(1,4)];
subplot(3,1,1);
title("x[n]");
stem(n,u,"filled");
xlabel("n");
ylabel("amp");
axis([-5 5 0 1.5]);
grid on ;

h=[zeros(1,3),ones(1,7),zeros(1,1)];
subplot(3,1,2);
title("h[n]");
stem(n,h,"filled");
xlabel("n");
ylabel("amp");
axis([-5 5 0 1.5]);
grid on;


y=conv(u,h, 'same');
subplot(3,1,3);
title("y[n]");
stem(n,y,"filled");
xlabel("n");
ylabel("amp");
axis([-10 10 0 max(y)+1]);
grid on;