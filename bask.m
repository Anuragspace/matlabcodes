clc;
clear all;
close all;
a=1;

f1=7;
%f2=2;
n=[1 0 1 1 0 0 0];
t=0:0.01:length(n);
t2=0:6;
subplot(4,1,1);
stairs(t2,n);
title("message signal");
xlabel("time");
ylabel("amplitude");

y1=a*sin(2*pi*f1*t);
subplot(4,1,2);
plot(t,y1);
title("carrier signal 1");
xlabel("time");
ylabel("amplitude");
%y2=a*sin(2*pi*f2*t);
%subplot(5,1,3);
%plot(t,y2);
title("carrier signal 2");
xlabel("time");
ylabel("amplitude");
for i=1:7
    for j=(i-1)*100:i*100
        if(n(i)==1)
            s(j+1)=y1(j+1);
        else
            s(j+1)=0;
        end
    end
end

subplot(4,1,3);
plot(t,s);
title("ASK modulated signal");
xlabel("time");
ylabel("amplitude");
for i=1:7
    for j=(i-1)*100:i*100
        if(s(j+1)==y1(j+1))
            x(j+1)=1;
        else
            x(j+1)=0;
        end
    end
end
subplot(4,1,4);
plot(t,x);
title("ASK Demodulated signal");
xlabel("time");
ylabel("amplitude");

