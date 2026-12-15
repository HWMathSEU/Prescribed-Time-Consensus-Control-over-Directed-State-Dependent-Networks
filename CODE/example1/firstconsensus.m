function[X1,X2,A,r,U1,U2]=firstconsensus(c1,c2,c3,Tset,h,T,init1,init2,del)%c1 is c in (8); c2 is k in (8); c3 is h in (6)
n=T/h;
X1=zeros(8,n);
X2=X1;
X1(:,1)=init1;
X2(:,1)=init2;
U1=zeros(8,n);
U2=U1;
A=zeros(8,8,n);
r=zeros(8,8,n);
for k=2:n
    for i=1:8
        for j=1:8
            r(i,j,k-1)=sqrt((X1(i,k-1)-X1(j,k-1))^2+(X2(i,k-1)-X2(j,k-1))^2);
            if r(i,j,1)<del(i,1)
                A(i,j,k-1)=1+1/(del(i,1)^2-r(i,j,k-1)^2);
            end
        end
         if (k-1)*h<Tset
            U1(i,k-1)=-(c1+c2*c3/(Tset-(k-1)*h))*sum(A(i,:,k-1)'.*(X1(i,k-1)-X1(:,k-1)));
            U2(i,k-1)=-(c1+c2*c3/(Tset-(k-1)*h))*sum(A(i,:,k-1)'.*(X2(i,k-1)-X2(:,k-1)));
         else
            U1(i,k-1)=-c1*sum(A(i,:,k-1)'.*(X1(i,k-1)-X1(:,k-1)));
            U2(i,k-1)=-c1*sum(A(i,:,k-1)'.*(X2(i,k-1)-X2(:,k-1)));
         end
    end      
    X1(:,k)=X1(:,k-1)+h*U1(:,k-1);
    X2(:,k)=X2(:,k-1)+h*U2(:,k-1);
end