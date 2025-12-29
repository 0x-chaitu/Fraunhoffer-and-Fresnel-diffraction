function Uz = fresnel_propogation(U0, X, Y, lambda, z)

%FFT based Fresnel propogation of a scalar field 
% Inputs:
% U0          - input field at z = 0
% X, Y        - spatial coordinates grids [m]
% lambda      - wavelength [m]
% z           - propogation distance [m]
% 
% Output 
% Uz          - propogation field at a distnce


k = 2*pi/lambda;

%spatial sampling

dx = X(1,2) - X(1,1);
N = size(X,1);

% Quadratic phase input
quad_phase_in = exp(1i * k/(2*z).*(X.^2 + Y.^2));

U1 = U0 .*quad_phase_in;

%Fresnel propogation via FFT
U2 = fftshift(fft2(ifftshift(U1))) * dx^2;

% Quadratic phase input
quad_phase_out = exp(1i * k/(2*z).*(X.^2 + Y.^2));

Uz = (exp(1i * k * z) / (1i*lambda * z)).*quad_phase_out.*U2 ;

end
