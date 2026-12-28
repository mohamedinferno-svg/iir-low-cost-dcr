// x : 14 bits dont 6 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 12 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [15:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [13:0] x5;
  reg signed [13:0] x6;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  reg signed [15:0] y4;
  reg signed [15:0] y5;
  wire signed [20:0] p0; // 1 / 2^5
  assign p0 = x0 * 7'sd1;
  wire signed [20:0] e_0 = p0;
  wire signed [20:0] t0 = e_0 <<< 1;
  wire signed [19:0] p1; // 1 / 2^4
  assign p1 = x1 * 6'sd1;
  wire signed [20:0] e_1 = p1;
  wire signed [20:0] t1 = e_1 <<< 2;
  wire signed [20:0] p2; // 3 / 2^5
  assign p2 = x2 * 7'sd3;
  wire signed [20:0] e_2 = p2;
  wire signed [20:0] t2 = e_2 <<< 1;
  wire signed [20:0] p3; // 3 / 2^5
  assign p3 = x3 * 7'sd3;
  wire signed [20:0] e_3 = p3;
  wire signed [20:0] t3 = e_3 <<< 1;
  wire signed [20:0] p4; // 3 / 2^5
  assign p4 = x4 * 7'sd3;
  wire signed [20:0] e_4 = p4;
  wire signed [20:0] t4 = e_4 <<< 1;
  wire signed [19:0] p5; // 1 / 2^4
  assign p5 = x5 * 6'sd1;
  wire signed [20:0] e_5 = p5;
  wire signed [20:0] t5 = e_5 <<< 2;
  wire signed [21:0] p7; // 11 / 2^3
  assign p7 = y0 * 6'sd11;
  wire signed [20:0] e_7 = p7;
  wire signed [20:0] t7 = e_7 <<< 2;
  wire signed [19:0] p8; // -3 / 2^2
  assign p8 = y1 * -4'sd3;
  wire signed [20:0] e_8 = p8;
  wire signed [20:0] t8 = e_8 <<< 3;
  wire signed [19:0] p9; // -3 / 2^2
  assign p9 = y2 * -4'sd3;
  wire signed [20:0] e_9 = p9;
  wire signed [20:0] t9 = e_9 <<< 3;
  wire signed [20:0] p10; // 5 / 2^2
  assign p10 = y3 * 5'sd5;
  wire signed [20:0] e_10 = p10;
  wire signed [20:0] t10 = e_10 <<< 3;
  wire signed [19:0] p11; // -3 / 2^2
  assign p11 = y4 * -4'sd3;
  wire signed [20:0] e_11 = p11;
  wire signed [20:0] t11 = e_11 <<< 3;
  wire signed [21:0] p12; // 3 / 2^4
  assign p12 = y5 * 6'sd3;
  wire signed [20:0] e_12 = p12;
  wire signed [20:0] t12 = e_12 <<< 1;
  wire signed [20:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t7 + t8 + t9 + t10 + t11 + t12;
  wire signed [20:0] sr = s + 21'sd16;
  wire signed [15:0] yn = sr >>> 5;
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
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
      y4 <= 0;
      y5 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      x5 <= x4;
      x6 <= x5;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
      y4 <= y3;
      y5 <= y4;
    end
endmodule
