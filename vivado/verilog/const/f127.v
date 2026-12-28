// x : 14 bits dont 6 de fraction ; y : 18 bits dont 9 de fraction ; accumulateur : 15 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [17:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [13:0] x5;
  reg signed [13:0] x6;
  reg signed [13:0] x7;
  reg signed [17:0] y0;
  reg signed [17:0] y1;
  reg signed [17:0] y2;
  reg signed [17:0] y3;
  reg signed [17:0] y4;
  reg signed [17:0] y5;
  reg signed [17:0] y6;
  wire signed [26:0] p0; // 1 / 2^11
  assign p0 = x0 * 13'sd1;
  wire signed [27:0] r0 = p0 + 28'sd2;
  wire signed [23:0] t0 = r0 >>> 2;
  wire signed [26:0] p1; // 7 / 2^11
  assign p1 = x1 * 13'sd7;
  wire signed [27:0] r1 = p1 + 28'sd2;
  wire signed [23:0] t1 = r1 >>> 2;
  wire signed [26:0] p2; // 23 / 2^11
  assign p2 = x2 * 13'sd23;
  wire signed [27:0] r2 = p2 + 28'sd2;
  wire signed [23:0] t2 = r2 >>> 2;
  wire signed [26:0] p3; // 77 / 2^11
  assign p3 = x3 * 13'sd77;
  wire signed [27:0] r3 = p3 + 28'sd2;
  wire signed [23:0] t3 = r3 >>> 2;
  wire signed [24:0] p4; // 19 / 2^9
  assign p4 = x4 * 11'sd19;
  wire signed [23:0] e_4 = p4;
  wire signed [23:0] t4 = e_4 <<< 0;
  wire signed [26:0] p5; // 173 / 2^11
  assign p5 = x5 * 13'sd173;
  wire signed [27:0] r5 = p5 + 28'sd2;
  wire signed [23:0] t5 = r5 >>> 2;
  wire signed [24:0] p6; // 11 / 2^9
  assign p6 = x6 * 11'sd11;
  wire signed [23:0] e_6 = p6;
  wire signed [23:0] t6 = e_6 <<< 0;
  wire signed [23:0] p7; // 13 / 2^8
  assign p7 = x7 * 10'sd13;
  wire signed [23:0] e_7 = p7;
  wire signed [23:0] t7 = e_7 <<< 1;
  wire signed [32:0] p8; // 5777 / 2^11
  assign p8 = y0 * 15'sd5777;
  wire signed [33:0] r8 = p8 + 34'sd16;
  wire signed [23:0] t8 = r8 >>> 5;
  wire signed [33:0] p9; // -10077 / 2^11
  assign p9 = y1 * -16'sd10077;
  wire signed [34:0] r9 = p9 + 35'sd16;
  wire signed [23:0] t9 = r9 >>> 5;
  wire signed [31:0] p10; // 2835 / 2^9
  assign p10 = y2 * 14'sd2835;
  wire signed [32:0] r10 = p10 + 33'sd4;
  wire signed [23:0] t10 = r10 >>> 3;
  wire signed [33:0] p11; // -8979 / 2^11
  assign p11 = y3 * -16'sd8979;
  wire signed [34:0] r11 = p11 + 35'sd16;
  wire signed [23:0] t11 = r11 >>> 5;
  wire signed [32:0] p12; // 4857 / 2^11
  assign p12 = y4 * 15'sd4857;
  wire signed [33:0] r12 = p12 + 34'sd16;
  wire signed [23:0] t12 = r12 >>> 5;
  wire signed [29:0] p13; // -837 / 2^10
  assign p13 = y5 * -12'sd837;
  wire signed [30:0] r13 = p13 + 31'sd8;
  wire signed [23:0] t13 = r13 >>> 4;
  wire signed [29:0] p14; // 143 / 2^10
  assign p14 = y6 * 12'sd143;
  wire signed [30:0] r14 = p14 + 31'sd8;
  wire signed [23:0] t14 = r14 >>> 4;
  wire signed [23:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
  wire signed [23:0] sr = s + 24'sd32;
  wire signed [17:0] yn = sr >>> 6;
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
