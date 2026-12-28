// x : 14 bits dont 6 de fraction ; y : 16 bits dont 6 de fraction ; accumulateur : 9 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [15:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  wire signed [16:0] p0; // 1 / 2^0
  assign p0 = x0 * 3'sd1;
  wire signed [18:0] e_0 = p0;
  wire signed [18:0] t0 = e_0 <<< 3;
  wire signed [22:0] p1; // -121 / 2^7
  assign p1 = x1 * -9'sd121;
  wire signed [23:0] r1 = p1 + 24'sd8;
  wire signed [18:0] t1 = r1 >>> 4;
  wire signed [27:0] p2; // 3189 / 2^12
  assign p2 = x2 * 14'sd3189;
  wire signed [28:0] r2 = p2 + 29'sd256;
  wire signed [18:0] t2 = r2 >>> 9;
  wire signed [27:0] p3; // -2999 / 2^12
  assign p3 = x3 * -14'sd2999;
  wire signed [28:0] r3 = p3 + 29'sd256;
  wire signed [18:0] t3 = r3 >>> 9;
  wire signed [30:0] p5; // -1777 / 2^13
  assign p5 = y1 * -15'sd1777;
  wire signed [31:0] r5 = p5 + 32'sd512;
  wire signed [18:0] t5 = r5 >>> 10;
  wire signed [27:0] p6; // 261 / 2^10
  assign p6 = y2 * 12'sd261;
  wire signed [28:0] r6 = p6 + 29'sd64;
  wire signed [18:0] t6 = r6 >>> 7;
  wire signed [20:0] p7; // -1 / 2^3
  assign p7 = y3 * -5'sd1;
  wire signed [18:0] e_7 = p7;
  wire signed [18:0] t7 = e_7 <<< 0;
  wire signed [18:0] s = t0 + t1 + t2 + t3 + t5 + t6 + t7;
  wire signed [18:0] sr = s + 19'sd4;
  wire signed [15:0] yn = sr >>> 3;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      x3 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
    end
endmodule
