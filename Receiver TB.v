module tbrx;
reg rxin, clk, rst;
wire [7:0] rxout;
wire rxbusy;

initial
clk=0;
always #5 clk=~clk;

receiver uut(.rxin(rxin),.clk(clk),.rst(rst),.rxout(rxout),.rxbusy(rxbusy));

initial
begin
rst=1;
rxin=1;
#20;

rst=0;
rxin=0;#50;

rxin=0;  
#50;
rxin=1; 
#50;
rxin=0;  
#50;
rxin=1;  
#50;
rxin=0;  
#50;
rxin=1; 
#50;
rxin=0;  
#50;
rxin=1;  
#50;

rxin=1;
#100;
$finish;
end

initial
begin
$monitor("Time=%0t rxin=%b rxout=%b rxbusy=%b",$time,rxin,rxout,rxbusy);
end
endmodule
