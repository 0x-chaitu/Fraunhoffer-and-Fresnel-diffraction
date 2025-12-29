% Create single slit aperature transmission function

function A = single_slit(X , Y, aperature)

A = zeros(size(X)); % Inital aperatur opaque screen

switch aperature.orientation
    case 'y'
        A(abs(X) <= aperature.width/2) = 1;
    case 'x'
        A(abs(Y) <= aperature.width/2) = 1;
    otherwise
        error(['Invalid orientation specified for the aperture. ' ...
            'Use "x"  or "y"']);

end
end