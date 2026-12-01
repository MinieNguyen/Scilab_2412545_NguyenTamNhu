clear; clc; clf;

n = -5:5;
x = [0, 0, 1, 0, -1, 2, 3, 0, 0, 0, 0];


x_rev = x($:-1:1); // x(-n)
xe = 0.5 * (x + x_rev);
xo = 0.5 * (x - x_rev);

xe_shift = zeros(xe);
xe_shift(1:$-2) = xe(3:$); // xe(n + 2)

y = xe_shift - %i * xo;

// Kiem chung lai bang dinh nghia DTFT tai mot tan so bat ky w0 = 0.7 rad
w0 = 0.7;
Xw0 = sum(x .* exp(-%i * w0 * n));
Yw0_formula = imag(Xw0) + real(Xw0) * exp(%i * 2 * w0);
Yw0_from_y  = sum(y .* exp(-%i * w0 * n));
disp("Sai so kiem chung DTFT: " + string(abs(Yw0_formula - Yw0_from_y)));

// Ve phan thuc Re{y(n)} va phan ao Im{y(n)}
subplot(2, 1, 1);
plot2d3(n, real(y), style=2);
xtitle("Re{y(n)} = xe(n+2)", "n", "Re{y(n)}");
gca().children.children.thickness = 3;
plot(n, real(y), 'ro');
xgrid();

subplot(2, 1, 2);
plot2d3(n, imag(y), style=3);
xtitle("Im{y(n)} = -xo(n)", "n", "Im{y(n)}");
gca().children.children.thickness = 3;
plot(n, imag(y), 'ro');
xgrid();
