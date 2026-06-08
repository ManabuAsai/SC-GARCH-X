clear
clc
%
% SC-GARCH-X
% Monte Carlo Experiment
%
iT=400; iT=800;

%vX = 2*rand(iT,1);
%alpha=0.05; phi=0.2; vAlpha = ones(iT,1)./((1/alpha-1)*exp(-vX*phi)+1);
%beta=0.8; psi=0.1; vBeta = ones(iT,1)./((1/beta-1)*exp(-vX*psi)+1);
%[min(vAlpha+vBeta) max(vAlpha+vBeta)]

model = 'sc-garch-x';
omega = 0.1; lambda = 0.05;
alpha=0.05; phi=0.5;
beta=0.8; psi=0.5;
gamma = 0.1;
vTheta0 = [omega;alpha;beta;gamma;lambda;phi;psi];
iR=2000; mR = zeros(iR,7); mAB = zeros(iR,2);
for i=1:iR
    iI=i;
    [vY,vX,minAB,maxAB] = sc_dgp(iT,vTheta0,iI);
    [vTheta_hat,~,~] = sc_estimation(vY,model,vX,vTheta0);
    mR(i,:) = vTheta_hat';
    mAB(i,:) = [minAB maxAB];
end
format short
[mean(mR); sqrt(var(mR)); sqrt(mean((mR-ones(iR,1)*vTheta0').^2))]'
[mean(mAB); sqrt(var(mAB))]
save('mR_sc_mc','mR');