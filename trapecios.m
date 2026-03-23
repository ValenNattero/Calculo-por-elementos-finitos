function T=trapecios(0,5,100)
h=(b-a)/n;
i=1:(n-1);
x=a+i*h;
y=g(x);
T=0.5*h*(g(a)+g(b)+2*sum(y));
end
