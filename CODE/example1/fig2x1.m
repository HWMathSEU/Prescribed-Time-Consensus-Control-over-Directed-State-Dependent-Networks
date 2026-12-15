clc;
clear all;
h=0.001;
T=5;
init1=[-3;0;-1.3;1;3.9;3.2;7;6.7];
init2=[0;1;-4;5.5;1.5;-4.2;5;-7.4];
c1=1;%c in (8)
c2=9.3*1; % k in (8)
c3=2.3;  % h in (6)
Tset=5;
del=[3;3.5;4.4;4.7;4.2;4.6;4.7;4.8];

 [X1,X2,A,r,U1,U2]=firstconsensus(c1,c2,c3,Tset,h,T,init1,init2,del);
 plot(0:h:T-h,X1(1,:),'-m','linewidth',1);
 hold on
 plot(0:h:T-h,X1(2,:),'-b','linewidth',1);
 hold on
 plot(0:h:T-h,X1(3,:),'-r','linewidth',1);
 hold on
 plot(0:h:T-h,X1(4,:),'-c','linewidth',1);
 hold on
 plot(0:h:T-h,X1(5,:),'-g','linewidth',1);
 hold on
 plot(0:h:T-h,X1(6,:),'Color',[0 0.5 0.5],'linewidth',1);
 hold on
 plot(0:h:T-h,X1(7,:),'Color',[0.5 0.5 0],'linewidth',1);
 hold on
 plot(0:h:T-h,X1(8,:),'-k','linewidth',1);
 hold off

xs=legend('$x_{11}$','$x_{21}$','$x_{31}$','$x_{41}$','$x_{51}$','$x_{61}$','$x_{71}$','$x_{81}$');
set(xs,'interpreter','latex','Fontsize',18)
xlabel('Time (s)','FontSize',20)
ylabel('','Interpreter','latex','String','$x_{i1}$','FontSize',28)