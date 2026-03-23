%Funcion que genera y grafica el polinomio interpolador.
%x:vector de primeras coordenadas de los datos debe ser columna
%y:vector de segundas coordenadas de los datos debe ser columna
function p=interpolador(x,y)
V=vander(x);
sol=V\y';
p=sol';
%graficas
plot(x,y,'*k')
grid on
hold on
xlabel('x')
ylabel('y')
title('Polinomio Interpolador')
a=min(x);
b=max(x);
t=a:0.01:b;
gp=polyval(p,t);
plot(t,gp,'r')
