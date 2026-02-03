% A1: Time domain and frequency components (FFT)
% Student: Md Mohiuddin Mollah
% Student ID: <ID>

clear; close all; clc;

thisFile = mfilename('fullpath');
thisDir  = fileparts(thisFile);
cd(thisDir);

Fs = 10000;
T  = 0.05;
t  = 0:1/Fs:T-1/Fs;

Vin = 10*sin(2*pi*500*t) ...
    + 5*sin(2*pi*600*t) ...
    + 3*sin(2*pi*700*t) ...
    + 5*sin(2*pi*800*t);

t_ms  = t * 1000;
index = (t_ms <= 10);

figure;
plot(t_ms(index), Vin(index), 'LineWidth', 1);
grid on;
xlabel('Time [ms]');
ylabel('Amplitude [mV]');
title('A1: Time Domain of V_{in}(t)');
exportgraphics(gcf, 'A1_time.png', 'Resolution', 200);

N = length(Vin);
X = fft(Vin);

halfN  = floor(N/2);
f_half = (0:halfN-1) * (Fs/N);
mag    = abs(X(1:halfN));

figure;
plot(f_half, mag, 'LineWidth', 1);
grid on;
xlabel('Frequency [Hz]');
ylabel('Magnitude');
title('A1: FFT Magnitude (Frequency Components)');
xlim([0 1200]);
exportgraphics(gcf, 'A1_spectrum.png', 'Resolution', 200);