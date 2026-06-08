function [vL,hf] = sc_vLikelihood(vTheta,vY,mX,model)
[iT,iK]=size(mX);
[omega,alpha,beta,gamma,lambda,phi,psi] = sc_parameter(vTheta,iK,model);
vAlpha = ones(iT,1)./((1/alpha-1)*exp(-mX*phi)+1);
vBeta = ones(iT,1)./((1/beta-1)*exp(-mX*psi)+1);
vC = omega + mX*lambda; 
vL=zeros(iT,1);
if all(vC>0) && all((vAlpha+vBeta+0.5*gamma)<1)
 ht = var(vY);
 for t=1:iT
     vL(t) = -0.5*log(2*pi) - 0.5*log(ht) - 0.5*(vY(t)^2)/ht;
     ht = vC(t) + (vAlpha(t) + gamma*(vY(t)<0))*(vY(t)^2) + vBeta(t)*ht;
 end
 hf=ht;
else
    vL(1) = -Inf; hf=-1;
end