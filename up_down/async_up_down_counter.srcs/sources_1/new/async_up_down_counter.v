`timescale 1ns / 1ps
module async_up_down_counter(
   input clk,rst,up_down,
   output reg [2:0] q
);

  wire c1,c2;
 assign c1 = ((~up_down & q[0]) | (up_down & ~q[0]));
  
  assign c2 =  ((~up_down & q[1]) | (up_down & ~q[1]));

  always @(posedge clk or negedge rst) begin 
   if (!rst) q[0] <= 1'b0;
    else q[0] <= ~q[0];
  
  end
  always @(posedge c1 or negedge rst) begin 
    if (!rst) q[1] <= 1'b0;
    else q[1] <= ~q[1];
   end

   always @(posedge c2 or negedge rst) begin 
    if (!rst) q[2] <= 1'b0;
    else q[2] <= ~q[2];
   end 
endmodule
