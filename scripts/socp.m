% Define the range for r and theta
r = linspace(0, 5, 100);     % radial coordinate
theta = linspace(0, 2*pi, 100); % angular coordinate

% Create a grid of r and theta values
[R, Theta] = meshgrid(r, theta);

% Parametric equations of the cone
X = R .* cos(Theta);
Y = R .* sin(Theta);
Z = R; % since z = r

% Plot the surface without the grid lines
socpPlot = figure(1);
surf(X, Y, Z, 'EdgeColor', 'none')

% Label the axes using LaTeX formatting
xlabel('$x_2$', 'Interpreter', 'latex')
ylabel('$x_3$', 'Interpreter', 'latex')
zlabel('$x_1$', 'Interpreter', 'latex')

% Adjust the view
% axis equal
grid on
view(45, 20) % Adjust view angle

% Export the figure to png
saveas(socpPlot, '../figures/second_order_cone.png')

