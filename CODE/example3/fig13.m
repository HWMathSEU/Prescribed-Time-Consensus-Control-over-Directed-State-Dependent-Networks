clc;
clear all;
h=0.001;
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

 [X1,X2,V1,V2,A,r,U1,U2]=heterconsensus(c1,k1,c2,k2,h1,Tset,h,T,init1,init2,init3,init4,del);
 plot(0:h:T-h,sqrt(U1(1,:).^2+U2(1,:).^2),'-m','linewidth',1);
 hold on
 plot(0:h:T-h,sqrt(U1(2,:).^2+U2(2,:).^2),'-b','linewidth',1);
 hold on
 plot(0:h:T-h,sqrt(U1(3,:).^2+U2(3,:).^2),'-r','linewidth',1);
 hold on
 plot(0:h:T-h,sqrt(U1(4,:).^2+U2(4,:).^2),'-c','linewidth',1);
 hold on
 plot(0:h:T-h,sqrt(U1(5,:).^2+U2(5,:).^2),'-g','linewidth',1);
 hold on
 plot(0:h:T-h,sqrt(U1(6,:).^2+U2(6,:).^2),'Color',[0 0.5 0.5],'linewidth',1);
 hold on
 plot(0:h:T-h,sqrt(U1(7,:).^2+U2(7,:).^2),'Color',[0.5 0.5 0],'linewidth',1);
 hold on
 plot(0:h:T-h,sqrt(U1(8,:).^2+U2(8,:).^2),'-k','linewidth',1);
 hold off

xs = legend('$||u_{1}||$','$||u_{2}||$','$||u_{3}||$','$||u_{4}||$', ...
           '$||u_{5}||$','$||u_{6}||$','$||u_{7}||$','$||u_{8}||$');
set(xs, 'interpreter', 'latex', 'Fontsize', 14, ...
    'NumColumns', 4, 'Location', 'north');
xlabel('Time (s)','FontSize',20)
ylabel('','Interpreter','latex','String','$||u_{i}||$','FontSize',28)
set(gca, 'YScale', 'log')
legend show