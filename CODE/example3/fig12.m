clc;
clear all;
%h=0.001;
T=6;
init1=[-3;0;-1.3;1;3.9;3.2;7;6.7];
init2=[0;1;-4;5.5;1.5;-4.2;5;-7.4];
init3=[3;4;1.3;-1];
init4=[-2;2;-4;5.5];
c1=1.5;
k1=9.7;
c2=1.6;
k2=1;
h1=2.1;
Tset=5;
del=[3;3.5;4.4;4.7;4.2;4.6;4.7;4.8];
hList=[1e-3, 1e-4, 1e-5];
colors={'m','b','r'};
figure; hold on;
for k = 1:3
    h = hList(k);
    [X1,X2,V1,V2,A,r,U1,U2]=heterconsensus(c1,k1,c2,k2,h1,Tset,h,T,init1,init2,init3,init4,del);
    t = (0:size(U1,2)-1) * h;              
    plot(t, max(sqrt(U1.^2+U2.^2), [], 1), colors{k}, 'linewidth', 1);
end
xline(5, ':k', 'LineWidth', 1);
hold off;

xs = legend('$\delta h=10^{-3}$','$\delta h=10^{-4}$','$\delta h=10^{-5}$');
set(xs,'interpreter','latex','Fontsize',18)
xlabel('Time (s)','FontSize',20)
ylabel('','Interpreter','latex','String','$\max_i||u_{i}||$','FontSize',28)

set(gca, 'YScale', 'log')
legend show