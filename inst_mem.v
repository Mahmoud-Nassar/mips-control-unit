module instruction_memory(instruction, address);

input [6:0] address;
output reg [31:0] instruction;
reg[7:0] instruction_memory[511:0];

wire [6:0]wordAddress;
assign wordAddress = address;

initial
begin

//addi $t1 $zero 0x0064 | Write        100 to reg  9 
instruction_memory[0000003]=8'b01100100;
instruction_memory[0000002]=8'b00000000;
instruction_memory[0000001]=8'b00001001;
instruction_memory[0000000]=8'b00100000;

//addi $t0 $zero 250 | Write        250 to reg  8
instruction_memory[0000007]=8'b11111010;
instruction_memory[0000006]=8'b00000000;
instruction_memory[0000005]=8'b00001000;
instruction_memory[0000004]=8'b00100000;

//ori t4 zero 0x0037 | Write         55 to reg 12
instruction_memory[0000011]=8'b00110111;
instruction_memory[0000010]=8'b00000000;
instruction_memory[0000009]=8'b00001100;
instruction_memory[0000008]=8'b00110100;

//ori t5 zero 0x0008 | Write          8 to reg 13
instruction_memory[0000015]=8'b00001000;
instruction_memory[0000014]=8'b00000000;
instruction_memory[0000013]=8'b00001101;
instruction_memory[0000012]=8'b00110100;

//ori t6 zero 0x0001 | Write          1 to reg 14
instruction_memory[0000019]=8'b00000001;
instruction_memory[0000018]=8'b00000000;
instruction_memory[0000017]=8'b00001110;
instruction_memory[0000016]=8'b00110100;

//ori t7 zero 0x0007 | Write          7 to reg 15
instruction_memory[0000023]=8'b00000111;
instruction_memory[0000022]=8'b00000000;
instruction_memory[0000021]=8'b00001111;
instruction_memory[0000020]=8'b00110100;

//sub $s1 t0 t1 | Write        150 to reg 17
instruction_memory[0000027]=8'b00100010;
instruction_memory[0000026]=8'b10001000;
instruction_memory[0000025]=8'b00001001;
instruction_memory[0000024]=8'b00000001;


//sw t0 0x64(t1) | Write        250 to address        200
instruction_memory[0000031]=8'b01100100;
instruction_memory[0000030]=8'b00000000;
instruction_memory[0000029]=8'b00101000;
instruction_memory[0000028]=8'b10101101;


//add $t2 t1 t0 | Write        350 to reg 10
instruction_memory[0000035]=8'b00100000;
instruction_memory[0000034]=8'b01010000;
instruction_memory[0000033]=8'b00101000;
instruction_memory[0000032]=8'b00000001;

//or s0 t4 t5 | Write         63 to reg 16
instruction_memory[0000039]=8'b00100101;
instruction_memory[0000038]=8'b10000000;
instruction_memory[0000037]=8'b10001101;
instruction_memory[0000036]=8'b00000001;

//and s3 t0 t1 | Write         96 to reg 19 
instruction_memory[0000043]=8'b00100100;
instruction_memory[0000042]=8'b10011000;
instruction_memory[0000041]=8'b00001001;
instruction_memory[0000040]=8'b00000001;

//slt s5 t7 t5 Write          1 to reg 21
instruction_memory[0000047]=8'b00101010;
instruction_memory[0000046]=8'b10101000;
instruction_memory[0000045]=8'b11101101;
instruction_memory[0000044]=8'b00000001;

//slt s6 t5 t7 Write          0 to reg 22
instruction_memory[0000051]=8'b00101010;
instruction_memory[0000050]=8'b10110000;
instruction_memory[0000049]=8'b10101111;
instruction_memory[0000048]=8'b00000001;

//andi s4 t0 0x3 | Write          2 to reg 20
instruction_memory[0000055]=8'b00000011;
instruction_memory[0000054]=8'b00000000;
instruction_memory[0000053]=8'b00010100;
instruction_memory[0000052]=8'b00110001;

//lw s7 -50(t0) | Write        250 to reg 23
instruction_memory[0000059]=8'b11001110;
instruction_memory[0000058]=8'b11111111;
instruction_memory[0000057]=8'b00010111;
instruction_memory[0000056]=8'b10001101;

//beq t0 t1 0x100 | -
instruction_memory[0000063]=8'b00000000;
instruction_memory[0000062]=8'b00000001;
instruction_memory[0000061]=8'b00001001;
instruction_memory[0000060]=8'b00010001;

//bne zero zero 0x100 | -
instruction_memory[0000067]=8'b00000000;
instruction_memory[0000066]=8'b00000001;
instruction_memory[0000065]=8'b00000000;
instruction_memory[0000064]=8'b00010100;

//bne t0 t1 0x7 | - note-should jump to 100(decimal) [68+4+7*4=100]
//old
/*
instruction_memory[0000071]=8'b00000111;
instruction_memory[0000070]=8'b00000000;
instruction_memory[0000069]=8'b00001001;
instruction_memory[0000068]=8'b00010101;
*/
//new
instruction_memory[0000071]=8'b00000111;
instruction_memory[0000070]=8'b00000000;
instruction_memory[0000069]=8'b00000000;
instruction_memory[0000068]=8'b00010000;

 
//ori t8  t0 0x1 | Write          251 to reg 24
instruction_memory[0000103]=8'b00000001;
instruction_memory[0000102]=8'b00000000;
instruction_memory[0000101]=8'b00011000;
instruction_memory[0000100]=8'b00110101;  

end

always@(address)
begin
//$display("adress is %d", address); // debug
instruction = {instruction_memory[wordAddress], instruction_memory[wordAddress + 1],
					 instruction_memory[wordAddress + 2], instruction_memory[wordAddress + 3]};
end

endmodule
