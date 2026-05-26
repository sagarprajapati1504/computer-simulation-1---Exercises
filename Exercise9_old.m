h=0.1;
tau=0.001;
N=2000;
D=1;
L=5;
x=zeros(N,1);
t=N*tau-0;
M=t/tau+1;
%array=zeros(t,col);
%test=h^2/2*D
%test
for i=1:N
    x(i)=0+(i-1)*h;
end
for j=1:M
    t(j)=0+(j-1)*tau;
end
u=zeros(M,N)
u(:,1)=1;
u(:,N)=1;