
module if_id_reg(
    input wire clk,
    input wire reset,
    input wire stall,
    input wire flush,

    // IF stage inputs
    input wire [31:0] instruction_in,
    input wire [31:0] pc_plus4_in,
    input wire [31:0] pc_in,

    // ID stage outputs
    output wire [31:0] instruction_out,
    output wire [31:0] pc_out,
    output wire [31:0] pc_plus4_out
);

// 96-bit pipeline register
reg [95:0] pipeline_reg;

// Connect pipeline register slices to outputs
assign instruction_out = pipeline_reg[31:0];
assign pc_out          = pipeline_reg[63:32];
assign pc_plus4_out    = pipeline_reg[95:64];

always @(posedge clk or posedge reset) begin

    if (reset == 1'b1) begin
        pipeline_reg <= {32'b0, 32'b0, 32'h00000013};
    end

    else if (flush == 1'b1) begin
        // Insert NOP bubble
        pipeline_reg <= {32'b0, 32'b0, 32'h00000013};
    end

    else if (stall == 1'b1) begin
        // Hold previous pipeline values
        pipeline_reg <= pipeline_reg;
    end

    else begin
        // Capture IF stage values
        pipeline_reg[31:0]  <= instruction_in;
        pipeline_reg[63:32] <= pc_in;
        pipeline_reg[95:64] <= pc_plus4_in;
    end

end

endmodule
