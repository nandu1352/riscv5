module hdu (
    input wire [31:0] instruction_id,
    input wire [31:0] instruction_ex,
    input wire mem_read,
    output reg hazard_detected,
    output reg stall,
    output reg pc_write,
    output reg if_id_write,
    output reg control_mux
);

always@(*)begin
    //defult values
    hazard_detected = 0;
    stall = 0;
    pc_write = 1;
    if_id_write = 1;
    control_mux = 1 ;
    // Load-use hazard detection
if (mem_read &&
    (instruction_ex[11:7] != 5'b00000) &&
    (
        (instruction_ex[11:7] == instruction_id[19:15]) ||

        (
            (instruction_id[6:0] == 7'b0110011 || // R-type
             instruction_id[6:0] == 7'b0100011 || // Store
             instruction_id[6:0] == 7'b1100011) && // Branch

            (instruction_ex[11:7] == instruction_id[24:20])
        )
    )
) begin

    hazard_detected = 1;
    stall = 1;
    pc_write = 0;
    if_id_write = 0;
    control_mux = 0;

end
endmodule 

