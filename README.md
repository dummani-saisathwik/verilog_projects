# Verilog RTL Design & Functional Verification Projects

A portfolio of four digital hardware projects written in Verilog HDL, demonstrating the full entry-level **Silicon Verification workflow**: translating specifications into RTL and testbenches, predicting clock-edge and reset behavior, analyzing **Synopsys Verdi (`nWave`)** simulation evidence, isolating root-cause defects, and documenting findings clearly under Git version control.

## Projects

| # | Project | Design File | Testbench File | Description |
| :--- | :--- | :--- | :--- | :--- |
| 1 | [Synchronous FIFO](./01_sync_fifo/) | [`syncfifo.v`](./01_sync_fifo/syncfifo.v) ([buggy](./01_sync_fifo/syncfifo_error.v)) | [`syncfifo_tb.v`](./01_sync_fifo/syncfifo_tb.v) | 16 × 4-bit synchronous FIFO with active-low async reset, `full`/`empty` flags, and reset-polarity debug case study |
| 2 | [Mealy 1011 Sequence Detector (Non-Overlapping)](./02_mealy_1011_non_overlapping/) | [`mealy_1011_non_ol.v`](./02_mealy_1011_non_overlapping/mealy_1011_non_ol.v) | [`mealy_1011_non_ol_tb.v`](./02_mealy_1011_non_overlapping/mealy_1011_non_ol_tb.v) | 4-state non-overlapping Mealy FSM detecting serial pattern `1011` |
| 3 | [Moore 1101 Sequence Detector (Overlapping)](./03_moore_1101_overlapping/) | [`moore_1101_ol.v`](./03_moore_1101_overlapping/moore_1101_ol.v) | [`moore_1101_ol_tb.v`](./03_moore_1101_overlapping/moore_1101_ol_tb.v) | 5-state Moore FSM structured to detect serial pattern `1101`, with RTL code review findings |
| 4 | [Parameterized Dual-Port RAM](./04_dual_port_ram/) | [`dp_ram.v`](./04_dual_port_ram/dp_ram.v) | [`dp_ram_tb.v`](./04_dual_port_ram/dp_ram_tb.v) | Parameterized synchronous dual-port RAM (default 16 × 8-bit) with simultaneous read/write |

## Verification Skills Demonstrated

| Project | Key Verification Focus |
| :--- | :--- |
| **Synchronous FIFO** | Reset/clock-edge behavior analysis, `X`-propagation diagnosis, root-cause debug (buggy vs. fixed waveform evidence), pointer wrap-around & `full`/`empty` flag checks |
| **Mealy `1011` Detector** | State transition verification, non-overlapping behavior, registered pulse timing check |
| **Moore `1101` Detector** | RTL code review (identifying multiple drivers on `dout` and `S4` transition mismatch vs. overlapping spec) |
| **Dual-Port RAM** | Parameterized DUT instantiation, synchronous reset clearing, simultaneous read/write verification |

## Verification Roadmap (Next Steps)

- Convert directed Verilog testbenches to **SystemVerilog** with self-checking **scoreboards** (expected vs. actual comparison)
- Add **SystemVerilog Assertions (SVA)** for FIFO overflow/underflow, reset invariants, and FSM state legality
- Build **functional coverage** models (bins for `full`/`empty`, FSM transitions, boundary addresses, same-address R/W collision)
- Structure a reusable **UVM-style environment** (driver, monitor, sequencer, scoreboard)

## Repository Structure

```text
verilog_projects/
├── README.md
├── 01_sync_fifo/
│   ├── README.md
│   ├── syncfifo.v
│   ├── syncfifo_error.v
│   ├── syncfifo_tb.v
│   └── images/
├── 02_mealy_1011_non_overlapping/
│   ├── README.md
│   ├── mealy_1011_non_ol.v
│   ├── mealy_1011_non_ol_tb.v
│   └── images/
├── 03_moore_1101_overlapping/
│   ├── README.md
│   ├── moore_1101_ol.v
│   ├── moore_1101_ol_tb.v
│   └── images/
└── 04_dual_port_ram/
    ├── README.md
    ├── dp_ram.v
    ├── dp_ram_tb.v
    └── images/
```

## Simulation

Waveforms were captured in **Synopsys Verdi (`nWave`)**. Each project can also be simulated using **Icarus Verilog**:

```bash
iverilog -o sim <design_file>.v <testbench_file>.v
vvp sim
```
