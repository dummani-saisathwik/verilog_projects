# Parameterized Dual-Port RAM

A parameterized synchronous Dual-Port RAM implemented in Verilog with independent write and read ports (`DATA_WIDTH = 8`, `ADDR_WIDTH = 4` by default, giving 16 × 8-bit memory).

## Files

- **Design:** [`dp_ram.v`](./dp_ram.v) (module `dp_ram`)
- **Testbench:** [`dp_ram_tb.v`](./dp_ram_tb.v) (module `tb`)

## Design Overview

| Parameter | Default | Description |
| :--- | :--- | :--- |
| `DATA_WIDTH` | `8` | Width of each memory word in bits |
| `ADDR_WIDTH` | `4` | Width of address bus (`2^ADDR_WIDTH` depth) |

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | System clock (rising-edge triggered) |
| `rst` | Input | 1 | Active-high synchronous reset (clears memory and `rd_data`) |
| `wr_en` | Input | 1 | Write port enable |
| `wr_addr` | Input | `ADDR_WIDTH` | Write address |
| `wr_data` | Input | `DATA_WIDTH` | Data to write |
| `rd_en` | Input | 1 | Read port enable |
| `rd_addr` | Input | `ADDR_WIDTH` | Read address |
| `rd_data` | Output (`reg`) | `DATA_WIDTH` | Registered read data output |

## Testbench Behavior

1. Pulses active-high synchronous reset `rst = 1` for one clock cycle.
2. Writes `8'hA5` to address `4'd3`.
3. Writes `8'hB6` to address `4'd7`.
4. Reads back address `4'd3` (`8'hA5`) and address `4'd7` (`8'hB6`).
5. Performs simultaneous write (`8'hCC` to address `4'd5`) and read (address `4'd3` → `8'hA5`).
6. Reads back address `4'd5` (`8'hCC`) and finishes.

## Simulation Waveform

![Dual-Port RAM Waveform](./images/waveform.png)

> **Notes from Source Screenshot Review:**
> 1. **Lines 1–3 of [`dp_ram_tb.v`](./dp_ram_tb.v)** were cropped out at the top of the testbench screenshot; `module tb;`, `parameter DATA_WIDTH = 8;`, and `parameter ADDR_WIDTH = 4;` were reconstructed to match lines 4–10.
> 2. **Line 56 of the source screenshot** (`@(negedge clk)`) was missing a trailing semicolon; it has been added in [`dp_ram_tb.v`](./dp_ram_tb.v) so the testbench compiles cleanly.

## How to Run (Icarus Verilog)

```bash
iverilog -o dp_ram_sim dp_ram.v dp_ram_tb.v
vvp dp_ram_sim
```

<details>
<summary>Original Source Screenshots</summary>

### Design Screenshot
![Design Screenshot](./images/design_screenshot.png)

### Testbench Screenshot
![Testbench Screenshot](./images/tb_screenshot.png)

</details>
