// Code your testbench here
// or browse Examples
module edgedetector_bh_tb;
  reg clk;
  reg signal;
  
  wire outedge;
  
  edgedetector_bh UUT(
  
  	.clk(clk),
    .signal(signal),
    .outedge(outedge)
  );
  
  initial begin
    signal = 'd0;
    clk = 'd0;
  end
  
  always #1 clk <= !clk;
  initial begin
    signal = 'd0;
    clk = 'd0;
  end
  
  always #1 clk <= !clk;
  initial begin
    
    $dumpfile("dump.vcd"); $dumpvars;
    
    #5
    signal = 1;
    #10
    signal = 1;
    #10
    signal = 1;
    #10
    signal = 0;
    #10
    signal = 1;
    #10
    signal = 0;
    #10
    signal = 1;
    #10
    signal = 0;
    $finish;
  end
endmodule
