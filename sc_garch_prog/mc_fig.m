function mc_fig(mR)
iJ=7;
vX = mR(:,1);
subplot(iJ,2,1); histogram(vX,'Normalization','pdf');
%xlim([0.5 2]);
hold on;y= min(vX):0.001:max(vX); mu=mean(vX);sigma=sqrt(var(vX));
f = exp(-(y-mu).^2./(2*sigma^2))./(sigma*sqrt(2*pi));plot(y,f,'LineWidth',1.5);
title('(a) Histogram for \omega');
hold off;
subplot(iJ,2,2); h=qqplot(vX);%h
h(1).Marker = '.';
xlabel(' ');%xlabel('Normal Theretical Quantile');
ylabel(' ');title('(b) QQ Plot for \omega');

vX = mR(:,2);
subplot(iJ,2,3); histogram(vX,'Normalization','pdf');
%xlim([0.25 0.55]);
hold on;y= min(vX):0.001:max(vX); mu=mean(vX);sigma=sqrt(var(vX));
f = exp(-(y-mu).^2./(2*sigma^2))./(sigma*sqrt(2*pi));plot(y,f,'LineWidth',1.5);
title('(c) Histogram for \alpha');
hold off;
subplot(iJ,2,4); h=qqplot(vX);%h
h(1).Marker = '.';
xlabel(' ');%xlabel('Normal Theretical Quantile');
ylabel(' ');title('(d) QQ Plot for \alpha');

vX = mR(:,3);
subplot(iJ,2,5); histogram(vX,'Normalization','pdf');
%xlim([0.4 0.95]);
hold on;y= min(vX):0.001:max(vX); mu=mean(vX);sigma=sqrt(var(vX));
f = exp(-(y-mu).^2./(2*sigma^2))./(sigma*sqrt(2*pi));plot(y,f,'LineWidth',1.5);
title('(e) Histogram for \beta');
hold off;
subplot(iJ,2,6); h=qqplot(vX);%h
h(1).Marker = '.';
xlabel(' ');%xlabel('Normal Theretical Quantile');
ylabel(' ');title('(f) QQ Plot for \beta');

vX = mR(:,4);
subplot(iJ,2,7); histogram(vX,'Normalization','pdf');
%xlim([0.15 0.75]);
hold on;y= min(vX):0.001:max(vX); mu=mean(vX);sigma=sqrt(var(vX));
f = exp(-(y-mu).^2./(2*sigma^2))./(sigma*sqrt(2*pi));plot(y,f,'LineWidth',1.5);
title('(g) Histogram for \gamma');
hold off;
subplot(iJ,2,8); h=qqplot(vX);%h
h(1).Marker = '.';
xlabel(' ');%xlabel('Normal Theretical Quantile');
ylabel(' ');title('(h) QQ Plot for \gamma');

vX = mR(:,5);
subplot(iJ,2,9); histogram(vX,'Normalization','pdf');
%xlim([8 12]);
hold on;y= min(vX):0.001:max(vX); mu=mean(vX);sigma=sqrt(var(vX));
f = exp(-(y-mu).^2./(2*sigma^2))./(sigma*sqrt(2*pi));plot(y,f,'LineWidth',1.5);
title('(i) Histogram for \lambda');
hold off;
subplot(iJ,2,10); h=qqplot(vX);%h
h(1).Marker = '.';
xlabel(' ');%xlabel('Normal Theretical Quantile');
ylabel(' ');title('(j) QQ Plot for \lambda');

vX = mR(:,6);
subplot(iJ,2,11); histogram(vX,'Normalization','pdf');
%xlim([8 12]);
hold on;y= min(vX):0.001:max(vX); mu=mean(vX);sigma=sqrt(var(vX));
f = exp(-(y-mu).^2./(2*sigma^2))./(sigma*sqrt(2*pi));plot(y,f,'LineWidth',1.5);
title('(i) Histogram for \phi');
hold off;
subplot(iJ,2,12); h=qqplot(vX);%h
h(1).Marker = '.';
xlabel(' ');%xlabel('Normal Theretical Quantile');
ylabel(' ');title('(j) QQ Plot for \phi');

vX = mR(:,7);
subplot(iJ,2,13); histogram(vX,'Normalization','pdf');
%xlim([8 12]);
hold on;y= min(vX):0.001:max(vX); mu=mean(vX);sigma=sqrt(var(vX));
f = exp(-(y-mu).^2./(2*sigma^2))./(sigma*sqrt(2*pi));plot(y,f,'LineWidth',1.5);
title('(i) Histogram for \psi');
hold off;
subplot(iJ,2,14); h=qqplot(vX);%h
h(1).Marker = '.';
xlabel(' ');%xlabel('Normal Theretical Quantile');
ylabel(' ');title('(j) QQ Plot for \psi');
end
