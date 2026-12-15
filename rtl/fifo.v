
module fifo(
    input clk, wr_en, r_en, rst_n,
    input [7:0] din,
    output reg [7:0] dout,
    output reg full,
    output reg empty,
    output reg [2:0] count
);

parameter width = 8;
parameter depth = 4;

reg [width-1:0] mem [depth-1:0]; // Memory array to hold the FIFO data
reg [1:0] wr_ptr, rd_ptr;

always @(posedge clk or negedge rst_n) begin

    if (rst_n == 0) begin
        dout <= 0; // Reset the output data to 0 on reset
        empty <= 1'b1; // Set the empty flag to 1 on reset
        full <= 1'b0;// Reset the full flag to 0 on reset
        wr_ptr <= 0;   // Reset the write pointer to 0 on reset
        rd_ptr <= 0;// Reset the read pointer to 0 on reset
        count <= 0;// Reset the count to 0 on reset
    end

    else if (wr_en == 1 && !full && !(r_en && !empty)) begin

        mem[wr_ptr] <= din;// Write data to memory at the write pointer location
        wr_ptr <= wr_ptr + 1'b1;// Increment the write pointer to the next location
        count <= count + 1'b1;// Increment the count of data in the FIFO
        empty <= 1'b0; // Reset the empty flag to 0 since there is data in the FIFO

        if (count == depth-1)
            full <= 1'b1;// Set the full flag to 1 if the FIFO is full

    end

    else if (r_en == 1 && !empty && !(wr_en && !full)) begin

        dout <= mem[rd_ptr];// Read data from memory at the read pointer location
        rd_ptr <= rd_ptr + 1'b1;   // Increment the read pointer to the next location
        count <= count - 1'b1;//
        full <= 1'b0;// Reset the full flag to 0 since there is space in the FIFO

        if (count == 1)
            empty <= 1'b1;// Set the empty flag to 1 if the FIFO is empty

    end

end
endmodule
