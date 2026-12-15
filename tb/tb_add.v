module tb_add;
  reg a, b;
  wire sum, carry;
  add dut (.a(a), .b(b), .sum(sum), .carry(carry));

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, tb_add);
    $monitor("time=%0t a=%b b=%b sum=%b carry=%b", $time, a, b, sum, carry);
    a = 0; b = 0; #10;
    a = 0; b = 1; #10;
    a = 1; b = 0; #10;
    a = 1; b = 1; #10;
    $finish;
  end
endmodule