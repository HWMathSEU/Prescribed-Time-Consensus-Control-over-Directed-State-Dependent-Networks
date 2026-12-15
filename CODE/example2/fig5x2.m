clc;
clear all;
h=0.001;
T=5;
init1=[-3;0;-1.3;1;3.9;3.2;7;6.7];
init2=[0;1;-4;5.5;1.5;-4.2;5;-7.4];
init3=[3;4;1.3;-1;-3;4;-7;6.7];
init4=[-2;2;-4;5.5;-1.5;-4.2;5;-7.4];
c1=1.5;
k1=9.7;
c2=1.6;
k2=1;
h1=2.1;
Tset=5;
del=[3;3.5;4.4;4.7;4.2;4.6;4.7;4.8];

 [X1,X2,V1,V2,A,r,U1,U2]=secondconsensus(c1,k1,c2,k2,h1,Tset,h,T,init1,init2,init3,init4,del);
 plot(0:h:T-h,X2(1,:),'-m','linewidth',1);
 hold on
 plot(0:h:T-h,X2(2,:),'-b','linewidth',1);
 hold on
 plot(0:h:T-h,X2(3,:),'-r','linewidth',1);
 hold on
 plot(0:h:T-h,X2(4,:),'-c','linewidth',1);
 hold on
 plot(0:h:T-h,X2(5,:),'-g','linewidth',1);
 hold on
 plot(0:h:T-h,X2(6,:),'Color',[0 0.5 0.5],'linewidth',1);
 hold on
 plot(0:h:T-h,X2(7,:),'Color',[0.5 0.5 0],'linewidth',1);
 hold on
 plot(0:h:T-h,X2(8,:),'-k','linewidth',1);
 hold off

xs=legend('$x_{12}$','$x_{22}$','$x_{32}$','$x_{42}$','$x_{52}$','$x_{62}$','$x_{72}$','$x_{82}$');
set(xs,'interpreter','latex','Fontsize',18)
xlabel('Time (s)','FontSize',20)
ylabel('','Interpreter','latex','String','$x_{i2}$','FontSize',28)