// x : 13 bits dont 5 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [10:0] c0, // 111 / 2^10
  input signed [10:0] c1, // 509 / 2^10
  input signed [10:0] c2, // 895 / 2^10
  input signed [6:0] c3, // 45 / 2^6
  input signed [10:0] c4, // 227 / 2^10
  input signed [10:0] c5, // -589 / 2^10
  input signed [10:0] c6, // -705 / 2^10
  input signed [9:0] c7, // -51 / 2^9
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
  wire signed [24:0] p0; // 111 / 2^10
  assign p0 = x0 * c0;
  wire signed [25:0] r0 = p0 + 26'sd16;
  wire signed [18:0] t0 = r0 >>> 5;
  wire signed [24:0] p1; // 509 / 2^10
  assign p1 = x1 * c1;
  wire signed [25:0] r1 = p1 + 26'sd16;
  wire signed [18:0] t1 = r1 >>> 5;
  wire signed [24:0] p2; // 895 / 2^10
  assign p2 = x2 * c2;
  wire signed [25:0] r2 = p2 + 26'sd16;
  wire signed [18:0] t2 = r2 >>> 5;
  wire signed [20:0] p3; // 45 / 2^6
  assign p3 = x3 * c3;
  wire signed [21:0] r3 = p3 + 22'sd1;
  wire signed [18:0] t3 = r3 >>> 1;
  wire signed [24:0] p4; // 227 / 2^10
  assign p4 = x4 * c4;
  wire signed [25:0] r4 = p4 + 26'sd16;
  wire signed [18:0] t4 = r4 >>> 5;
  wire signed [25:0] p5; // -589 / 2^10
  assign p5 = y0 * c5;
  wire signed [26:0] r5 = p5 + 27'sd16;
  wire signed [18:0] t5 = r5 >>> 5;
  wire signed [25:0] p6; // -705 / 2^10
  assign p6 = y1 * c6;
  wire signed [26:0] r6 = p6 + 27'sd16;
  wire signed [18:0] t6 = r6 >>> 5;
  wire signed [24:0] p7; // -51 / 2^9
  assign p7 = y2 * c7;
  wire signed [25:0] r7 = p7 + 26'sd8;
  wire signed [18:0] t7 = r7 >>> 4;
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
