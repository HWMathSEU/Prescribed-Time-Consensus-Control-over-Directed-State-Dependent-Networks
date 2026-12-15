clc;
clear all;
h=0.001;
T=10;
init1=[-3;0;-1.3;1;3.9;3.2;7;6.7];
init2=[0;1;-4;5.5;1.5;-4.2;5;-7.4];
c1=1;
%c2=9.3*1;
c3=2.3;
Tset=5;
del=[3;3.5;4.4;4.7;4.2;4.6;4.7;4.8];

 [X1,X2,A,r,U1,U2]=firstconsensus(c1,9.3,c3,Tset,h,T,init1,init2,del);
 plot(0:h:T-h,sqrt(sum((X1(:,:)-mean(X1(:,:))).^2+(X2(:,:)-mean(X2(:,:))).^2)),'-b','linewidth',1);
 hold on
 
[X1,X2,A,r,U1,U2]=firstconsensus(c1,0,c3,Tset,h,T,init1,init2,del);
 plot(0:h:T-h,sqrt(sum((X1(:,:)-mean(X1(:,:))).^2+(X2(:,:)-mean(X2(:,:))).^2)),'-r','linewidth',1);
 hold on
 
 %fixedconsensus(alpha,beta,c1,c2,h,T,init1,init2,del)
 [P1,P2,A,r]=fixedconsensus(0.5,1.2,1,1,h,T,init1,init2,del);
 plot(0:h:T-h,sqrt(sum((P1(:,:)-mean(P1(:,:))).^2+(P2(:,:)-mean(P2(:,:))).^2)),'-c','linewidth',1);
 hold off

legend('Prescribed-time scheme','Asymptotic scheme','Fixed-time scheme');
xlabel('Time (s)','FontSize',20)
ylabel('','Interpreter','latex','String','$\sqrt{\sum_{i=1}^8||x_i-\bar x||^2}$','FontSize',20)