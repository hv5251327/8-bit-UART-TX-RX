
module tbloopback;
reg [7:0] txdata;
reg txstart, clk, rst;
wire txout, txbusy;
wire [7:0] rxout;
wire rxbusy;

initial
clk=0;
always #5 clk=~clk;

transmitter uut1(.txdata(txdata),.txstart(txstart),.clk(clk),.rst(rst),.txout(txout),.txbusy(txbusy));

receiver uut2(.rxin(txout),.clk(clk),.rst(rst),.rxout(rxout),.rxbusy(rxbusy));

initial
begin
rst=1;
txstart=0;
txdata=0;
#20;
rst=0;
#10;
txdata=8'b10101010;
txstart=1;
#10;
txstart=0;
#600;
$display("Transmitted data = %b",txdata);
$display("Received data = %b",rxout);
if(txdata==rxout)
$display("LOOPBACK SUCCESS");
else
$display("LOOPBACK FAILED");
$finish;
end

initial
begin
$monitor("Time=%0t txdata=%b txout=%b txbusy=%b rxout=%b rxbusy=%b",
$time,txdata,txout,txbusy,rxout,rxbusy);
end
endmodule
