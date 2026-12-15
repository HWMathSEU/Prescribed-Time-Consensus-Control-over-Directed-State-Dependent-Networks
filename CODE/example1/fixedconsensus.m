function[P1,P2,A,r,U1,U2]=fixedconsensus(alpha,beta,c1,c2,h,T,init1,init2,del)
n=T/h;
P1=zeros(8,n);
P2=P1;
P1(:,1)=init1;
P2(:,1)=init2;
U1=zeros(8,n);
U2=U1;
A=zeros(8,8,n);
r=zeros(8,8,n);
for k=2:n
    for i=1:8
        for j=1:8
            r(i,j,k-1)=sqrt((P1(i,k-1)-P1(j,k-1))^2+(P2(i,k-1)-P2(j,k-1))^2);
            if r(i,j,1)<del(i,1)
                A(i,j,k-1)=1+1/(del(i,1)^2-r(i,j,k-1)^2);
            end
        end
        
        
       
            U1(i,k-1)=-c1*sum(A(i,[1:i-1,i+1:8],k-1)'.*((P1(i,k-1)-P1([1:i-1,i+1:8],k-1))./r(i,[1:i-1,i+1:8],k-1)'.*r(i,[1:i-1,i+1:8],k-1)'.^alpha))...
                      -c2*sum(A(i,[1:i-1,i+1:8],k-1)'.*((P1(i,k-1)-P1([1:i-1,i+1:8],k-1))./r(i,[1:i-1,i+1:8],k-1)'.*r(i,[1:i-1,i+1:8],k-1)'.^beta));
            U2(i,k-1)=-c1*sum(A(i,[1:i-1,i+1:8],k-1)'.*((P2(i,k-1)-P2([1:i-1,i+1:8],k-1))./r(i,[1:i-1,i+1:8],k-1)'.*r(i,[1:i-1,i+1:8],k-1)'.^alpha))...
                      -c2*sum(A(i,[1:i-1,i+1:8],k-1)'.*((P2(i,k-1)-P2([1:i-1,i+1:8],k-1))./r(i,[1:i-1,i+1:8],k-1)'.*r(i,[1:i-1,i+1:8],k-1)'.^beta));
    end      
    P1(:,k)=P1(:,k-1)+h*U1(:,k-1);
    P2(:,k)=P2(:,k-1)+h*U2(:,k-1);
end