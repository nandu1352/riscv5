module control_unit (
    input wire [31:0] instruction,
    output reg_write,
    output mem_write,
    output mem_read,
    output branch,
    output alu_src,
    output mem_to_reg,
    output [1:0] alu_op,
    output reg [3:0] alu_control
);
wire [6:0] opcode;
assign opcode = instruction[6:0];   
wire [2:0] funct3;
assign funct3 = instruction[14:12];
wire [6:0] funct7;
assign funct7 = instruction[31:25];

always@(*)begin
    case(opcode)begin
        0110011:begin
                    reg_write =1,//r-type
                    mem_write = 0,
                    mem_read = 0,
                    branch = 0,
                    alu_src = 0,
                    mem_to_reg = 0,
                    alu_op = 2'b10;
        end    
        00000011: begin
                    reg_write = 1,//load
                    mem_write = 0,
                    mem_read = 1,
                    branch = 0,
                    alu_src = 1,
                    mem_to_reg = 1,
                    alu_op = 2'b00;
        end
                    
        0100011: begin
                    reg_write = 0,//store
                    mem_write = 1,
                    mem_read = 0,
                    branch = 0,
                    alu_src = 1,
                    mem_to_reg = 0,
                    alu_op = 2'b00;
        end

        110011: begin
                    reg_write = 0,//branch
                    mem_write = 0,
                    mem_read = 0,
                    branch = 1,
                    alu_src = 0,
                    mem_to_reg = 0,
                    alu_op = 2'b01;
        end
        0010011: begin
                    reg_write = 1,//I-type
                    mem_write = 0,
                    mem_read = 0,
                    branch = 0,
                    alu_src = 1,
                    mem_to_reg = 0,
                    alu_op = 2'b00;
        end
        default: begin
                    reg_write = 0,//default
                    mem_write = 0,
                    mem_read = 0,
                    branch = 0,
                    alu_src = 0,
                    mem_to_reg = 0,
                    alu_op = 2'b00;
        end
    end
endcase
end

always @(*) begin

    // Default operation: ADD
    alu_control = 4'b0000;

    case (alu_op)

        // LOAD and STORE: ADD
        2'b00: begin
            alu_control = 4'b0000;
        end

        // BRANCH: BEQ uses SUB
        2'b01: begin
            if (opcode == 7'b1100011 && funct3 == 3'b000)
                alu_control = 4'b0001;
        end

        // R-TYPE and I-TYPE arithmetic
        2'b10: begin

            case (opcode)

                // R-TYPE
                7'b0110011: begin

                    case (funct3)

                        // ADD or SUB
                        3'b000: begin
                            if (funct7 == 7'b0000000)
                                alu_control = 4'b0000; // ADD
                            else if (funct7 == 7'b0100000)
                                alu_control = 4'b0001; // SUB
                        end

                        3'b111: begin
                            if (funct7 == 7'b0000000)
                                alu_control = 4'b0010; // AND
                        end

                        3'b110: begin
                            if (funct7 == 7'b0000000)
                                alu_control = 4'b0011; // OR
                        end

                        default: begin
                            alu_control = 4'b0000;
                        end

                    endcase
                end

                // I-TYPE: ADDI
                7'b0010011: begin

                    case (funct3)

                        3'b000:
                            alu_control = 4'b0000; // ADDI

                        default:
                            alu_control = 4'b0000;

                    endcase

                end

                default: begin
                    alu_control = 4'b0000;
                end

            endcase

        end

        default: begin
            alu_control = 4'b0000;
        end

    endcase

end  