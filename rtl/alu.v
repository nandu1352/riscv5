```verilog
module alu(
    input wire [31:0] a,
    input wire [31:0] b,
    input wire [3:0] alu_control,
    output reg [31:0] result,
    output wire zero
);

    always @(*) begin
        case (alu_control)

            4'b0000: result = a & b; // AND
            4'b0001: result = a | b; // OR
            4'b0010: result = a + b; // ADD
            4'b0011: result = a - b; // SUBTRACT

            4'b0100: result = a ^ b; // XOR

            4'b0101: result = a << b[4:0]; // SLL
            4'b0110: result = a >> b[4:0]; // SRL
            4'b0111: result = $signed(a) >>> b[4:0]; // SRA

            4'b1000: result = ($signed(a) < $signed(b)) ? 32'b1 : 32'b0; // SLT
            4'b1001: result = (a < b) ? 32'b1 : 32'b0; // SLTU

            4'b1010: result = b; // PASS B (LUI)

            default: result = 32'b0;

        endcase
    end

    assign zero = (result == 32'b0) ? 1'b1 : 1'b0;

endmodule
```