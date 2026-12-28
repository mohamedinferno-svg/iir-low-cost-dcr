// x : 15 bits dont 7 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 12 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] x,
  output signed [14:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [14:0] x2;
  reg signed [14:0] x3;
  reg signed [14:0] x4;
  reg signed [14:0] x5;
  reg signed [14:0] x6;
  reg signed [14:0] x7;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  reg signed [14:0] y4;
  reg signed [14:0] y5;
  reg signed [14:0] y6;
  wire signed [19:0] p0; // 1 / 2^3
  assign p0 = x0 * 5'sd1;
  wire signed [20:0] e_0 = p0;
  wire signed [20:0] t0 = e_0 <<< 2;
  wire signed [21:0] p1; // -15 / 2^5
  assign p1 = x1 * -7'sd15;
  wire signed [20:0] e_1 = p1;
  wire signed [20:0] t1 = e_1 <<< 0;
  wire signed [17:0] p2; // 1 / 2^0
  assign p2 = x2 * 3'sd1;
  wire signed [20:0] e_2 = p2;
  wire signed [20:0] t2 = e_2 <<< 5;
  wire signed [20:0] p3; // -11 / 2^3
  assign p3 = x3 * -6'sd11;
  wire signed [20:0] e_3 = p3;
  wire signed [20:0] t3 = e_3 <<< 2;
  wire signed [19:0] p4; // 5 / 2^2
  assign p4 = x4 * 5'sd5;
  wire signed [20:0] e_4 = p4;
  wire signed [20:0] t4 = e_4 <<< 3;
  wire signed [18:0] p5; // -3 / 2^2
  assign p5 = x5 * -4'sd3;
  wire signed [20:0] e_5 = p5;
  wire signed [20:0] t5 = e_5 <<< 3;
  wire signed [18:0] p6; // 1 / 2^2
  assign p6 = x6 * 4'sd1;
  wire signed [20:0] e_6 = p6;
  wire signed [20:0] t6 = e_6 <<< 3;
  wire signed [20:0] p8; // 9 / 2^3
  assign p8 = y0 * 6'sd9;
  wire signed [20:0] e_8 = p8;
  wire signed [20:0] t8 = e_8 <<< 3;
  wire signed [18:0] p9; // -3 / 2^1
  assign p9 = y1 * -4'sd3;
  wire signed [20:0] e_9 = p9;
  wire signed [20:0] t9 = e_9 <<< 5;
  wire signed [20:0] p10; // 9 / 2^3
  assign p10 = y2 * 6'sd9;
  wire signed [20:0] e_10 = p10;
  wire signed [20:0] t10 = e_10 <<< 3;
  wire signed [21:0] p11; // -15 / 2^5
  assign p11 = y3 * -7'sd15;
  wire signed [20:0] e_11 = p11;
  wire signed [20:0] t11 = e_11 <<< 1;
  wire signed [18:0] p12; // 1 / 2^2
  assign p12 = y4 * 4'sd1;
  wire signed [20:0] e_12 = p12;
  wire signed [20:0] t12 = e_12 <<< 4;
  wire signed [20:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t8 + t9 + t10 + t11 + t12;
  wire signed [20:0] sr = s + 21'sd32;
  wire signed [14:0] yn = sr >>> 6;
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
