% A2: Filtering a multi-tone signal
% Student: Md Mohiuddin Mollah
% Student ID: <ID>

clear; close all; clc;

thisFile = mfilename('fullpath');
thisDir  = fileparts(thisFile);
cd(thisDir);

Fs = 10000;
T  = 0.2;
t  = 0:1/Fs:T-1/Fs;

Vin = 10*sin(2*pi*500*t) ...
    + 5*sin(2*pi*600*t) ...
    + 3*sin(2*pi*700*t) ...
    + 5*sin(2*pi*800*t);

N = length(Vin);
X = fft(Vin);
halfN  = floor(N/2);
f_half = (0:halfN-1) * (Fs/N);

mag_before = abs(X(1:halfN));

figure;
plot(f_half, mag_before, 'LineWidth', 1);
grid on;
xlabel('Frequency [Hz]');
ylabel('Magnitude');
title('A2: Spectrum BEFORE filtering');
xlim([0 1200]);
exportgraphics(gcf, 'A2_before.png', 'Resolution', 200);

y500     = lowpass(Vin, 550, Fs);
y800     = highpass(Vin, 750, Fs);
y600     = bandpass(Vin, [550 650], Fs);
y700_800 = highpass(Vin, 650, Fs);

figure;

subplot(2,2,1);
X1 = fft(y500);
plot(f_half, abs(X1(1:halfN)), 'LineWidth', 1);
grid on; xlim([0 1200]);
title('AFTER: LPF ~500 Hz');
xlabel('Frequency [Hz]'); ylabel('Magnitude');

subplot(2,2,2);
X2 = fft(y800);
plot(f_half, abs(X2(1:halfN)), 'LineWidth', 1);
grid on; xlim([0 1200]);
title('AFTER: HPF ~800 Hz');
xlabel('Frequency [Hz]'); ylabel('Magnitude');

subplot(2,2,3);
X3 = fft(y600);
plot(f_half, abs(X3(1:halfN)), 'LineWidth', 1);
grid on; xlim([0 1200]);
title('AFTER: BPF ~600 Hz');
xlabel('Frequency [Hz]'); ylabel('Magnitude');

subplot(2,2,4);
X4 = fft(y700_800);
plot(f_half, abs(X4(1:halfN)), 'LineWidth', 1);
grid on; xlim([0 1200]);
title('AFTER: HPF ~700 and ~800 Hz');
xlabel('Frequency [Hz]'); ylabel('Magnitude');

exportgraphics(gcf, 'A2_after.png', 'Resolution', 200);