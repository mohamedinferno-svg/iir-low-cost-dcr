// x : 16 bits dont 8 de fraction ; y : 19 bits dont 8 de fraction ; accumulateur : 13 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] c0, // 3999 / 2^12
  input signed [9:0] c1, // 63 / 2^9
  input signed [14:0] c2, // 4011 / 2^14
  input signed [13:0] c3, // -861 / 2^13
  input signed [10:0] c4, // -67 / 2^10
  input signed [10:0] c5, // 67 / 2^10
  input signed [14:0] c6, // -2067 / 2^14
  input signed [11:0] c7, // -309 / 2^11
  input signed [9:0] c8, // 59 / 2^9
  input signed [14:0] c9, // 2179 / 2^14
  input signed [14:0] c10, // 8765 / 2^14
  input signed [11:0] c11, // -17 / 2^11
  input signed [11:0] c12, // 387 / 2^11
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
  wire signed [29:0] p0; // 3999 / 2^12
  assign p0 = x0 * c0;
  wire signed [30:0] r0 = p0 + 31'sd64;
  wire signed [23:0] t0 = r0 >>> 7;
  wire signed [26:0] p1; // 63 / 2^9
  assign p1 = x1 * c1;
  wire signed [27:0] r1 = p1 + 28'sd8;
  wire signed [23:0] t1 = r1 >>> 4;
  wire signed [31:0] p2; // 4011 / 2^14
  assign p2 = x2 * c2;
  wire signed [32:0] r2 = p2 + 33'sd256;
  wire signed [23:0] t2 = r2 >>> 9;
  wire signed [30:0] p3; // -861 / 2^13
  assign p3 = x3 * c3;
  wire signed [31:0] r3 = p3 + 32'sd128;
  wire signed [23:0] t3 = r3 >>> 8;
  wire signed [27:0] p4; // -67 / 2^10
  assign p4 = x4 * c4;
  wire signed [28:0] r4 = p4 + 29'sd16;
  wire signed [23:0] t4 = r4 >>> 5;
  wire signed [27:0] p5; // 67 / 2^10
  assign p5 = x5 * c5;
  wire signed [28:0] r5 = p5 + 29'sd16;
  wire signed [23:0] t5 = r5 >>> 5;
  wire signed [31:0] p6; // -2067 / 2^14
  assign p6 = x6 * c6;
  wire signed [32:0] r6 = p6 + 33'sd256;
  wire signed [23:0] t6 = r6 >>> 9;
  wire signed [31:0] p7; // -309 / 2^11
  assign p7 = y0 * c7;
  wire signed [32:0] r7 = p7 + 33'sd32;
  wire signed [23:0] t7 = r7 >>> 6;
  wire signed [29:0] p8; // 59 / 2^9
  assign p8 = y1 * c8;
  wire signed [30:0] r8 = p8 + 31'sd8;
  wire signed [23:0] t8 = r8 >>> 4;
  wire signed [34:0] p9; // 2179 / 2^14
  assign p9 = y2 * c9;
  wire signed [35:0] r9 = p9 + 36'sd256;
  wire signed [23:0] t9 = r9 >>> 9;
  wire signed [34:0] p10; // 8765 / 2^14
  assign p10 = y3 * c10;
  wire signed [35:0] r10 = p10 + 36'sd256;
  wire signed [23:0] t10 = r10 >>> 9;
  wire signed [31:0] p11; // -17 / 2^11
  assign p11 = y4 * c11;
  wire signed [32:0] r11 = p11 + 33'sd32;
  wire signed [23:0] t11 = r11 >>> 6;
  wire signed [31:0] p12; // 387 / 2^11
  assign p12 = y5 * c12;
  wire signed [32:0] r12 = p12 + 33'sd32;
  wire signed [23:0] t12 = r12 >>> 6;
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
