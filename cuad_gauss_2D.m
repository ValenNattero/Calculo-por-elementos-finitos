function G=cuad_gauss_2D(a,b,c,d,n)
switch n
case 1
w=1;
x=0;
case 2
w=[1 1];
x=[-0.57735  0.57735];
case 3
w=[0.5555 0.8888 0.5555];
x=[-0.775 0 0.775];
case 4
w=[0.3478 0.6521 0.6521 0.3478];
x=[-0.861163 -0.339981 0.339981 0.861163];
end
y=x;
tt=0.5*((b-a)*x+(b+a));
ss=0.5*((d-c)*x+(d+c));
[t,s]=meshgrid(tt,ss)
G=0.25*(b-a)*(d-c)*w*F(t,s)*w';
