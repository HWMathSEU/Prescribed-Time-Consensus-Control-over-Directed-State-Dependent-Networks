clc;
clear all;
h=0.0002;
T=3;
[T01,T02,T03,T04]=deal(1/4, 1/2, 1, 2);
init1=[-3;0;-1.3;1;3.9;3.2;7;6.7];
init2=[0;1;-4;5.5;1.5;-4.2;5;-7.4];
init3=[3;4;1.3;-1];
init4=[-2;2;-4;5.5];
c1=1.5;
k1=9.7;
c2=1.6;
k2=1;
h1=2.1;
%Tset=5;
del=[3;3.5;4.4;4.7;4.2;4.6;4.7;4.8];

 [X1,X2,V1,V2,A,r,U1,U2]=heterconsensus(c1,k1,c2,k2,h1,T01,h,T,init1,init2,init3,init4,del);
 p1=plot(0:h:T-h,sqrt(sum((X1(:,:)-mean(X1(:,:))).^2+(X2(:,:)-mean(X2(:,:))).^2)),'-m','linewidth',1);
 hold on
 
 [X1,X2,V1,V2,A,r,U1,U2]=heterconsensus(c1,k1,c2,k2,h1,T02,h,T,init1,init2,init3,init4,del);
 p2=plot(0:h:T-h,sqrt(sum((X1(:,:)-mean(X1(:,:))).^2+(X2(:,:)-mean(X2(:,:))).^2)),'-b','linewidth',1);
 hold on
 
 [X1,X2,V1,V2,A,r,U1,U2]=heterconsensus(c1,k1,c2,k2,h1,T03,h,T,init1,init2,init3,init4,del);
 p3=plot(0:h:T-h,sqrt(sum((X1(:,:)-mean(X1(:,:))).^2+(X2(:,:)-mean(X2(:,:))).^2)),'-r','linewidth',1);
 hold on
 
 [X1,X2,V1,V2,A,r,U1,U2]=heterconsensus(c1,k1,c2,k2,h1,T04,h,T,init1,init2,init3,init4,del);
 p4=plot(0:h:T-h,sqrt(sum((X1(:,:)-mean(X1(:,:))).^2+(X2(:,:)-mean(X2(:,:))).^2)),'-c','linewidth',1);
 hold on
 

 hold on
xline(T01, ':m', 'LineWidth', 1,'HandleVisibility', 'off');
text(T01-1/8, 10e-11, ['\itT\rm = ', num2str(T01)], 'FontName', 'Times New Roman');
xline(T02, ':b', 'LineWidth', 1,'HandleVisibility', 'off');
text(T02+1/16, 10e-11, ['\itT\rm = ', num2str(T02)], 'FontName', 'Times New Roman');
xline(T03, ':r', 'LineWidth', 1,'HandleVisibility', 'off');
text(T03+1/16, 10e-11, ['\itT\rm = ', num2str(T03)], 'FontName', 'Times New Roman');
xline(T04, ':c', 'LineWidth', 1,'HandleVisibility', 'off');
text(T04+1/16, 10e-11, ['\itT\rm = ', num2str(T04)], 'FontName', 'Times New Roman');
hold off

%xs=legend('$T=1$','$T=3$','$T=5$','$T=7$','$T=9$');
%set(xs,'interpreter','latex','Fontsize',18)
xlabel('Time (s)','FontSize',20)
ylabel('','Interpreter','latex','String','$\sqrt{\sum_{i=1}^8||x_i-\bar x||^2}$','FontSize',20)
set(gca, 'YScale', 'log')
leg = legend([p1 p2 p3 p4], {
    ['\it T\rm = ', num2str(T01)], ...
    ['\it T\rm = ', num2str(T02)], ...
    ['\it T\rm = ', num2str(T03)], ...
    ['\it T\rm = ', num2str(T04)]});

leg.FontName = 'Times New Roman';

% labels = {'$t=1$','$t=3$','$t=5$','$t=7$','$t=9$'};
% colors = {'m','b','r','c','g'};
% setappdata(gcf, 'labelIdx', 1);
% setappdata(gcf, 'labels', labels);
% setappdata(gcf, 'colors', colors);

% set(gcf, 'WindowButtonDownFcn', @placeLabels);
% function placeLabels(src, ~)
%     labels = getappdata(src, 'labels');
%     colors = getappdata(src, 'colors');
%     idx    = getappdata(src, 'labelIdx');
%     if isempty(idx) || idx > numel(labels)
%         return;
%     end
%     ax = gca;
%     pt = ax.CurrentPoint;
%     x0 = pt(1,1);
%     y0 = pt(1,2);
%     text(ax, x0, y0, labels{idx}, ...
%         'Color', colors{idx}, ...
%         'FontSize', 16, ...
%         'FontWeight', 'bold', ...
%         'Interpreter', 'latex', ...
%         'Clipping', 'off');
% 
%     setappdata(src, 'labelIdx', idx + 1);
% end