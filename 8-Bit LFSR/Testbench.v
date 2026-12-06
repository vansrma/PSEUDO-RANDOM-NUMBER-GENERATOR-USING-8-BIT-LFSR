// Testbench
`timescale 1ns/1ps
module tb;
  reg clk,rst;
  wire [7:0] q;
  reg [255:0] c;
  integer i;
  
  lfsr dut(.clk(clk),.rst(rst),.q(q));
  
  always #10 clk = ~clk;
  
  initial begin
    $dumpfile("lfsr.vcd");
    $dumpvars(0,tb);
    c=0;
    clk=0;
    rst=1; #50;
    rst=0;
    for (i=0;i<256;i=i+1) begin
      @(posedge clk);
      #1;
      $display("Time=%0t | Q=%b | %d",$time , q , i);
      if (c[q]==1)
        $finish;
      c[q]=1'b1; 
      
    end
    $finish;
  end
endmodule
     
    
