// x : 13 bits dont 5 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [10:0] c0, // 111 / 2^10
  input signed [10:0] c1, // 501 / 2^10
  input signed [9:0] c2, // 431 / 2^9
  input signed [5:0] c3, // 21 / 2^5
  input signed [9:0] c4, // 101 / 2^9
  input signed [0:0] c5, // 0 / 2^0
  input signed [1:0] c6, // -1 / 2^1
  input signed [4:0] c7, // -11 / 2^4
  input signed [7:0] c8, // -7 / 2^7
  input signed [8:0] c9, // -15 / 2^8
  input signed [7:0] c10, // 1 / 2^7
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
  wire signed [24:0] p0; // 111 / 2^10
  assign p0 = x0 * c0;
  wire signed [25:0] r0 = p0 + 26'sd16;
  wire signed [18:0] t0 = r0 >>> 5;
  wire signed [24:0] p1; // 501 / 2^10
  assign p1 = x1 * c1;
  wire signed [25:0] r1 = p1 + 26'sd16;
  wire signed [18:0] t1 = r1 >>> 5;
  wire signed [23:0] p2; // 431 / 2^9
  assign p2 = x2 * c2;
  wire signed [24:0] r2 = p2 + 25'sd8;
  wire signed [18:0] t2 = r2 >>> 4;
  wire signed [19:0] p3; // 21 / 2^5
  assign p3 = x3 * c3;
  wire signed [18:0] e_3 = p3;
  wire signed [18:0] t3 = e_3 <<< 0;
  wire signed [23:0] p4; // 101 / 2^9
  assign p4 = x4 * c4;
  wire signed [24:0] r4 = p4 + 25'sd8;
  wire signed [18:0] t4 = r4 >>> 4;
  wire signed [14:0] p5; // 0 / 2^0
  assign p5 = x5 * c5;
  wire signed [18:0] e_5 = p5;
  wire signed [18:0] t5 = e_5 <<< 5;
  wire signed [16:0] p6; // -1 / 2^1
  assign p6 = y0 * c6;
  wire signed [18:0] e_6 = p6;
  wire signed [18:0] t6 = e_6 <<< 4;
  wire signed [19:0] p7; // -11 / 2^4
  assign p7 = y1 * c7;
  wire signed [18:0] e_7 = p7;
  wire signed [18:0] t7 = e_7 <<< 1;
  wire signed [22:0] p8; // -7 / 2^7
  assign p8 = y2 * c8;
  wire signed [23:0] r8 = p8 + 24'sd2;
  wire signed [18:0] t8 = r8 >>> 2;
  wire signed [23:0] p9; // -15 / 2^8
  assign p9 = y3 * c9;
  wire signed [24:0] r9 = p9 + 25'sd4;
  wire signed [18:0] t9 = r9 >>> 3;
  wire signed [22:0] p10; // 1 / 2^7
  assign p10 = y4 * c10;
  wire signed [23:0] r10 = p10 + 24'sd2;
  wire signed [18:0] t10 = r10 >>> 2;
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
