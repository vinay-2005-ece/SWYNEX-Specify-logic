`timescale 1ns/1ps

module digital_controller (reset,enable,input_a,input_b,y);
   input reset,enable,input_a,input_b;
   output y;

   assign y= (~reset) & enable & input_a & input_b;
endmodule
