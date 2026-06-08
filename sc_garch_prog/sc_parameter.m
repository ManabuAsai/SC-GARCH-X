function [omega,alpha,beta,gamma,lambda,phi,psi] = sc_parameter(vTheta,iK,model)
omega = vTheta(1);
alpha = vTheta(2);
beta = vTheta(3);
gamma = vTheta(4);
switch model
    case 'gjr'
        lambda = 0;phi=0;psi=0;
    case 'gjr-x'
        lambda = vTheta(4+1:4+iK); phi=zeros(iK,1);psi=zeros(iK,1);
    case 'sc-garch-x'
        lambda = vTheta(4+1:4+iK); phi=vTheta(4+iK+1:4+2*iK);
        psi=vTheta(4+2*iK+1:4+3*iK);
end

