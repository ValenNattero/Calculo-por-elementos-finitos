function y=metodo_euler(a,b,y0,N)
h=(b-a)/N;
t=a:h:b;
lt=length(t);
y=zeros(1,lt);
y(1)=y0;
for i=1:N
    y(i+1)=y(i)+h*Fed(t(i),y(i));
end
plot(t,y)


