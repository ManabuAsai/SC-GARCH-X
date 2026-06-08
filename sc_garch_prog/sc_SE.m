function vSE = sc_SE(vTheta,vY,model,varargin)
iT=length(vY);
if (isempty(varargin)>0)
    mX=zeros(iT,1);
else
    mX = varargin{1};
end
mI = -(1/iT)*sc_D2(vTheta,vY,mX,model);
mD1 = sc_D1(vTheta,vY,mX,model);
mJ = (1/iT)*(mD1'*mD1);
%mACov = (1/iT)*inv(mI)*mJ*inv(mI);
mACov = (1/iT)*(mI\mJ)/mI;
vSE=sqrt(diag(mACov));
