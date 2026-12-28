// x : 16 bits dont 8 de fraction ; y : 17 bits dont 7 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [15:0] x,
  output signed [16:0] y
);
  reg signed [15:0] x0;
  reg signed [16:0] y0;
  reg signed [16:0] y1;
  wire signed [18:0] p0; // 1 / 2^0
  wire signed [18:0] e0 = x0;
  assign p0 = (e0 <<< 0);
  wire signed [20:0] e_0 = p0;
  wire signed [20:0] t0 = e_0 <<< 3;
  wire signed [31:0] p1; // 4915 / 2^12
  wire signed [31:0] e1 = y0;
  assign p1 = (e1 <<< 2) + (e1 <<< 6) + (e1 <<< 10) + (e1 <<< 12) - (e1 <<< 0) - (e1 <<< 4) - (e1 <<< 8);
  wire signed [32:0] r1 = p1 + 33'sd128;
  wire signed [20:0] t1 = r1 >>> 8;
  wire signed [31:0] p2; // -4915 / 2^13
  wire signed [31:0] e2 = y1;
  assign p2 = (e2 <<< 0) + (e2 <<< 4) + (e2 <<< 8) - (e2 <<< 2) - (e2 <<< 6) - (e2 <<< 10) - (e2 <<< 12);
  wire signed [32:0] r2 = p2 + 33'sd256;
  wire signed [20:0] t2 = r2 >>> 9;
  wire signed [20:0] s = t0 + t1 + t2;
  wire signed [20:0] sr = s + 21'sd8;
  wire signed [16:0] yn = sr >>> 4;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      y0 <= 0;
      y1 <= 0;
    end else begin
      x0 <= x;
      y0 <= yn;
      y1 <= y0;
    end
endmodule
