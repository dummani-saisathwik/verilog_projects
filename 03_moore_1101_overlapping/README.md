# Moore Sequence Detector (`1101`, Overlapping)

A 5-state Moore Finite State Machine (FSM) in Verilog structured to detect the serial input bit sequence `1101`.

## Files

- **Design:** [`moore_1101_ol.v`](./moore_1101_ol.v) (module `seq_det`)
- **Testbench:** [`moore_1101_ol_tb.v`](./moore_1101_ol_tb.v) (module `tb`)

## Design Specification

| Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | System clock (rising-edge triggered) |
| `rst` | Input | 1 | Active-high asynchronous reset |
| `din` | Input | 1 | Serial input bit |
| `dout` | Output (`reg`) | 1 | Asserted high (`1`) in state `S4` |

### State Transition Table

| Current State | Encoding | `din = 0` → Next State | `din = 1` → Next State | Moore Output (`dout`) |
| :--- | :--- | :--- | :--- | :--- |
| `S0` (Reset) | `3'b000` | `S0` | `S1` | `0` |
| `S1` (`1`) | `3'b001` | `S0` | `S2` | `0` |
| `S2` (`11`) | `3'b010` | `S3` | `S2` | `0` |
| `S3` (`110`) | `3'b011` | `S0` | `S4` | `0` |
| `S4` (`1101`) | `3'b100` | `S0` | `S2` | `1` |

## Verification Plan & Test Cases

| TC # | Scenario | Stimulus | Expected Behavior |
| :--- | :--- | :--- | :--- |
| TC1 | Asynchronous reset | `rst = 1` for `#10`, then `rst = 0` | `state = S0`, `dout = 0` |
| TC2 | Valid sequence | Serial input `1, 0, 1, 1, 0, 1, 1, 0, 1` | `dout = 1` upon entering `S4` after `1101` |
| TC3 | Overlapping check | Consecutive `1101` sharing the trailing `1` (e.g., `1101101`) | In `S4`, `din = 1` yields suffix `11` → transitions to `S2` (not `S1` or `S0`) |

## Simulation Waveform

![Moore 1101 Overlapping Waveform](./images/waveform.png)

## RTL Fixes Applied

| # | Issue | Fix Applied in [`moore_1101_ol.v`](./moore_1101_ol.v) |
| :--- | :--- | :--- |
| 1 | **Multiple drivers on `dout`** | Removed `dout <= 1'b0;` from the sequential `always @(posedge clk or posedge rst)` block so `dout` is purely driven by the combinational `always @(*)` Moore output block. |
| 2 | **Overlapping `S4` transition on `din = 1`** | Updated `S4` to transition to **`S2`** on `din == 1` (since the trailing `1101` + `1` ends in **`11`**, which is state `S2`) and `S0` on `din == 0`. |

## Next Verification Steps

- Re-run simulation and verify overlapping sequence `1101101` produces two `dout = 1` pulses.
- Add **SVA** verifying that `dout == (state == S4)` at all times.
- Add **transition coverage** specifically targeting `S4 → S2` on `din == 1`.

## How to Run (Icarus Verilog)

```bash
iverilog -o moore_sim moore_1101_ol.v moore_1101_ol_tb.v
vvp moore_sim
```
