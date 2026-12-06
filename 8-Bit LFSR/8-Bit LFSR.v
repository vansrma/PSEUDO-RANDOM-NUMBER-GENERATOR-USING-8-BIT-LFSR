//8-Bit LFSR
module lfsr(
  input clk,rst,
  output wire [7:0] q);
  reg [7:0] s;
  wire fb = ~(s[7] ^ s[5] ^ s[4] ^ s[3]);
  always @(posedge clk) begin
    if (rst) 
      s<=8'b00000000;
    else 
      s<={s[6:0],fb};
  end
  assign q=s;
endmodule
    

