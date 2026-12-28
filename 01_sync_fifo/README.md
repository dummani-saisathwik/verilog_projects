# Synchronous FIFO (16 × 4-bit)

A 16-deep, 4-bit wide synchronous First-In-First-Out (FIFO) memory implemented and verified in Verilog with active-low asynchronous reset, write/read enables, and `full`/`empty` status flags.

## Files

- **Design (Fixed):** [`syncfifo.v`](./syncfifo.v) (module `syncfifo`)
- **Design (Buggy / Problem):** [`syncfifo_error.v`](./syncfifo_error.v) (module `syncfifo`)
- **Testbench:** [`syncfifo_tb.v`](./syncfifo_tb.v) (module `fifo`)

## Design Specification

| Parameter / Port | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `clk` | Input | 1 | System clock (rising-edge triggered) |
| `rst` | Input | 1 | Active-low asynchronous reset |
| `wr_en` | Input | 1 | Write enable |
| `rd_en` | Input | 1 | Read enable |
| `din` | Input | 4 | Data input |
| `dout` | Output (`reg`) | 4 | Data output |
| `full` | Output | 1 | High when all 16 locations are occupied |
| `empty` | Output | 1 | High when FIFO contains no unread data |

- Uses 5-bit wrap-around pointers (`wr_ptr`, `rd_ptr`) for a 16-entry memory (`mem[0:15]`).
- `empty` is asserted when `wr_ptr == rd_ptr`.
- `full` is asserted when lower 4 bits match and MSBs differ (`wr_ptr[3:0] == rd_ptr[3:0] && wr_ptr[4] != rd_ptr[4]`).

## Verification Plan & Test Cases

| TC # | Scenario | Stimulus | Expected Behavior | Status |
| :--- | :--- | :--- | :--- | :--- |
| TC1 | Asynchronous reset | `rst = 0` (`t = 0..12`), then `rst = 1` | `wr_ptr = 0`, `rd_ptr = 0`, `dout = 0`, `empty = 1`, `full = 0` | Pass (after fix) |
| TC2 | Write to full | `wr_en = 1`, write `0`..`15` (`4'h0`–`4'hf`) | All 16 entries stored in order; `full` asserts after 16th write; `empty = 0` | Pass (after fix) |
| TC3 | Read to empty | `wr_en = 0`, `rd_en = 1`, 16 clock edges | `dout` outputs `0`..`15` in FIFO order; `empty` asserts after 16th read; `full = 0` | Pass (after fix) |
| TC4 | Pointer wrap-around | Full write followed by full read | MSB toggles cleanly to distinguish `full` vs. `empty` | Pass (after fix) |

---

## Debug Case Study: Reset Polarity Mismatch

| Field | Details |
| :--- | :--- |
| **Observed Symptom** | `dout`, `empty`, and `full` are `X` for `t = 0..12`; after `rst = 1`, `dout` stays `0`, `empty` stays `1`, and `full` stays `0` for the entire simulation. |
| **Expected Behavior** | At `rst = 0` (`t = 0..12`), FIFO initializes to empty (`dout = 0`, `empty = 1`, `full = 0`). After `rst = 1`, writes and reads execute normally. |
| **Actual Behavior** | Reset condition was inverted relative to the sensitivity list, causing `X`-states during reset and holding the FIFO permanently in reset during normal operation. |
| **Root Cause** | [`syncfifo_error.v`](./syncfifo_error.v) uses an **active-low** edge trigger (`negedge rst`) with an **active-high** condition (`if (rst)`). |
| **Fix** | Change `if (rst)` to `if (!rst)` in [`syncfifo.v`](./syncfifo.v) line 8. |

```diff
 always @(posedge clk or negedge rst) begin
-    if (rst) begin
+    if (!rst) begin
         wr_ptr <= 0;
         rd_ptr <= 0;
         dout   <= 0;
```

### Error Waveform (Before Fix)

![Buggy Synchronous FIFO Waveform](./images/error_waveform.png)

<details>
<summary>Error Source Screenshots</summary>

#### Buggy Design Screenshot
![Error Design Screenshot](./images/error_design_screenshot.png)

#### Testbench Screenshot
![Error Testbench Screenshot](./images/error_tb_screenshot.png)

</details>

---

## Simulation Waveform (After Fix)

![Synchronous FIFO Waveform](./images/waveform.png)

## Next Verification Steps

- Add **overflow** (write when `full == 1`) and **underflow** (read when `empty == 1`) test cases.
- Add **simultaneous read/write** (`wr_en = 1 && rd_en = 1`) stress tests.
- Implement a **SystemVerilog scoreboard** (queue-based reference model) for automatic expected-vs-actual checking.
- Add **SVA properties** to assert `!(full && empty)` and pointer stability during overflow/underflow attempts.

## How to Run (Icarus Verilog)

```bash
# Run fixed design
iverilog -o syncfifo_sim syncfifo.v syncfifo_tb.v
vvp syncfifo_sim

# Reproduce the reset polarity bug
iverilog -o syncfifo_err_sim syncfifo_error.v syncfifo_tb.v
vvp syncfifo_err_sim
```

<details>
<summary>Original Fixed Source Screenshots</summary>

### Design Screenshot
![Design Screenshot](./images/design_screenshot.png)

### Testbench Screenshot
![Testbench Screenshot](./images/tb_screenshot.png)

</details>
