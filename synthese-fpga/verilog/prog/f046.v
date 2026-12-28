// x : 13 bits dont 5 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [6:0] c0, // 7 / 2^6
  input signed [1:0] c1, // 1 / 2^1
  input signed [5:0] c2, // 29 / 2^5
  input signed [2:0] c3, // 3 / 2^2
  input signed [2:0] c4, // 1 / 2^2
  input signed [0:0] c5, // 0 / 2^0
  input signed [5:0] c6, // -21 / 2^5
  input signed [4:0] c7, // -11 / 2^4
  input signed [6:0] c8, // -9 / 2^6
  input signed [5:0] c9, // -1 / 2^5
  input signed [0:0] c10, // 0 / 2^0
  input signed [12:0] x,
  output signed [13:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  reg signed [13:0] y2;
  reg signed [13:0] y3;
  reg signed [13:0] y4;
  wire signed [20:0] p0; // 7 / 2^6
  assign p0 = x0 * c0;
  wire signed [21:0] r0 = p0 + 22'sd1;
  wire signed [18:0] t0 = r0 >>> 1;
  wire signed [15:0] p1; // 1 / 2^1
  assign p1 = x1 * c1;
  wire signed [18:0] e_1 = p1;
  wire signed [18:0] t1 = e_1 <<< 4;
  wire signed [19:0] p2; // 29 / 2^5
  assign p2 = x2 * c2;
  wire signed [18:0] e_2 = p2;
  wire signed [18:0] t2 = e_2 <<< 0;
  wire signed [16:0] p3; // 3 / 2^2
  assign p3 = x3 * c3;
  wire signed [18:0] e_3 = p3;
  wire signed [18:0] t3 = e_3 <<< 3;
  wire signed [16:0] p4; // 1 / 2^2
  assign p4 = x4 * c4;
  wire signed [18:0] e_4 = p4;
  wire signed [18:0] t4 = e_4 <<< 3;
  wire signed [14:0] p5; // 0 / 2^0
  assign p5 = x5 * c5;
  wire signed [18:0] e_5 = p5;
  wire signed [18:0] t5 = e_5 <<< 5;
  wire signed [20:0] p6; // -21 / 2^5
  assign p6 = y0 * c6;
  wire signed [18:0] e_6 = p6;
  wire signed [18:0] t6 = e_6 <<< 0;
  wire signed [19:0] p7; // -11 / 2^4
  assign p7 = y1 * c7;
  wire signed [18:0] e_7 = p7;
  wire signed [18:0] t7 = e_7 <<< 1;
  wire signed [21:0] p8; // -9 / 2^6
  assign p8 = y2 * c8;
  wire signed [22:0] r8 = p8 + 23'sd1;
  wire signed [18:0] t8 = r8 >>> 1;
  wire signed [20:0] p9; // -1 / 2^5
  assign p9 = y3 * c9;
  wire signed [18:0] e_9 = p9;
  wire signed [18:0] t9 = e_9 <<< 0;
  wire signed [15:0] p10; // 0 / 2^0
  assign p10 = y4 * c10;
  wire signed [18:0] e_10 = p10;
  wire signed [18:0] t10 = e_10 <<< 5;
  wire signed [18:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10;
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
