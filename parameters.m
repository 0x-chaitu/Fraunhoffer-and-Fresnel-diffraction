%% 1. Numerical grid parameters
N = 512; % N * N is grid size
L = 5e-3; % L * L  [m] is physical window size
dx = L / N; % spatial sampling interval
x = (-N/2: N/2 - 1) * dx; % coordinate vector
y = x;
[X,Y] = meshgrid(x,y); % 2D spatial grid


%% 2. Physical parameters 
lambda = 633e-9; % wavelength [m]
k = 2 * pi /lambda; % wavenumber [1/m]

%% 3. Aperature  parameters (single slit)
aperature.type = 'single_slit'; %'Aperature type'
aperature.width = 100e-6; % Slit width [m]
aperature.orientation = 'y'; % Slit along y variation in x

%% 4. Propogation distance
z_near = 0.05; % Near field [m]
z_far = 2.0; % Far Field [m]

z_list = linspace(z_near,z_far, 50);

%% 5. Propogation flags
use_fresnel = true; 
use_fraunhofer = false;

%% 6. Coherence and aberration flags
use_partial_coherence = false;
use_aberrations = false;