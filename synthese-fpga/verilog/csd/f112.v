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
  wire signed [20:0] p0; // 9 / 2^5
  wire signed [20:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 3);
  wire signed [19:0] e_0 = p0;
  wire signed [19:0] t0 = e_0 <<< 0;
  wire signed [20:0] p1; // -5 / 2^5
  wire signed [20:0] e1 = x1;
  assign p1 = - (e1 <<< 0) - (e1 <<< 2);
  wire signed [19:0] e_1 = p1;
  wire signed [19:0] t1 = e_1 <<< 0;
  wire signed [19:0] p2; // 15 / 2^4
  wire signed [19:0] e2 = x2;
  assign p2 = (e2 <<< 4) - (e2 <<< 0);
  wire signed [19:0] e_2 = p2;
  wire signed [19:0] t2 = e_2 <<< 1;
  wire signed [20:0] p3; // -19 / 2^5
  wire signed [20:0] e3 = x3;
  assign p3 = (e3 <<< 0) - (e3 <<< 2) - (e3 <<< 4);
  wire signed [19:0] e_3 = p3;
  wire signed [19:0] t3 = e_3 <<< 0;
  wire signed [19:0] p4; // 9 / 2^3
  wire signed [19:0] e4 = x4;
  assign p4 = (e4 <<< 0) + (e4 <<< 3);
  wire signed [19:0] e_4 = p4;
  wire signed [19:0] t4 = e_4 <<< 2;
  wire signed [19:0] p5; // -11 / 2^4
  wire signed [19:0] e5 = x5;
  assign p5 = (e5 <<< 0) + (e5 <<< 2) - (e5 <<< 4);
  wire signed [19:0] e_5 = p5;
  wire signed [19:0] t5 = e_5 <<< 1;
  wire signed [19:0] p6; // 7 / 2^4
  wire signed [19:0] e6 = x6;
  assign p6 = (e6 <<< 3) - (e6 <<< 0);
  wire signed [19:0] e_6 = p6;
  wire signed [19:0] t6 = e_6 <<< 1;
  wire signed [20:0] p7; // -9 / 2^5
  wire signed [20:0] e7 = x7;
  assign p7 = - (e7 <<< 0) - (e7 <<< 3);
  wire signed [19:0] e_7 = p7;
  wire signed [19:0] t7 = e_7 <<< 0;
  wire signed [18:0] p8; // 5 / 2^3
  wire signed [18:0] e8 = y0;
  assign p8 = (e8 <<< 0) + (e8 <<< 2);
  wire signed [19:0] e_8 = p8;
  wire signed [19:0] t8 = e_8 <<< 3;
  wire signed [16:0] p9; // -1 / 2^0
  wire signed [16:0] e9 = y1;
  assign p9 = - (e9 <<< 0);
  wire signed [19:0] e_9 = p9;
  wire signed [19:0] t9 = e_9 <<< 6;
  wire signed [18:0] p10; // 5 / 2^3
  wire signed [18:0] e10 = y2;
  assign p10 = (e10 <<< 0) + (e10 <<< 2);
  wire signed [19:0] e_10 = p10;
  wire signed [19:0] t10 = e_10 <<< 3;
  wire signed [20:0] p11; // -21 / 2^5
  wire signed [20:0] e11 = y3;
  assign p11 = - (e11 <<< 0) - (e11 <<< 2) - (e11 <<< 4);
  wire signed [19:0] e_11 = p11;
  wire signed [19:0] t11 = e_11 <<< 1;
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
  wire signed [19:0] p14; // 1 / 2^4
  wire signed [19:0] e14 = y6;
  assign p14 = (e14 <<< 0);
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
