function[X1,X2,V1,V2,A,r,U1,U2]=heterconsensus(c1,k1,c2,k2,h1,Tset,h,T,init1,init2,init3,init4,del)%h1 is h in (6）
n=T/h;
X1=zeros(8,n);
X2=X1;
V1=zeros(4,n);
V2=V1;
X1(:,1)=init1;
X2(:,1)=init2;
V1(:,1)=init3;
V2(:,1)=init4;
U1=zeros(8,n);
U2=U1;
A=zeros(8,8,n);
B=zeros(8,8,n);
r=zeros(8,8,n);
for k=2:n
    for i=1:4
        for j=1:8
            r(i,j,k-1)=sqrt((X1(i,k-1)-X1(j,k-1))^2+(X2(i,k-1)-X2(j,k-1))^2);
            if r(i,j,1)<del(i,1)
                A(i,j,k-1)=1+1/(del(i,1)^2-r(i,j,k-1)^2);
                B(i,j,k-1)=2*r(i,j,k-1)^2/(del(i,1)^2-r(i,j,k-1)^2);
            end
        end
         if (k-1)*h<Tset
            U1(i,k-1)=-k1*h1/((Tset-(k-1)*h)^2)*sum(A(i,:,k-1)'.*(X1(i,k-1)-X1(:,k-1)))-(c1+k1*h1/(Tset-(k-1)*h))*sum((A(i,1:4,k-1)+B(i,1:4,k-1))'.*(V1(i,k-1)-V1(:,k-1)))...
                -(c1+k1*h1/(Tset-(k-1)*h))*sum((A(i,5:8,k-1)+B(i,5:8,k-1))'.*(V1(i,k-1)-U1(5:8,k-1)))...
                -(c2+k2*h1/(Tset-(k-1)*h))*(V1(i,k-1)+(c1+k1*h1/(Tset-(k-1)*h))*sum(A(i,:,k-1)'.*(X1(i,k-1)-X1(:,k-1))));
            U2(i,k-1)=-k1*h1/((Tset-(k-1)*h)^2)*sum(A(i,:,k-1)'.*(X2(i,k-1)-X2(:,k-1)))-(c1+k1*h1/(Tset-(k-1)*h))*sum((A(i,1:4,k-1)+B(i,1:4,k-1))'.*(V2(i,k-1)-V2(:,k-1)))...
                -(c1+k1*h1/(Tset-(k-1)*h))*sum((A(i,5:8,k-1)+B(i,5:8,k-1))'.*(V2(i,k-1)-U2(5:8,k-1)))...
                -(c2+k2*h1/(Tset-(k-1)*h))*(V2(i,k-1)+(c1+k1*h1/(Tset-(k-1)*h))*sum(A(i,:,k-1)'.*(X2(i,k-1)-X2(:,k-1))));
           
         else
            U1(i,k-1)=-(c1)*sum((A(i,1:4,k-1)+B(i,1:4,k-1))'.*(V1(i,k-1)-V1(:,k-1)))...
                -(c1)*sum((A(i,5:8,k-1)+B(i,5:8,k-1))'.*(V1(i,k-1)-U1(5:8,k-1)))...
                -(c2)*(V1(i,k-1)+(c1)*sum(A(i,:,k-1)'.*(X1(i,k-1)-X1(:,k-1))));
            U2(i,k-1)=-(c1)*sum((A(i,1:4,k-1)+B(i,1:4,k-1))'.*(V2(i,k-1)-V2(:,k-1)))...
                -(c1)*sum((A(i,5:8,k-1)+B(i,5:8,k-1))'.*(V2(i,k-1)-U2(5:8,k-1)))...
                -(c2)*(V2(i,k-1)+(c1)*sum(A(i,:,k-1)'.*(X2(i,k-1)-X2(:,k-1))));
         end     
    X1(i,k)=X1(i,k-1)+h*V1(i,k-1);
    X2(i,k)=X2(i,k-1)+h*V2(i,k-1);
    V1(i,k)=V1(i,k-1)+h*U1(i,k-1);
    V2(i,k)=V2(i,k-1)+h*U2(i,k-1);
    end
    for i=5:8
         for j=1:8
            r(i,j,k-1)=sqrt((X1(i,k-1)-X1(j,k-1))^2+(X2(i,k-1)-X2(j,k-1))^2);
            if r(i,j,1)<del(i,1)
                A(i,j,k-1)=1+1/(del(i,1)^2-r(i,j,k-1)^2);
                B(i,j,k-1)=2*r(i,j,k-1)^2/(del(i,1)^2-r(i,j,k-1)^2);
            end
        end
         if (k-1)*h<Tset
            U1(i,k-1)=-(c1+k1*h1/(Tset-(k-1)*h))*sum(A(i,:,k-1)'.*(X1(i,k-1)-X1(:,k-1)));
            U2(i,k-1)=-(c1+k1*h1/(Tset-(k-1)*h))*sum(A(i,:,k-1)'.*(X2(i,k-1)-X2(:,k-1)));
         else
            U1(i,k-1)=-c1*sum(A(i,:,k-1)'.*(X1(i,k-1)-X1(:,k-1)));
            U2(i,k-1)=-c1*sum(A(i,:,k-1)'.*(X2(i,k-1)-X2(:,k-1)));
         end 
    X1(i,k)=X1(i,k-1)+h*U1(i,k-1);
    X2(i,k)=X2(i,k-1)+h*U2(i,k-1);
    end
end