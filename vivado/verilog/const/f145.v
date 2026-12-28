// x : 15 bits dont 7 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 12 bits de fraction
module filtre (
  input clk, input rst,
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
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  reg signed [15:0] y4;
  reg signed [15:0] y5;
  wire signed [28:0] p0; // 141 / 2^12
  assign p0 = x0 * 14'sd141;
  wire signed [29:0] r0 = p0 + 30'sd64;
  wire signed [20:0] t0 = r0 >>> 7;
  wire signed [28:0] p1; // 479 / 2^12
  assign p1 = x1 * 14'sd479;
  wire signed [29:0] r1 = p1 + 30'sd64;
  wire signed [20:0] t1 = r1 >>> 7;
  wire signed [29:0] p2; // 1619 / 2^13
  assign p2 = x2 * 15'sd1619;
  wire signed [30:0] r2 = p2 + 31'sd128;
  wire signed [20:0] t2 = r2 >>> 8;
  wire signed [28:0] p3; // 1135 / 2^12
  assign p3 = x3 * 14'sd1135;
  wire signed [29:0] r3 = p3 + 30'sd64;
  wire signed [20:0] t3 = r3 >>> 7;
  wire signed [28:0] p4; // 1179 / 2^12
  assign p4 = x4 * 14'sd1179;
  wire signed [29:0] r4 = p4 + 30'sd64;
  wire signed [20:0] t4 = r4 >>> 7;
  wire signed [28:0] p5; // 1045 / 2^12
  assign p5 = x5 * 14'sd1045;
  wire signed [29:0] r5 = p5 + 30'sd64;
  wire signed [20:0] t5 = r5 >>> 7;
  wire signed [29:0] p6; // 1257 / 2^13
  assign p6 = x6 * 15'sd1257;
  wire signed [30:0] r6 = p6 + 31'sd128;
  wire signed [20:0] t6 = r6 >>> 8;
  wire signed [30:0] p7; // 1505 / 2^13
  assign p7 = y0 * 15'sd1505;
  wire signed [31:0] r7 = p7 + 32'sd128;
  wire signed [20:0] t7 = r7 >>> 8;
  wire signed [29:0] p8; // 93 / 2^12
  assign p8 = y1 * 14'sd93;
  wire signed [30:0] r8 = p8 + 31'sd64;
  wire signed [20:0] t8 = r8 >>> 7;
  wire signed [30:0] p9; // -4521 / 2^13
  assign p9 = y2 * -15'sd4521;
  wire signed [31:0] r9 = p9 + 32'sd128;
  wire signed [20:0] t9 = r9 >>> 8;
  wire signed [29:0] p10; // 123 / 2^12
  assign p10 = y3 * 14'sd123;
  wire signed [30:0] r10 = p10 + 31'sd64;
  wire signed [20:0] t10 = r10 >>> 7;
  wire signed [29:0] p11; // -117 / 2^12
  assign p11 = y4 * -14'sd117;
  wire signed [30:0] r11 = p11 + 31'sd64;
  wire signed [20:0] t11 = r11 >>> 7;
  wire signed [28:0] p12; // 127 / 2^11
  assign p12 = y5 * 13'sd127;
  wire signed [29:0] r12 = p12 + 30'sd32;
  wire signed [20:0] t12 = r12 >>> 6;
  wire signed [20:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12;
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
