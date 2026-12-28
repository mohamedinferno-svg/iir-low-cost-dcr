// x : 13 bits dont 5 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 8 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [13:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  wire signed [19:0] p0; // -7 / 2^5
  assign p0 = x0 * -7'sd7;
  wire signed [20:0] r0 = p0 + 21'sd2;
  wire signed [16:0] t0 = r0 >>> 2;
  wire signed [22:0] p1; // -149 / 2^8
  assign p1 = x1 * -10'sd149;
  wire signed [23:0] r1 = p1 + 24'sd16;
  wire signed [16:0] t1 = r1 >>> 5;
  wire signed [19:0] p2; // -3 / 2^4
  assign p2 = y0 * -6'sd3;
  wire signed [20:0] r2 = p2 + 21'sd1;
  wire signed [16:0] t2 = r2 >>> 1;
  wire signed [24:0] p3; // -187 / 2^9
  assign p3 = y1 * -11'sd187;
  wire signed [25:0] r3 = p3 + 26'sd32;
  wire signed [16:0] t3 = r3 >>> 6;
  wire signed [16:0] s = t0 + t1 + t2 + t3;
  wire signed [16:0] sr = s + 17'sd4;
  wire signed [13:0] yn = sr >>> 3;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      y0 <= 0;
      y1 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      y0 <= yn;
      y1 <= y0;
    end
endmodule
