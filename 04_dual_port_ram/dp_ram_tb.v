// Lines 1-3 were cropped in the source screenshot; reconstructed module header and parameters.
module tb;
    parameter DATA_WIDTH = 8;
    parameter ADDR_WIDTH = 4;

    reg clk, rst;
    reg wr_en, rd_en;
    reg [ADDR_WIDTH-1:0] wr_addr, rd_addr;
    reg [DATA_WIDTH-1:0] wr_data;
    wire [DATA_WIDTH-1:0] rd_data;

    dp_ram #(
        .DATA_WIDTH(DATA_WIDTH),
        .ADDR_WIDTH(ADDR_WIDTH)
    ) dut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .wr_addr(wr_addr),
        .wr_data(wr_data),
        .rd_en(rd_en),
        .rd_addr(rd_addr),
        .rd_data(rd_data)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $monitor("Time=%0t | rst=%b | wr_en=%b | wr_addr=%0d | wr_data=%h | rd_en=%b | rd_addr=%0d | rd_data=%h",
                 $time, rst, wr_en, wr_addr, wr_data, rd_en, rd_addr, rd_data);
    end

    initial begin
        rst = 0;
        wr_en = 0;
        wr_addr = 0;
        wr_data = 0;
        rd_en = 0;
        rd_addr = 0;
        @(negedge clk);
        rst = 1;
        @(negedge clk);
        rst = 0;
        @(negedge clk);
        wr_en = 1;
        wr_addr = 4'd3;
        wr_data = 8'hA5;
        @(negedge clk);
        wr_en = 0;
        wr_en = 1;
        wr_addr = 4'd7;
        wr_data = 8'hB6;
        @(negedge clk);
        wr_en = 0;
        rd_en = 1;
        rd_addr = 4'd3;
        @(negedge clk);
        rd_addr = 4'd7;
        @(negedge clk);
        wr_en = 1;
        wr_addr = 4'd5;
        wr_data = 8'hCC;
        rd_addr = 4'd3;
        @(negedge clk);
        wr_en = 0;
        rd_en = 0;
        rd_en = 1;
        rd_addr = 4'd5;
        @(negedge clk); // Added missing semicolon from source screenshot line 56
        rd_en = 0;
        @(negedge clk);
        $finish;
    end
endmodule
