figure;
plot(real(eig_sim),imag(eig_sim),'rx','markersize',12);
hold on
theta=0:pi/1000:2*pi;
x=cos(theta);
y=sin(theta);
plot(x,y,'--')
% xlim([-1.2 1.2])
% ylim([-1.2 1.2])
axis equal