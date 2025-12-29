clear; close all;

run parameters.m
U0 = single_slit(X, Y, aperature);

%Fresnel Propogation (near field)
Uz = fresnel_propogation(U0, X, Y, lambda, z_near);


figure
imagesc(x*1e3, y*1e3, abs(Uz).^2)
axis image
colormap hot
colorbar
xlabel('x [mm]')
ylabel('y [mm]')
title(['Fresnel Diffraction pattern'])

% Fraunhoffer Propogation (far field)
[Uf, fx, fy] = fraunhofer_propogation(U0, dx);

Ix = abs(Uf(round(end/2), :)).^2;
Iy = abs(Uf(:, round(end/2))).^2;

figure

imagesc(fx, fy, abs(Uf).^2)
axis image
colormap hot
colorbar
xlabel('x [1 / m]')
ylabel('y [1 / m]')
title(['Fraunhoffer diffraction pattern'])

figure

for zz = z_list
    Uz = fresnel_propogation(U0, X, Y, lambda, zz); % Update for each z in z_list
    imagesc(x*1e3, y*1e3, abs(Uz).^2)
    axis image
    colormap hot
    colorbar
    xlabel('x [mm]')
    ylabel('y [mm]')
    title(['Propogation distance z = ', num2str(zz,'%.2f'), 'm'])
    drawnow
end

