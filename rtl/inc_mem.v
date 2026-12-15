module inc_mem(
    input wire [31:0] address,// 32-bit address input get the input from the pc_out 
    output reg [31:0] data_out // 32-bit data output which will be sent to the instruction decoder it contains the instruction to be executed
);

reg [31:0] mem [0:1023]; // 1024 words of 32-bit memory

always @(*) begin
    data_out = mem[address[11:2]]; // Read data from memory at the given address
end

endmodule