// x : 17 bits dont 9 de fraction ; y : 20 bits dont 8 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [1:0] c0, // 1 / 2^0
  input signed [16:0] c1, // 45875 / 2^15
  input signed [12:0] c2, // -2007 / 2^12
  input signed [16:0] x,
  output signed [19:0] y
);
  reg signed [16:0] x0;
  reg signed [19:0] y0;
  reg signed [19:0] y1;
  wire signed [19:0] p0; // 1 / 2^0
  assign p0 = x0 * c0;
  wire signed [22:0] e_0 = p0;
  wire signed [22:0] t0 = e_0 <<< 2;
  wire signed [37:0] p1; // 45875 / 2^15
  assign p1 = y0 * c1;
  wire signed [38:0] r1 = p1 + 39'sd2048;
  wire signed [22:0] t1 = r1 >>> 12;
  wire signed [33:0] p2; // -2007 / 2^12
  assign p2 = y1 * c2;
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
