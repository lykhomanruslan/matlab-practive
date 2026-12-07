%%3b
c0=0.01; k=0.02; t=linspace(0,600,400);
c15 = 1./(((k/2).*t + c0^(-0.5)).^2);
c2  = 1./(k.*t + 1/c0);
plot(t,c15,t,c2,'--'); grid on
xlabel('t (s)'); ylabel('c_A(t)')
legend('n=1.5 (correct)','n=2 (wrong)')
%%6c
syms th(t)
g=9.81; L=1;

ode0 = diff(th,2) + (g/L)*sin(th) == 0;
ode1 = diff(th,2) + (g/L)*th == 0;
ode3 = diff(th,2) + (g/L)*(th - th^3/6) == 0;

conds = [th(0)==0.2, subs(diff(th,t),t,0)==0];

sol0 = dsolve(ode0,conds);   % may be implicit / not explicit
sol1 = dsolve(ode1,conds);   % explicit
sol3 = dsolve(ode3,conds);   % may fail or be implicit
%%6e
g=9.81; L=1; tspan=[0 20];

f0 = @(t,x)[x(2); -(g/L)*sin(x(1))];
f1 = @(t,x)[x(2); -(g/L)*x(1)];
f3 = @(t,x)[x(2); -(g/L)*(x(1)-x(1)^3/6)];

angles = [0.2, pi/6, 80*pi/180];

for a=angles
    x0=[a; 0];
    [t,X0]=ode45(f0,tspan,x0);
    [~,X1]=ode45(f1,tspan,x0);
    [~,X3]=ode45(f3,tspan,x0);

    figure; plot(t,X0(:,1), t,X1(:,1),'--', t,X3(:,1),':'); grid on
    xlabel('t'); ylabel('\theta(t)')
    legend('original','linear','cubic')
end