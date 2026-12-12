# Digital Signal Processing - Sampling & Multirate Signal Processing

**Authors:** Pouria Amiri

This repository contains the MATLAB simulations, source code, and formal LaTeX technical report for Laboratory 7 of the Digital Signal Processing (DSP) course. The project investigates continuous-to-discrete sampling, Nyquist reconstruction limits, and multirate operations (upsampling and downsampling) across both time and frequency domains.

## Topics Covered
1. **Sinusoidal Sampling:** Analyzing the effect of varying sampling periods ($T = 0.02, 0.07, 0.2, 0.333\text{ s}$) on discrete-time signal representation.
2. **Nyquist Criterion & Reconstruction:** Evaluating ideal sinc interpolation for signals below and directly on the Nyquist boundary ($f_s = 10\text{ Hz}$, $f_{\text{Nyquist}} = 5\text{ Hz}$).
3. **Upsampling (Interpolation):** Implementing zero-insertion for factors $L = 2, 3, 5$ and observing spectral compression and imaging ($Y(e^{j\omega}) = X(e^{j\omega L})$) using bandlimited FIR-shaped inputs.
4. **Downsampling (Decimation):** Implementing sample decimation for factors $M = 2, 3, 5$ and demonstrating spectral expansion and aliasing distortion.

## Repository Structure
- `/src` : Contains the complete MATLAB simulation script (`sampling_multirate.m`).
- `/report` : Contains the LaTeX source code (`report.tex`) for the technical report.
- `/images` : High-resolution exports of the generated time-domain and frequency-domain plots.

## How to Run
1. Open MATLAB and navigate to the `/src` directory.
2. Execute `lab7_sampling_multirate.m` (or run section-by-section using `%%` cells).
3. The script will generate six figures illustrating sampling effects, Nyquist reconstruction, and multirate time/frequency responses.

## Tools & Technologies
- **MATLAB:** Numerical simulation, multirate processing, and spectral visualization.
- **LaTeX:** Academic technical report preparation.
