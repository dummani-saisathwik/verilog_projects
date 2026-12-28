# Parameterized Dual-Port RAM

A parameterized synchronous Dual-Port RAM implemented and verified in Verilog with independent write and read ports (`DATA_WIDTH = 8`, `ADDR_WIDTH = 4` by default, giving 16 × 8-bit memory).

## Files

- **Design:** [`dp_ram.v`](./dp_ram.v) (module `dp_ram`)
- **Testbench:** [`dp_ram_tb.v`](./dp_ram_tb.v) (module `tb`)

## Design Specification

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

## Verification Plan & Test Cases

| TC # | Scenario | Stimulus | Expected Behavior | Status |
| :--- | :--- | :--- | :--- | :--- |
| TC1 | Synchronous reset | `rst = 1` for 1 clock cycle | All `mem[0:15]` locations and `rd_data` cleared to `8'h00` | Pass |
| TC2 | Sequential writes | Write `8'hA5` → addr `3`, `8'hB6` → addr `7` | Values latched into respective addresses on rising edge of `clk` | Pass |
| TC3 | Read-after-write | Read addr `3`, then addr `7` | `rd_data` outputs `8'hA5`, then `8'hB6` | Pass |
| TC4 | Simultaneous R/W (different addresses) | Write `8'hCC` → addr `5` while reading addr `3` | `rd_data` outputs `8'hA5` without corrupting addr `5` write | Pass |
| TC5 | Verify concurrent write | Read addr `5` | `rd_data` outputs `8'hCC` | Pass |

## Simulation Waveform

![Dual-Port RAM Waveform](./images/waveform.png)

> **Notes from Source Screenshot Review:**
> 1. **Lines 1–3 of [`dp_ram_tb.v`](./dp_ram_tb.v)** were cropped out at the top of the testbench screenshot; `module tb;`, `parameter DATA_WIDTH = 8;`, and `parameter ADDR_WIDTH = 4;` were reconstructed to match lines 4–10.
> 2. **Line 56 of the source screenshot** (`@(negedge clk)`) was missing a trailing semicolon; it has been added in [`dp_ram_tb.v`](./dp_ram_tb.v) so the testbench compiles cleanly.

## Next Verification Steps

- Add a **same-address read/write collision** test case (`wr_en = 1 && rd_en = 1 && wr_addr == rd_addr`) to verify read-old vs. write-through behavior.
- Test **boundary addresses** (`4'd0` and `4'd15`) and alternate `DATA_WIDTH`/`ADDR_WIDTH` parameter values.
- Implement a **SystemVerilog scoreboard** (shadow memory array) for automatic self-checking of every read transaction.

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
