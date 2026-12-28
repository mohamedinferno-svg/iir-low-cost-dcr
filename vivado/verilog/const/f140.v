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
  assign p0 = x0 * 10'sd27;
  wire signed [21:0] e_0 = p0;
  wire signed [21:0] t0 = e_0 <<< 0;
  wire signed [20:0] p1; // -25 / 2^6
  assign p1 = x1 * -8'sd25;
  wire signed [21:0] e_1 = p1;
  wire signed [21:0] t1 = e_1 <<< 2;
  wire signed [21:0] p2; // 103 / 2^7
  assign p2 = x2 * 9'sd103;
  wire signed [21:0] e_2 = p2;
  wire signed [21:0] t2 = e_2 <<< 1;
  wire signed [21:0] p3; // -69 / 2^6
  assign p3 = x3 * -9'sd69;
  wire signed [21:0] e_3 = p3;
  wire signed [21:0] t3 = e_3 <<< 2;
  wire signed [15:0] p4; // 1 / 2^0
  assign p4 = x4 * 3'sd1;
  wire signed [21:0] e_4 = p4;
  wire signed [21:0] t4 = e_4 <<< 8;
  wire signed [25:0] p5; // -1309 / 2^11
  assign p5 = x5 * -13'sd1309;
  wire signed [26:0] r5 = p5 + 27'sd4;
  wire signed [21:0] t5 = r5 >>> 3;
  wire signed [22:0] p6; // 67 / 2^8
  assign p6 = x6 * 10'sd67;
  wire signed [21:0] e_6 = p6;
  wire signed [21:0] t6 = e_6 <<< 0;
  wire signed [21:0] p7; // -7 / 2^7
  assign p7 = x7 * -9'sd7;
  wire signed [21:0] e_7 = p7;
  wire signed [21:0] t7 = e_7 <<< 1;
  wire signed [27:0] p8; // 211 / 2^9
  assign p8 = y0 * 11'sd211;
  wire signed [28:0] r8 = p8 + 29'sd8;
  wire signed [21:0] t8 = r8 >>> 4;
  wire signed [27:0] p9; // -431 / 2^8
  assign p9 = y1 * -11'sd431;
  wire signed [28:0] r9 = p9 + 29'sd4;
  wire signed [21:0] t9 = r9 >>> 3;
  wire signed [22:0] p10; // 5 / 2^4
  assign p10 = y2 * 6'sd5;
  wire signed [21:0] e_10 = p10;
  wire signed [21:0] t10 = e_10 <<< 1;
  wire signed [25:0] p11; // -105 / 2^7
  assign p11 = y3 * -9'sd105;
  wire signed [26:0] r11 = p11 + 27'sd2;
  wire signed [21:0] t11 = r11 >>> 2;
  wire signed [25:0] p13; // -15 / 2^7
  assign p13 = y5 * -9'sd15;
  wire signed [26:0] r13 = p13 + 27'sd2;
  wire signed [21:0] t13 = r13 >>> 2;
  wire signed [26:0] p14; // -3 / 2^8
  assign p14 = y6 * -10'sd3;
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
