// x : 13 bits dont 5 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 13 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [15:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [12:0] x6;
  reg signed [12:0] x7;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  reg signed [15:0] y4;
  reg signed [15:0] y5;
  reg signed [15:0] y6;
  wire signed [18:0] p3; // 1 / 2^4
  assign p3 = x3 * 6'sd1;
  wire signed [21:0] e_3 = p3;
  wire signed [21:0] t3 = e_3 <<< 4;
  wire signed [17:0] p4; // 1 / 2^3
  assign p4 = x4 * 5'sd1;
  wire signed [21:0] e_4 = p4;
  wire signed [21:0] t4 = e_4 <<< 5;
  wire signed [18:0] p5; // 3 / 2^4
  assign p5 = x5 * 6'sd3;
  wire signed [21:0] e_5 = p5;
  wire signed [21:0] t5 = e_5 <<< 4;
  wire signed [16:0] p6; // 1 / 2^2
  assign p6 = x6 * 4'sd1;
  wire signed [21:0] e_6 = p6;
  wire signed [21:0] t6 = e_6 <<< 6;
  wire signed [17:0] p7; // 1 / 2^3
  assign p7 = x7 * 5'sd1;
  wire signed [21:0] e_7 = p7;
  wire signed [21:0] t7 = e_7 <<< 5;
  wire signed [18:0] p8; // 1 / 2^1
  assign p8 = y0 * 3'sd1;
  wire signed [21:0] e_8 = p8;
  wire signed [21:0] t8 = e_8 <<< 5;
  wire signed [20:0] p9; // 3 / 2^3
  assign p9 = y1 * 5'sd3;
  wire signed [21:0] e_9 = p9;
  wire signed [21:0] t9 = e_9 <<< 3;
  wire signed [21:0] p10; // -11 / 2^3
  assign p10 = y2 * -6'sd11;
  wire signed [21:0] e_10 = p10;
  wire signed [21:0] t10 = e_10 <<< 3;
  wire signed [19:0] p11; // 3 / 2^2
  assign p11 = y3 * 4'sd3;
  wire signed [21:0] e_11 = p11;
  wire signed [21:0] t11 = e_11 <<< 4;
  wire signed [19:0] p12; // 1 / 2^2
  assign p12 = y4 * 4'sd1;
  wire signed [21:0] e_12 = p12;
  wire signed [21:0] t12 = e_12 <<< 4;
  wire signed [20:0] p13; // -5 / 2^3
  assign p13 = y5 * -5'sd5;
  wire signed [21:0] e_13 = p13;
  wire signed [21:0] t13 = e_13 <<< 3;
  wire signed [21:0] p14; // 5 / 2^4
  assign p14 = y6 * 6'sd5;
  wire signed [21:0] e_14 = p14;
  wire signed [21:0] t14 = e_14 <<< 2;
  wire signed [21:0] s = t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
  wire signed [21:0] sr = s + 22'sd32;
  wire signed [15:0] yn = sr >>> 6;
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
