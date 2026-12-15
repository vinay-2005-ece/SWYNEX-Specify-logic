module tb;
   reg reset,enable,input_a,input_b;
   wire y;

   integer i;
   reg expected;
   integer invalid_input;

   digital_controller dut(.reset(reset),
                          .enable(enable),
						  .input_a(input_a),
						  .input_b(input_b),
						  .y(y));

	initial begin
	   $display("reset enable input_a input_b |expected observed | result");
       
	   //test_case -1
	   for(i=0;i<16;i=i+1)begin
	     {reset,enable,input_a,input_b}=i;
		 expected = ~(reset) & enable & input_a & input_b;
		 #10;

		 if(y===expected) //it also checks x and z also.
		  $display("%b %b %b %b | %b %b | PASS",reset,enable,input_a,input_b,expected,y);
		  else
		  $display("%b %b %b %b | %b %b | FAIL",reset,enable,input_a,input_b,expected,y);

   	   end
       //test_case - 2 
	   // missing input test_case
		  reset=0;
		  enable=1;
		  input_a=1;
		  input_b=1'bx;
		  #10;
		  $display("missing input test_case :");
		  $display("reset=%b enable=%b input_a=%b input_b=%b y=%b",reset,enable,input_a,input_b,y);

      //test_case - 3
      //constraint_violation
		 invalid_input = 2;

         if (invalid_input > 1 || invalid_input < 0)
          $display("Constraint violation: INVALID");
         else
          $display("Constraint violation: VALID");

	end
endmodule



