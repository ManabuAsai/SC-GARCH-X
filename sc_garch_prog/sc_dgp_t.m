function [vY,vX,minAB,maxAB] = sc_dgp_t(iT,vTheta,iI)
rng(123+2*iI,'twister');
iK=1; model = 'sc-garch-x';
vY=zeros(iT,1); vX = 2*rand(iT,1)-1;
[omega,alpha,beta,gamma,lambda,phi,psi] = sc_parameter(vTheta,iK,model);
vAlpha = ones(iT,1)./((1/alpha-1)*exp(-vX*phi)+1);
vBeta = ones(iT,1)./((1/beta-1)*exp(-vX*psi)+1);
vC = omega + vX*lambda; 
minAB = min(vAlpha+vBeta);
maxAB = max(vAlpha+vBeta);
iNu=5;
if all(vC>0) && all((vAlpha+vBeta+0.5*gamma)<1)
 ht = omega/(1-alpha-beta-gamma/2);
 vY(1) = sqrt(ht)*random('T',iNu)*sqrt((iNu-2)/iNu);
 for t=1:iT-1
     ht = vC(t) + (vAlpha(t) + gamma*(vY(t)<0))*(vY(t)^2) + vBeta(t)*ht;
     vY(t+1) = sqrt(ht)*random('T',iNu)*sqrt((iNu-2)/iNu);
 end
else
    print('Non-stationary');
end
