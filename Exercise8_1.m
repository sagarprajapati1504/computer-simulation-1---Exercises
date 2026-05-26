clc
clear all

global D L h theta beta

N_therm = 1000;  
N_prod  = 5000; 


beta = 0.6;
L    = 24;     
D    = 2;

%By using privious sweeep , hop, lexic, and alexic functions.

vol = L^D;
h = hop();
theta = rand(vol,1);


for k=1:N_therm
   [~, ~] = sweep();
end


%Correlation function

s=[0, 0];
s1=[0, 0];
g= zeros(1,L);
    for t=1:L  
        for x1=1:L
            s = 0;
            s1= 0;
            for x2=1:L
                l=lexic([x1,x2]);
                s = s+(1/L).*[cos(theta(l)) sin(theta(l))];
                x1new = mod(x1+t-1,L)+1;
                l=lexic([x1new,x2]);
                s1 = s1+(1/L).*[cos(theta(l)) sin(theta(l))];
            end

            g(t) = (1/L).*dot(s, s1);

        end  
        
    end

g



Z=zeros(1,L);

for t=1:L/2
    betac=round(1.1199);
    A=0.233+-0.003;
    C=1.776+-0.004;
    Z(t)=A.*exp(C.*abs((betac-beta)/betac)^(-1/2));
end

Z

%The correlation length of kosterlitz-thousless transition

Z1=zeros(1,L);

for t=1:L
      if t==L
          Z1(t)=(log(abs(g(L)/g(1))))^(-1);
      else
          Z1(t) = 1/(log(abs(g(t)/g(t+1))));
      end      
end

Z1



%  plot(Z1,beta)




