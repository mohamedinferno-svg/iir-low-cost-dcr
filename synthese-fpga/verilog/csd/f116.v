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
  wire signed [24:0] p0; // 141 / 2^9
  wire signed [24:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 4) + (e0 <<< 7) - (e0 <<< 2);
  wire signed [25:0] r0 = p0 + 26'sd8;
  wire signed [19:0] t0 = r0 >>> 4;
  wire signed [21:0] p1; // -11 / 2^6
  wire signed [21:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 2) - (e1 <<< 4);
  wire signed [22:0] r1 = p1 + 23'sd1;
  wire signed [19:0] t1 = r1 >>> 1;
  wire signed [23:0] p2; // 243 / 2^8
  wire signed [23:0] e2 = x2;
  assign p2 = (e2 <<< 2) + (e2 <<< 8) - (e2 <<< 0) - (e2 <<< 4);
  wire signed [24:0] r2 = p2 + 25'sd4;
  wire signed [19:0] t2 = r2 >>> 3;
  wire signed [22:0] p3; // -75 / 2^7
  wire signed [22:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 2) - (e3 <<< 4) - (e3 <<< 6);
  wire signed [23:0] r3 = p3 + 24'sd2;
  wire signed [19:0] t3 = r3 >>> 2;
  wire signed [25:0] p4; // 569 / 2^9
  wire signed [25:0] e4 = x4;
  assign p4 = (e4 <<< 0) + (e4 <<< 6) + (e4 <<< 9) - (e4 <<< 3);
  wire signed [26:0] r4 = p4 + 27'sd8;
  wire signed [19:0] t4 = r4 >>> 4;
  wire signed [22:0] p5; // -87 / 2^7
  wire signed [22:0] e5 = x5;
  assign p5 = (e5 <<< 0) + (e5 <<< 3) + (e5 <<< 5) - (e5 <<< 7);
  wire signed [23:0] r5 = p5 + 24'sd2;
  wire signed [19:0] t5 = r5 >>> 2;
  wire signed [23:0] p6; // 115 / 2^8
  wire signed [23:0] e6 = x6;
  assign p6 = (e6 <<< 2) + (e6 <<< 7) - (e6 <<< 0) - (e6 <<< 4);
  wire signed [24:0] r6 = p6 + 25'sd4;
  wire signed [19:0] t6 = r6 >>> 3;
  wire signed [23:0] p7; // -69 / 2^8
  wire signed [23:0] e7 = x7;
  assign p7 = - (e7 <<< 0) - (e7 <<< 2) - (e7 <<< 6);
  wire signed [24:0] r7 = p7 + 25'sd4;
  wire signed [19:0] t7 = r7 >>> 3;
  wire signed [24:0] p8; // 319 / 2^9
  wire signed [24:0] e8 = y0;
  assign p8 = (e8 <<< 6) + (e8 <<< 8) - (e8 <<< 0);
  wire signed [25:0] r8 = p8 + 26'sd4;
  wire signed [19:0] t8 = r8 >>> 3;
  wire signed [25:0] p9; // -519 / 2^9
  wire signed [25:0] e9 = y1;
  assign p9 = (e9 <<< 0) - (e9 <<< 3) - (e9 <<< 9);
  wire signed [26:0] r9 = p9 + 27'sd4;
  wire signed [19:0] t9 = r9 >>> 3;
  wire signed [23:0] p10; // 157 / 2^8
  wire signed [23:0] e10 = y2;
  assign p10 = (e10 <<< 0) + (e10 <<< 5) + (e10 <<< 7) - (e10 <<< 2);
  wire signed [24:0] r10 = p10 + 25'sd2;
  wire signed [19:0] t10 = r10 >>> 2;
  wire signed [22:0] p11; // -85 / 2^7
  wire signed [22:0] e11 = y3;
  assign p11 = - (e11 <<< 0) - (e11 <<< 2) - (e11 <<< 4) - (e11 <<< 6);
  wire signed [23:0] r11 = p11 + 24'sd1;
  wire signed [19:0] t11 = r11 >>> 1;
  wire signed [20:0] p12; // 13 / 2^5
  wire signed [20:0] e12 = y4;
  assign p12 = (e12 <<< 0) + (e12 <<< 4) - (e12 <<< 2);
  wire signed [19:0] e_12 = p12;
  wire signed [19:0] t12 = e_12 <<< 1;
  wire signed [20:0] p13; // -3 / 2^5
  wire signed [20:0] e13 = y5;
  assign p13 = (e13 <<< 0) - (e13 <<< 2);
  wire signed [19:0] e_13 = p13;
  wire signed [19:0] t13 = e_13 <<< 1;
  wire signed [24:0] p14; // 25 / 2^9
  wire signed [24:0] e14 = y6;
  assign p14 = (e14 <<< 0) + (e14 <<< 5) - (e14 <<< 3);
  wire signed [25:0] r14 = p14 + 26'sd4;
  wire signed [19:0] t14 = r14 >>> 3;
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
