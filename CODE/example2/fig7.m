clc;
clear all;
h=0.001;
T=10;
init1=[-3;0;-1.3;1;3.9;3.2;7;6.7];
init2=[0;1;-4;5.5;1.5;-4.2;5;-7.4];
init3=[3;4;1.3;-1;-3;4;-7;6.7];
init4=[-2;2;-4;5.5;-1.5;-4.2;5;-7.4];
c1=1.5;
%k1=9.7;
c2=1.6;
%k2=1;
h1=2.1;
Tset=5;
del=[3;3.5;4.4;4.7;4.2;4.6;4.7;4.8];

 [X1,X2,V1,V2,A,r,U1,U2]=secondconsensus(c1,9.7,c2,1,h1,Tset,h,T,init1,init2,init3,init4,del);
 plot(0:h:T-h,sqrt(sum((X1(:,:)-mean(X1(:,:))).^2+(X2(:,:)-mean(X2(:,:))).^2)),'-b','linewidth',1);
 hold on
 
[X1,X2,V1,V2,A,r,U1,U2]=secondconsensus(c1,0,c2,0,h1,Tset,h,T,init1,init2,init3,init4,del);
 plot(0:h:T-h,sqrt(sum((X1(:,:)-mean(X1(:,:))).^2+(X2(:,:)-mean(X2(:,:))).^2)),'-r','linewidth',1);
 hold off

legend('Prescribed-time scheme','Asymptotic scheme');
xlabel('Time (s)','FontSize',20)
ylabel('','Interpreter','latex','String','$\sqrt{\sum_{i=1}^8||x_i-\bar x||^2}$','FontSize',20)