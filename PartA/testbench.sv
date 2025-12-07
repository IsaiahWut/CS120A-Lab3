`timescale 1ns / 1ps

module fasystem_bh_tb();
  // inputs
  reg clk = 'd0;
  reg call_button;
  reg cancel_button;
  
  // output 
  wire light_state;
  
  
  // Instantiate the Unit Under Test (UUT)
  fasystem_bh UUT(
    .clk(clk),
    .call_button(call_button),
    .cancel_button(cancel_button),
    .light_state(light_state)
  );

  always #1 clk <= ~clk;
  
  initial begin
  $dumpfile("dump.vcd"); $dumpvars;
 
  	call_button = 1;
  	cancel_button = 1;
  	$display("TC1");
    if ( light_state != 1'b1 ) $display ("Result is wrong");
  
  	#10
  	call_button = 0;
  	cancel_button = 0;
    $display("TC2");
    if ( light_state != 1'b1 ) $display ("Result is wrong");
    
    #10
  	call_button = 0;
  	cancel_button = 0;
    $display("TC3");
    if ( light_state != 1'b0 ) $display ("Result is wrong");
    
    #10
  	call_button = 1;
  	cancel_button = 1;
    $display("TC4");
    if ( light_state != 1'b0 ) $display ("Result is wrong");
    
    #10
  	call_button = 0;
  	cancel_button = 1;
    $display("TC5");
    if ( light_state != 1'b1 ) $display ("Result is wrong");
    
    #10
  	call_button = 1;
  	cancel_button = 0;
    $display("TC6");
    if ( light_state != 1'b1 ) $display ("Result is wrong");
    
    #10
  	call_button = 1;
  	cancel_button = 0;
    $display("TC7");
    if ( light_state != 1'b0 ) $display ("Result is wrong");
    $finish;
  end
endmodule