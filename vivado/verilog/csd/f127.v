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
  wire signed [26:0] e0 = x0;
  assign p0 = (e0 <<< 0);
  wire signed [27:0] r0 = p0 + 28'sd2;
  wire signed [23:0] t0 = r0 >>> 2;
  wire signed [26:0] p1; // 7 / 2^11
  wire signed [26:0] e1 = x1;
  assign p1 = (e1 <<< 3) - (e1 <<< 0);
  wire signed [27:0] r1 = p1 + 28'sd2;
  wire signed [23:0] t1 = r1 >>> 2;
  wire signed [26:0] p2; // 23 / 2^11
  wire signed [26:0] e2 = x2;
  assign p2 = (e2 <<< 5) - (e2 <<< 0) - (e2 <<< 3);
  wire signed [27:0] r2 = p2 + 28'sd2;
  wire signed [23:0] t2 = r2 >>> 2;
  wire signed [26:0] p3; // 77 / 2^11
  wire signed [26:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 4) + (e3 <<< 6) - (e3 <<< 2);
  wire signed [27:0] r3 = p3 + 28'sd2;
  wire signed [23:0] t3 = r3 >>> 2;
  wire signed [24:0] p4; // 19 / 2^9
  wire signed [24:0] e4 = x4;
  assign p4 = (e4 <<< 2) + (e4 <<< 4) - (e4 <<< 0);
  wire signed [23:0] e_4 = p4;
  wire signed [23:0] t4 = e_4 <<< 0;
  wire signed [26:0] p5; // 173 / 2^11
  wire signed [26:0] e5 = x5;
  assign p5 = (e5 <<< 0) + (e5 <<< 8) - (e5 <<< 2) - (e5 <<< 4) - (e5 <<< 6);
  wire signed [27:0] r5 = p5 + 28'sd2;
  wire signed [23:0] t5 = r5 >>> 2;
  wire signed [24:0] p6; // 11 / 2^9
  wire signed [24:0] e6 = x6;
  assign p6 = (e6 <<< 4) - (e6 <<< 0) - (e6 <<< 2);
  wire signed [23:0] e_6 = p6;
  wire signed [23:0] t6 = e_6 <<< 0;
  wire signed [23:0] p7; // 13 / 2^8
  wire signed [23:0] e7 = x7;
  assign p7 = (e7 <<< 0) + (e7 <<< 4) - (e7 <<< 2);
  wire signed [23:0] e_7 = p7;
  wire signed [23:0] t7 = e_7 <<< 1;
  wire signed [32:0] p8; // 5777 / 2^11
  wire signed [32:0] e8 = y0;
  assign p8 = (e8 <<< 0) + (e8 <<< 4) + (e8 <<< 7) + (e8 <<< 13) - (e8 <<< 9) - (e8 <<< 11);
  wire signed [33:0] r8 = p8 + 34'sd16;
  wire signed [23:0] t8 = r8 >>> 5;
  wire signed [33:0] p9; // -10077 / 2^11
  wire signed [33:0] e9 = y1;
  assign p9 = (e9 <<< 2) + (e9 <<< 5) + (e9 <<< 7) - (e9 <<< 0) - (e9 <<< 11) - (e9 <<< 13);
  wire signed [34:0] r9 = p9 + 35'sd16;
  wire signed [23:0] t9 = r9 >>> 5;
  wire signed [31:0] p10; // 2835 / 2^9
  wire signed [31:0] e10 = y2;
  assign p10 = (e10 <<< 2) + (e10 <<< 4) + (e10 <<< 12) - (e10 <<< 0) - (e10 <<< 8) - (e10 <<< 10);
  wire signed [32:0] r10 = p10 + 33'sd4;
  wire signed [23:0] t10 = r10 >>> 3;
  wire signed [33:0] p11; // -8979 / 2^11
  wire signed [33:0] e11 = y3;
  assign p11 = (e11 <<< 0) + (e11 <<< 8) - (e11 <<< 2) - (e11 <<< 4) - (e11 <<< 10) - (e11 <<< 13);
  wire signed [34:0] r11 = p11 + 35'sd16;
  wire signed [23:0] t11 = r11 >>> 5;
  wire signed [32:0] p12; // 4857 / 2^11
  wire signed [32:0] e12 = y4;
  assign p12 = (e12 <<< 0) + (e12 <<< 10) + (e12 <<< 12) - (e12 <<< 3) - (e12 <<< 8);
  wire signed [33:0] r12 = p12 + 34'sd16;
  wire signed [23:0] t12 = r12 >>> 5;
  wire signed [29:0] p13; // -837 / 2^10
  wire signed [29:0] e13 = y5;
  assign p13 = (e13 <<< 8) - (e13 <<< 0) - (e13 <<< 2) - (e13 <<< 6) - (e13 <<< 10);
  wire signed [30:0] r13 = p13 + 31'sd8;
  wire signed [23:0] t13 = r13 >>> 4;
  wire signed [29:0] p14; // 143 / 2^10
  wire signed [29:0] e14 = y6;
  assign p14 = (e14 <<< 4) + (e14 <<< 7) - (e14 <<< 0);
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
