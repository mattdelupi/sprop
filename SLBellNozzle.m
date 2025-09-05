clc; close all; clear

Nc = 50;
Nd = 50;
Nb = 100;

Acc_At = 2.5;
Ae_At = 16;
Dt = 256.5;
Dcc = Dt * sqrt(Acc_At);

Rt = Dt / 2;
Rcc = Dcc / 2;

thetamin = -135 / 180 * pi;
thetac = linspace(thetamin, -pi/2, Nc-1);
xc = 1.5 * Rt * cos(thetac);
yc = 1.5 * Rt * sin(thetac) + 2.5 * Rt;
dycdxc = (yc(2) - yc(1)) / (xc(2) - xc(1));
xcc = xc(1) + (Rcc - yc(1)) / dycdxc;
xc = [xcc, xc];
yc = [Rcc, yc];

thetai = 26.5 / 180 * pi;
thetad = linspace(-pi/2, thetai-pi/2, Nd);
xd = 0.382 * Rt * cos(thetad);
yd = 0.382 * Rt * sin(thetad) + 1.382 * Rt;

thetae = 11 / 180 * pi;
Nx = xd(end);
Ny = yd(end);
Ex = 0.8 / tand(15) * (sqrt(Ae_At) - 1) * Rt;
Ey = sqrt(Ae_At) * Rt;
m1 = tan(thetai);
m2 = tan(thetae);
C1 = Ny - m1 * Nx;
C2 = Ey - m2 * Ex;
Qx = (C2 - C1) / (m1 - m2);
Qy = (m1 * C2 - m2 * C1) / (m1- m2);
t = linspace(0, 1, Nb);
xb = Nx*(1-t).^2 + Ex*t.^2 + 2*Qx*(1-t).*t;
yb = Ny*(1-t).^2 + Ey*t.^2 + 2*Qy*(1-t).*t;

x = [xc, xd(2:end), xb(2:end)];
y = [yc, yd(2:end), yb(2:end)];

totlength = max([xc, xd, xb] - xc(1))
Vc = 0;
Vd = 0;
Vb = 0;
for i = 1 : length(xc)-1
    Vc = Vc + 0.5 * (yc(i) + yc(i+1))^2 * (xc(i+1) - xc(i)) * pi;
end
for i = 1 : length(xd)-1
    Vd = Vd + 0.5 * (yd(i) + yd(i+1))^2 * (xd(i+1) - xd(i)) * pi;
end
for i = 1 : length(xb)-1
    Vb = Vb + 0.5 * (yb(i) + yb(i+1))^2 * (xb(i+1) - xb(i)) * pi;
end
Vc = Vc * 1e-9
Vd = Vd + Vb;
Vd = Vd * 1e-9

plot(x, y, Color='k', LineWidth=1.25)
axis image
xlim([min(x)-0.1*totlength, max(x)+0.1*totlength])
ylim([0, 1.1*max(y)])
grid on
xlabel('{\it x} (mm)')
ylabel('{\it y} (mm)')
% exportgraphics(gca, 'SLBellNozzle.pdf', Resolution=600)

% Points = [x(:), y(:), zeros(length(x), 1)];
% Points = [Points; Points+[0, 1.5, 0]];
% writematrix(Points, 'SLBellNozzle.xlsx')

Points = [x(:), y(:), zeros(length(x), 1)];
writematrix(Points, 'SLBellNozzle.xlsx')