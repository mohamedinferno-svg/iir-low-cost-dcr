// x : 16 bits dont 8 de fraction ; y : 17 bits dont 8 de fraction ; accumulateur : 13 bits de fraction
module filtre (
  input clk, input rst,
  input signed [15:0] x,
  output signed [16:0] y
);
  reg signed [15:0] x0;
  reg signed [15:0] x1;
  reg signed [15:0] x2;
  reg signed [15:0] x3;
  reg signed [15:0] x4;
  reg signed [15:0] x5;
  reg signed [15:0] x6;
  reg signed [15:0] x7;
  reg signed [16:0] y0;
  reg signed [16:0] y1;
  reg signed [16:0] y2;
  reg signed [16:0] y3;
  reg signed [16:0] y4;
  reg signed [16:0] y5;
  reg signed [16:0] y6;
  wire signed [28:0] p1; // 85 / 2^11
  assign p1 = x1 * 13'sd85;
  wire signed [29:0] r1 = p1 + 30'sd32;
  wire signed [21:0] t1 = r1 >>> 6;
  wire signed [28:0] p2; // 281 / 2^11
  assign p2 = x2 * 13'sd281;
  wire signed [29:0] r2 = p2 + 30'sd32;
  wire signed [21:0] t2 = r2 >>> 6;
  wire signed [30:0] p3; // 2163 / 2^13
  assign p3 = x3 * 15'sd2163;
  wire signed [31:0] r3 = p3 + 32'sd128;
  wire signed [21:0] t3 = r3 >>> 8;
  wire signed [29:0] p4; // 1159 / 2^12
  assign p4 = x4 * 14'sd1159;
  wire signed [30:0] r4 = p4 + 31'sd64;
  wire signed [21:0] t4 = r4 >>> 7;
  wire signed [30:0] p5; // 989 / 2^13
  assign p5 = x5 * 15'sd989;
  wire signed [31:0] r5 = p5 + 32'sd128;
  wire signed [21:0] t5 = r5 >>> 8;
  wire signed [29:0] p6; // -283 / 2^12
  assign p6 = x6 * -14'sd283;
  wire signed [30:0] r6 = p6 + 31'sd64;
  wire signed [21:0] t6 = r6 >>> 7;
  wire signed [27:0] p7; // -109 / 2^10
  assign p7 = x7 * -12'sd109;
  wire signed [28:0] r7 = p7 + 29'sd16;
  wire signed [21:0] t7 = r7 >>> 5;
  wire signed [27:0] p8; // 283 / 2^9
  assign p8 = y0 * 11'sd283;
  wire signed [28:0] r8 = p8 + 29'sd8;
  wire signed [21:0] t8 = r8 >>> 4;
  wire signed [31:0] p9; // -2407 / 2^13
  assign p9 = y1 * -15'sd2407;
  wire signed [32:0] r9 = p9 + 33'sd128;
  wire signed [21:0] t9 = r9 >>> 8;
  wire signed [30:0] p10; // -707 / 2^12
  assign p10 = y2 * -14'sd707;
  wire signed [31:0] r10 = p10 + 32'sd64;
  wire signed [21:0] t10 = r10 >>> 7;
  wire signed [30:0] p11; // 1005 / 2^12
  assign p11 = y3 * 14'sd1005;
  wire signed [31:0] r11 = p11 + 32'sd64;
  wire signed [21:0] t11 = r11 >>> 7;
  wire signed [31:0] p12; // 397 / 2^13
  assign p12 = y4 * 15'sd397;
  wire signed [32:0] r12 = p12 + 33'sd128;
  wire signed [21:0] t12 = r12 >>> 8;
  wire signed [31:0] p13; // -1059 / 2^13
  assign p13 = y5 * -15'sd1059;
  wire signed [32:0] r13 = p13 + 33'sd128;
  wire signed [21:0] t13 = r13 >>> 8;
  wire signed [29:0] p14; // 141 / 2^11
  assign p14 = y6 * 13'sd141;
  wire signed [30:0] r14 = p14 + 31'sd32;
  wire signed [21:0] t14 = r14 >>> 6;
  wire signed [21:0] s = t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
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
      x6 <= 0;
      x7 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
      y4 <= 0;
      y5 <= 0;
      y6 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      x5 <= x4;
      x6 <= x5;
      x7 <= x6;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
      y4 <= y3;
      y5 <= y4;
      y6 <= y5;
    end
endmodule
