function [Uf, fx, fy] = fraunhofer_propogation(U0, dx)


N = size(U0,1);

fx = (-N/2 : N/2 -1) / (N*dx);
fy = fx;

Uf = fftshift(fft2(ifftshift(U0))) * dx^2;

end
