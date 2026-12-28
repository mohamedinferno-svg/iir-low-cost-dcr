// x : 17 bits dont 9 de fraction ; y : 20 bits dont 8 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [16:0] x,
  output signed [19:0] y
);
  reg signed [16:0] x0;
  reg signed [19:0] y0;
  reg signed [19:0] y1;
  wire signed [19:0] p0; // 1 / 2^0
  wire signed [19:0] e0 = x0;
  assign p0 = (e0 <<< 0);
  wire signed [22:0] e_0 = p0;
  wire signed [22:0] t0 = e_0 <<< 2;
  wire signed [37:0] p1; // 45875 / 2^15
  wire signed [37:0] e1 = y0;
  assign p1 = (e1 <<< 2) + (e1 <<< 6) + (e1 <<< 10) + (e1 <<< 16) - (e1 <<< 0) - (e1 <<< 4) - (e1 <<< 8) - (e1 <<< 12) - (e1 <<< 14);
  wire signed [38:0] r1 = p1 + 39'sd2048;
  wire signed [22:0] t1 = r1 >>> 12;
  wire signed [33:0] p2; // -2007 / 2^12
  wire signed [33:0] e2 = y1;
  assign p2 = (e2 <<< 0) + (e2 <<< 3) + (e2 <<< 5) - (e2 <<< 11);
  wire signed [34:0] r2 = p2 + 35'sd256;
  wire signed [22:0] t2 = r2 >>> 9;
  wire signed [22:0] s = t0 + t1 + t2;
  wire signed [22:0] sr = s + 23'sd4;
  wire signed [19:0] yn = sr >>> 3;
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
