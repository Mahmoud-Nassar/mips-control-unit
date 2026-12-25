`define ALU_undef_valu 3'bxxx
`define dc32 32'bxxxxxxxx

module alu_unit(zeroFlag, out, reg1, reg2, alu_control, shamt);

input [31:0] reg1,reg2;
input [2:0] alu_control;
input [4:0] shamt;
output reg [31:0] out;
output reg zeroFlag;

always @(reg1, reg2, alu_control)
begin
    case (alu_control)
        0: out = reg1 + reg2; // adds reg1 and reg2;
        1: out = reg1 - reg2; // subtracts reg2 from reg1;
        2: out = reg1 & reg2; // does reg1 & reg2;
        3:  out = reg1 | reg2; // does reg1 | reg2;
		4: out = $signed(reg1) < $signed(reg2); // out is one if reg1 < reg2 else out is 0;
		default:out = `dc32;
    endcase
end	

always @(out)
begin
zeroFlag=(out==0);
end
	
endmodule
	

module alu_control(alu_control,ALUop,funct);
input[2:0] ALUop;
input[5:0] funct;
output reg [2:0] alu_control;

always @(ALUop, funct)
begin
case(ALUop)
3'b000: alu_control = 0; 
3'b001: alu_control = 1; 
3'b011: alu_control = 0; 
3'b100: alu_control = 2; 
3'b101: alu_control = 3; 
3'b010:  begin
            case(funct)
            6'b10_0000: alu_control= 0; 
            6'b10_0010: alu_control= 1; 
            6'b10_0100: alu_control= 2;
            6'b10_0101: alu_control= 3; 
            6'b10_1010: alu_control= 4; 
            endcase
        end
endcase
end

endmodule

module control_unit(instruction, EX, MEM, WB, Shamt, bne);

input [31:0] instruction;
reg [5:0] opcode;
output reg [4:0] EX;
output reg [2:0] MEM;
output reg [1:0] WB;
output reg [4:0] Shamt;
output reg bne;
reg [2:0] ALUOp=3'b0;
reg ALUSrc=0, RegDst=0, Branch=0, MemRead=0, MemWrite=0, MemtoReg=0, RegWrite=0;
initial
begin
	opcode= 6'b0;
	EX= 5'b0;
	MEM= 3'b0;
	WB= 2'b0;
	Shamt= 5'b0;
	bne=0;
end
always@(instruction)
begin
 	opcode = {instruction[31],instruction[30],instruction[29],instruction[28],instruction[27],instruction[26]};
	case (opcode)
	6'b000000:
		begin
		ALUOp = 3'b010;
		RegDst = 1'b1;
		RegWrite = 1'b1;
		ALUSrc = 1'b0;
		MemWrite = 1'b0;
		MemRead = 1'b0;
		MemtoReg = 1'b1;
		Branch = 1'b0;
		bne=0;
	end
	6'b001000: 
	begin
		ALUOp = 3'b011;
		RegDst = 1'b0; 
		RegWrite = 1'b1;
		ALUSrc = 1'b1; 
		MemWrite = 1'b0;
		MemRead = 1'b0;
		MemtoReg = 1'b1;
		Branch = 1'b0;
		bne=0;
	end
	6'b001100: 
	begin
		ALUOp = 3'b100;
		RegDst = 1'b0;
		RegWrite = 1'b1;
		ALUSrc = 1'b1; 
		MemWrite = 1'b0;
		MemRead = 1'b0;
		MemtoReg = 1'b1;
		Branch = 1'b0;
		bne=0;
	end
	6'b001101: 
	begin
		ALUOp = 3'b101;
		RegDst = 1'b0;
		RegWrite = 1'b1;
		ALUSrc = 1'b1; 
		MemWrite = 1'b0;
		MemRead = 1'b0;
		MemtoReg = 1'b1;
		Branch = 1'b0;
		bne=0;
	end
	6'b100011: 
	begin
		ALUOp = 3'b000;
		RegDst = 1'b0;
		RegWrite = 1'b1;
		ALUSrc = 1'b1; 
		MemWrite = 1'b0;
		MemRead = 1'b1;
		MemtoReg = 1'b0;
		Branch = 1'b0;
		bne=0;
	end
	6'b101011: 
	begin
		ALUOp = 3'b000;
		RegDst = 1'b0;
		RegWrite = 1'b0;
		ALUSrc = 1'b1;
		MemWrite = 1'b1;
		MemRead = 1'b0;
		MemtoReg = 1'b0;
		Branch = 1'b0;
		bne=0;
	end
	6'b000100: 
	begin
		ALUOp = 3'b001;
		RegDst = 1'b0;
		RegWrite = 1'b0;
		ALUSrc = 1'b0;
		MemWrite = 1'b0;
		MemRead = 1'b0;
		MemtoReg = 1'b0;
		Branch = 1'b1;
		bne=0;
	end
		6'b000101:
	begin
		ALUOp = 3'b001;
		RegDst = 1'b0;
		RegWrite = 1'b0;
		ALUSrc = 1'b0;
		MemWrite = 1'b0;
		MemRead = 1'b0;
		MemtoReg = 1'b0;
		Branch = 1'b0;
		bne=1;
	end
	endcase
	
	Shamt = {instruction[10],instruction[9],instruction[8],instruction[7],instruction[6]};

 	EX =  {RegDst,ALUOp,ALUSrc};
	
 	MEM =  {Branch,MemRead,MemWrite};
	
	WB =  {RegWrite,MemtoReg};
	
	
end
endmodule