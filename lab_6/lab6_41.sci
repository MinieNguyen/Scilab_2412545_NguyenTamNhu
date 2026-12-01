clear; clc; clf;
A = 1;
tau = 1;

// Ve tin hieu xa(t) trong mien thoi gian [-tau, 2*tau]
t = linspace(-tau, 2*tau, 1000);
xa = A * abs(sin(%pi * t / tau));

subplot(2, 1, 1);
plot(t, xa, 'b-', 'LineWidth', 1.5);
title("xa(t) (A = 1, tau = 1)");
xlabel("Thoi gian t (s)"); ylabel("xa(t)");
xgrid();

// Ve Pho mat do cong suat Sxx(F) tai cac hai k = -5..5
k = -5:5;
Fk = k / tau;
ck = (2 * A) ./ (%pi * (1 - 4 * k.^2))
Sxx = ck.^2;

subplot(2, 1, 2);
plot2d3(Fk, Sxx);
plot(Fk, Sxx, 'ro');
title("Sxx(F)");
xlabel("Tan so F (Hz)"); ylabel("|ck|^2");
xgrid();

