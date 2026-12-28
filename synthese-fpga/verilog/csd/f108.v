// x : 13 bits dont 5 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [14:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [12:0] x6;
  reg signed [12:0] x7;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  reg signed [14:0] y4;
  reg signed [14:0] y5;
  reg signed [14:0] y6;
  wire signed [24:0] p0; // 5 / 2^10
  wire signed [24:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 2);
  wire signed [25:0] r0 = p0 + 26'sd8;
  wire signed [19:0] t0 = r0 >>> 4;
  wire signed [23:0] p1; // 21 / 2^9
  wire signed [23:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 2) + (e1 <<< 4);
  wire signed [24:0] r1 = p1 + 25'sd4;
  wire signed [19:0] t1 = r1 >>> 3;
  wire signed [23:0] p2; // 77 / 2^9
  wire signed [23:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 4) + (e2 <<< 6) - (e2 <<< 2);
  wire signed [24:0] r2 = p2 + 25'sd4;
  wire signed [19:0] t2 = r2 >>> 3;
  wire signed [23:0] p3; // 163 / 2^9
  wire signed [23:0] e3 = x3;
  assign p3 = (e3 <<< 2) + (e3 <<< 5) + (e3 <<< 7) - (e3 <<< 0);
  wire signed [24:0] r3 = p3 + 25'sd4;
  wire signed [19:0] t3 = r3 >>> 3;
  wire signed [20:0] p4; // 27 / 2^6
  wire signed [20:0] e4 = x4;
  assign p4 = (e4 <<< 5) - (e4 <<< 0) - (e4 <<< 2);
  wire signed [19:0] e_4 = p4;
  wire signed [19:0] t4 = e_4 <<< 0;
  wire signed [21:0] p5; // 45 / 2^7
  wire signed [21:0] e5 = x5;
  assign p5 = (e5 <<< 0) + (e5 <<< 6) - (e5 <<< 2) - (e5 <<< 4);
  wire signed [22:0] r5 = p5 + 23'sd1;
  wire signed [19:0] t5 = r5 >>> 1;
  wire signed [24:0] p6; // 179 / 2^10
  wire signed [24:0] e6 = x6;
  assign p6 = (e6 <<< 2) + (e6 <<< 8) - (e6 <<< 0) - (e6 <<< 4) - (e6 <<< 6);
  wire signed [25:0] r6 = p6 + 26'sd8;
  wire signed [19:0] t6 = r6 >>> 4;
  wire signed [23:0] p7; // 21 / 2^9
  wire signed [23:0] e7 = x7;
  assign p7 = (e7 <<< 0) + (e7 <<< 2) + (e7 <<< 4);
  wire signed [24:0] r7 = p7 + 25'sd4;
  wire signed [19:0] t7 = r7 >>> 3;
  wire signed [23:0] p8; // 43 / 2^7
  wire signed [23:0] e8 = y0;
  assign p8 = (e8 <<< 6) - (e8 <<< 0) - (e8 <<< 2) - (e8 <<< 4);
  wire signed [24:0] r8 = p8 + 25'sd2;
  wire signed [19:0] t8 = r8 >>> 2;
  wire signed [25:0] p9; // -347 / 2^9
  wire signed [25:0] e9 = y1;
  assign p9 = (e9 <<< 0) + (e9 <<< 2) + (e9 <<< 5) + (e9 <<< 7) - (e9 <<< 9);
  wire signed [26:0] r9 = p9 + 27'sd8;
  wire signed [19:0] t9 = r9 >>> 4;
  wire signed [22:0] p10; // -13 / 2^6
  wire signed [22:0] e10 = y2;
  assign p10 = (e10 <<< 2) - (e10 <<< 0) - (e10 <<< 4);
  wire signed [23:0] r10 = p10 + 24'sd1;
  wire signed [19:0] t10 = r10 >>> 1;
  wire signed [25:0] p11; // 103 / 2^9
  wire signed [25:0] e11 = y3;
  assign p11 = (e11 <<< 3) + (e11 <<< 7) - (e11 <<< 0) - (e11 <<< 5);
  wire signed [26:0] r11 = p11 + 27'sd8;
  wire signed [19:0] t11 = r11 >>> 4;
  wire signed [24:0] p12; // -59 / 2^8
  wire signed [24:0] e12 = y4;
  assign p12 = (e12 <<< 0) + (e12 <<< 2) - (e12 <<< 6);
  wire signed [25:0] r12 = p12 + 26'sd4;
  wire signed [19:0] t12 = r12 >>> 3;
  wire signed [24:0] p13; // 23 / 2^8
  wire signed [24:0] e13 = y5;
  assign p13 = (e13 <<< 5) - (e13 <<< 0) - (e13 <<< 3);
  wire signed [25:0] r13 = p13 + 26'sd4;
  wire signed [19:0] t13 = r13 >>> 3;
  wire signed [24:0] p14; // -5 / 2^8
  wire signed [24:0] e14 = y6;
  assign p14 = - (e14 <<< 0) - (e14 <<< 2);
  wire signed [25:0] r14 = p14 + 26'sd4;
  wire signed [19:0] t14 = r14 >>> 3;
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
