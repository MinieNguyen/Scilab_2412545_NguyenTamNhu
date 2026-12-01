clear; clc; clf;
w = linspace(0, 2*%pi, 1000);

// 1. Tin hieu x1(n)
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));

subplot(2, 2, 1);
plot(w, abs(X1));
title("Pho bien do |X1(w)|"); xlabel("w (rad)"); ylabel("|X1(w)|"); xgrid();

subplot(2, 2, 2);
plot(w, atan(imag(X1), real(X1)));
title("Pho pha (X1(w))"); xlabel("w (rad)"); ylabel("Rad"); xgrid();

// 2. Tin hieu x2(n)
X2 = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);

subplot(2, 2, 3);
plot(w, abs(X2));
title("Pho bien do |X2(w)|"); xlabel("w (rad)"); ylabel("|X2(w)|"); xgrid();

subplot(2, 2, 4);
plot(w, atan(imag(X2), real(X2)));
title("Pho pha (X2(w))"); xlabel("w (rad)"); ylabel("Rad"); xgrid();
