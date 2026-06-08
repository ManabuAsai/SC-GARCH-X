function  mD2 = sc_D2(vP,vY,mX,model)
iM = length(vP);
h = 0.5*abs(vP)*10^(-4);
mD2 = zeros(iM,iM);
for i=1:iM
    for j=1:i
    vP_ij = vP; vP_i = vP; vP_j = vP;  
    vP_ij(i) = vP(i) + h(i); vP_ij(j) = vP_ij(j)+h(j);
    vP_i(i) = vP(i)+h(i);
    vP_j(j) = vP(j)+h(j);
    [vL1,~] = sc_vLikelihood_nc(vP_ij,vY,mX,model); c1 = sum(vL1);
    [vL2,~] = sc_vLikelihood_nc(vP_i,vY,mX,model);  c2 = sum(vL2);
    [vL3,~] = sc_vLikelihood_nc(vP_j,vY,mX,model);  c3 = sum(vL3);
    [vL4,~] = sc_vLikelihood_nc(vP,vY,mX,model);    c4 = sum(vL4);
    mD2(i,j) = -(1/(h(i)*h(j)))*(c1-c2-c3+c4);
    end
end
mD2 = unvech(vech(mD2));
       