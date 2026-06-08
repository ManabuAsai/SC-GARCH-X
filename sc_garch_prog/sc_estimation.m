function [vTheta_hat,aic,hf] = sc_estimation(vY,model,varargin)
iT=length(vY);
if (isempty(varargin{1})>0)
    mX=zeros(iT,1);
else
    mX = varargin{1};
end
[~,iK] = size(mX);
if (isempty(varargin{2})>0)
vTheta =[var(vY); 0.01; 0.01; 0.01];
switch model
    case 'gjr-x'
        lambda = 0.01*ones(iK,1)./max(abs(mX))'; vTheta = [vTheta;lambda];
    case 'sc-garch-x'
        lambda = 0.01*ones(iK,1)./max(abs(mX))'; 
        phi = 0.01*ones(iK,1)./max(abs(mX))'; psi = 0.01*ones(iK,1)./max(abs(mX))';
        vTheta = [vTheta;lambda;phi;psi];
end
else
    vTheta = varargin{2};
end

% to show the iteration, replace 'off' with 'iter'
options = optimset('Display','off','Algorithm','sqp','MaxIter',10000,'MaxFunEvals',10000,'TolX',1e-07);
iC = 1e-06;
iP=length(vTheta);
lb = -Inf*ones(iP,1); lb(1:4)=iC*ones(4,1);
ub =  Inf*ones(iP,1); ub(2:4)=(1-iC)*ones(3,1);
[vTheta_hat,fval] = fmincon(@sc_obj,vTheta,[],[],[],[],lb,ub,[],options,vY,mX,model);
aic = AIC(-iT*fval,length(vTheta_hat));
[~,hf] = sc_vLikelihood(vTheta_hat,vY,mX,model);
