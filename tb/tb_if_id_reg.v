`timescale 1ns/1ps
module tb_if_id_reg;

    // Inputs to the DUT: driven by the testbench, so reg
    reg        clk;
    reg        reset;
    reg        stall;
    reg        flush;
    reg [31:0] instruction_in;
    reg [31:0] pc_in;
    reg [31:0] pc_plus4_in;

    // Outputs from the DUT: driven by the DUT, so wire
    wire [31:0] instruction_out;
    wire [31:0] pc_out;
    wire [31:0] pc_plus4_out;
    integer errors;


if_id_reg dut  (
    .clk(clk),
    .flush(flush),
    .instruction_in(instruction_in),
    .instruction_out(instruction_out),
    .reset(reset),
    .stall(stall),
    .pc_in(pc_in),
    .pc_plus4_in(pc_plus4_in),
    .pc_out(pc_out),
    .pc_plus4_out(pc_plus4_out)
);
initial clk =0;
always #5 clk = ~clk;
// Self-checking task
    task check_output;
        input [31:0] expected_instr;
        input [31:0] expected_pc;
        input [31:0] expected_pc4;
        input [255:0] test_name;

        begin
            if ((instruction_out !== expected_instr) ||
                (pc_out !== expected_pc) ||
                (pc_plus4_out !== expected_pc4)) begin

                $display("FAIL: %0s", test_name);
                $display("Instruction: expected=%h actual=%h",
                         expected_instr, instruction_out);
                $display("PC:          expected=%h actual=%h",
                         expected_pc, pc_out);
                $display("PC+4:        expected=%h actual=%h",
                         expected_pc4, pc_plus4_out);

                errors = errors + 1;
            end
            else begin
                $display("PASS: %0s", test_name);
            end
        end
    endtask

    initial begin
        errors = 0;

        reset = 1;
        stall = 0;
        flush = 0;

        instruction_in = 32'h00000000;
        pc_in = 0;
        pc_plus4_in = 0;

        // TC1: Reset
        @(posedge clk);
        #1;
        check_output(32'h00000013, 0, 0, "TC1 Reset");

        // TC2: Normal operation
        @(negedge clk);
        reset = 0;
        instruction_in = 32'h002082B3;
        pc_in = 32'd0;
        pc_plus4_in = 32'd4;

        @(posedge clk);
        #1;
        check_output(32'h002082B3, 0, 4, "TC2 Normal");

        // TC3: Capture next instruction
        @(negedge clk);
        instruction_in = 32'h00500313;
        pc_in = 32'd4;
        pc_plus4_in = 32'd8;

        @(posedge clk);
        #1;
        check_output(32'h00500313, 4, 8, "TC3 Next instruction");

        // TC4: Stall - change inputs but hold outputs
        @(negedge clk);
        stall = 1;
        instruction_in = 32'h00A00393;
        pc_in = 32'd8;
        pc_plus4_in = 32'd12;

        @(posedge clk);
        #1;
        check_output(32'h00500313, 4, 8, "TC4 Stall");

        // TC5: Flush
        @(negedge clk);
        stall = 0;
        flush = 1;

        @(posedge clk);
        #1;
        check_output(32'h00000013, 0, 0, "TC5 Flush");

        // TC6: Flush and stall simultaneously
        @(negedge clk);
        stall = 1;
        flush = 1;

        @(posedge clk);
        #1;
        check_output(32'h00000013, 0, 0,
                     "TC6 Flush priority");

        // TC7: Resume normal operation
        @(negedge clk);
        stall = 0;
        flush = 0;

        @(posedge clk);
        #1;
        check_output(32'h00A00393, 8, 12, "TC7 Resume");

        // Final result
        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TEST FAILED: %0d errors", errors);

        $finish;
    end

    // Generate waveform
    initial begin
        $dumpfile("if_id_reg.vcd");
        $dumpvars(0, tb_if_id_reg);
    end

endmodule
