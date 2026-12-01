clear; clc; clf;
w = linspace(0, 2*%pi, 1000);

H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));

subplot(2, 1, 1);
plot(w, abs(H));
title("Pho bien do |H(w)|");
xlabel("Tan so w (rad)"); ylabel("|H(w)|");
xgrid();

subplot(2, 1, 2);
plot(w, atan(imag(H), real(H)));
title("Pho pha (H(w))");
xlabel("Tan so w (rad)"); ylabel("Pha (rad)");
xgrid();
