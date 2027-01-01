module receiver(
input rxin,
input clk, rst,
output reg [7:0]rxout,
output reg rxbusy
);
parameter CLKFREQ=500;
parameter BAUDRATE=100;
localparam CYCPERBIT=CLKFREQ/BAUDRATE;
localparam IDLE  = 2'b00;
localparam START = 2'b01;
localparam DATA  = 2'b10;
localparam STOP  = 2'b11;

reg[1:0]state;
reg[7:0]shiftrx;
reg[15:0]count;
reg[3:0]bitindex;

always@(posedge clk)
begin
if (rst)
begin
state <= IDLE;
rxout <= 8'b0;
rxbusy <= 1'b0;
shiftrx <= 8'b0;
bitindex <= 0;
count <= 0;
end
else
begin
case(state)

IDLE:
begin
rxbusy<=1'b0;
count <=1'b0;
shiftrx<=8'b0;
if(rxin==0)
begin
state<=START;
rxbusy<=1'b1;
end
end

START:
begin
if(count==CYCPERBIT/2 -1)
begin
count<=1'b0;
bitindex<=0;
if(rxin==0)
state<=DATA;
else
state<=IDLE;
end
else
count<=count+1;
end

DATA:
begin
if(count==CYCPERBIT-1)
begin
count<=0;
shiftrx<={rxin, shiftrx[7:1]};
if(bitindex==7)
begin
state<=STOP;
end
else
begin
bitindex<=bitindex+1;
end
end
else
count<=count+1;
end

STOP:
begin
if(count==CYCPERBIT-1)
begin
count<=0;	
state<=IDLE;
rxbusy<=1'b0;
if(rxin==1)
rxout<=shiftrx;
end
else
count<=count+1;
end
endcase

end
end
endmodule


	
