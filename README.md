
# Lab 12 — AD9467 ADC Interface Simulation


**Course:** EN.525.742 — System-on-a-Chip FPGA Design Laboratory  
**Student:** Evaristo Rangel  
**Development Environment:** AMD Vivado 2025.2  
**Target FPGA:** XC7Z020CLG400-1


## Project Overview

This project implements and simulates an AD9467 analog-to-digital converter interface using the instructor-provided `adc_lab` project as its starting point.

The design reconstructs 16-bit ADC samples from eight differential DDR data lanes and converts the ADC's offset-binary representation into signed two's-complement values.

The testbench also exercises the Clocking Wizard's dynamic phase-shifting interface to identify a reliable ADC sampling phase.

This lab is simulation-only and does not require FPGA board implementation.

## Implemented Modifications

### ADC Data Reconstruction

Updated `AD9467_INTERFACE.vhd` to:

- Reconstruct the 16-bit sample by interleaving rising-edge and falling-edge DDR data.
- Convert offset-binary samples into signed two's-complement representation by inverting the most significant bit.

### Dynamic Clock Phase Shifting

Updated `toplevel_tb.vhd` to:

- Generate phase-shift requests using `PSEN`.
- Increment the ADC sampling clock phase using `PSINCDEC`.
- Wait for `PSDONE` to complete each request.
- Track completed phase increments using `phase_shift_count`.
- Execute 448 phase increments to complete one full 360-degree rotation.

## Simulation Results

The design was verified using Vivado 2025.2 behavioral simulation.

- ADC sampling frequency: 125 MHz.
- Clock phase increment: approximately 17.857 ps.
- Full phase rotation: 448 increments.
- Nominal ideal sampling phase: 90 degrees, corresponding to 112 increments.
- Verified observation at the nominal ideal phase: 17,300 ns (phase_shift_count = 112).
- Full phase sweep completed by 51,000 ns.

At the valid sampling phase, the reconstructed signed ADC data follows the expected repeating sequence:

`0, 7070, 10000, 7070, 0, -7070, -10000, -7070`

## Project Files

- `src/AD9467_INTERFACE.vhd` — ADC interface and DDR sample reconstruction.
- `src/ad_9467_model.vhd` — Instructor-provided ADC behavioral model.
- `src/toplevel_tb.vhd` — Simulation testbench and dynamic phase-shift stimulus.
- `make_project.tcl` — Vivado project-generation script.
- `make_project.bat` — Windows project-generation script.
- `make_project.sh` — Linux project-generation script.

## Building and Simulating

1. Install AMD Vivado 2025.2 with the required Zynq-7000 device support.
2. Clone this repository.
3. Open a terminal in the repository directory.
4. Initialize the Vivado environment for your installation.
5. Run:

   `vivado -mode batch -source make_project.tcl`

6. Open the generated project:

   `vivado/adc_lab.xpr`

7. Launch behavioral simulation using `toplevel_tb` as the simulation top.
8. Run the simulation through at least 51,000 ns to observe the completed phase sweep.

Inspect `ADC_DATA`, `phase_shift_count`, `PSEN`, `PSDONE`, and the shifted and unshifted ADC clocks in the waveform viewer.

## Original Project

Based on the instructor-provided repository:

https://github.com/dougwen/adc_lab

The original project files were supplied by the instructor. The ADC data reconstruction, phase-shift stimulus, and associated documentation were completed for Lab 12.