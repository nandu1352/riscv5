module reg_file (
    input clk,
    input rst,
    input [4:0] read_reg1, // to read data from register 1 and from which index
    input [4:0] read_reg2, // to read data from register 2 and from which index
    input [4:0] write_reg, // to write data to register and from which index
    input [31:0] write_data, // data to write to register
    input read_enable, // to enable reading from register
    input write_enable, // to enable writing to register
    output reg [31:0] read_data1, // data read from register 1
    output reg [31:0] read_data2 // data read from register 2
);
reg [31:0] registers [0:31];// 32 registers of 32 bits each

always @(posedge clk or posedge rst) begin

    if(rst==1)begin

        for(int i=0; i<32; i=i+1)begin
             registers [i]<= {32{1'b0}};// to reset the all registers to 0 when the reset is 1
        end

    end

    else if (write_enable==1)begin

        if(write_reg != 0) begin 
             registers [write_reg]<= write_data;// to write the data to the register when the write enable is 1 and the write register is not 0
        end

        else begin
             registers [write_reg]<= {32{1'b0}};// to write 0 to the register when the write enable is 1 and the write register is 0
        end
    
    end



end
always @(*) begin

    if(read_enable==1)begin

        if (read_reg1 == 0) begin

            read_data1 <= {32{1'b0}};/* to read 0 from the register when the read enable is 1 and the read register 
            is 0 because register index 0 is 0 */

        end

        else begin

            read_data1 <= registers[read_reg1]; // to read the data from the register when the read enable is 1 and the read register is not 0

        end

        if (read_reg2 == 0) begin

            read_data2 <= {32{1'b0}};// to read 0 from the register when the read enable is 1 and the read register is 0 because register index 0 is 0

        end
        else begin

            read_data2 <= registers[read_reg2];// to read the data from the register when the read enable is 1 and the read register is not 0

        end

    end

    else begin

        read_data1 <= {32{1'b0}};// to read 0 from the register when the read enable is 0
        read_data2 <= {32{1'b0}};// to read 0 from the register when the read enable is 0

    end
end
endmodule
