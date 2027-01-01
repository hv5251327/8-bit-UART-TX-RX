module tbtx;
reg [7:0]txdata;
reg txstart, clk, rst;
wire reg txout, txbusy;

initial
clk=0;
always #5 clk=~clk;

transmitter uut(.txdata(txdata),.txstart(txstart),.clk(clk),.rst(rst),.txout(txout),.txbusy(txbusy));

initial
begin
rst=1;
txstart=0;
txdata=8'b00000000;
#20;
rst=0;
#10;
txdata=8'b10101010;
txstart=1;
#10;
txstart=0;
#600;
$finish;
end

initial
begin
$monitor("Time=%0t txdata=%b txout=%b txbusy=%b",$time,txdata,txout,txbusy);
end
endmodule

