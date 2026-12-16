# CRC Code Simulator

<img src="crc-logo.png" alt="CRC Logo" width="320">

An interactive Python tool for simulating and visualizing **Cyclic Redundancy Check (CRC)** error detection using traditional long division. Includes a modern dark-themed GUI, an interactive CLI, and a standalone Windows executable.

![Python](https://img.shields.io/badge/Python-3.6%2B-blue)
![License](https://img.shields.io/badge/License-MIT-green)
![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20macOS%20%7C%20Linux-lightgrey)

## Features

- **Modern Dark UI**: Sleek Obsidian Dark & Crimson Red `tkinter` interface (`Segoe UI` & `Consolas`).
- **5 Interactive Tabs**:
  1. **CRC Overview** — Concise guide to CRC concepts, polynomials, and error detection.
  2. **Custom Data** — Enter binary data, inject bit errors at specific positions, and run simulations.
  3. **Random Data** — Generate random binary data with configurable length and bit errors.
  4. **Burst Error** — Simulate contiguous burst errors and test detection capability.
  5. **Polynomial Test** — Compare CRC-3, CRC-4, CRC-8, and CRC-16 side by side.
- **Step-by-Step Long Division**: Displays XOR steps, quotient, remainder, and validation status (`[VALID]` / `[ERROR_DETECTED]`) with a **Clear Results** button.
- **CLI & Standalone `.exe`**: Includes command-line demo scripts and a pre-built `CRC_Simulator.exe`.

## How CRC Works

1. **Append Zeros**: Append `k - 1` zeros to the original data (where `k` is the polynomial length).
2. **Modulo-2 Division**: Divide the extended data by the generator polynomial using binary XOR.
3. **Checksum**: The division remainder is the CRC checksum.
4. **Transmit**: Send `Original Data + CRC Checksum`.
5. **Verify**: The receiver divides the received frame by the same polynomial—a `0` remainder means valid data.

## Quick Start

### Windows (One-Click)
Double-click **`Run_CRC_Simulator.bat`** in the project root, or run **`CRC_CodeSimulator/CRC_Simulator.exe`**.

### From Source (Python 3.6+, no external dependencies)
```bash
git clone <repository-url>
cd "Cyclic Redundancy Check (CRC) Code Simulator/CRC_CodeSimulator"
python launch_gui.py
```

### Interactive CLI
```bash
python run_demo.py
```

## Project Structure

```text
├── Run_CRC_Simulator.bat          # One-click Windows GUI launcher
├── crc-logo.png                   # Project logo
└── CRC_CodeSimulator/
    ├── launch_gui.py              # GUI entry point
    ├── run_demo.py                # CLI demo entry point
    ├── CRC_Simulator.exe          # Standalone Windows executable
    └── src/
        ├── crc_simulator.py       # Core CRC algorithm & long-division logic
        ├── crc_gui.py             # Dark-themed Tkinter GUI
        └── interactive_crc.py     # Interactive CLI mode
```
