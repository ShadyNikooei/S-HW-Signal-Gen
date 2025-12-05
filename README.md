# AXI4-Stream Audio & LFSR Data Generator

## Overview

This repository hosts a hardware/software co-design project implemented
on the Zynq FPGA platform. The core functionality is a dual-mode data
generator that streams data using the standard AXI-Stream protocol. It
bridges MATLAB-based signal processing with Verilog-based hardware
acceleration, enabling the system to stream pre-recorded audio from
memory or generate pseudo-random noise in real-time.

## Key Features

-   **Hardware/Software Co-design:** Integration of MATLAB scripts for
    data preparation and Verilog for hardware logic.
-   **Dual Operation Modes:**
    -   **Audio Mode (`En = 1`):** Streams 32-bit fixed-point audio
        samples from Block RAM (BRAM). It transmits data in bursts
        defined by `FrameSize` with a mandatory 50-clock pause between
        bursts.
    -   **Noise Mode (`En = 0`):** Generates and streams continuous
        32-bit pseudo-random data using an internal LFSR.
-   **AXI-Stream Interface:** Fully compliant AXI M_AXIS interface
    implementing `tdata`, `tvalid`, and `tlast` signals.
-   **Memory Integration:** Uses a 64KB × 32-bit Block RAM for fast
    audio storage.
-   **Clock Management:** Includes a Clock Wizard (MMCM) to generate a
    stable 50MHz operational clock.

## Technical Architecture

### 1. Pre-processing (MATLAB)

The MATLAB script: - Records 5 seconds of audio using
`audioDeviceReader` - Converts samples to 32-bit fixed-point binary -
Exports a `BRAM_init.coe` file to initialize FPGA BRAM

### 2. Hardware Logic (Verilog)

The `data_generator` module operates based on control inputs: -
**Inputs:** `clk`, `reset`, `FrameSize`, `AXI_En`, `En`, `ready` -
**Outputs:** `M_AXIS_tdata`, `M_AXIS_tvalid`, `M_AXIS_tlast`

## Project Structure

``` text
/
├── src/
│   ├── data_generator.v        # Main logic (BRAM + LFSR)
│   ├── top_module.v            # Top-level wrapper with Clock Wizard
├── matlab/
│   ├── audio_record.m          # Script to record and process audio
│   └── BRAM_init.coe           # Example COE file for BRAM init
├── sim/
│   └── tb_data_generator.v     # Testbench
├── docs/
│   └── constraints.xdc         # Pin constraints for Zynq board
└── README.md
```

## Getting Started

### Prerequisites

-   Xilinx Vivado Design Suite (2020.1 or later)
-   MATLAB (for audio recording)
-   Zynq-7000 development board

### Usage Steps

1.  **Generate Data:**\
    Run the MATLAB script in `/matlab` to record audio and generate
    `BRAM_init.coe`.

2.  **Create Vivado Project:**\
    Open Vivado and start a new project for your Zynq board.

3.  **Add RTL Sources:**\
    Import all source files from `/src`.

4.  **Configure IP Cores:**

    -   Add **Block Memory Generator** and load the generated `.coe`
        file.
    -   Add **Clocking Wizard** to produce 50MHz and 100MHz clocks.

5.  **Simulate:**\
    Run the testbench in `/sim` to verify AXI-Stream handshake and data
    flow.

6.  **Synthesize & Implement:**\
    Generate the bitstream and program the FPGA.

## License

This project was developed for the Hardware/Software Co-design course at
Razi University.

## Contact

**Developer:** Shady Nikooei
