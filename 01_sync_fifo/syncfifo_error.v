// Buggy version demonstrating reset polarity mismatch:
// Sensitivity list uses active-low `negedge rst`, but the condition checks `if (rst)` (active-high).
module syncfifo (
    input clk,
    input rst,
    input wr_en,
    input rd_en,
    input [3:0] din,
    output reg [3:0] dout,
    output full,
    output empty
);
    reg [3:0] mem [0:15];
    reg [4:0] wr_ptr, rd_ptr;

    assign empty = (wr_ptr == rd_ptr);
    assign full  = (wr_ptr[3:0] == rd_ptr[3:0]) && (wr_ptr[4] != rd_ptr[4]);

    always @(posedge clk or negedge rst) begin
        if (rst) begin // BUG: should be `if (!rst)` to match `negedge rst`
            wr_ptr <= 0;
            rd_ptr <= 0;
            dout   <= 0;
        end else begin
            if (wr_en && !full) begin
                mem[wr_ptr[3:0]] <= din;
                wr_ptr <= wr_ptr + 1;
            end
            if (rd_en && !empty) begin
                dout <= mem[rd_ptr[3:0]];
                rd_ptr <= rd_ptr + 1;
            end
        end
    end
endmodule
