// x : 13 bits dont 5 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [6:0] c0, // 7 / 2^6
  input signed [9:0] c1, // 255 / 2^9
  input signed [3:0] c2, // 7 / 2^3
  input signed [6:0] c3, // 45 / 2^6
  input signed [9:0] c4, // 113 / 2^9
  input signed [9:0] c5, // -295 / 2^9
  input signed [4:0] c6, // -11 / 2^4
  input signed [7:0] c7, // -13 / 2^7
  input signed [9:0] c8, // -23 / 2^9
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
  wire signed [23:0] p1; // 255 / 2^9
  assign p1 = x1 * c1;
  wire signed [24:0] r1 = p1 + 25'sd8;
  wire signed [18:0] t1 = r1 >>> 4;
  wire signed [17:0] p2; // 7 / 2^3
  assign p2 = x2 * c2;
  wire signed [18:0] e_2 = p2;
  wire signed [18:0] t2 = e_2 <<< 2;
  wire signed [20:0] p3; // 45 / 2^6
  assign p3 = x3 * c3;
  wire signed [21:0] r3 = p3 + 22'sd1;
  wire signed [18:0] t3 = r3 >>> 1;
  wire signed [23:0] p4; // 113 / 2^9
  assign p4 = x4 * c4;
  wire signed [24:0] r4 = p4 + 25'sd8;
  wire signed [18:0] t4 = r4 >>> 4;
  wire signed [24:0] p5; // -295 / 2^9
  assign p5 = y0 * c5;
  wire signed [25:0] r5 = p5 + 26'sd8;
  wire signed [18:0] t5 = r5 >>> 4;
  wire signed [19:0] p6; // -11 / 2^4
  assign p6 = y1 * c6;
  wire signed [18:0] e_6 = p6;
  wire signed [18:0] t6 = e_6 <<< 1;
  wire signed [22:0] p7; // -13 / 2^7
  assign p7 = y2 * c7;
  wire signed [23:0] r7 = p7 + 24'sd2;
  wire signed [18:0] t7 = r7 >>> 2;
  wire signed [24:0] p8; // -23 / 2^9
  assign p8 = y3 * c8;
  wire signed [25:0] r8 = p8 + 26'sd8;
  wire signed [18:0] t8 = r8 >>> 4;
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
