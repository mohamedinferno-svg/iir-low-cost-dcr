// x : 14 bits dont 6 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 10 bits de fraction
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
  wire signed [20:0] p0; // 9 / 2^5
  wire signed [20:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 3);
  wire signed [21:0] r0 = p0 + 22'sd1;
  wire signed [18:0] t0 = r0 >>> 1;
  wire signed [20:0] p1; // -1 / 2^5
  wire signed [20:0] e1 = x1;
  assign p1 = - (e1 <<< 0);
  wire signed [21:0] r1 = p1 + 22'sd1;
  wire signed [18:0] t1 = r1 >>> 1;
  wire signed [23:0] p2; // 183 / 2^8
  wire signed [23:0] e2 = x2;
  assign p2 = (e2 <<< 8) - (e2 <<< 0) - (e2 <<< 3) - (e2 <<< 6);
  wire signed [24:0] r2 = p2 + 25'sd8;
  wire signed [18:0] t2 = r2 >>> 4;
  wire signed [22:0] p3; // -9 / 2^7
  wire signed [22:0] e3 = x3;
  assign p3 = - (e3 <<< 0) - (e3 <<< 3);
  wire signed [23:0] r3 = p3 + 24'sd4;
  wire signed [18:0] t3 = r3 >>> 3;
  wire signed [24:0] p4; // 227 / 2^9
  wire signed [24:0] e4 = x4;
  assign p4 = (e4 <<< 2) + (e4 <<< 8) - (e4 <<< 0) - (e4 <<< 5);
  wire signed [25:0] r4 = p4 + 26'sd16;
  wire signed [18:0] t4 = r4 >>> 5;
  wire signed [25:0] p5; // -61 / 2^10
  wire signed [25:0] e5 = x5;
  assign p5 = (e5 <<< 2) - (e5 <<< 0) - (e5 <<< 6);
  wire signed [26:0] r5 = p5 + 27'sd32;
  wire signed [18:0] t5 = r5 >>> 6;
  wire signed [21:0] p6; // -7 / 2^6
  wire signed [21:0] e6 = x6;
  assign p6 = (e6 <<< 0) - (e6 <<< 3);
  wire signed [22:0] r6 = p6 + 23'sd2;
  wire signed [18:0] t6 = r6 >>> 2;
  wire signed [24:0] p7; // -1 / 2^9
  wire signed [24:0] e7 = x7;
  assign p7 = - (e7 <<< 0);
  wire signed [25:0] r7 = p7 + 26'sd16;
  wire signed [18:0] t7 = r7 >>> 5;
  wire signed [22:0] p8; // 11 / 2^7
  wire signed [22:0] e8 = y0;
  assign p8 = (e8 <<< 4) - (e8 <<< 0) - (e8 <<< 2);
  wire signed [23:0] r8 = p8 + 24'sd2;
  wire signed [18:0] t8 = r8 >>> 2;
  wire signed [27:0] p9; // -717 / 2^12
  wire signed [27:0] e9 = y1;
  assign p9 = (e9 <<< 2) + (e9 <<< 6) + (e9 <<< 8) - (e9 <<< 0) - (e9 <<< 4) - (e9 <<< 10);
  wire signed [28:0] r9 = p9 + 29'sd64;
  wire signed [18:0] t9 = r9 >>> 7;
  wire signed [25:0] p10; // 41 / 2^10
  wire signed [25:0] e10 = y2;
  assign p10 = (e10 <<< 0) + (e10 <<< 3) + (e10 <<< 5);
  wire signed [26:0] r10 = p10 + 27'sd16;
  wire signed [18:0] t10 = r10 >>> 5;
  wire signed [25:0] p11; // -261 / 2^10
  wire signed [25:0] e11 = y3;
  assign p11 = - (e11 <<< 0) - (e11 <<< 2) - (e11 <<< 8);
  wire signed [26:0] r11 = p11 + 27'sd16;
  wire signed [18:0] t11 = r11 >>> 5;
  wire signed [28:0] p12; // 227 / 2^13
  wire signed [28:0] e12 = y4;
  assign p12 = (e12 <<< 2) + (e12 <<< 8) - (e12 <<< 0) - (e12 <<< 5);
  wire signed [29:0] r12 = p12 + 30'sd128;
  wire signed [18:0] t12 = r12 >>> 8;
  wire signed [20:0] p13; // 5 / 2^5
  wire signed [20:0] e13 = y5;
  assign p13 = (e13 <<< 0) + (e13 <<< 2);
  wire signed [18:0] e_13 = p13;
  wire signed [18:0] t13 = e_13 <<< 0;
  wire signed [22:0] p14; // -1 / 2^7
  wire signed [22:0] e14 = y6;
  assign p14 = - (e14 <<< 0);
  wire signed [23:0] r14 = p14 + 24'sd2;
  wire signed [18:0] t14 = r14 >>> 2;
  wire signed [18:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
  wire signed [18:0] sr = s + 19'sd16;
  wire signed [13:0] yn = sr >>> 5;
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
