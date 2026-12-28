// x : 15 bits dont 7 de fraction ; y : 17 bits dont 8 de fraction ; accumulateur : 13 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] x,
  output signed [16:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [14:0] x2;
  reg signed [14:0] x3;
  reg signed [14:0] x4;
  reg signed [14:0] x5;
  reg signed [16:0] y0;
  reg signed [16:0] y1;
  reg signed [16:0] y2;
  reg signed [16:0] y3;
  reg signed [16:0] y4;
  wire signed [28:0] p0; // 49 / 2^12
  assign p0 = x0 * 14'sd49;
  wire signed [29:0] r0 = p0 + 30'sd32;
  wire signed [21:0] t0 = r0 >>> 6;
  wire signed [28:0] p1; // 347 / 2^12
  assign p1 = x1 * 14'sd347;
  wire signed [29:0] r1 = p1 + 30'sd32;
  wire signed [21:0] t1 = r1 >>> 6;
  wire signed [29:0] p2; // 2205 / 2^13
  assign p2 = x2 * 15'sd2205;
  wire signed [30:0] r2 = p2 + 31'sd64;
  wire signed [21:0] t2 = r2 >>> 7;
  wire signed [29:0] p3; // 3669 / 2^13
  assign p3 = x3 * 15'sd3669;
  wire signed [30:0] r3 = p3 + 31'sd64;
  wire signed [21:0] t3 = r3 >>> 7;
  wire signed [28:0] p4; // 1867 / 2^12
  assign p4 = x4 * 14'sd1867;
  wire signed [29:0] r4 = p4 + 30'sd32;
  wire signed [21:0] t4 = r4 >>> 6;
  wire signed [29:0] p5; // 2067 / 2^13
  assign p5 = x5 * 15'sd2067;
  wire signed [30:0] r5 = p5 + 31'sd64;
  wire signed [21:0] t5 = r5 >>> 7;
  wire signed [28:0] p6; // 131 / 2^10
  assign p6 = y0 * 12'sd131;
  wire signed [29:0] r6 = p6 + 30'sd16;
  wire signed [21:0] t6 = r6 >>> 5;
  wire signed [29:0] p7; // -1215 / 2^11
  assign p7 = y1 * -13'sd1215;
  wire signed [30:0] r7 = p7 + 31'sd32;
  wire signed [21:0] t7 = r7 >>> 6;
  wire signed [31:0] p8; // -1339 / 2^13
  assign p8 = y2 * -15'sd1339;
  wire signed [32:0] r8 = p8 + 33'sd128;
  wire signed [21:0] t8 = r8 >>> 8;
  wire signed [27:0] p9; // 79 / 2^9
  assign p9 = y3 * 11'sd79;
  wire signed [28:0] r9 = p9 + 29'sd8;
  wire signed [21:0] t9 = r9 >>> 4;
  wire signed [31:0] p10; // -1151 / 2^13
  assign p10 = y4 * -15'sd1151;
  wire signed [32:0] r10 = p10 + 33'sd128;
  wire signed [21:0] t10 = r10 >>> 8;
  wire signed [21:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10;
  wire signed [21:0] sr = s + 22'sd16;
  wire signed [16:0] yn = sr >>> 5;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      x3 <= 0;
      x4 <= 0;
      x5 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
      y4 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      x5 <= x4;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
      y4 <= y3;
    end
endmodule
