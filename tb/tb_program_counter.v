module tb_program_counter;
reg clk, reset;
wire [31:0] pc_next, pc_present;
program_counter dut (.clk(clk), .reset(reset), .pc_present(pc_present), .pc_next(pc_next));

initial begin
    clk = 0;
    reset = 1;
    #10 reset = 0;
end
always #5 clk = ~clk; // Clock generation
always @(posedge clk) begin
    if (reset) begin
        $display("Reset: pc_present=%h, pc_next=%h", pc_present, pc_next);
    end else begin
        $display("Clock: pc_present=%h, pc_next=%h", pc_present, pc_next);
    end
    $dumpvars(0, tb_program_counter);
    $dumpfile("dump.vcd");
end
endmodule