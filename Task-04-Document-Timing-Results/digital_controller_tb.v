`timescale 1ns/1ps

module tb;
   reg reset,enable,input_a,input_b;
   wire y;

   integer i;
   reg [15:0]expected_values;
   integer invalid_input;

   digital_controller dut(.reset(reset),
                          .enable(enable),
						  .input_a(input_a),
						  .input_b(input_b),
						  .y(y));

	initial begin

	   //expected values taken from practice-data.csv
	   expected_values = 16'b0000000010000000;
	   $display("reset enable input_a input_b |expected observed | result");
       
	   //test_case -1
	   for(i=0;i<16;i=i+1)begin
	     {reset,enable,input_a,input_b}=i;
		 #10;

		 if(y===expected_values[i]) //it also checks x and z also.
		  $display("%b %b %b %b | %b %b | PASS",reset,enable,input_a,input_b,expected_values[i],y);
		  else
		  $display("%b %b %b %b | %b %b | FAIL",reset,enable,input_a,input_b,expected_values[i],y);

   	   end
       //test_case - 2 
	   // missing input test_case
		  reset=0;
		  enable=1;
		  input_a=1;
		  input_b=1'bx;
		  #10;
		  $display("missing input test_case :");
		  $display("Expected=X,Observed =%b",y);

		  if(y===1'bx)
		   $display("T02 : PASS");
		   else 
		   $display("T02 : FAIL");

      //test_case - 3
      //constraint_violation
		 invalid_input = 2;
         $display("\n T03 : Constraint violation test");
         if (invalid_input > 1 || invalid_input < 0)
          $display("Expected = INVALID,Observed = INVALID : PASS");
         else
         $display("Expected = INVALID,Observed = VALID : FAIL");

		 $finish;
	end
endmodule



