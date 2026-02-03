% A3: Basic modulation by multiplication
% Student: Md Mohiuddin Mollah
% Student ID: <ID>

clear; close all; clc;

thisFile = mfilename('fullpath');
thisDir  = fileparts(thisFile);
cd(thisDir);

Fs = 20000;
T  = 0.1;
t  = 0:1/Fs:T-1/Fs;

fm = 100;
fc = 2000;

m = sin(2*pi*fm*t);
c = cos(2*pi*fc*t);

s = m .* c;

N     = length(t);
halfN = floor(N/2);
f     = (0:halfN-1) * (Fs/N);

M = fft(m);
S = fft(s);

mag_m = abs(M(1:halfN));
mag_s = abs(S(1:halfN));

figure;
subplot(2,1,1);
plot(t*1000, m, 'LineWidth', 1);
grid on;
xlabel('Time [ms]'); ylabel('Amplitude');
title('Baseband m(t)');

subplot(2,1,2);
plot(f, mag_m, 'LineWidth', 1);
grid on;
xlabel('Frequency [Hz]'); ylabel('Magnitude');
xlim([0 1000]);
title('Spectrum of baseband');

exportgraphics(gcf, 'A3_baseband.png', 'Resolution', 200);

figure;
subplot(2,1,1);
idx = (t <= 0.005);
plot(t(idx)*1000, s(idx), 'LineWidth', 1);
grid on;
xlabel('Time [ms]'); ylabel('Amplitude');
title('Passband s(t) time domain (first 5 ms)');

subplot(2,1,2);
plot(f, mag_s, 'LineWidth', 1);
grid on;
xlabel('Frequency [Hz]'); ylabel('Magnitude');
xlim([0 5000]);
title('Spectrum of modulated signal');

exportgraphics(gcf, 'A3_passband.png', 'Resolution', 200);