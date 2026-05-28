%x= [200 , 500, 788]
%x=[x ones(1,3)]
%x=[x zeros(1,4)]
%x=x(1:5)
%fprintf('%d %d\n',x(2),x(3))

%2-d array
%x3d = [2 4 5;9 5 4;4 9 2]
%fprintf('%d\n',x3d(2,3))
%x3dc=x3d';
%disp(x3dc);
%sum(x)

f=input('frequency of the sine wave: ');
dur=1 ;fs=1000;
t=0:1/fs:dur-(1/fs);
x=sin(sin(2*pi*f*t));
plot(t,x);










