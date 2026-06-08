clear
clc
load("mSP_SP500.mat","mEX");
mSP = mEX;  mSP(:,2) = (1e-4)*mSP(:,2);
mSP(:,4) = (1e-3)*mSP(:,4); mSP(:,5) = (1e-2)*mSP(:,5);
vY = mSP(:,1); vVP=mSP(:,2); %vATR = mSP(:,3); vTV = mSP(:,4); vGPRT = mSP(:,5);
mX = vVP;

iT=1000;
alpha=0.1; phi=0.1; vAlpha1 = ones(iT,1)./((1/alpha-1)*exp(-mX*phi)+1);
alpha=0.1; phi=0.2; vAlpha2 = ones(iT,1)./((1/alpha-1)*exp(-mX*phi)+1);
alpha=0.2; phi=0.1; vAlpha3 = ones(iT,1)./((1/alpha-1)*exp(-mX*phi)+1);
vT = (1:iT)';
plot(vT,vAlpha1,vT,vAlpha2,'--',vT,vAlpha3,':')
legend('\alpha=0.1, \phi=0.1','\alpha=0.1, \phi=0.2','\alpha=0.2, \phi=0.1',location='northwest')