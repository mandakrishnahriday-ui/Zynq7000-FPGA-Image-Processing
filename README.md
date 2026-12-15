# Hardware-Accelerated Gamma Correction on Xilinx Zynq-7000 SoC (ZedBoard)

A complete **MATLAB-to-FPGA-to-SoC** hardware acceleration pipeline implementing 8-bit grayscale gamma correction ($\gamma = 0.8$) on the **Xilinx Zynq-7000 SoC (`xc7z020clg484-1`, ZedBoard)** using **Vivado 2022.2**, **Vitis/SDK bare-metal C**, and **MATLAB** closed-loop verification.

---

## Table of Contents
- [Target Hardware & Toolchain](#target-hardware--toolchain)
- [Mathematical Formulation & Gamma Optimization](#mathematical-formulation--gamma-optimization)
- [RTL & Zynq-7000 SoC Architecture](#rtl--zynq-7000-soc-architecture)
- [Verification Loop & Results](#verification-loop--results)
- [Repository Structure](#repository-structure)
- [How to Run & Reproduce](#how-to-run--reproduce)
- [Hardware & Simulation Demo](#hardware--simulation-demo)

---

## Target Hardware & Toolchain
| Component | Specification |
|---|---|
| **Target SoC / Board** | Xilinx Zynq-7000 SoC (`xc7z020clg484-1`) — ZedBoard |
| **HDL / IP Design** | Verilog-2001, Vivado 2022.2 (RTL Synthesis, Implementation, IP Integrator) |
| **Embedded Software** | Bare-metal ARM Cortex-A9 C driver (`xil_io`, `xgpio`) |
| **Algorithm & Verification** | MATLAB (parameter sweep, `.mem`/`.coe` generation, bit-exact verification) |

---

## Mathematical Formulation & Gamma Optimization

Power-law gamma transformation maps an 8-bit input grayscale intensity $r \in [0, 255]$ to an enhanced intensity $s \in [0, 255]$:

$$s = 255 \cdot \left(\frac{r}{255}\right)^{\gamma}$$

Using [`matlab/gamma_correction_input.m`](matlab/gamma_correction_input.m), the input image (`data/TASK1.png`) is converted to a $256 \times 256$ grayscale frame and swept across $\gamma \in [0.5, 3.0]$ in increments of `0.1` to maximize image contrast (measured by pixel intensity standard deviation $\sigma$). The sweep selects **$\gamma = 0.8$** at peak contrast **$\sigma \approx 12.42$**, brightening shadow detail without clipping highlights.

<p align="center">
  <img src="docs/images/02_matlab_gamma_vs_contrast.png" width="48%" alt="Gamma vs Contrast Curve"/>
  <img src="docs/images/03_matlab_gamma_vs_mean_intensity.png" width="48%" alt="Gamma vs Mean Intensity Curve"/>
</p>

---

## RTL & Zynq-7000 SoC Architecture

### 1. Combinational Gamma LUT Core ([`rtl/gamma_correction1.v`](rtl/gamma_correction1.v))
- Single-cycle combinational 256-entry, 8-bit lookup table (`pixil_in[7:0]` → `pixil_out[7:0]`) precomputed for $\gamma = 0.8$.
- Synthesized by Vivado 2022.2 as an `RTL_ROM` primitive consuming **28 LUTs** and **0 DSPs**.

### 2. 4-Pixel-Parallel BRAM Accelerator IP ([`rtl/gamma_image_processor.v`](rtl/gamma_image_processor.v))
- Custom PL accelerator (`gamma_image_processor_v1_0`) instantiating **4 parallel `gamma_correction1` LUT engines** (`gamma0`–`gamma3`) to process an entire 32-bit word (4 packed 8-bit pixels) per read-modify-write cycle.
- Controlled by a 4-state synchronous FSM (`IDLE → READ → WRITE → DONE`):
  - **IDLE**: Waits for `start` assertion from PS GPIO; resets `word_count` and `bram_addr` to `0`.
  - **READ**: Reads a 32-bit word (`4` pixels) from Dual-Port BRAM Port B (`bram_en = 1`, `bram_we = 4'b0000`).
  - **WRITE**: Writes the 4 gamma-corrected pixels back to BRAM (`bram_we = 4'b1111`) and sweeps across all **16,384 words** (`65,536` pixels / `64 KB`) via word-addressed `bram_addr` (`0` to `16383`).
  - **DONE**: Asserts `done = 1` for PS polling and returns to `IDLE`.

### 3. Zynq-7000 IP Integrator System (`gamma_image_bd_1`) & Bare-Metal Driver ([`sw/main.c`](sw/main.c))
The Zynq-7000 SoC block design integrates:
- **`processing_system7_0`** (ZYNQ7 PS — ARM Cortex-A9)
- **`axi_smc`** (AXI SmartConnect)
- **`axi_gpio_0`** (Channel 1 output triggers `start`; Channel 2 input polls `done`)
- **`axi_bram_ctrl_0`** & **`blk_mem_gen_0`** (True Dual-Port BRAM: Port A accessed by PS over AXI; Port B driven directly by PL `gamma_image_processor_0`)
- **`rst_ps7_0_50M`** & **`util_vector_logic_0`** (System reset synchronization and polarity inversion)

<p align="center">
  <img src="docs/images/13_vivado_zynq_block_design.png" width="90%" alt="Vivado Zynq-7000 Block Design"/>
</p>

The bare-metal C application ([`sw/main.c`](sw/main.c)) packs 65,536 8-bit pixels into 16,384 32-bit words over `Xil_Out32` into Shared BRAM (Port A), pulses `start` via AXI GPIO Channel 1, polls `done` on Channel 2, and reads back processed words via `Xil_In32`.

### 4. Standalone ZedBoard Hardware Wrapper ([`rtl/gamma_fpga_top.v`](rtl/gamma_fpga_top.v) & [`constraints/zedboard_gamma.xdc`](constraints/zedboard_gamma.xdc))
Maps ZedBoard user slide switches `SW[7:0]` (Bank 35, `LVCMOS18`) directly to `LED[7:0]` (Bank 33, `LVCMOS33`) through `gamma_correction1` for standalone board-level functional check.
- **Vivado 2022.2 Implementation**: `write_bitstream Complete!`, **28 LUTs**, **0 failed routes**.

<p align="center">
  <img src="docs/images/08_vivado_rtl_schematic_and_runs.png" width="48%" alt="Vivado Elaborated RTL_ROM Schematic and Design Runs"/>
  <img src="docs/images/09_vivado_synthesized_device_view.png" width="48%" alt="Vivado Synthesized Device View"/>
</p>

---

## Verification Loop & Results

### 1. MATLAB Input Preprocessing & Histogram Analysis
[`matlab/gamma_correction_input.m`](matlab/gamma_correction_input.m) exports the $256 \times 256$ test frame as 65,536 8-bit hexadecimal entries into `input_pixels.mem` and `input_pixels.coe`.

<p align="center">
  <img src="docs/images/01_matlab_input_grayscale.png" width="32%" alt="256x256 Grayscale Input"/>
  <img src="docs/images/04_matlab_enhanced_gamma_08.png" width="32%" alt="Enhanced Gamma = 0.8"/>
  <img src="docs/images/05_matlab_original_vs_enhanced.png" width="32%" alt="Original vs Enhanced"/>
</p>
<p align="center">
  <img src="docs/images/06_matlab_histogram_original.png" width="48%" alt="Histogram of Original Image"/>
  <img src="docs/images/07_matlab_histogram_enhanced.png" width="48%" alt="Histogram of Enhanced Image"/>
</p>

### 2. Vivado Behavioral Simulation ([`tb/gamma_correction1a_tb.v`](tb/gamma_correction1a_tb.v))
The file-I/O behavioral testbench reads 65,536 hex pixels from `input_pixels.mem` at 10 ns per pixel (`655,360 ns` total simulation time) and writes hardware outputs to `gamma_output.mem`.

<p align="center">
  <img src="docs/images/10_vivado_behavioral_simulation_waveform.png" width="90%" alt="Vivado Behavioral Simulation Waveform"/>
</p>

### 3. Hardware vs. Software Equivalence ([`matlab/reconstruct_and_verify.m`](matlab/reconstruct_and_verify.m))
[`matlab/reconstruct_and_verify.m`](matlab/reconstruct_and_verify.m) reshapes `gamma_output.mem` back into a $256 \times 256$ grayscale image and compares it pixel-by-pixel against the MATLAB floating-point $\gamma = 0.8$ reference, producing an **all-black difference image** confirming zero discrepancy between MATLAB and the Verilog LUT output.

<p align="center">
  <img src="docs/images/11_verification_matlab_vs_verilog.png" width="54%" alt="Input vs MATLAB vs Verilog Comparison"/>
  <img src="docs/images/12_verification_difference_map.png" width="42%" alt="MATLAB vs Verilog Absolute Difference Map"/>
</p>

---

## Repository Structure

```text
├── constraints/
│   └── zedboard_gamma.xdc         # ZedBoard SW[7:0] (1.8V) & LED[7:0] (3.3V) XDC pinout
├── data/
│   └── TASK1.png                  # Source landscape test image
├── docs/
│   └── images/                    # MATLAB plots, Vivado schematics, waveforms & verification captures
├── matlab/
│   ├── gamma_correction_input.m   # Gamma sweep (0.5–3.0), contrast optimization & .mem/.coe export
│   ├── reconstruct_and_verify.m   # Reconstructs gamma_output.mem & computes pixel-by-pixel error vs MATLAB
│   └── reconstruct_output.m       # Standalone Vivado gamma_output.mem image viewer/exporter
├── rtl/
│   ├── gamma_correction1.v        # Combinational 256-entry 8-bit LUT (gamma = 0.8)
│   ├── gamma_image_processor.v    # 4-pixel-parallel BRAM Port B accelerator IP with 4-state FSM
│   └── gamma_fpga_top.v           # Standalone ZedBoard switch-to-LED hardware verification wrapper
├── scripts/
│   └── README.md                  # Vivado write_bd_tcl export instructions for gamma_image_bd_1.tcl
├── sw/
│   └── main.c                     # Zynq-7000 ARM Cortex-A9 bare-metal BRAM & AXI GPIO driver
├── tb/
│   └── gamma_correction1a_tb.v    # 65,536-pixel file-I/O Verilog behavioral testbench
├── .gitignore
└── README.md
```

---

## How to Run & Reproduce

1. **Generate Test Vectors (MATLAB)**:
   - Update the input/output paths in [`matlab/gamma_correction_input.m`](matlab/gamma_correction_input.m) to point to `data/TASK1.png` and run it in MATLAB to produce `input_pixels.mem` and `input_pixels.coe`.
2. **Run Behavioral Simulation (Vivado 2022.2)**:
   - Add [`rtl/gamma_correction1.v`](rtl/gamma_correction1.v), [`tb/gamma_correction1a_tb.v`](tb/gamma_correction1a_tb.v), and `input_pixels.mem` to your Vivado simulation sources (`sim_1`).
   - Run behavioral simulation for `655,360 ns` (`700 us` suffices) to generate `gamma_output.mem`.
3. **Verify Output in MATLAB**:
   - Place `input_pixels.mem` and `gamma_output.mem` in the working directory and run [`matlab/reconstruct_and_verify.m`](matlab/reconstruct_and_verify.m) to inspect side-by-side images, MSE, max pixel difference, and the difference map.
4. **Build Standalone Wrapper or Zynq SoC System (Vivado & Vitis)**:
   - **Standalone ZedBoard Test**: Synthesize [`rtl/gamma_fpga_top.v`](rtl/gamma_fpga_top.v) + [`rtl/gamma_correction1.v`](rtl/gamma_correction1.v) with [`constraints/zedboard_gamma.xdc`](constraints/zedboard_gamma.xdc).
   - **Zynq-7000 SoC Accelerator**: Instantiate [`rtl/gamma_image_processor.v`](rtl/gamma_image_processor.v) in Vivado IP Integrator wired to Dual-Port BRAM Port B (`blk_mem_gen_0`) and `axi_gpio_0`, export the `.xsa` hardware platform, and build [`sw/main.c`](sw/main.c) in Vitis.

---

## Hardware & Simulation Demo

> **Demo Video Placeholder**: Upload your Vivado simulation & ZedBoard hardware demonstration video here (e.g., drag-and-drop the `.mp4` directly into the GitHub README editor to embed the GitHub-hosted video link, as binary `.mp4`/`.mov` files are excluded by `.gitignore`).
