function mOutput = sc_out(vTheta_hat,vSE,model,varargin)
model
if (isempty(varargin)>0)
    mX=0;
else
    mX = varargin{1};
end
[~,iK] = size(mX);
parameter = ["omega";"alpha";"beta";"gamma"];
vLambda="abc";vPhi="abc";vPsi="abc";
switch model
    case 'gjr-x'
        for i=1:iK
            vLambda = [vLambda;"lambda("+i+")"];
        end
        parameter = [parameter; vLambda(2:end)];
    case 'sc-garch-x'
        for i=1:iK
            vLambda = [vLambda;"lambda("+i+")"];
            vPhi = [vPhi;"phi("+i+")"];
            vPsi = [vPsi;"psi("+i+")"];
        end
        parameter = [parameter; vLambda(2:end); vPhi(2:end); vPsi(2:end)];
end

mOutput = table; mOutput.parameter = parameter; 
mOutput.estimate = vTheta_hat;
mOutput.StdError = vSE;
