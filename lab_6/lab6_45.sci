clear; clc; clf;

N = 8;
n = 0:N-1;
x = 2 + 2*cos(%pi*n/4) + cos(%pi*n/2) + 0.5*cos(3*%pi*n/4);

// Tinh he so DTFS ck va pho mat do cong suat |ck|^2
k = 0:N-1;
ck = clean(fft(x) / N);
PSD = abs(ck).^2;

// Ve pho mat do cong suat |ck|^2 theo chi so k
subplot(2, 1, 1);
plot2d3(k, PSD, style=2);
xtitle("Pho mat do cong suat |ck|^2 theo k", "k", "|ck|^2");
gca().children.children.thickness = 3;
plot(k, PSD, 'ro');
xgrid();

// Ve pho mat do cong suat |ck|^2 theo tan so goc w_k
wk = 2 * %pi * k / N;
subplot(2, 1, 2);
plot2d3(wk, PSD, style=3);
xtitle("Pho mat do cong suat |ck|^2 theo tan so w", "w (rad)", "|ck|^2");
gca().children.children.thickness = 3;
plot(wk, PSD, 'ro');
xgrid();
