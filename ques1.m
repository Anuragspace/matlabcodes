clear all; 
close all; 
clc;

l1 = -5; % l is the lower limit
h1 = 5; % h is the upper limit
n1 = l1:h1;
x = [1/2 1/2 -1/4 1/2 2 1 0 2 1 2 1];

subplot(3,1,1);
stem(n1,x);
title('x[n]'); 
xlabel('Discrete Sequence n'); 
ylabel('Amplitude');
axis([-6 6 -3 3])

shift = 1;
l2 = l1 - shift;
h2 = h1 - shift;
n2 = l2:h2;

subplot(3,1,2);
stem(n2,x);
title('x[n + 1]');
xlabel('Discrete Sequence n');
ylabel('Amplitude');
axis([-8 8 -3 3])

scaling_factor = 3
l3 = l2*scaling_factor;
h3 = h2*scaling_factor;
n3 = l3:h3;
c = 1;

for (n3 = (l3:h3))
   i = 0 - (l3) + 1 + (n3);
   if (mod(n3,scaling_factor) == 0.0)
       x3(i) = x(c);
       c = c+1;
   elseif (mod(n3,scaling_factor) ~= 0)
       x3(i) = 0;
   end
end


n3 = l3:h3;
subplot(3,1,3);
stem(n3,x3);
title('x[n/3 +1]');
xlabel('Discrete Sequence n');
ylabel('Amplitude');
axis([-18 18 -3 3]);