module seq_det (
    input clk,
    input rst,
    input din,
    output reg dout
);
    reg [2:0] state;
    parameter S0 = 3'b000, S1 = 3'b001, S2 = 3'b010, S3 = 3'b011, S4 = 3'b100;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= S0;
            dout  <= 1'b0;
        end else begin
            dout <= 1'b0;
            case (state)
                S0: if (din)
                        state <= S1;
                    else
                        state <= S0;
                S1: if (din)
                        state <= S2;
                    else
                        state <= S0;
                S2: if (din)
                        state <= S2;
                    else
                        state <= S3;
                S3: if (din)
                        state <= S4;
                    else
                        state <= S0;
                S4: if (din)
                        state <= S0;
                    else
                        state <= S0;
                default: state <= S0;
            endcase
        end
    end

    always @(*) begin
        if (state == S4)
            dout = 1'b1;
        else
            dout = 1'b0;
    end
endmodule
