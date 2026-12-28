// x : 15 bits dont 7 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] x,
  output signed [14:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [14:0] x2;
  reg signed [14:0] x3;
  reg signed [14:0] x4;
  reg signed [14:0] x5;
  reg signed [14:0] x6;
  reg signed [14:0] x7;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  reg signed [14:0] y4;
  reg signed [14:0] y5;
  reg signed [14:0] y6;
  wire signed [30:0] p0; // 1725 / 2^14
  assign p0 = x0 * 16'sd1725;
  wire signed [31:0] r0 = p0 + 32'sd512;
  wire signed [19:0] t0 = r0 >>> 10;
  wire signed [30:0] p1; // -6381 / 2^14
  assign p1 = x1 * -16'sd6381;
  wire signed [31:0] r1 = p1 + 32'sd512;
  wire signed [19:0] t1 = r1 >>> 10;
  wire signed [30:0] p2; // 10525 / 2^14
  assign p2 = x2 * 16'sd10525;
  wire signed [31:0] r2 = p2 + 32'sd512;
  wire signed [19:0] t2 = r2 >>> 10;
  wire signed [30:0] p3; // -8443 / 2^14
  assign p3 = x3 * -16'sd8443;
  wire signed [31:0] r3 = p3 + 32'sd512;
  wire signed [19:0] t3 = r3 >>> 10;
  wire signed [29:0] p4; // 47 / 2^13
  assign p4 = x4 * 15'sd47;
  wire signed [30:0] r4 = p4 + 31'sd256;
  wire signed [19:0] t4 = r4 >>> 9;
  wire signed [30:0] p5; // 6949 / 2^14
  assign p5 = x5 * 16'sd6949;
  wire signed [31:0] r5 = p5 + 32'sd512;
  wire signed [19:0] t5 = r5 >>> 10;
  wire signed [30:0] p6; // -6897 / 2^14
  assign p6 = x6 * -16'sd6897;
  wire signed [31:0] r6 = p6 + 32'sd512;
  wire signed [19:0] t6 = r6 >>> 10;
  wire signed [30:0] p7; // 2519 / 2^14
  assign p7 = x7 * 16'sd2519;
  wire signed [31:0] r7 = p7 + 32'sd512;
  wire signed [19:0] t7 = r7 >>> 10;
  wire signed [28:0] p8; // 1679 / 2^12
  assign p8 = y0 * 14'sd1679;
  wire signed [29:0] r8 = p8 + 30'sd64;
  wire signed [19:0] t8 = r8 >>> 7;
  wire signed [29:0] p9; // -1473 / 2^13
  assign p9 = y1 * -15'sd1473;
  wire signed [30:0] r9 = p9 + 31'sd128;
  wire signed [19:0] t9 = r9 >>> 8;
  wire signed [30:0] p10; // -595 / 2^14
  assign p10 = y2 * -16'sd595;
  wire signed [31:0] r10 = p10 + 32'sd256;
  wire signed [19:0] t10 = r10 >>> 9;
  wire signed [27:0] p11; // 1105 / 2^11
  assign p11 = y3 * 13'sd1105;
  wire signed [28:0] r11 = p11 + 29'sd32;
  wire signed [19:0] t11 = r11 >>> 6;
  wire signed [30:0] p12; // -4319 / 2^14
  assign p12 = y4 * -16'sd4319;
  wire signed [31:0] r12 = p12 + 32'sd256;
  wire signed [19:0] t12 = r12 >>> 9;
  wire signed [30:0] p13; // 129 / 2^14
  assign p13 = y5 * 16'sd129;
  wire signed [31:0] r13 = p13 + 32'sd256;
  wire signed [19:0] t13 = r13 >>> 9;
  wire signed [29:0] p14; // -801 / 2^13
  assign p14 = y6 * -15'sd801;
  wire signed [30:0] r14 = p14 + 31'sd128;
  wire signed [19:0] t14 = r14 >>> 8;
  wire signed [19:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
  wire signed [19:0] sr = s + 20'sd16;
  wire signed [14:0] yn = sr >>> 5;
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
