// x : 14 bits dont 6 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [14:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [13:0] x5;
  reg signed [13:0] x6;
  reg signed [13:0] x7;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  reg signed [14:0] y4;
  reg signed [14:0] y5;
  reg signed [14:0] y6;
  wire signed [26:0] p0; // 21 / 2^11
  wire signed [26:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 2) + (e0 <<< 4);
  wire signed [27:0] r0 = p0 + 28'sd32;
  wire signed [19:0] t0 = r0 >>> 6;
  wire signed [27:0] p1; // -1 / 2^12
  wire signed [27:0] e1 = x1;
  assign p1 = - (e1 <<< 0);
  wire signed [28:0] r1 = p1 + 29'sd64;
  wire signed [19:0] t1 = r1 >>> 7;
  wire signed [25:0] p3; // 91 / 2^10
  wire signed [25:0] e3 = x3;
  assign p3 = (e3 <<< 7) - (e3 <<< 0) - (e3 <<< 2) - (e3 <<< 5);
  wire signed [26:0] r3 = p3 + 27'sd16;
  wire signed [19:0] t3 = r3 >>> 5;
  wire signed [18:0] p4; // 1 / 2^3
  wire signed [18:0] e4 = x4;
  assign p4 = (e4 <<< 0);
  wire signed [19:0] e_4 = p4;
  wire signed [19:0] t4 = e_4 <<< 2;
  wire signed [27:0] p5; // 787 / 2^12
  wire signed [27:0] e5 = x5;
  assign p5 = (e5 <<< 2) + (e5 <<< 4) + (e5 <<< 10) - (e5 <<< 0) - (e5 <<< 8);
  wire signed [28:0] r5 = p5 + 29'sd64;
  wire signed [19:0] t5 = r5 >>> 7;
  wire signed [27:0] p6; // 1161 / 2^12
  wire signed [27:0] e6 = x6;
  assign p6 = (e6 <<< 0) + (e6 <<< 3) + (e6 <<< 7) + (e6 <<< 10);
  wire signed [28:0] r6 = p6 + 29'sd64;
  wire signed [19:0] t6 = r6 >>> 7;
  wire signed [28:0] p7; // 1583 / 2^13
  wire signed [28:0] e7 = x7;
  assign p7 = (e7 <<< 6) + (e7 <<< 11) - (e7 <<< 0) - (e7 <<< 4) - (e7 <<< 9);
  wire signed [29:0] r7 = p7 + 30'sd128;
  wire signed [19:0] t7 = r7 >>> 8;
  wire signed [28:0] p8; // 2089 / 2^12
  wire signed [28:0] e8 = y0;
  assign p8 = (e8 <<< 0) + (e8 <<< 3) + (e8 <<< 5) + (e8 <<< 11);
  wire signed [29:0] r8 = p8 + 30'sd64;
  wire signed [19:0] t8 = r8 >>> 7;
  wire signed [28:0] p9; // -1051 / 2^12
  wire signed [28:0] e9 = y1;
  assign p9 = (e9 <<< 0) + (e9 <<< 2) - (e9 <<< 5) - (e9 <<< 10);
  wire signed [29:0] r9 = p9 + 30'sd64;
  wire signed [19:0] t9 = r9 >>> 7;
  wire signed [21:0] p10; // -11 / 2^5
  wire signed [21:0] e10 = y2;
  assign p10 = (e10 <<< 0) + (e10 <<< 2) - (e10 <<< 4);
  wire signed [19:0] e_10 = p10;
  wire signed [19:0] t10 = e_10 <<< 0;
  wire signed [27:0] p11; // 141 / 2^11
  wire signed [27:0] e11 = y3;
  assign p11 = (e11 <<< 0) + (e11 <<< 4) + (e11 <<< 7) - (e11 <<< 2);
  wire signed [28:0] r11 = p11 + 29'sd32;
  wire signed [19:0] t11 = r11 >>> 6;
  wire signed [24:0] p12; // 7 / 2^8
  wire signed [24:0] e12 = y4;
  assign p12 = (e12 <<< 3) - (e12 <<< 0);
  wire signed [25:0] r12 = p12 + 26'sd4;
  wire signed [19:0] t12 = r12 >>> 3;
  wire signed [26:0] p13; // 1 / 2^10
  wire signed [26:0] e13 = y5;
  assign p13 = (e13 <<< 0);
  wire signed [27:0] r13 = p13 + 28'sd16;
  wire signed [19:0] t13 = r13 >>> 5;
  wire signed [28:0] p14; // -355 / 2^12
  wire signed [28:0] e14 = y6;
  assign p14 = (e14 <<< 0) + (e14 <<< 5) + (e14 <<< 7) - (e14 <<< 2) - (e14 <<< 9);
  wire signed [29:0] r14 = p14 + 30'sd64;
  wire signed [19:0] t14 = r14 >>> 7;
  wire signed [19:0] s = t0 + t1 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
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
