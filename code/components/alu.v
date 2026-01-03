
// alu.v - ALU module

module alu #(parameter WIDTH = 32) (
    input       [WIDTH-1:0] a, b,       // operands
    input       [2:0] alu_ctrl,	 // ALU control
	 input       funct7b5,
	 input		 funct3b0,
    output reg  [WIDTH-1:0] alu_out,    // ALU output
    output      zero                    // zero flag
);

always @(*) begin
    case (alu_ctrl)
        3'b000:  alu_out <= a + b;       // ADD
        3'b001:  alu_out <= a + ~b + 1;  // SUB
        3'b010:  alu_out <= a & b;       // AND
        3'b011:  alu_out <= a | b;       // OR
		  3'b111:  alu_out <= a ^ b;       //XOR
		  3'b110:  begin 
							if(!funct7b5)begin
							alu_out<=a >> b[4:0];							//SRL
							end
					  else alu_out <=$signed(a) >>> b[4:0]; //SRA
							end
        3'b101:  begin		  // SLT
						if(!funct3b0) begin
                     if (a[31] != b[31]) alu_out <= a[31] ? 1 : 0;
                     else alu_out <= a < b ? 1 : 0;
							end
						else begin
								 alu_out <= a < b ? 1 : 0;
						end
                 end
		  3'b100:  alu_out <= a << b[4:0]; // SLL
        default: alu_out = 0;
    endcase
end

assign zero = (alu_out == 0) ? 1'b1 : 1'b0;

endmodule

