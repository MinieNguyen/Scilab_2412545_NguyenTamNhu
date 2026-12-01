clear; clc; clf;

A = 1;
a = 2;
F = linspace(-5, 5, 1000);

// Cau (a)
Xa = A ./ (a + %i * 2 * %pi * F);

subplot(2, 2, 1);
plot(F, abs(Xa));
title("Pho bien do |Xa(F)|"); 
xlabel("Tan so F (Hz)"); 
ylabel("|Xa(F)|"); xgrid();

subplot(2, 2, 2);
plot(F, atan(imag(Xa), real(Xa)));
title("Pho pha(Xa(F))"); 
xlabel("Tan so F (Hz)");
ylabel("Pha (rad)"); xgrid();

// Cau (b)
Xb = (2 * a * A) ./ (a^2 + (2 * %pi * F).^2);

subplot(2, 2, 3);
plot(F, abs(Xb));
title("Pho bien do |Xb(F)|");
xlabel("Tan so F (Hz)"); 
ylabel("|Xb(F)|"); xgrid();

subplot(2, 2, 4);
plot(F, atan(imag(Xb), real(Xb)));
title("Pho pha(Xb(F))"); 
xlabel("Tan so F (Hz)"); 
ylabel("Pha (rad)"); xgrid();
