# Moore Sequence Detector (`1101`, Overlapping)

A Moore Finite State Machine (FSM) in Verilog structured to detect the serial input bit sequence `1101`.

## Files

- **Design:** [`moore_1101_ol.v`](./moore_1101_ol.v) (module `seq_det`)
- **Testbench:** [`moore_1101_ol_tb.v`](./moore_1101_ol_tb.v) (module `tb`)

## Design Overview

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | System clock (rising-edge triggered) |
| `rst` | Input | 1 | Active-high asynchronous reset |
| `din` | Input | 1 | Serial input bit |
| `dout` | Output (`reg`) | 1 | Asserted high (`1`) in state `S4` |

### States

| State | Encoding | Meaning |
| :--- | :--- | :--- |
| `S0` | `3'b000` | Initial / reset state |
| `S1` | `3'b001` | Matched `1` |
| `S2` | `3'b010` | Matched `11` |
| `S3` | `3'b011` | Matched `110` |
| `S4` | `3'b100` | Matched `1101` (`dout = 1`) |

## Testbench Behavior

- Generates a clock with period 10 (`always #5 clk = ~clk`).
- Applies reset `rst = 1` for `#10`, then releases `rst = 0`.
- Feeds the serial bit stream: `1, 0, 1, 1, 0, 1, 1, 0, 1`.

## Simulation Waveform

![Moore 1101 Overlapping Waveform](./images/waveform.png)

> **Notes from Source Screenshot Review:**
> The code in [`moore_1101_ol.v`](./moore_1101_ol.v) is transcribed faithfully from the provided screenshot, with two items worth noting for synthesis / future cleanup:
> 1. **Multiple drivers on `dout`:** `dout` is assigned both inside `always @(posedge clk or posedge rst)` (lines 13 and 15) and inside `always @(*)` (lines 42–47). For a pure Moore output, the sequential assignments to `dout` should be removed.
> 2. **Overlapping transition from `S4`:** Although the project is named `moore_1101_OL` (overlapping), state `S4` currently transitions to `S0` on both `din == 1` and `din == 0`. For overlapping `1101` detection, `S4` would normally transition to `S1` on `din == 1` and `S0` on `din == 0` (since the trailing `1` can start a new `1101`).

## How to Run (Icarus Verilog)

```bash
iverilog -o moore_sim moore_1101_ol.v moore_1101_ol_tb.v
vvp moore_sim
```

<details>
<summary>Original Source Screenshots</summary>

### Design Screenshot
![Design Screenshot](./images/design_screenshot.png)

### Testbench Screenshot
![Testbench Screenshot](./images/tb_screenshot.png)

</details>
