clc;
clear all;
close all;
fs=30000;
f=2000;
t1=0:1/fs:(2/f-1/fs);
x=0.6+0.6*sin(2*pi*f*t1);
subplot(5,1,1);
plot(t1,x);
title("analog");
subplot(5,1,2);
stem(t1,x);
title("sampled");
del=0.25;
for n=1:29
if x(n+1)>x(n)
del(n+1)=del(n)+0.25;
p(n)=1;
else
del(n+1)=del(n)-0.25;
p(n)=-0;
end
end
subplot(5,1,3);
stairs(del);
title("Quantized");
subplot(5,1,4);
stem(p);
title("encode1");
[b,a]=butter(2,.3,"low");
a1=filter(b,a,del);
subplot(5,1,5);
plot(t1,a1);
title("reconstructed");
p
del