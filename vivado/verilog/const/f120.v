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
  wire signed [22:0] p2; // 1 / 2^7
  assign p2 = x2 * 9'sd1;
  wire signed [23:0] e_2 = p2;
  wire signed [23:0] t2 = e_2 <<< 2;
  wire signed [22:0] p3; // 5 / 2^7
  assign p3 = x3 * 9'sd5;
  wire signed [23:0] e_3 = p3;
  wire signed [23:0] t3 = e_3 <<< 2;
  wire signed [22:0] p4; // 5 / 2^7
  assign p4 = x4 * 9'sd5;
  wire signed [23:0] e_4 = p4;
  wire signed [23:0] t4 = e_4 <<< 2;
  wire signed [22:0] p5; // 11 / 2^7
  assign p5 = x5 * 9'sd11;
  wire signed [23:0] e_5 = p5;
  wire signed [23:0] t5 = e_5 <<< 2;
  wire signed [22:0] p6; // 3 / 2^7
  assign p6 = x6 * 9'sd3;
  wire signed [23:0] e_6 = p6;
  wire signed [23:0] t6 = e_6 <<< 2;
  wire signed [22:0] p7; // 7 / 2^7
  assign p7 = x7 * 9'sd7;
  wire signed [23:0] e_7 = p7;
  wire signed [23:0] t7 = e_7 <<< 2;
  wire signed [28:0] p8; // 361 / 2^7
  assign p8 = y0 * 11'sd361;
  wire signed [29:0] r8 = p8 + 30'sd1;
  wire signed [23:0] t8 = r8 >>> 1;
  wire signed [29:0] p9; // -629 / 2^7
  assign p9 = y1 * -12'sd629;
  wire signed [30:0] r9 = p9 + 31'sd1;
  wire signed [23:0] t9 = r9 >>> 1;
  wire signed [29:0] p10; // 707 / 2^7
  assign p10 = y2 * 12'sd707;
  wire signed [30:0] r10 = p10 + 31'sd1;
  wire signed [23:0] t10 = r10 >>> 1;
  wire signed [25:0] p11; // -35 / 2^3
  assign p11 = y3 * -8'sd35;
  wire signed [23:0] e_11 = p11;
  wire signed [23:0] t11 = e_11 <<< 3;
  wire signed [27:0] p12; // 151 / 2^6
  assign p12 = y4 * 10'sd151;
  wire signed [23:0] e_12 = p12;
  wire signed [23:0] t12 = e_12 <<< 0;
  wire signed [23:0] p13; // -13 / 2^4
  assign p13 = y5 * -6'sd13;
  wire signed [23:0] e_13 = p13;
  wire signed [23:0] t13 = e_13 <<< 2;
  wire signed [25:0] p14; // 9 / 2^6
  assign p14 = y6 * 8'sd9;
  wire signed [23:0] e_14 = p14;
  wire signed [23:0] t14 = e_14 <<< 0;
  wire signed [23:0] s = t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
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
