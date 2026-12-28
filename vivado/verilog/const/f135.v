// x : 14 bits dont 6 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [13:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [13:0] x5;
  reg signed [13:0] x6;
  reg signed [13:0] x7;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  reg signed [13:0] y2;
  reg signed [13:0] y3;
  reg signed [13:0] y4;
  reg signed [13:0] y5;
  reg signed [13:0] y6;
  wire signed [21:0] p0; // 7 / 2^6
  assign p0 = x0 * 8'sd7;
  wire signed [22:0] r0 = p0 + 23'sd1;
  wire signed [19:0] t0 = r0 >>> 1;
  wire signed [28:0] p1; // -2683 / 2^13
  assign p1 = x1 * -15'sd2683;
  wire signed [29:0] r1 = p1 + 30'sd128;
  wire signed [19:0] t1 = r1 >>> 8;
  wire signed [23:0] p2; // 115 / 2^8
  assign p2 = x2 * 10'sd115;
  wire signed [24:0] r2 = p2 + 25'sd4;
  wire signed [19:0] t2 = r2 >>> 3;
  wire signed [24:0] p3; // -121 / 2^9
  assign p3 = x3 * -11'sd121;
  wire signed [25:0] r3 = p3 + 26'sd8;
  wire signed [19:0] t3 = r3 >>> 4;
  wire signed [26:0] p4; // -297 / 2^11
  assign p4 = x4 * -13'sd297;
  wire signed [27:0] r4 = p4 + 28'sd32;
  wire signed [19:0] t4 = r4 >>> 6;
  wire signed [25:0] p5; // 227 / 2^10
  assign p5 = x5 * 12'sd227;
  wire signed [26:0] r5 = p5 + 27'sd16;
  wire signed [19:0] t5 = r5 >>> 5;
  wire signed [23:0] p6; // -9 / 2^8
  assign p6 = x6 * -10'sd9;
  wire signed [24:0] r6 = p6 + 25'sd4;
  wire signed [19:0] t6 = r6 >>> 3;
  wire signed [20:0] p7; // -3 / 2^5
  assign p7 = x7 * -7'sd3;
  wire signed [19:0] e_7 = p7;
  wire signed [19:0] t7 = e_7 <<< 0;
  wire signed [20:0] p8; // -5 / 2^5
  assign p8 = y0 * -7'sd5;
  wire signed [19:0] e_8 = p8;
  wire signed [19:0] t8 = e_8 <<< 1;
  wire signed [26:0] p9; // -257 / 2^11
  assign p9 = y1 * -13'sd257;
  wire signed [27:0] r9 = p9 + 28'sd16;
  wire signed [19:0] t9 = r9 >>> 5;
  wire signed [19:0] p10; // -1 / 2^4
  assign p10 = y2 * -6'sd1;
  wire signed [19:0] e_10 = p10;
  wire signed [19:0] t10 = e_10 <<< 2;
  wire signed [27:0] p11; // 589 / 2^12
  assign p11 = y3 * 14'sd589;
  wire signed [28:0] r11 = p11 + 29'sd32;
  wire signed [19:0] t11 = r11 >>> 6;
  wire signed [28:0] p12; // -727 / 2^13
  assign p12 = y4 * -15'sd727;
  wire signed [29:0] r12 = p12 + 30'sd64;
  wire signed [19:0] t12 = r12 >>> 7;
  wire signed [22:0] p13; // -25 / 2^7
  assign p13 = y5 * -9'sd25;
  wire signed [23:0] r13 = p13 + 24'sd1;
  wire signed [19:0] t13 = r13 >>> 1;
  wire signed [28:0] p14; // -775 / 2^13
  assign p14 = y6 * -15'sd775;
  wire signed [29:0] r14 = p14 + 30'sd64;
  wire signed [19:0] t14 = r14 >>> 7;
  wire signed [19:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
  wire signed [19:0] sr = s + 20'sd32;
  wire signed [13:0] yn = sr >>> 6;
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
