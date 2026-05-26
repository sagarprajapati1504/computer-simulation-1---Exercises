clear
clc

%Monte_carlo integration function
f = @(x) exp((-2).*x.^2).*((x.^2)+1);
f1= @(x,y) exp((-2).*((x.^2)+(y.^2))).*((x.^2)+(y.^2)+1);


%value of D-dimensional integral
Value1 = quad(f,-1,1)
Value2 = quad2d(f1,-1,1,-1,1)

%limits
v = -1:0.1:1;

[f] = feval(f,v);  %plotting the ingral for D=1
figure()
plot(v,f)

% [x, y] = meshgrid(v, v);
% %[f1] = feval(f1,v,v);
% %surf(f1, 'edgecolor', 'none')
% plot(v,f1)


%Monte Carlo integration evaluationn for D<-{1,2,10,20}


N=5000;

x = rand(1,N)*2 - 1;
p = 1/2;
g = f/p;
I = mean(g);
dI = std(g)/sqrt(N);
fprintf('Monte-Carlo: I = %f +/- %f\n',I,dI);
fprintf('Exact:       I = %f\n',Value1);
II = cumsum(g)./[1:N]';           % II(l) contains the result with the first l random numbers
dII= dI * sqrt(N) ./ sqrt([1:N]'); % expected error with l random numbers
figure()
plot([1 N],[1 1]*Value1,'r-'); % exact result
hold on;
plot([1:N]',Value1+dII,'r--'); % error band
plot([1:N]',Value1-dII,'r--'); 
plot([1:N]',II,'k-'); % MC results
xlabel('number of random numbers')
ylabel('I')











