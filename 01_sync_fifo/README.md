# Synchronous FIFO (16 × 4-bit)

A 16-deep, 4-bit wide synchronous First-In-First-Out (FIFO) memory implemented in Verilog with active-low asynchronous reset, write/read enables, and `full`/`empty` status flags.

## Files

- **Design:** [`syncfifo.v`](./syncfifo.v) (module `syncfifo`)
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

## Testbench Behavior

1. Holds reset low initially, then releases `rst = 1` at `t = 12`.
2. Enables `wr_en = 1` and writes values `0` through `15` (`4'h0`–`4'hf`) into the FIFO.
3. Deasserts `wr_en`, asserts `rd_en = 1`, and reads out all 16 values in FIFO order.
4. Deasserts `rd_en` and finishes after `#50`.

## Simulation Waveform

![Synchronous FIFO Waveform](./images/waveform.png)

## How to Run (Icarus Verilog)

```bash
iverilog -o syncfifo_sim syncfifo.v syncfifo_tb.v
vvp syncfifo_sim
```

<details>
<summary>Original Source Screenshots</summary>

### Design Screenshot
![Design Screenshot](./images/design_screenshot.png)

### Testbench Screenshot
![Testbench Screenshot](./images/tb_screenshot.png)

</details>
