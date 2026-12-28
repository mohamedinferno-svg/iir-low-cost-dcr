// x : 14 bits dont 6 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [5:0] c0, // 9 / 2^5
  input signed [5:0] c1, // -5 / 2^5
  input signed [4:0] c2, // 15 / 2^4
  input signed [5:0] c3, // -19 / 2^5
  input signed [4:0] c4, // 9 / 2^3
  input signed [4:0] c5, // -11 / 2^4
  input signed [4:0] c6, // 7 / 2^4
  input signed [5:0] c7, // -9 / 2^5
  input signed [3:0] c8, // 5 / 2^3
  input signed [1:0] c9, // -1 / 2^0
  input signed [3:0] c10, // 5 / 2^3
  input signed [5:0] c11, // -21 / 2^5
  input signed [5:0] c12, // 13 / 2^5
  input signed [5:0] c13, // -3 / 2^5
  input signed [4:0] c14, // 1 / 2^4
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
  assign p0 = x0 * c0;
  wire signed [19:0] e_0 = p0;
  wire signed [19:0] t0 = e_0 <<< 0;
  wire signed [20:0] p1; // -5 / 2^5
  assign p1 = x1 * c1;
  wire signed [19:0] e_1 = p1;
  wire signed [19:0] t1 = e_1 <<< 0;
  wire signed [19:0] p2; // 15 / 2^4
  assign p2 = x2 * c2;
  wire signed [19:0] e_2 = p2;
  wire signed [19:0] t2 = e_2 <<< 1;
  wire signed [20:0] p3; // -19 / 2^5
  assign p3 = x3 * c3;
  wire signed [19:0] e_3 = p3;
  wire signed [19:0] t3 = e_3 <<< 0;
  wire signed [19:0] p4; // 9 / 2^3
  assign p4 = x4 * c4;
  wire signed [19:0] e_4 = p4;
  wire signed [19:0] t4 = e_4 <<< 2;
  wire signed [19:0] p5; // -11 / 2^4
  assign p5 = x5 * c5;
  wire signed [19:0] e_5 = p5;
  wire signed [19:0] t5 = e_5 <<< 1;
  wire signed [19:0] p6; // 7 / 2^4
  assign p6 = x6 * c6;
  wire signed [19:0] e_6 = p6;
  wire signed [19:0] t6 = e_6 <<< 1;
  wire signed [20:0] p7; // -9 / 2^5
  assign p7 = x7 * c7;
  wire signed [19:0] e_7 = p7;
  wire signed [19:0] t7 = e_7 <<< 0;
  wire signed [18:0] p8; // 5 / 2^3
  assign p8 = y0 * c8;
  wire signed [19:0] e_8 = p8;
  wire signed [19:0] t8 = e_8 <<< 3;
  wire signed [16:0] p9; // -1 / 2^0
  assign p9 = y1 * c9;
  wire signed [19:0] e_9 = p9;
  wire signed [19:0] t9 = e_9 <<< 6;
  wire signed [18:0] p10; // 5 / 2^3
  assign p10 = y2 * c10;
  wire signed [19:0] e_10 = p10;
  wire signed [19:0] t10 = e_10 <<< 3;
  wire signed [20:0] p11; // -21 / 2^5
  assign p11 = y3 * c11;
  wire signed [19:0] e_11 = p11;
  wire signed [19:0] t11 = e_11 <<< 1;
  wire signed [20:0] p12; // 13 / 2^5
  assign p12 = y4 * c12;
  wire signed [19:0] e_12 = p12;
  wire signed [19:0] t12 = e_12 <<< 1;
  wire signed [20:0] p13; // -3 / 2^5
  assign p13 = y5 * c13;
  wire signed [19:0] e_13 = p13;
  wire signed [19:0] t13 = e_13 <<< 1;
  wire signed [19:0] p14; // 1 / 2^4
  assign p14 = y6 * c14;
  wire signed [19:0] e_14 = p14;
  wire signed [19:0] t14 = e_14 <<< 2;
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
