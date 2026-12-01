clear; clc; clf;
w = linspace(0, 2*%pi, 1000);

H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));
Y = H .* X;

subplot(2, 1, 1);
plot(w, abs(Y));
title("Pho bien |Y(w)|");
xlabel("Tan so w (rad)"); ylabel("|Y(w)|");
xgrid();

subplot(2, 1, 2);
plot(w, atan(imag(Y), real(Y)));
title("Pho pha (Y(w))");
xlabel("Tan so w (rad)"); ylabel("Pha (rad)");
xgrid();
