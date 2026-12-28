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
  wire signed [25:0] p1; // 3 / 2^10
  wire signed [25:0] e1 = x1;
  assign p1 = (e1 <<< 2) - (e1 <<< 0);
  wire signed [26:0] r1 = p1 + 27'sd1;
  wire signed [23:0] t1 = r1 >>> 1;
  wire signed [24:0] p2; // 7 / 2^9
  wire signed [24:0] e2 = x2;
  assign p2 = (e2 <<< 3) - (e2 <<< 0);
  wire signed [23:0] e_2 = p2;
  wire signed [23:0] t2 = e_2 <<< 0;
  wire signed [26:0] p3; // 63 / 2^11
  wire signed [26:0] e3 = x3;
  assign p3 = (e3 <<< 6) - (e3 <<< 0);
  wire signed [27:0] r3 = p3 + 28'sd2;
  wire signed [23:0] t3 = r3 >>> 2;
  wire signed [21:0] p4; // 3 / 2^6
  wire signed [21:0] e4 = x4;
  assign p4 = (e4 <<< 2) - (e4 <<< 0);
  wire signed [23:0] e_4 = p4;
  wire signed [23:0] t4 = e_4 <<< 3;
  wire signed [23:0] p5; // 19 / 2^8
  wire signed [23:0] e5 = x5;
  assign p5 = (e5 <<< 2) + (e5 <<< 4) - (e5 <<< 0);
  wire signed [23:0] e_5 = p5;
  wire signed [23:0] t5 = e_5 <<< 1;
  wire signed [23:0] p6; // 7 / 2^8
  wire signed [23:0] e6 = x6;
  assign p6 = (e6 <<< 3) - (e6 <<< 0);
  wire signed [23:0] e_6 = p6;
  wire signed [23:0] t6 = e_6 <<< 1;
  wire signed [25:0] p7; // 49 / 2^10
  wire signed [25:0] e7 = x7;
  assign p7 = (e7 <<< 0) + (e7 <<< 6) - (e7 <<< 4);
  wire signed [26:0] r7 = p7 + 27'sd1;
  wire signed [23:0] t7 = r7 >>> 1;
  wire signed [27:0] p8; // 181 / 2^6
  wire signed [27:0] e8 = y0;
  assign p8 = (e8 <<< 0) + (e8 <<< 2) + (e8 <<< 8) - (e8 <<< 4) - (e8 <<< 6);
  wire signed [23:0] e_8 = p8;
  wire signed [23:0] t8 = e_8 <<< 0;
  wire signed [32:0] p9; // -5057 / 2^10
  wire signed [32:0] e9 = y1;
  assign p9 = (e9 <<< 6) - (e9 <<< 0) - (e9 <<< 10) - (e9 <<< 12);
  wire signed [33:0] r9 = p9 + 34'sd8;
  wire signed [23:0] t9 = r9 >>> 4;
  wire signed [32:0] p10; // 5699 / 2^10
  wire signed [32:0] e10 = y2;
  assign p10 = (e10 <<< 2) + (e10 <<< 6) + (e10 <<< 13) - (e10 <<< 0) - (e10 <<< 9) - (e10 <<< 11);
  wire signed [33:0] r10 = p10 + 34'sd8;
  wire signed [23:0] t10 = r10 >>> 4;
  wire signed [31:0] p11; // -2259 / 2^9
  wire signed [31:0] e11 = y3;
  assign p11 = (e11 <<< 0) + (e11 <<< 6) - (e11 <<< 2) - (e11 <<< 4) - (e11 <<< 8) - (e11 <<< 11);
  wire signed [32:0] r11 = p11 + 33'sd4;
  wire signed [23:0] t11 = r11 >>> 3;
  wire signed [27:0] p12; // 153 / 2^6
  wire signed [27:0] e12 = y4;
  assign p12 = (e12 <<< 0) + (e12 <<< 5) + (e12 <<< 7) - (e12 <<< 3);
  wire signed [23:0] e_12 = p12;
  wire signed [23:0] t12 = e_12 <<< 0;
  wire signed [29:0] p13; // -845 / 2^10
  wire signed [29:0] e13 = y5;
  assign p13 = (e13 <<< 2) + (e13 <<< 8) - (e13 <<< 0) - (e13 <<< 4) - (e13 <<< 6) - (e13 <<< 10);
  wire signed [30:0] r13 = p13 + 31'sd8;
  wire signed [23:0] t13 = r13 >>> 4;
  wire signed [29:0] p14; // 145 / 2^10
  wire signed [29:0] e14 = y6;
  assign p14 = (e14 <<< 0) + (e14 <<< 4) + (e14 <<< 7);
  wire signed [30:0] r14 = p14 + 31'sd8;
  wire signed [23:0] t14 = r14 >>> 4;
  wire signed [23:0] s = t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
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
