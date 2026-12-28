// x : 16 bits dont 8 de fraction ; y : 19 bits dont 8 de fraction ; accumulateur : 13 bits de fraction
module filtre (
  input clk, input rst,
  input signed [15:0] x,
  output signed [18:0] y
);
  reg signed [15:0] x0;
  reg signed [15:0] x1;
  reg signed [15:0] x2;
  reg signed [15:0] x3;
  reg signed [15:0] x4;
  reg signed [15:0] x5;
  reg signed [15:0] x6;
  reg signed [18:0] y0;
  reg signed [18:0] y1;
  reg signed [18:0] y2;
  reg signed [18:0] y3;
  reg signed [18:0] y4;
  reg signed [18:0] y5;
  wire signed [32:0] p0; // 16543 / 2^14
  assign p0 = x0 * 17'sd16543;
  wire signed [33:0] r0 = p0 + 34'sd256;
  wire signed [23:0] t0 = r0 >>> 9;
  wire signed [23:0] p1; // -11 / 2^6
  assign p1 = x1 * -8'sd11;
  wire signed [24:0] r1 = p1 + 25'sd1;
  wire signed [23:0] t1 = r1 >>> 1;
  wire signed [29:0] p2; // -1607 / 2^12
  assign p2 = x2 * -14'sd1607;
  wire signed [30:0] r2 = p2 + 31'sd64;
  wire signed [23:0] t2 = r2 >>> 7;
  wire signed [26:0] p3; // 23 / 2^9
  assign p3 = x3 * 11'sd23;
  wire signed [27:0] r3 = p3 + 28'sd8;
  wire signed [23:0] t3 = r3 >>> 4;
  wire signed [31:0] p4; // 3329 / 2^14
  assign p4 = x4 * 16'sd3329;
  wire signed [32:0] r4 = p4 + 33'sd256;
  wire signed [23:0] t4 = r4 >>> 9;
  wire signed [31:0] p5; // -281 / 2^14
  assign p5 = x5 * -16'sd281;
  wire signed [32:0] r5 = p5 + 33'sd256;
  wire signed [23:0] t5 = r5 >>> 9;
  wire signed [30:0] p6; // -1377 / 2^13
  assign p6 = x6 * -15'sd1377;
  wire signed [31:0] r6 = p6 + 32'sd128;
  wire signed [23:0] t6 = r6 >>> 8;
  wire signed [30:0] p7; // 149 / 2^10
  assign p7 = y0 * 12'sd149;
  wire signed [31:0] r7 = p7 + 32'sd16;
  wire signed [23:0] t7 = r7 >>> 5;
  wire signed [31:0] p8; // 1539 / 2^11
  assign p8 = y1 * 13'sd1539;
  wire signed [32:0] r8 = p8 + 33'sd32;
  wire signed [23:0] t8 = r8 >>> 6;
  wire signed [33:0] p9; // -515 / 2^13
  assign p9 = y2 * -15'sd515;
  wire signed [34:0] r9 = p9 + 35'sd128;
  wire signed [23:0] t9 = r9 >>> 8;
  wire signed [29:0] p10; // 7 / 2^9
  assign p10 = y3 * 11'sd7;
  wire signed [30:0] r10 = p10 + 31'sd8;
  wire signed [23:0] t10 = r10 >>> 4;
  wire signed [32:0] p11; // -237 / 2^12
  assign p11 = y4 * -14'sd237;
  wire signed [33:0] r11 = p11 + 34'sd64;
  wire signed [23:0] t11 = r11 >>> 7;
  wire signed [34:0] p12; // 2267 / 2^14
  assign p12 = y5 * 16'sd2267;
  wire signed [35:0] r12 = p12 + 36'sd256;
  wire signed [23:0] t12 = r12 >>> 9;
  wire signed [23:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12;
  wire signed [23:0] sr = s + 24'sd16;
  wire signed [18:0] yn = sr >>> 5;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      x3 <= 0;
      x4 <= 0;
      x5 <= 0;
      x6 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
      y4 <= 0;
      y5 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      x5 <= x4;
      x6 <= x5;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
      y4 <= y3;
      y5 <= y4;
    end
endmodule
