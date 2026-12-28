# Verilog Projects

A collection of four digital design and verification projects written in Verilog, complete with separated RTL design files, testbenches, simulation waveforms, and documentation.

## Projects

| # | Project | Design File | Testbench File | Description |
| :--- | :--- | :--- | :--- | :--- |
| 1 | [Synchronous FIFO](./01_sync_fifo/) | [`syncfifo.v`](./01_sync_fifo/syncfifo.v) | [`syncfifo_tb.v`](./01_sync_fifo/syncfifo_tb.v) | 16 × 4-bit synchronous FIFO with active-low async reset and `full`/`empty` flags |
| 2 | [Mealy 1011 Sequence Detector (Non-Overlapping)](./02_mealy_1011_non_overlapping/) | [`mealy_1011_non_ol.v`](./02_mealy_1011_non_overlapping/mealy_1011_non_ol.v) | [`mealy_1011_non_ol_tb.v`](./02_mealy_1011_non_overlapping/mealy_1011_non_ol_tb.v) | Non-overlapping Mealy FSM detecting serial pattern `1011` |
| 3 | [Moore 1101 Sequence Detector (Overlapping)](./03_moore_1101_overlapping/) | [`moore_1101_ol.v`](./03_moore_1101_overlapping/moore_1101_ol.v) | [`moore_1101_ol_tb.v`](./03_moore_1101_overlapping/moore_1101_ol_tb.v) | Moore FSM structured to detect serial pattern `1101` |
| 4 | [Parameterized Dual-Port RAM](./04_dual_port_ram/) | [`dp_ram.v`](./04_dual_port_ram/dp_ram.v) | [`dp_ram_tb.v`](./04_dual_port_ram/dp_ram_tb.v) | Parameterized synchronous dual-port RAM (default 16 × 8-bit) with simultaneous read/write |

## Repository Structure

```text
verilog_projects/
├── README.md
├── 01_sync_fifo/
│   ├── README.md
│   ├── syncfifo.v
│   ├── syncfifo_tb.v
│   └── images/
│       ├── waveform.png
│       ├── design_screenshot.png
│       └── tb_screenshot.png
├── 02_mealy_1011_non_overlapping/
│   ├── README.md
│   ├── mealy_1011_non_ol.v
│   ├── mealy_1011_non_ol_tb.v
│   └── images/
│       ├── waveform.png
│       ├── design_screenshot.png
│       └── tb_screenshot.png
├── 03_moore_1101_overlapping/
│   ├── README.md
│   ├── moore_1101_ol.v
│   ├── moore_1101_ol_tb.v
│   └── images/
│       ├── waveform.png
│       ├── design_screenshot.png
│       └── tb_screenshot.png
└── 04_dual_port_ram/
    ├── README.md
    ├── dp_ram.v
    ├── dp_ram_tb.v
    └── images/
        ├── waveform.png
        ├── design_screenshot.png
        └── tb_screenshot.png
```

## Simulation

Waveforms were captured in **Cadence Verdi (`nWave`)**. Each project can also be simulated using **Icarus Verilog**:

```bash
iverilog -o sim <design_file>.v <testbench_file>.v
vvp sim
```
