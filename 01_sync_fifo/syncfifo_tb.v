module fifo;
    reg clk = 0, rst = 0, wr_en = 0, rd_en = 0;
    reg [3:0] din = 0;
    wire [3:0] dout;
    wire full, empty;
    integer i;

    syncfifo dut (clk, rst, wr_en, rd_en, din, dout, full, empty);

    always #5 clk = ~clk;

    initial begin
        $monitor("t=%0t | wr_en=%b rd_en=%b din=%2d | dout=%2d | full=%b empty=%b",
                 $time, wr_en, rd_en, din, dout, full, empty);
        #12 rst = 1;
        wr_en = 1;
        for (i = 0; i < 16; i = i + 1) begin
            din = i;
            @(posedge clk); #1;
        end
        wr_en = 0;
        rd_en = 1;
        for (i = 0; i < 16; i = i + 1) begin
            @(posedge clk); #1;
        end
        rd_en = 0;
        #50 $finish;
    end
endmodule
