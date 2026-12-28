# Mealy Sequence Detector (`1011`, Non-Overlapping)

A 4-state Mealy Finite State Machine (FSM) in Verilog that detects the serial input bit sequence `1011` in a non-overlapping manner.

## Files

- **Design:** [`mealy_1011_non_ol.v`](./mealy_1011_non_ol.v) (module `seq_det`)
- **Testbench:** [`mealy_1011_non_ol_tb.v`](./mealy_1011_non_ol_tb.v) (module `tb`)

## Design Specification

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | System clock (rising-edge triggered) |
| `rst` | Input | 1 | Active-high asynchronous reset |
| `din` | Input | 1 | Serial input bit |
| `dout` | Output (`reg`) | 1 | Asserted high (`1`) when sequence `1011` is detected |

### State Transition Table

| Current State | Encoding | `din = 0` → Next State / `dout` | `din = 1` → Next State / `dout` |
| :--- | :--- | :--- | :--- |
| `S0` (Reset) | `2'b00` | `S0` / `0` | `S1` / `0` |
| `S1` (`1`) | `2'b01` | `S2` / `0` | `S1` / `0` |
| `S2` (`10`) | `2'b10` | `S0` / `0` | `S3` / `0` |
| `S3` (`101`) | `2'b11` | `S2` / `0` | `S0` / `1` |

When in `S3` and `din == 1`, `dout` is driven to `1'b1` (registered) and the FSM returns to `S0` (non-overlapping).

## Verification Plan & Test Cases

| TC # | Scenario | Stimulus | Expected Behavior |
| :--- | :--- | :--- | :--- |
| TC1 | Asynchronous reset | `rst = 1` for `#10`, then `rst = 0` | `state = S0`, `dout = 0` |
| TC2 | First valid sequence | Serial input `1, 0, 1, 1` | `dout` pulses `1` for 1 clock cycle on the 4th bit; returns to `S0` |
| TC3 | Non-overlapping check | Trailing `1` followed by `0, 1, 1` (`1, 0, 1, 1, 1, 0, 1, 1, 0`) | Does not reuse the previous `1`; detects again only after a fresh `1011` |
| TC4 | Partial / broken prefix | `din = 0` after `10` or `101` | Drops back to `S0` (from `S2`) or `S2` (from `S3`) without asserting `dout` |

## Simulation Waveform

![Mealy 1011 Non-Overlapping Waveform](./images/waveform.png)

### Verification Finding

> In [`mealy_1011_non_ol.v`](./mealy_1011_non_ol.v) (line 15; line 11 in the source screenshot), `dout <= 1'b0;` is placed at the start of the `else` block, so each `1011` detection produces a **1-clock-cycle registered pulse**. The waveform screenshot above is reproduced directly from the provided document.

## Next Verification Steps

- Add a self-checking **reference model / scoreboard** using a 4-bit shift register or expected-output queue.
- Add **SVA** checking that `dout` never asserts without the preceding `1011` sequence.
- Measure **state and transition coverage** across all 8 `(state, din)` transitions.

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
