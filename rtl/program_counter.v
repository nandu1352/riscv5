module program_counter(
    input clk ,reset, 
    output reg[31:0] pc_next,pc_present /* 32-bit program counter output which will be sent to the instruction memory 
    to fetch the instruction to be executed */

);
 
always @(posedge clk or posedge reset ) begin
    if (reset==1)begin
        pc_present <= {32{1'b0}};  // Reset the program counter to 0 on reset
       
    end
    else begin
        pc_present <=pc_next; // Update the program counter to the next value on clock edge
       
    end
end 

always@(*) begin
    pc_next = pc_present +{32{1'b1}}; // Increment the program counter by 1 to get the next instruction address 
end
endmodule    
