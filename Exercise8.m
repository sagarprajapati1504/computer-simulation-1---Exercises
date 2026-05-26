clc 
clear all
syms t y

%%%%%%% (1) %%%%%%%

% Step size
% h=10^(-1):10^(-1):1;
% h=0.001;
h=0.01,0.1,1;


            %%%%%% 4th order diffrential equation %%%%%%


t = 0:h:15;              % the interval of time
y = zeros(1, 1);
y(1) = 1;                % intial value
maxstep=length(t)-1;

dydt = @(t,y) (0.5)*y;   % the given function

for  istep = 1:maxstep

     k1 = h.*dydt(t(istep),y(istep, :));
     k2 = h.*dydt(t(istep)+2/9.*h,y(istep, :)+2/9.*k1);
     k3 = h.*dydt(t(istep)+1/3.*h,y(istep, :)+1/12.*k1+1/4.*k2);
     k4 = h.*dydt(t(istep)+3/4.*h,y(istep, :)+69/128.*k1-243/128.*k2+135/64.*k3);
     k5 = h.*dydt(t(istep)+h,y(istep, :)-17/12.*k1+27/4.*k2-27/5.*k3+16/15.*k4);    

     k = (1/9.*k1)+(9/20.*k3)+(16/45.*k4)+(1/12.*k5);

%     t = t+h;
    
%     y = y + k;

     y(istep+1, :) = y(istep, :) + k;

end

% y
y(end)


             %%%%%% 5th order diffrential equation %%%%%%

y1 = zeros(1, 1);
y1(1) = 1; 
for  istep = 1:maxstep

     k1 = h.*dydt(t(istep),y1(istep, :));
     k2 = h.*dydt(t(istep)+2/9.*h,y1(istep, :)+2/9.*k1);
     k3 = h.*dydt(t(istep)+1/3.*h,y1(istep, :)+1/12.*k1+1/4.*k2);
     k4 = h.*dydt(t(istep)+3/4.*h,y1(istep, :)+69/128.*k1-243/128.*k2+135/64.*k3);
     k5 = h.*dydt(t(istep)+h,y1(istep, :)-17/12.*k1+27/4.*k2-27/5.*k3+16/15.*k4);    
     k6 = h.*dydt(t(istep)+5/6.*h,y1(istep, :)+65/432.*k1-5/16.*k2+13/16.*k3+4/27.*k4+5/144.*k5);
     
     k = 47/450.*k1+12/25.*k3+32/225.*k4+1/30.*k5+6/25.*k6;
    
%      t = t+h;
    
%      y1 = y1 + k;

     y1(istep+1, :) = y1(istep, :) + k;


end

% y1
y1(end)


%%%%%% The true solution values %%%%%%

t=0:h:15;
h=0.1;
yt = 0;
maxstep=length(t)-1;

for istep = 1:maxstep

    yt(istep+1, :)=exp(0.5*t(istep));

end

% yt
yt(end)

%%%%%% The Relative Error %%%%%%

            % 4th order error

Delta = abs(y - yt);
er = Delta./yt;

% er

            % 5th order error

Delta1 = abs(y1 - yt);
er1 = Delta1./yt;

% er1

%%%%%%% scatter plot %%%%%%%


figure(1);
scatter(h, er);
set(gca, 'xscale', 'log', 'yscale', 'log');
xlabel('h=step size'); ylabel('relative error 4th order');


figure(2);
scatter(h, er1);
set(gca, 'xscale', 'log', 'yscale', 'log');
xlabel('h=step size'); ylabel('relative error 5th order');




                    %%%%%%% (2) %%%%%%%
