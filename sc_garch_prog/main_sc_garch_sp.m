clear
clc
% select a stock market index: 'SP500','JKSE','KLCI','PSEi','SET', 'STI'
SPdata ='SP500';
switch SPdata
    case 'SP500'
        load("mSP_SP500.mat","mEX");
    case 'JKSE'
        load("mSP_Indonesia.mat","mEX");
    case 'KLCI'
        load("mSP_Malaysia.mat","mEX");
    case 'PSEi'
        load("mSP_Philippines.mat","mEX");
    case 'SET'
        load("mSP_Thailand.mat","mEX");
    case 'STI'
        load("mSP_Singapore.mat","mEX");
end
mSP = mEX;  mSP(:,2) = (1e-4)*mSP(:,2);
mSP(:,4) = (1e-3)*mSP(:,4); mSP(:,5) = (1e-2)*mSP(:,5);
% sample period ?
'Samle period ????/??/?? - ????/??/??: return, range-based variance'
vY = mSP(:,1); vVP=mSP(:,2); vATR = mSP(:,3); vTV = mSP(:,4); vGPRT = mSP(:,5);
% vTV contains missing observations
%mX = [vVP vATR vGPRT];
mX = vVP;
iT=800;
format short

model1 = 'gjr';
model2 = 'gjr-x';
model3 = 'sc-garch-x';

[vTheta_hat1,aic1,~] = sc_estimation(vY(1:iT),model1,[],[]);
vSE1 = sc_SE(vTheta_hat1,vY,model1);
sc_out(vTheta_hat1,vSE1,model1)
aic1 

[vTheta_hat2,aic2,~] = sc_estimation(vY(1:iT),model2,mX(1:iT,:),[]);
vSE2 = sc_SE(vTheta_hat2,vY,model2,mX);
sc_out(vTheta_hat2,vSE2,model2,mX)
aic2 

[vTheta_hat3,aic3,~] = sc_estimation(vY(1:iT),model3,mX(1:iT,:),[]);
vSE3 = sc_SE(vTheta_hat3,vY,model3,mX);
sc_out(vTheta_hat3,vSE3,model3,mX)
aic3

[omega,alpha,beta,gamma,lambda,phi,psi] = sc_parameter(vTheta_hat3,size(mX(1:iT),2),model3);
vAlpha = ones(iT,1)./((1/alpha-1)*exp(-mX(1:iT)*phi)+1);
vBeta = ones(iT,1)./((1/beta-1)*exp(-mX(1:iT)*psi)+1);
'alpha_bar,beta_bar'
[[mean(vAlpha) mean(vBeta)];[min(vAlpha) min(vBeta)];[max(vAlpha) max(vBeta)]]


iF=200;
vH1 = zeros(iF,1); vH2 = zeros(iF,1); vH3 = zeros(iF,1);
for t=1:iF
    [~,~,hf] = sc_estimation(vY(t:iT+t-1),model1,[],[]); vH1(t)=hf;
    [~,~,hf] = sc_estimation(vY(t:iT+t-1),model2,mX(t:iT+t-1,:),[]); vH2(t)=hf;
    [~,~,hf] = sc_estimation(vY(t:iT+t-1),model3,mX(t:iT+t-1,:),[]); vH3(t)=hf;
end
se_pv = (vVP(iT+1:end)*ones(1,3)-[vH1 vH2 vH3]).^2;
mse_pv = mean(se_pv);
%mse_rsq = mean(((vY(iT+1:end).^2)*ones(1,3)-[vH1 vH2 vH3]).^2);
model = ["GJR";"GJR-X";"SC-GARCH-X"];
MSE = table;
MSE.Model = model;
MSE.mse_pv = mse_pv';
%MSE.mse_rsq = mse_rsq';
MSE
% Model Confidence Test GMVP
[includedR, pvalsR_mse, excluded] = mcs(se_pv,0.1,10000,12);
excl_select_model_mse = [excluded ;includedR];
MCS = [excl_select_model_mse pvalsR_mse];
MCS
