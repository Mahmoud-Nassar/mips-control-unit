
module data_memory(readData,wordAddress,writeData,MemWrite,MemRead,clk);

input MemWrite,MemRead;
input [31:0] wordAddress;
input [31:0] writeData;
input clk ;
output reg [31:0]readData;
reg [7:0] memory[511:0];
reg [8:0] i;

initial
begin
// Init data memory
  for(i=0; i<128; i=i+1)
  begin
    memory[i] = 8'b0000_0000;
  end
end

 always@(negedge clk)
 begin
		if(MemWrite)
		begin
		  	memory[wordAddress] = writeData[31:24];
		 	  memory[wordAddress+1] = writeData[23:16];
		  	memory[wordAddress+2] = writeData[15:8];
		  	memory[wordAddress+3] = writeData[7:0];
        $display("Write %d to address %d ", writeData, wordAddress);
		end
 end

always@(wordAddress)
begin
if(MemRead)
begin
 readData = {memory[wordAddress],memory[wordAddress+1],memory[wordAddress+2],memory[wordAddress+3]};
end
 end

/* debug
 initial
 begin
 	#190 begin
	 	for(i=0; i<128; i=i+1)
	 	begin
	 		$display("Mem [%d]: %b \n",i,{memory[i*4],memory[i*4+1],memory[i*4+2],memory[i*4+3]});
	 	end
 	end
 end
*/

endmodule