% E = 0;
% B = [0,0,-1];
% m = 1;
% r = [0,0,0];
% % y= [5,0,0.1];
% q = 1;
% 
% h=1;
% t = 0:h:50;              % the interval of time
% y = zeros(1, 1, 1);
% y(1) = 1;                % intial value
% maxstep=length(t)-1;
% y= [5,0,0.1];
% v = @(t,r,y) y;   % the given function
% dydt = @(t,r,v) (cross(q.*v,B) + q.*E)./m;
% 
% for  istep = 1:maxstep
% 
%      
%      v1 = h.* v(t(istep), r(istep), y(istep, :));
%      k1 = h.*dydt(t(istep),r(istep), y(istep, :));
% 
%      v2 = h.*dydt(t(istep)+2/9.*h,r(istep)+2/9.*k1, y(istep, :)+2/9.*v1);
%      k2 = h.*dydt(t(istep)+2/9.*h,r(istep)+2/9.*k1, y(istep, :)+2/9.*v1);
% 
%      v3 = h.*dydt(t(istep)+1/3.*h,r(istep)+1/12.*k1+1/4.*k2, y(istep, :)+1/12.*v1+1/4.*v2);
%      k3 = h.*dydt(t(istep)+1/3.*h,r(istep)+1/12.*k1+1/4.*k2, y(istep, :)+1/12.*v1+1/4.*v2);
% 
%      v4 = h.*dydt(t(istep)+3/4.*h,r(istep)+69/128.*k1-243/128.*k2+135/64.*k3, y(istep, :)+69/128.*v1-243/128.*v2+135/64.*v3);
%      k4 = h.*dydt(t(istep)+3/4.*h,r(istep)+69/128.*k1-243/128.*k2+135/64.*k3, y(istep, :)+69/128.*v1-243/128.*v2+135/64.*v3);
% 
%      v5 = h.*dydt(t(istep)+h,r(istep)-17/12.*k1+27/4.*k2-27/5.*k3+16/15.*k4, y(istep, :)-17/12.*v1+27/4.*v2-27/5.*v3+16/15.*v4);
%      k5 = h.*dydt(t(istep)+h,r(istep)-17/12.*k1+27/4.*k2-27/5.*k3+16/15.*k4, y(istep, :)-17/12.*v1+27/4.*v2-27/5.*v3+16/15.*v4);    
% 
%      k = (1/9.*k1)+(9/20.*k3)+(16/45.*k4)+(1/12.*k5);
%      v = (1/9.*v1)+(9/20.*v3)+(16/45.*v4)+(1/12.*v5);
% 
%      y(istep+1, :) = y(istep, :) + k + v;
% 
% end
% 
% 
% y


% we get value for q=1 as a y
% same as we get value for q=-1 as a y1

% plot3(r, y, y1)

%%%%%%% (2) %%%%%%% pseudocode

    % given values%
% E = 0;  
% B = [0,0,-1];
% m = 1;
% r = [0,0,0];
% v = [5,0,0.1];
% q = 1;
% 
% 
% 
% h=1;                     %stepsize
% t = 0:h:50; 
% drdt = @(t, r,v) v;      %1st deravitve
% fn = @(t,r,v) (cross(q.*v,B) + q.*E)./m; % main fuction
% x=zeros(1,size(t,2));
% 
% for i =1:size(t,2)
% 
%      drdt = @(t,r,v) v;
%      fn = @(t,r,v) (cross(q.*v,B) + q.*E)./m;
% 
%      k1 = h*fn(t(i),r,v);
%      k2 = h*fn(t(i)+h/2,r,v+k1/2);
%      k3 = h*fn(t(i)+h/2,r,v+k2/2);
%      k4 = h*fn(t(i)+h,r,v+k3);
%     
%      k = (1/6)*(k1+(2*(k2))+(2*(k3))+k4);
% 
%      x(i)= x(i) + k;
% 
% end
% 
% x

% we get value for q=1 as a x
% same as we get value for q=-1 as a x1

% plot3(r, x, x1)



%%%%%%% (2) %%%%%%%
    % given values%
% E = [0,-0.6,0];  
% B = [0,0,-1];
% m = 1;
% r = [0,0,0];
% v = [5,0,0.1];
% q = 1;
% 
% 
% 
% h=1;                     %stepsize
% t = 0:h:50; 
% drdt = @(t, r,v) v;      %1st deravitve
% fn = @(t,r,v) (cross(q.*v,B) + q.*E)./m; % main fuction
% x=zeros(1,size(t,2));
% 
% for i =1:size(t,2)
% 
%      drdt = @(t,r,v) v;
%      fn = @(t,r,v) (cross(q.*v,B) + q.*E)./m;
% 
%      k1 = h*fn(t(i),r,v);
%      k2 = h*fn(t(i)+h/2,r,v+k1/2);
%      k3 = h*fn(t(i)+h/2,r,v+k2/2);
%      k4 = h*fn(t(i)+h,r,v+k3);
%     
%      k = (1/6)*(k1+(2*(k2))+(2*(k3))+k4);
% 
%      x(i)= x(i) + k;
% 
% end
% 
% x

% we get value for q=1 as a x
% same as we get value for q=-1 as a x1

% plot3(r, x, x1)

