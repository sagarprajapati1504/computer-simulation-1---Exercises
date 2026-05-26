clc
clear

% Test the fuction with conditions %
h=0.1;
tau=0.001;
N=2000;
D=1;
L=5; 
t=N*tau;
M=N+1;
x=-L-h:h:L+h;
u=zeros(M,length(x));
%S(x,t)=0;

%test=h^2/2*D

for i=1:M
    for j=2:length(x)-1
        if i==1 
         if abs(x(j))<1.5
            u(i,j)=1;
         else
            u(i,j)=0;
         end
         else
            u(i,j)=u(i-1,j)+(tau/h^2)*D*((u(i-1,j+1))-u(i-1,j))...
                    +(tau/h^2)*D*((u(i-1,j-1))-u(i-1,j));
        end
    end
end

figure(1)
mesh(u);

Dx = 0.001;
Dy = 0.001;
a = 2;
b = 5.1;
h = l/50;
tau = h^2/(10.*max[Dx,Dy])












% % The exact solution %
% x=-L:h:L;
% t = 0:tau:N*tau;
% for i=2:M
%     for j=2:length(x)
%             u(i,j)=1/2*(erf((1.5-x(j-1))/(2*sqrt(D*((i-1)*tau))))-erf((-1.5-x(j-1))/(2*sqrt(D*((i-1)*tau)))));
%     end
% end
% 
% figure(2)
% mesh(u);
% 
% % switch on a source and non-constant D(x), with the same geometry and intial condition % 
% syms x1;
% D1=@(x) 1-abs(x)/10;
% 
% S=zeros(M,length(x));
% 
% for i=1:M
%     for j=2:length(x)
%         if i==1 
%              if abs(x(j))<1.5
%                 u(i,j)=1;
%              else
%                 u(i,j)=0;
%              end
%             if x(j)<0.1 & (t(i)>0.1 & t(i)<0.6)
%                 S(i,j)=-4;
%             else
%                 S(i,j)=0;
%             end
%         else
%             if x(j)<0.1 & (t(i)>0.1 & t(i)<0.6)
%                 S(i,j)=-4;
%             else
%                 S(i,j)=0;
%             end
%             u(i,j)=u(i-1,j)+(tau/h^2)*D1(1)*((u(i-1,j+1))-u(i-1,j))...
%                     +(tau/h^2)*D1(1)*((u(i-1,j-1))-u(i-1,j))+tau*S(i,j);
%         end
%     end
% end
% 
% figure(3)
% mesh(u);
 
 
