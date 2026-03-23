function y=metodo_runge_kutta_4(a,b,y0,N)
h=(b-a)/N;
t=a:h:b;
lt=length(t);
y=zeros(1,lt);
y(1)=y0;
for i=1:N
    k1=Fed(t(i),y(i));
    k2=Fed(y(i)+0.5*k1*h,t(i)+0.5*h);
    k3=Fed(y(i)+0.5*k2*h,t(i)+0.5*h);
    k4=Fed(y(i)+k3*h,t(i)+h);
    y(i+1)=y(i)+(h/6)*(k1+2*k2+2*k3+k4);
end
plot(t,y)


