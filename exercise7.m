clc
clear all


%main program for Monte-Carlo simulation of the XY model with the
% Metropolis algorithm

global D L h theta beta


N_therm = 1000;  % thermalization sweeps
N_prod  = 10000; % production sweeps

beta = 1.5;       % inverse temperature
L    = 32;        % lattice size
D    = 2;         % dimension


vol = L^D;
h = hop();
theta = rand(vol,1);



for k=1:N_therm
     [~, ~] = sweep();
end
plot_cnfg(theta);

% 
% 
% H   = zeros(N_prod,1);
% M   = zeros(N_prod,1);
% chi = zeros(N_prod,1);
% acc = zeros(N_prod,1);
% DH  = zeros(N_prod,1);
% Iam1= zeros(N_prod,1);
% 
% for k=1:N_prod
%    [acc(k), Iam1(k)] = sweep();
%    H(k)   = energy(theta);
%    M(k)   = magnetization(theta);
%    chi(k) = susceptibility(theta);
% end
% 
% 
% [mH, dH, ddH, tauH, dtauH] = UWerr(H);
% [mM, dM, ddM, tauM, dtauM] = UWerr(M);
% [mchi, dchi, ddchi, tauchi, dtauchi] = UWerr(chi);
% macc = sum(acc)/vol/N_prod;
% [mIam1, dIam1, ddIam1, tauIam1, dtauIam1] = UWerr(Iam1);
% 
% fprintf('energy          <H>   = %f +/- %f\n',mH,dH);
% fprintf('magnetization   <M>   = %f +/- %f\n',mM,dM);
% fprintf('susceptibility  <chi> = %f +/- %f\n',mchi,dchi);
% fprintf('acceptance rate: %f %%\n',macc);
% fprintf('Iam1  <exp(-beta*DH)> = %f +/- %f\n',mIam1,dIam1);
% 
function l=lexic(x)
   global L
   l=0;
   for d=length(x):-1:1
       l=l*L;
       l=l+x(d)-1;
   end
   l=l+1;
end

function x=alexic(l)
   global L D
   l=l-1;
   x=zeros(D,1);
   for d=1:D
       x(d) = mod(l,L)+1;
       l= floor(l/L);
   end
end

%Hop fuction
function h=hop()
global L D
   h = zeros(L^D,2*D);
   for l=1:L^D
      x = alexic(l);
      for mu=1:D
         xp = x;  
         xp(mu) = mod(x(mu),L)+1;
         h(l,mu) = lexic(xp);
         xp(mu) = mod(x(mu)-2+L,L)+1;
         h(l,D+mu) = lexic(xp);
      end
   end
end

%sweep fuction for all lattice sites.
function [y1, y2] = sweep()
    global D L h theta beta
        phi = [-pi/4, pi/4];
        sx = [cos(theta), sin(theta)];
        s1x= [cos(theta+phi), sin(theta+phi)];
        for mu = 1:D
            b(x) = s(x+mu)+s1(x-mu);
        end
        H = (sx - s1x)*b(x);
        Am = min(1,exp^-(beta*delta*H));
        y1 = H;
        y2 = Am;
end        
       

% function test
% e=exp^-(beta*delta*H)
% for n=1:e
%     x_error=e
% end
% end