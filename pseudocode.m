close all;clear;clc;
x=[1 0 0 0];
for i=1:15
y(i)=x(4);
s=xor(x(4),x(1));
x(4)=x(3);
x(3)=x(2);
x(2)=x(1);
x(1)=s;
end
figure;
stem(y);
title("4,1");
x1=[1 0 0 0];
for i=1:15
y1(i)=x1(4);
s=xor(x1(4),x1(2));
x1(4)=x1(3);
x1(3)=x1(2);
x1(2)=x1(1);
x1(1)=s;
end
figure;
stem(y1);
title("4,2");
x2=[1 0 0 0];
for i=1:15
y2(i)=x2(4);
s=xor(x2(4),x2(3));
x2(4)=x2(3);
x2(3)=x2(2);
x2(2)=x2(1);
x2(1)=s;
end
figure;
stem(y2);
title("4,3");