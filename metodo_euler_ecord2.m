function y=metodo_euler_ecord2(a,b,y0,x0,N)
h=(b-a)/N;
t=a:h:b;
lt=length(t);
x=zeros(1,lt);
y=zeros(1,lt);
y(1)=y0;
x(1)=x0;
for i=1:N
    x(i+1)=x(i)-h*sin(t(i));
    y(i+1)=y(i)+h*x(i+1);
    
end
plot(t,y)
grid on
hold on
plot(t,x,'r')


