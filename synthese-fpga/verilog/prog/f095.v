// x : 15 bits dont 7 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 12 bits de fraction
module filtre (
  input clk, input rst,
  input signed [8:0] c0, // 3 / 2^8
  input signed [6:0] c1, // 5 / 2^6
  input signed [9:0] c2, // 109 / 2^9
  input signed [7:0] c3, // 43 / 2^7
  input signed [9:0] c4, // 143 / 2^9
  input signed [9:0] c5, // 79 / 2^9
  input signed [9:0] c6, // 411 / 2^9
  input signed [8:0] c7, // -175 / 2^7
  input signed [9:0] c8, // 411 / 2^9
  input signed [9:0] c9, // -231 / 2^9
  input signed [9:0] c10, // 61 / 2^9
  input signed [14:0] x,
  output signed [14:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [14:0] x2;
  reg signed [14:0] x3;
  reg signed [14:0] x4;
  reg signed [14:0] x5;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  reg signed [14:0] y4;
  wire signed [24:0] p0; // 3 / 2^8
  assign p0 = x0 * c0;
  wire signed [25:0] r0 = p0 + 26'sd4;
  wire signed [20:0] t0 = r0 >>> 3;
  wire signed [22:0] p1; // 5 / 2^6
  assign p1 = x1 * c1;
  wire signed [23:0] r1 = p1 + 24'sd1;
  wire signed [20:0] t1 = r1 >>> 1;
  wire signed [25:0] p2; // 109 / 2^9
  assign p2 = x2 * c2;
  wire signed [26:0] r2 = p2 + 27'sd8;
  wire signed [20:0] t2 = r2 >>> 4;
  wire signed [23:0] p3; // 43 / 2^7
  assign p3 = x3 * c3;
  wire signed [24:0] r3 = p3 + 25'sd2;
  wire signed [20:0] t3 = r3 >>> 2;
  wire signed [25:0] p4; // 143 / 2^9
  assign p4 = x4 * c4;
  wire signed [26:0] r4 = p4 + 27'sd8;
  wire signed [20:0] t4 = r4 >>> 4;
  wire signed [25:0] p5; // 79 / 2^9
  assign p5 = x5 * c5;
  wire signed [26:0] r5 = p5 + 27'sd8;
  wire signed [20:0] t5 = r5 >>> 4;
  wire signed [25:0] p6; // 411 / 2^9
  assign p6 = y0 * c6;
  wire signed [26:0] r6 = p6 + 27'sd4;
  wire signed [20:0] t6 = r6 >>> 3;
  wire signed [24:0] p7; // -175 / 2^7
  assign p7 = y1 * c7;
  wire signed [25:0] r7 = p7 + 26'sd1;
  wire signed [20:0] t7 = r7 >>> 1;
  wire signed [25:0] p8; // 411 / 2^9
  assign p8 = y2 * c8;
  wire signed [26:0] r8 = p8 + 27'sd4;
  wire signed [20:0] t8 = r8 >>> 3;
  wire signed [25:0] p9; // -231 / 2^9
  assign p9 = y3 * c9;
  wire signed [26:0] r9 = p9 + 27'sd4;
  wire signed [20:0] t9 = r9 >>> 3;
  wire signed [25:0] p10; // 61 / 2^9
  assign p10 = y4 * c10;
  wire signed [26:0] r10 = p10 + 27'sd4;
  wire signed [20:0] t10 = r10 >>> 3;
  wire signed [20:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10;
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
