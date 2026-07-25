module AXI_slave(

input clk,
input awvalid,
input wvalid,
input Bready,
output reg awready=0,
output reg wready=0,
output reg Bvalid=0,
output reg [1:0]Bresp=0

 );
 
 reg [1:0]state=0;
 parameter s0=0,s1=1,s2=2;
 
 always@(posedge clk)
 case(state)
 s0: if(awvalid)
      begin
      awready<=1;
      Bvalid<=0;
      state<=s1;
      end
s1: if(wvalid)
     begin
     wready<=1;
     state<=s2;
     end
s2: if(Bready)
     begin
     awready<=0;
     wready<=0;
     Bvalid<=1;
     Bresp<=2'b00;
     state<=s0;
     end
endcase
 
endmodule
