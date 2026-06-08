function  mDL = sc_D1(psi,vY,mX,model)
iT = length(vY);
iP = length(psi);
h = 0.5*abs(psi)*10^(-4);
mDL = zeros(iT,iP);
for i=1:iP
    psi_f = psi; psi_b = psi;
    psi_f(i) = psi(i) + h(i);
    psi_b(i) = psi(i) - h(i);
    [vL_f,~] = sc_vLikelihood_nc(psi_f,vY,mX,model);
    [vL_b,~] = sc_vLikelihood_nc(psi_b,vY,mX,model);
    mDL(:,i) = (0.5/h(i))*(vL_f-vL_b);
end
       