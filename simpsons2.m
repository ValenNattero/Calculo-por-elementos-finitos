function S=simpson(0,5,500)
h=(b-a)/n;
i=1:0.5*(n-2);
j=1:0.5*n;
S=(h/3)*(g(a)+g(b)+2*sum(g(a+2*i*h))+4*sum(g(a+(2*j-1)*h)));
