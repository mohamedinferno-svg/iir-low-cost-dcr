// x : 15 bits dont 7 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 12 bits de fraction
module filtre (
  input clk, input rst,
  input signed [11:0] c0, // 571 / 2^11
  input signed [10:0] c1, // 127 / 2^10
  input signed [12:0] c2, // 2915 / 2^12
  input signed [10:0] c3, // 289 / 2^10
  input signed [13:0] c4, // 3585 / 2^13
  input signed [13:0] c5, // 703 / 2^13
  input signed [11:0] c6, // -247 / 2^11
  input signed [11:0] c7, // -207 / 2^11
  input signed [12:0] c8, // -1857 / 2^12
  input signed [12:0] c9, // -711 / 2^12
  input signed [11:0] c10, // 161 / 2^11
  input signed [12:0] c11, // -1001 / 2^12
  input signed [10:0] c12, // -105 / 2^10
  input signed [13:0] c13, // 1227 / 2^13
  input signed [10:0] c14, // 141 / 2^10
  input signed [14:0] x,
  output signed [15:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [14:0] x2;
  reg signed [14:0] x3;
  reg signed [14:0] x4;
  reg signed [14:0] x5;
  reg signed [14:0] x6;
  reg signed [14:0] x7;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  reg signed [15:0] y4;
  reg signed [15:0] y5;
  reg signed [15:0] y6;
  wire signed [27:0] p0; // 571 / 2^11
  assign p0 = x0 * c0;
  wire signed [28:0] r0 = p0 + 29'sd32;
  wire signed [20:0] t0 = r0 >>> 6;
  wire signed [26:0] p1; // 127 / 2^10
  assign p1 = x1 * c1;
  wire signed [27:0] r1 = p1 + 28'sd16;
  wire signed [20:0] t1 = r1 >>> 5;
  wire signed [28:0] p2; // 2915 / 2^12
  assign p2 = x2 * c2;
  wire signed [29:0] r2 = p2 + 30'sd64;
  wire signed [20:0] t2 = r2 >>> 7;
  wire signed [26:0] p3; // 289 / 2^10
  assign p3 = x3 * c3;
  wire signed [27:0] r3 = p3 + 28'sd16;
  wire signed [20:0] t3 = r3 >>> 5;
  wire signed [29:0] p4; // 3585 / 2^13
  assign p4 = x4 * c4;
  wire signed [30:0] r4 = p4 + 31'sd128;
  wire signed [20:0] t4 = r4 >>> 8;
  wire signed [29:0] p5; // 703 / 2^13
  assign p5 = x5 * c5;
  wire signed [30:0] r5 = p5 + 31'sd128;
  wire signed [20:0] t5 = r5 >>> 8;
  wire signed [27:0] p6; // -247 / 2^11
  assign p6 = x6 * c6;
  wire signed [28:0] r6 = p6 + 29'sd32;
  wire signed [20:0] t6 = r6 >>> 6;
  wire signed [27:0] p7; // -207 / 2^11
  assign p7 = x7 * c7;
  wire signed [28:0] r7 = p7 + 29'sd32;
  wire signed [20:0] t7 = r7 >>> 6;
  wire signed [29:0] p8; // -1857 / 2^12
  assign p8 = y0 * c8;
  wire signed [30:0] r8 = p8 + 31'sd64;
  wire signed [20:0] t8 = r8 >>> 7;
  wire signed [29:0] p9; // -711 / 2^12
  assign p9 = y1 * c9;
  wire signed [30:0] r9 = p9 + 31'sd64;
  wire signed [20:0] t9 = r9 >>> 7;
  wire signed [28:0] p10; // 161 / 2^11
  assign p10 = y2 * c10;
  wire signed [29:0] r10 = p10 + 30'sd32;
  wire signed [20:0] t10 = r10 >>> 6;
  wire signed [29:0] p11; // -1001 / 2^12
  assign p11 = y3 * c11;
  wire signed [30:0] r11 = p11 + 31'sd64;
  wire signed [20:0] t11 = r11 >>> 7;
  wire signed [27:0] p12; // -105 / 2^10
  assign p12 = y4 * c12;
  wire signed [28:0] r12 = p12 + 29'sd16;
  wire signed [20:0] t12 = r12 >>> 5;
  wire signed [30:0] p13; // 1227 / 2^13
  assign p13 = y5 * c13;
  wire signed [31:0] r13 = p13 + 32'sd128;
  wire signed [20:0] t13 = r13 >>> 8;
  wire signed [27:0] p14; // 141 / 2^10
  assign p14 = y6 * c14;
  wire signed [28:0] r14 = p14 + 29'sd16;
  wire signed [20:0] t14 = r14 >>> 5;
  wire signed [20:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
  wire signed [20:0] sr = s + 21'sd16;
  wire signed [15:0] yn = sr >>> 5;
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
