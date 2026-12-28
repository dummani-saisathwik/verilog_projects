# Mealy Sequence Detector (`1011`, Non-Overlapping)

A Mealy Finite State Machine (FSM) in Verilog that detects the serial input bit sequence `1011` in a non-overlapping manner.

## Files

- **Design:** [`mealy_1011_non_ol.v`](./mealy_1011_non_ol.v) (module `seq_det`)
- **Testbench:** [`mealy_1011_non_ol_tb.v`](./mealy_1011_non_ol_tb.v) (module `tb`)

## Design Overview

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | System clock (rising-edge triggered) |
| `rst` | Input | 1 | Active-high asynchronous reset |
| `din` | Input | 1 | Serial input bit |
| `dout` | Output (`reg`) | 1 | Asserted high (`1`) when sequence `1011` is detected |

### States

| State | Encoding | Meaning |
| :--- | :--- | :--- |
| `S0` | `2'b00` | Initial / reset state |
| `S1` | `2'b01` | Matched `1` |
| `S2` | `2'b10` | Matched `10` |
| `S3` | `2'b11` | Matched `101` |

When in `S3` and `din == 1`, `dout` is driven to `1'b1` (registered) and the FSM transitions back to `S0` (non-overlapping).

## Testbench Behavior

- Generates a clock with period 10 (`always #5 clk = ~clk`).
- Applies reset `rst = 1` for `#10`, then releases `rst = 0`.
- Feeds the serial bit stream: `1, 0, 1, 1, 1, 0, 1, 1, 0`.

## Simulation Waveform

![Mealy 1011 Non-Overlapping Waveform](./images/waveform.png)

> **Note:** In the extracted design ([`mealy_1011_non_ol.v`](./mealy_1011_non_ol.v), line 15; line 11 in the source screenshot), `dout <= 1'b0;` is placed at the start of the `else` block so `dout` pulses high for one clock cycle per detection. The waveform screenshot above is reproduced directly from the provided document.

## How to Run (Icarus Verilog)

```bash
iverilog -o mealy_sim mealy_1011_non_ol.v mealy_1011_non_ol_tb.v
vvp mealy_sim
```

<details>
<summary>Original Source Screenshots</summary>

### Design Screenshot
![Design Screenshot](./images/design_screenshot.png)

### Testbench Screenshot
![Testbench Screenshot](./images/tb_screenshot.png)

</details>
