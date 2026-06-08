function obj = sc_obj(vTheta,vY,mX,model)
iT = length(vY);
[vL,~] = sc_vLikelihood(vTheta,vY,mX,model);
ll=sum(vL);
obj = - ll/iT;