clear; clc; clf;

tau = 1;
Tp = 4; // Tp >= 2*tau
F = linspace(-4, 4, 1000);

// Tinh Xa(F)
Xa = zeros(F);
for idx = 1:length(F)
    if abs(F(idx)) < 1e-9 then
        Xa(idx) = tau;
    else
        Xa(idx) = tau*(sin(%pi*F(idx)*tau) / (%pi*F(idx)*tau))^2;
    end
end

// Tinh cac he so ck va tan so hai Fk = k/Tp
k = -16:16;
Fk = k / Tp;
ck = zeros(k);
for idx = 1:length(k)
    if k(idx) == 0 then
        ck(idx) = tau/Tp;
    else
        ck(idx) = (tau/Tp)*(sin(%pi*k(idx)*tau/Tp)/(%pi*k(idx)*tau/Tp))^2;
    end
end

subplot(2, 1, 1);
plot(F, abs(Xa), 'b-', 'LineWidth', 1.5);
plot(Fk, Tp * abs(ck), 'ro');
title("Pho bien do |Xa(F)| (xanh) va Tp * |ck| (do)");
xlabel("Tan so F (Hz)");
ylabel("Bien do"); 
xgrid();

subplot(2, 1, 2);
plot(F, atan(imag(Xa), real(Xa)), 'b-', 'LineWidth', 1.5);
title("Pho pha angle(Xa(F))");
xlabel("Tan so F (Hz)"); 
ylabel("Pha (rad)"); 
xgrid();
