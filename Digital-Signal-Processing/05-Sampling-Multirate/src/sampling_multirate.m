% Digital Signal Processing - Lab 7
% Authors: Pouria Amiri
% Description: Signal Sampling, Nyquist Reconstruction, Upsampling, and Downsampling
%              in Time and Frequency Domains.

clear; clc; close all;

%% Experiment 7-1: Sampling of a Sinusoidal Signal
% Comparing continuous-time signal and various sampling periods (T)
figure('Name', 'Experiment 7-1: Sampling Effects', 'Position', [100, 100, 900, 600]);

f = 13; % Signal frequency (Hz)
T_vals = [0.02, 0.07, 0.333, 0.2]; % Sampling periods (s)

for idx = 1:length(T_vals)
    T = T_vals(idx);
    n = 0:T:1;
    xs = cos(2 * pi * f * n);
    
    subplot(2, 2, idx);
    stem(n, xs, 'filled');
    grid on;
    xlabel('Time (s)');
    ylabel('Amplitude');
    title(['Sampled Signal, T = ', num2str(T), ' s (f_s \approx ', num2str(round(1/T, 1)), ' Hz)']);
    axis([0 1 -1.2 1.2]);
end

%% Experiment 7-2: Sampling Rate vs. Signal Frequency (Nyquist & Reconstruction)
% Sampling rate fs = 10 Hz (Nyquist frequency = 5 Hz)
figure('Name', 'Experiment 7-2: Nyquist Reconstruction', 'Position', [150, 150, 800, 650]);

fs_rec = 10;          % Sampling frequency (Hz)
Ts_rec = 1 / fs_rec;  % Sampling period (s)
t_cont = 0:0.001:1;   % Fine time grid for reconstruction
n_samp = 0:Ts_rec:1;  % Discrete sampling instants
freqs = [2, 3, 5];    % Test frequencies: below and at Nyquist limit

for idx = 1:length(freqs)
    f_test = freqs(idx);
    x_n = cos(2 * pi * f_test * n_samp);
    
    % Ideal sinc reconstruction
    y_rec = zeros(size(t_cont));
    for k = 1:length(n_samp)
        y_rec = y_rec + x_n(k) * sinc((t_cont - n_samp(k)) / Ts_rec);
    end
    
    subplot(3, 1, idx);
    plot(t_cont, y_rec, 'LineWidth', 1.2); hold on;
    stem(n_samp, x_n, 'o');
    grid on;
    xlabel('Time (s)');
    ylabel('Amplitude');
    title(['Reconstructed Signal y_a(t) for f = ', num2str(f_test), ' Hz (f_s = 10 Hz)']);
    axis([0 1 -1.2 1.2]);
end

%% Experiment 7-4: Upsampling in Time and Frequency Domains
% Part A: Time-Domain Upsampling (L = 3 and L = 5)
figure('Name', 'Experiment 7-4a: Upsampling (Time Domain)', 'Position', [200, 100, 800, 600]);

n = 0:50;
x_up = sin(2 * pi * 0.12 * n);

subplot(3, 1, 1);
stem(n, x_up, 'filled'); grid on;
title('Input Sequence x[n]');
xlabel('Time index n'); ylabel('Amplitude');

L_time = [3, 5];
for idx = 1:length(L_time)
    L = L_time(idx);
    y_up = zeros(1, L * length(x_up));
    y_up(1:L:end) = x_up;
    
    subplot(3, 1, idx + 1);
    stem(n, y_up(1:length(x_up)), 'filled'); grid on;
    title(['Upsampled Output Sequence (L = ', num2str(L), ')']);
    xlabel('Time index n'); ylabel('Amplitude');
end

% Part B: Frequency-Domain Upsampling (L = 2, 3, 5)
figure('Name', 'Experiment 7-4b: Upsampling (Frequency Domain)', 'Position', [250, 100, 900, 650]);

% Generate a clean bandlimited input signal using an FIR filter
x_bl = fir2(100, [0 0.45 0.5 1], [0 1 0 0]);
[X_freq, w] = freqz(x_bl, 1, 512);

subplot(4, 1, 1);
plot(w/pi, abs(X_freq), 'LineWidth', 1.2); grid on;
title('Input Spectrum |X(e^{j\omega})|');
xlabel('\omega / \pi'); ylabel('Magnitude');

L_freq = [2, 3, 5];
for idx = 1:length(L_freq)
    L = L_freq(idx);
    y_bl = zeros(1, L * length(x_bl));
    y_bl(1:L:end) = x_bl;
    [Y_freq, w] = freqz(y_bl, 1, 512);
    
    subplot(4, 1, idx + 1);
    plot(w/pi, abs(Y_freq), 'LineWidth', 1.2); grid on;
    title(['Output Spectrum after Upsampling (L = ', num2str(L), ')']);
    xlabel('\omega / \pi'); ylabel('Magnitude');
end

%% Experiment 7-5: Downsampling in Time and Frequency Domains
% Part A: Time-Domain Downsampling (M = 3 and M = 5)
figure('Name', 'Experiment 7-5a: Downsampling (Time Domain)', 'Position', [300, 100, 800, 600]);

N_out = 50;
n_plot = 0:N_out-1;
m_full = 0:(N_out * 5 - 1);
x_down = sin(2 * pi * 0.042 * m_full);

subplot(3, 1, 1);
stem(n_plot, x_down(1:N_out), 'filled'); grid on;
title('Input Sequence x[n]');
xlabel('Time index n'); ylabel('Amplitude');

M_time = [3, 5];
for idx = 1:length(M_time)
    M = M_time(idx);
    y_down = x_down(1:M:end);
    
    subplot(3, 1, idx + 1);
    stem(n_plot, y_down(1:N_out), 'filled'); grid on;
    title(['Downsampled Output Sequence (M = ', num2str(M), ')']);
    xlabel('Time index n'); ylabel('Amplitude');
end

% Part B: Frequency-Domain Downsampling (M = 2, 3, 5)
figure('Name', 'Experiment 7-5b: Downsampling (Frequency Domain)', 'Position', [350, 100, 900, 650]);

subplot(4, 1, 1);
plot(w/pi, abs(X_freq), 'LineWidth', 1.2); grid on;
title('Input Spectrum |X(e^{j\omega})|');
xlabel('\omega / \pi'); ylabel('Magnitude');

M_freq = [2, 3, 5];
for idx = 1:length(M_freq)
    M = M_freq(idx);
    y_bl_down = x_bl(1:M:end);
    [Y_freq_down, w] = freqz(y_bl_down, 1, 512);
    
    subplot(4, 1, idx + 1);
    plot(w/pi, abs(Y_freq_down), 'LineWidth', 1.2); grid on;
    title(['Output Spectrum after Downsampling (M = ', num2str(M), ')']);
    xlabel('\omega / \pi'); ylabel('Magnitude');
end
