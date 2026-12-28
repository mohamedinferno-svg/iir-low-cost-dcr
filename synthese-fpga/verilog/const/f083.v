// x : 13 bits dont 5 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [14:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  reg signed [14:0] y4;
  wire signed [21:0] p1; // 9 / 2^7
  assign p1 = x1 * 9'sd9;
  wire signed [22:0] r1 = p1 + 23'sd1;
  wire signed [19:0] t1 = r1 >>> 1;
  wire signed [17:0] p2; // 1 / 2^3
  assign p2 = x2 * 5'sd1;
  wire signed [19:0] e_2 = p2;
  wire signed [19:0] t2 = e_2 <<< 3;
  wire signed [18:0] p3; // 3 / 2^4
  assign p3 = x3 * 6'sd3;
  wire signed [19:0] e_3 = p3;
  wire signed [19:0] t3 = e_3 <<< 2;
  wire signed [17:0] p4; // 1 / 2^3
  assign p4 = x4 * 5'sd1;
  wire signed [19:0] e_4 = p4;
  wire signed [19:0] t4 = e_4 <<< 3;
  wire signed [21:0] p6; // 21 / 2^4
  assign p6 = y0 * 7'sd21;
  wire signed [19:0] e_6 = p6;
  wire signed [19:0] t6 = e_6 <<< 1;
  wire signed [20:0] p7; // -11 / 2^3
  assign p7 = y1 * -6'sd11;
  wire signed [19:0] e_7 = p7;
  wire signed [19:0] t7 = e_7 <<< 2;
  wire signed [18:0] p8; // 3 / 2^2
  assign p8 = y2 * 4'sd3;
  wire signed [19:0] e_8 = p8;
  wire signed [19:0] t8 = e_8 <<< 3;
  wire signed [18:0] p9; // -1 / 2^2
  assign p9 = y3 * -4'sd1;
  wire signed [19:0] e_9 = p9;
  wire signed [19:0] t9 = e_9 <<< 3;
  wire signed [21:0] p10; // 1 / 2^5
  assign p10 = y4 * 7'sd1;
  wire signed [19:0] e_10 = p10;
  wire signed [19:0] t10 = e_10 <<< 0;
  wire signed [19:0] s = t1 + t2 + t3 + t4 + t6 + t7 + t8 + t9 + t10;
  wire signed [19:0] sr = s + 20'sd16;
  wire signed [14:0] yn = sr >>> 5;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      x3 <= 0;
      x4 <= 0;
      x5 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
      y4 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      x5 <= x4;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
      y4 <= y3;
    end
endmodule
