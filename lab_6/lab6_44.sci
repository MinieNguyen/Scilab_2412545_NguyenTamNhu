clear; clc; clf;

// Ve x(n) tren 2 chu ky (n = -6..5)
n = -6:5;
x_period = [3, 2, 1, 0, 1, 2];
x = [x_period, x_period];

subplot(3, 1, 1);
plot2d3(n, x, style=3);
xtitle("x(n)", "n", "x(n)");
gca().children.children.thickness = 3;
plot(n, x, 'ro')
xgrid();

// Tinh he so DTFS ck bang ham fft()
N = 6;
k = 0:N-1;
ck = fft(x_period) / N;

// Ve pho bien do |ck|
subplot(3, 1, 2);
plot2d3(k, abs(ck), style=2);
xtitle("Pho bien do |ck|", "k", "|ck|");
gca().children.children.thickness = 3;
plot(k, abs(ck), 'ro');
xgrid();

// Ve pho pha(ck)
ck_clean = clean(ck);
subplot(3, 1, 3);
plot2d3(k, atan(imag(ck_clean), real(ck_clean)), style=5);
xtitle("Pho pha angle(ck)", "k", "Pha (rad)");
gca().children.children.thickness = 3;
plot(k, atan(imag(ck_clean), real(ck_clean)), 'ro');
xgrid();
