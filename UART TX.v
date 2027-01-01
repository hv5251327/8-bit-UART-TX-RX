module transmitter(
input [7:0]txdata,
input txstart, clk, rst,
output reg txout, txbusy
);
parameter CLKFREQ=500;
parameter BAUDRATE=100;
localparam CYCPERBIT=CLKFREQ/BAUDRATE;
localparam IDLE  = 2'b00;
localparam START = 2'b01;
localparam DATA  = 2'b10;
localparam STOP  = 2'b11;

reg[1:0]state;
reg[7:0]shifttx;
reg[15:0]count;
reg[3:0]bitindex;

always@(posedge clk)
begin
if (rst)
begin
state <= IDLE;
txout <= 1'b1;
txbusy <= 1'b0;
shifttx <= 8'b0;
bitindex <= 0;
count <= 0;
end
else
begin
case(state)

IDLE:
begin
txout<=1'b1;
txbusy<=1'b0;
count <=1'b0;
if(txstart==1)
begin
state<=START;
shifttx <= txdata;
txbusy<=1'b1
end
end

START:
begin
txout<=1'b0;
if(count==CYCPERBIT-1)
begin
count<=1'b0;
bitindex<=0;
state<=DATA;
end
else
count<=count+1;
end

DATA:
begin
txout<=shifttx[0];
if(count==CYCPERBIT-1)
begin
count<=0;
if(bitindex==7)
begin
state<=STOP;
end
else
begin
shifttx<=shifttx>>1;
bitindex<=bitindex+1;
end
end
else
count<=count+1;
end

STOP:
begin
txout<=1'b1;
if(count==CYCPERBIT-1)
begin
count<=0;	
state<=IDLE;
txbusy<=1'b0;
end
else
count<=count+1;
end
endcase

end
end
endmodule


	
