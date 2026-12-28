module seq_det (
    input clk,
    input rst,
    input din,
    output reg dout
);
    reg [1:0] state;
    parameter S0 = 2'b00, S1 = 2'b01, S2 = 2'b10, S3 = 2'b11;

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
                        state <= S1;
                    else
                        state <= S2;
                S2: if (din)
                        state <= S3;
                    else
                        state <= S0;
                S3: if (din) begin
                        dout  <= 1'b1;
                        state <= S0;
                    end else begin
                        state <= S2;
                        dout  <= 1'b0;
                    end
                default: state <= S0;
            endcase
        end
    end
endmodule
