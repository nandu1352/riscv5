module add(input a,b ,output sum, output carry);
  assign sum = a ^ b;
  assign carry = a & b;
endmodule