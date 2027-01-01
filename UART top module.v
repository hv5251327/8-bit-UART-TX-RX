module top(
input [7:0]txdata,
input txstart, clk, rst,
output [7:0]rxout,
output txbusy, rxbusy
); 
wire txout;
transmitter tx1(.txdata(txdata),.txstart(txstart),.clk(clk),.rst(rst),.txout(txout),.txbusy(txbusy));
receiver rx1(.rxin(txout),.clk(clk),.rst(rst),.rxout(rxout),.rxbusy(rxbusy));
endmodule
