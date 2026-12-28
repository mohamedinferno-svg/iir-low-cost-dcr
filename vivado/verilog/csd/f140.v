// x : 13 bits dont 5 de fraction ; y : 17 bits dont 8 de fraction ; accumulateur : 13 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [16:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [12:0] x6;
  reg signed [12:0] x7;
  reg signed [16:0] y0;
  reg signed [16:0] y1;
  reg signed [16:0] y2;
  reg signed [16:0] y3;
  reg signed [16:0] y4;
  reg signed [16:0] y5;
  reg signed [16:0] y6;
  wire signed [22:0] p0; // 27 / 2^8
  wire signed [22:0] e0 = x0;
  assign p0 = (e0 <<< 5) - (e0 <<< 0) - (e0 <<< 2);
  wire signed [21:0] e_0 = p0;
  wire signed [21:0] t0 = e_0 <<< 0;
  wire signed [20:0] p1; // -25 / 2^6
  wire signed [20:0] e1 = x1;
  assign p1 = (e1 <<< 3) - (e1 <<< 0) - (e1 <<< 5);
  wire signed [21:0] e_1 = p1;
  wire signed [21:0] t1 = e_1 <<< 2;
  wire signed [21:0] p2; // 103 / 2^7
  wire signed [21:0] e2 = x2;
  assign p2 = (e2 <<< 3) + (e2 <<< 7) - (e2 <<< 0) - (e2 <<< 5);
  wire signed [21:0] e_2 = p2;
  wire signed [21:0] t2 = e_2 <<< 1;
  wire signed [21:0] p3; // -69 / 2^6
  wire signed [21:0] e3 = x3;
  assign p3 = - (e3 <<< 0) - (e3 <<< 2) - (e3 <<< 6);
  wire signed [21:0] e_3 = p3;
  wire signed [21:0] t3 = e_3 <<< 2;
  wire signed [15:0] p4; // 1 / 2^0
  wire signed [15:0] e4 = x4;
  assign p4 = (e4 <<< 0);
  wire signed [21:0] e_4 = p4;
  wire signed [21:0] t4 = e_4 <<< 8;
  wire signed [25:0] p5; // -1309 / 2^11
  wire signed [25:0] e5 = x5;
  assign p5 = (e5 <<< 2) - (e5 <<< 0) - (e5 <<< 5) - (e5 <<< 8) - (e5 <<< 10);
  wire signed [26:0] r5 = p5 + 27'sd4;
  wire signed [21:0] t5 = r5 >>> 3;
  wire signed [22:0] p6; // 67 / 2^8
  wire signed [22:0] e6 = x6;
  assign p6 = (e6 <<< 2) + (e6 <<< 6) - (e6 <<< 0);
  wire signed [21:0] e_6 = p6;
  wire signed [21:0] t6 = e_6 <<< 0;
  wire signed [21:0] p7; // -7 / 2^7
  wire signed [21:0] e7 = x7;
  assign p7 = (e7 <<< 0) - (e7 <<< 3);
  wire signed [21:0] e_7 = p7;
  wire signed [21:0] t7 = e_7 <<< 1;
  wire signed [27:0] p8; // 211 / 2^9
  wire signed [27:0] e8 = y0;
  assign p8 = (e8 <<< 2) + (e8 <<< 4) + (e8 <<< 8) - (e8 <<< 0) - (e8 <<< 6);
  wire signed [28:0] r8 = p8 + 29'sd8;
  wire signed [21:0] t8 = r8 >>> 4;
  wire signed [27:0] p9; // -431 / 2^8
  wire signed [27:0] e9 = y1;
  assign p9 = (e9 <<< 0) + (e9 <<< 4) + (e9 <<< 6) - (e9 <<< 9);
  wire signed [28:0] r9 = p9 + 29'sd4;
  wire signed [21:0] t9 = r9 >>> 3;
  wire signed [22:0] p10; // 5 / 2^4
  wire signed [22:0] e10 = y2;
  assign p10 = (e10 <<< 0) + (e10 <<< 2);
  wire signed [21:0] e_10 = p10;
  wire signed [21:0] t10 = e_10 <<< 1;
  wire signed [25:0] p11; // -105 / 2^7
  wire signed [25:0] e11 = y3;
  assign p11 = (e11 <<< 5) - (e11 <<< 0) - (e11 <<< 3) - (e11 <<< 7);
  wire signed [26:0] r11 = p11 + 27'sd2;
  wire signed [21:0] t11 = r11 >>> 2;
  wire signed [25:0] p13; // -15 / 2^7
  wire signed [25:0] e13 = y5;
  assign p13 = (e13 <<< 0) - (e13 <<< 4);
  wire signed [26:0] r13 = p13 + 27'sd2;
  wire signed [21:0] t13 = r13 >>> 2;
  wire signed [26:0] p14; // -3 / 2^8
  wire signed [26:0] e14 = y6;
  assign p14 = (e14 <<< 0) - (e14 <<< 2);
  wire signed [27:0] r14 = p14 + 28'sd4;
  wire signed [21:0] t14 = r14 >>> 3;
  wire signed [21:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t13 + t14;
  wire signed [21:0] sr = s + 22'sd16;
  wire signed [16:0] yn = sr >>> 5;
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
