// x : 14 bits dont 6 de fraction ; y : 18 bits dont 9 de fraction ; accumulateur : 14 bits de fraction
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
  wire signed [24:0] p0; // 1 / 2^9
  assign p0 = x0 * 11'sd1;
  wire signed [25:0] r0 = p0 + 26'sd1;
  wire signed [22:0] t0 = r0 >>> 1;
  wire signed [21:0] p2; // 1 / 2^6
  assign p2 = x2 * 8'sd1;
  wire signed [22:0] e_2 = p2;
  wire signed [22:0] t2 = e_2 <<< 2;
  wire signed [23:0] p3; // 9 / 2^8
  assign p3 = x3 * 10'sd9;
  wire signed [22:0] e_3 = p3;
  wire signed [22:0] t3 = e_3 <<< 0;
  wire signed [22:0] p4; // 5 / 2^7
  assign p4 = x4 * 9'sd5;
  wire signed [22:0] e_4 = p4;
  wire signed [22:0] t4 = e_4 <<< 1;
  wire signed [22:0] p5; // 11 / 2^7
  assign p5 = x5 * 9'sd11;
  wire signed [22:0] e_5 = p5;
  wire signed [22:0] t5 = e_5 <<< 1;
  wire signed [22:0] p6; // 3 / 2^7
  assign p6 = x6 * 9'sd3;
  wire signed [22:0] e_6 = p6;
  wire signed [22:0] t6 = e_6 <<< 1;
  wire signed [23:0] p7; // 13 / 2^8
  assign p7 = x7 * 10'sd13;
  wire signed [22:0] e_7 = p7;
  wire signed [22:0] t7 = e_7 <<< 0;
  wire signed [26:0] p8; // 89 / 2^5
  assign p8 = y0 * 9'sd89;
  wire signed [22:0] e_8 = p8;
  wire signed [22:0] t8 = e_8 <<< 0;
  wire signed [30:0] p9; // -1229 / 2^8
  assign p9 = y1 * -13'sd1229;
  wire signed [31:0] r9 = p9 + 32'sd4;
  wire signed [22:0] t9 = r9 >>> 3;
  wire signed [33:0] p10; // 10925 / 2^11
  assign p10 = y2 * 16'sd10925;
  wire signed [34:0] r10 = p10 + 35'sd32;
  wire signed [22:0] t10 = r10 >>> 6;
  wire signed [30:0] p11; // -1067 / 2^8
  assign p11 = y3 * -13'sd1067;
  wire signed [31:0] r11 = p11 + 32'sd4;
  wire signed [22:0] t11 = r11 >>> 3;
  wire signed [26:0] p12; // 71 / 2^5
  assign p12 = y4 * 9'sd71;
  wire signed [22:0] e_12 = p12;
  wire signed [22:0] t12 = e_12 <<< 0;
  wire signed [21:0] p13; // -3 / 2^2
  assign p13 = y5 * -4'sd3;
  wire signed [22:0] e_13 = p13;
  wire signed [22:0] t13 = e_13 <<< 3;
  wire signed [22:0] p14; // 1 / 2^3
  assign p14 = y6 * 5'sd1;
  wire signed [22:0] e_14 = p14;
  wire signed [22:0] t14 = e_14 <<< 2;
  wire signed [22:0] s = t0 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
  wire signed [22:0] sr = s + 23'sd16;
  wire signed [17:0] yn = sr >>> 5;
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
