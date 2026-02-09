function sol = suspensionauto()

m1 = 290;           
b1 = 1000;         
m2 = 59;            
k1 = 16182;         
f = 0;              
k2 = 19000;        

z1 = @(t) 0.05 * sin(0.5*t);
z2 = @(t) 0.05 * sin(20*t);

fsistema1 = @(t, x) [ ...
    x(3); ...
    x(4); ...
    (f - b1*x(3) + b1*x(4) - k1*x(1) + k1*x(2)) / m1; ...
    (-f + b1*x(3) - b1*x(4) + k1*x(1) - (k1+k2)*x(2) + k2*z1(t)) / m2 ...
];

fsistema2 = @(t, x) [ ...
    x(3); ...
    x(4); ...
    (f - b1*x(3) + b1*x(4) - k1*x(1) + k1*x(2)) / m1; ...
    (-f + b1*x(3) - b1*x(4) + k1*x(1) - (k1+k2)*x(2) + k2*z2(t)) / m2 ...
];

x1_0 = 0;
x2_0 = 0;
x1dot_0 = 0;
x2dot_0 = 0;
X0 = [x1_0; x2_0; x1dot_0; x2dot_0];

tspan = [0 10];

opts = odeset('RelTol', 1e-6, 'AbsTol', 1e-8);

fprintf('z(t) = z1(t) = 0.05*sin(0.5*t)\n');
[t1, X1] = ode45(fsistema1, tspan, X0, opts);

fprintf('z(t) = z2(t) = 0.05*sin(20*t)\n');
[t2, X2] = ode45(fsistema2, tspan, X0, opts);

z1_vals = arrayfun(z1, t1);
z2_vals = arrayfun(z2, t2);

sol.t1 = t1;
sol.X1 = X1; 
sol.z1 = z1_vals;

sol.t2 = t2;
sol.X2 = X2;
sol.z2 = z2_vals;

figure('Name', 'z(t) = 0.05*sin(0.5*t)');

subplot(3,1,1);
plot(t1, X1(:,1), '-b', 'LineWidth', 1.5);
hold on;
plot(t1, z1_vals, '--k', 'LineWidth', 1);
xlabel('Tiempo (s)');
ylabel('Posicion (m)');
legend('x1 (automovil)', 'z(t) (camino)');
grid on;

subplot(3,1,2);
plot(t1, X1(:,2), '-r', 'LineWidth', 1.5);
hold on;
plot(t1, z1_vals, '--k', 'LineWidth', 1);
xlabel('Tiempo (s)');
ylabel('Posicion (m)');
legend('x_2 (rueda)', 'z(t) (camino)');
grid on;

subplot(3,1,3);
plot(t1, X1(:,3), '-b', 'LineWidth', 1.5);
hold on;
plot(t1, X1(:,4), '-r', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('Velocidad (m/s)');
legend('x1'' (velocidad automovil)', 'x2'' (velocidad rueda)');
grid on;

figure('Name', 'z(t) = 0.05*sin(20*t)');

subplot(3,1,1);
plot(t2, X2(:,1), '-b', 'LineWidth', 1.5);
hold on;
plot(t2, z2_vals, '--k', 'LineWidth', 1);
xlabel('Tiempo (s)');
ylabel('Posicion (m)');
legend('x1 (automovil)', 'z(t) (camino)');
grid on;

subplot(3,1,2);
plot(t2, X2(:,2), '-r', 'LineWidth', 1.5);
hold on;
plot(t2, z2_vals, '--k', 'LineWidth', 1);
xlabel('Tiempo (s)');
ylabel('Posicion (m)');
legend('x2 (rueda)', 'z(t) (camino)');
grid on;

subplot(3,1,3);
plot(t2, X2(:,3), '-b', 'LineWidth', 1.5);
hold on;
plot(t2, X2(:,4), '-r', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('Velocidad (m/s)');
legend('x1'' (velocidad automovil)', 'x2'' (velocidad rueda)');
grid on;

figure('Name', 'Comparacion z1(t) vs z2(t)');

subplot(2,1,1);
plot(t1, X1(:,1), '-b', 'LineWidth', 1.5);
hold on;
plot(t2, X2(:,1), '-r', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('x_1 (m)');
legend('z_1(t) = 0.05sin(0.5t)', 'z_2(t) = 0.05sin(20t)');
grid on;

subplot(2,1,2);
plot(t1, X1(:,2), '-b', 'LineWidth', 1.5);
hold on;
plot(t2, X2(:,2), '-r', 'LineWidth', 1.5);
xlabel('Tiempo (s)');
ylabel('x_2 (m)');
legend('z_1(t) = 0.05sin(0.5t)', 'z_2(t) = 0.05sin(20t)');
grid on;

fprintf('\nResultados');
fprintf('Caso 1: z(t) = z1(t)\n');
fprintf('  Amplitud maxima x1: %.6f m\n', max(abs(X1(:,1))));
fprintf('  Amplitud maxima x2: %.6f m\n', max(abs(X1(:,2))));

fprintf('\nCaso 2: z(t) = z2(t)\n');
fprintf('  Amplitud maxima x1: %.6f m\n', max(abs(X2(:,1))));
fprintf('  Amplitud maxima x2: %.6f m\n', max(abs(X2(:,2))));

end