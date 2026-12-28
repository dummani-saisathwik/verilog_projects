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

### State Transition Table (As Implemented)

| Current State | Encoding | `din = 0` → Next State | `din = 1` → Next State | Moore Output (`dout`) |
| :--- | :--- | :--- | :--- | :--- |
| `S0` (Reset) | `3'b000` | `S0` | `S1` | `0` |
| `S1` (`1`) | `3'b001` | `S0` | `S2` | `0` |
| `S2` (`11`) | `3'b010` | `S3` | `S2` | `0` |
| `S3` (`110`) | `3'b011` | `S0` | `S4` | `0` |
| `S4` (`1101`) | `3'b100` | `S0` | `S0` *(see finding #2)* | `1` |

## Verification Plan & Test Cases

| TC # | Scenario | Stimulus | Expected Behavior |
| :--- | :--- | :--- | :--- |
| TC1 | Asynchronous reset | `rst = 1` for `#10`, then `rst = 0` | `state = S0`, `dout = 0` |
| TC2 | Valid sequence | Serial input `1, 0, 1, 1, 0, 1, 1, 0, 1` | `dout = 1` upon entering `S4` after `1101` |
| TC3 | Overlapping check | Consecutive `1101` sequences sharing the trailing `1` | Requires `S4` → `S1` when `din = 1` *(flagged below)* |

## Simulation Waveform

![Moore 1101 Overlapping Waveform](./images/waveform.png)

## RTL Code Review & Debug Findings

The code in [`moore_1101_ol.v`](./moore_1101_ol.v) is transcribed faithfully from the provided screenshot. Code review identified two items between the implementation and a clean synthesizable overlapping Moore spec:

| # | Finding | Actual (in RTL) | Expected (for Overlapping Moore FSM) | Recommended Fix |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **Multiple drivers on `dout`** | `dout` is assigned in both `always @(posedge clk or posedge rst)` (lines 13 & 15) and `always @(*)` (lines 42–47) | Pure Moore output depends only on current `state` (single driver) | Remove `dout <= 1'b0;` from the sequential `always` block |
| 2 | **`S4` transition on `din = 1`** | `S4` transitions to `S0` on both `din == 1` and `din == 0` (non-overlapping behavior) | For overlapping `1101`, trailing `1` starts the next sequence (`S4` → `S1` on `din == 1`, `S0` on `din == 0`) | Update `S4` branch to `if (din) state <= S1; else state <= S0;` |

## Next Verification Steps

- Fix both findings in a separate revision and compare waveforms against the overlapping spec.
- Add **SVA** verifying that `dout == (state == S4)` at all times.
- Add **transition coverage** specifically targeting `S4 → S1` on `din == 1`.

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
