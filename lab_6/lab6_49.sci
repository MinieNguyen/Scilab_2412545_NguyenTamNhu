clear; clc; clf;

w = linspace(-%pi, %pi, 1000);

// --- Cau (a): x(n) = u(n) - u(n-6) ---
Xa = 1 + exp(-%i*w) + exp(-%i*2*w) + exp(-%i*3*w) + exp(-%i*4*w) + exp(-%i*5*w);
Xa_clean = clean(Xa);

subplot(3, 2, 1);
plot(w, abs(Xa_clean), 'b-', 'LineWidth', 1.5);
xtitle("Cau (a): Pho bien do |X(w)|", "w (rad)", "|X(w)|");
xgrid();

subplot(3, 2, 2);
plot(w, atan(imag(Xa_clean), real(Xa_clean)), 'r-', 'LineWidth', 1.5);
xtitle("Cau (a): Pho pha angle(X(w))", "w (rad)", "Pha (rad)");
xgrid();

// --- Cau (f): x(n) = 2 - 0.5*n cho n = -4..4 ---
nf = -4:4;
xf = 2 - 0.5 * nf;
Xf = zeros(w);
for i = 1:length(nf)
    Xf = Xf + xf(i) * exp(-%i * w * nf(i));
end
Xf_clean = clean(Xf);

subplot(3, 2, 3);
plot(w, abs(Xf_clean), 'b-', 'LineWidth', 1.5);
xtitle("Cau (f): Pho bien do |X(w)|", "w (rad)", "|X(w)|");
xgrid();

subplot(3, 2, 4);
plot(w, atan(imag(Xf_clean), real(Xf_clean)), 'r-', 'LineWidth', 1.5);
xtitle("Cau (f): Pho pha angle(X(w))", "w (rad)", "Pha (rad)");
xgrid();

// --- Cau (g): x(n) = {-2, -1, 0(n=0), 1, 2} ---
ng = -2:2;
xg = [-2, -1, 0, 1, 2];
Xg = zeros(w);
for i = 1:length(ng)
    Xg = Xg + xg(i) * exp(-%i * w * ng(i));
end
Xg_clean = clean(Xg);

subplot(3, 2, 5);
plot(w, abs(Xg_clean), 'b-', 'LineWidth', 1.5);
xtitle("Cau (g): Pho bien do |X(w)|", "w (rad)", "|X(w)|");
xgrid();

subplot(3, 2, 6);
plot(w, atan(imag(Xg_clean), real(Xg_clean)), 'r-', 'LineWidth', 1.5);
xtitle("Cau (g): Pho pha angle(X(w))", "w (rad)", "Pha (rad)");
xgrid();
