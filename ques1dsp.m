clc;
clear all;
close all;

n=-15:15;

u1= -2*[zeros(1,17),ones(1,14)];
subplot(2,2,1);
stem(n,u1);
title("−2𝑢[𝑛 − 2]");
grid on;
xlabel("---->x");
ylabel("amplitude");

u2=[zeros(1,25),ones(1,6)];
subplot(2,2,2);
stem(n,u2);
title("𝑢[𝑛 − 10]");
grid on;
xlabel("---->x");
ylabel("amplitude");


u3 = 4*[zeros(1,8) ,ones(1,23)];
subplot(2,2,3);
stem(n,u3);
title("4𝑢[𝑛 + 7]");
grid on;
xlabel("---->x");
ylabel("amplitude");

x=u1+u2+u3;
subplot(2,2,4);
stem(n,x);
title("x[𝑛]");
grid on;
xlabel("---->x");
ylabel("amplitude");

