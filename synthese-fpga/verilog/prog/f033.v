// x : 13 bits dont 5 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [6:0] c0, // 7 / 2^6
  input signed [1:0] c1, // 1 / 2^1
  input signed [3:0] c2, // 7 / 2^3
  input signed [4:0] c3, // 11 / 2^4
  input signed [6:0] c4, // 13 / 2^6
  input signed [5:0] c5, // -19 / 2^5
  input signed [3:0] c6, // -5 / 2^3
  input signed [3:0] c7, // -1 / 2^3
  input signed [0:0] c8, // 0 / 2^0
  input signed [12:0] x,
  output signed [13:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  reg signed [13:0] y2;
  reg signed [13:0] y3;
  wire signed [20:0] p0; // 7 / 2^6
  assign p0 = x0 * c0;
  wire signed [21:0] r0 = p0 + 22'sd1;
  wire signed [18:0] t0 = r0 >>> 1;
  wire signed [15:0] p1; // 1 / 2^1
  assign p1 = x1 * c1;
  wire signed [18:0] e_1 = p1;
  wire signed [18:0] t1 = e_1 <<< 4;
  wire signed [17:0] p2; // 7 / 2^3
  assign p2 = x2 * c2;
  wire signed [18:0] e_2 = p2;
  wire signed [18:0] t2 = e_2 <<< 2;
  wire signed [18:0] p3; // 11 / 2^4
  assign p3 = x3 * c3;
  wire signed [18:0] e_3 = p3;
  wire signed [18:0] t3 = e_3 <<< 1;
  wire signed [20:0] p4; // 13 / 2^6
  assign p4 = x4 * c4;
  wire signed [21:0] r4 = p4 + 22'sd1;
  wire signed [18:0] t4 = r4 >>> 1;
  wire signed [20:0] p5; // -19 / 2^5
  assign p5 = y0 * c5;
  wire signed [18:0] e_5 = p5;
  wire signed [18:0] t5 = e_5 <<< 0;
  wire signed [18:0] p6; // -5 / 2^3
  assign p6 = y1 * c6;
  wire signed [18:0] e_6 = p6;
  wire signed [18:0] t6 = e_6 <<< 2;
  wire signed [18:0] p7; // -1 / 2^3
  assign p7 = y2 * c7;
  wire signed [18:0] e_7 = p7;
  wire signed [18:0] t7 = e_7 <<< 2;
  wire signed [15:0] p8; // 0 / 2^0
  assign p8 = y3 * c8;
  wire signed [18:0] e_8 = p8;
  wire signed [18:0] t8 = e_8 <<< 5;
  wire signed [18:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8;
  wire signed [18:0] sr = s + 19'sd16;
  wire signed [13:0] yn = sr >>> 5;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      x3 <= 0;
      x4 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
    end
endmodule
