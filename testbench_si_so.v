//test bench si_so//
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
