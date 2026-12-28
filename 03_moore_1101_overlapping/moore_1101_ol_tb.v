module tb;
    reg clk, rst, din;
    wire dout;

    seq_det dut (.clk(clk), .rst(rst), .din(din), .dout(dout));

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        din = 0;
        #10 rst = 0;
        #10 din = 1;
        #10 din = 0;
        #10 din = 1;
        #10 din = 1;
        #10 din = 0;
        #10 din = 1;
        #10 din = 1;
        #10 din = 0;
        #10 din = 1;
        #20 $finish;
    end

    initial begin
        $monitor("Time=%t | clk=%b | din=%b | dout=%b", $time, clk, din, dout);
    end
endmodule
