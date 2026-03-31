//si_so_reg//
module si_so_reg(input clk,din,rst,output dout);
reg [3:0]shift_reg;
always @(posedge clk)
begin
if(rst)
shift_reg<=1'b0;
else
shift_reg<={shift_reg[2:0],din};
end
assign  dout=shift_reg[3];
endmodule


//test bench//
module tb_si_so_reg;
reg clk,din,rst;
wire dout;
si_so btt(.*);
always #50 clk=~clk;
initial begin
$monitor("clk=%b,din=%b,rst=%b,dout=%b",clk,din,rst,dout);
clk=1'b0;
rst=1'b1;
din=1'b1;
#100 rst=1'b0;din=1'b1;
#600 rst=1'b0;din=1'b0;
end
endmodule
