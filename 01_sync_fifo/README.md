# Synchronous FIFO (16 × 4-bit)

A 16-deep, 4-bit wide synchronous First-In-First-Out (FIFO) memory implemented in Verilog with active-low asynchronous reset, write/read enables, and `full`/`empty` status flags.

## Files

- **Design (Fixed):** [`syncfifo.v`](./syncfifo.v) (module `syncfifo`)
- **Design (Buggy / Problem):** [`syncfifo_error.v`](./syncfifo_error.v) (module `syncfifo`)
- **Testbench:** [`syncfifo_tb.v`](./syncfifo_tb.v) (module `fifo`)

## Design Overview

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

---

## Problem (Bug) & Fix

### The Problem: Reset Polarity Mismatch

In [`syncfifo_error.v`](./syncfifo_error.v), the `always` block sensitivity list uses an **active-low** reset (`negedge rst`), while the `if` statement checks for an **active-high** reset (`if (rst)`):

```verilog
always @(posedge clk or negedge rst) begin
    if (rst) begin   // BUG: active-high check with active-low sensitivity list
        wr_ptr <= 0;
        rd_ptr <= 0;
        dout   <= 0;
    end else begin
```

Because the testbench starts with `rst = 0` and then releases reset with `rst = 1` at `t = 12`:
- For `t = 0..12` (`rst = 0`): `if (rst)` is **false**, so `dout`, `empty`, and `full` remain **`X`** (unknown).
- For `t = 12..end` (`rst = 1`): `if (rst)` is **true**, holding the FIFO **permanently in reset**. No writes or reads ever occur (`dout` stays `0`, `empty` stays `1`, `full` stays `0`).

### Error Waveform (Before Fix)

![Buggy Synchronous FIFO Waveform](./images/error_waveform.png)

<details>
<summary>Error Source Screenshots</summary>

#### Buggy Design Screenshot
![Error Design Screenshot](./images/error_design_screenshot.png)

#### Testbench Screenshot
![Error Testbench Screenshot](./images/error_tb_screenshot.png)

</details>

### The Fix

Change line 8 from `if (rst)` to `if (!rst)` so the reset condition matches `negedge rst` (active-low asynchronous reset), as implemented in [`syncfifo.v`](./syncfifo.v):

```diff
 always @(posedge clk or negedge rst) begin
-    if (rst) begin
+    if (!rst) begin
         wr_ptr <= 0;
         rd_ptr <= 0;
         dout   <= 0;
```

---

## Testbench Behavior

1. Holds reset low initially, then releases `rst = 1` at `t = 12`.
2. Enables `wr_en = 1` and writes values `0` through `15` (`4'h0`–`4'hf`) into the FIFO.
3. Deasserts `wr_en`, asserts `rd_en = 1`, and reads out all 16 values in FIFO order.
4. Deasserts `rd_en` and finishes after `#50`.

## Simulation Waveform (After Fix)

![Synchronous FIFO Waveform](./images/waveform.png)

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
