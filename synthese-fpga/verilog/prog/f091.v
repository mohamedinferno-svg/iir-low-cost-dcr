// x : 13 bits dont 5 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 12 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] c0, // 223 / 2^14
  input signed [14:0] c1, // 1377 / 2^14
  input signed [13:0] c2, // 2389 / 2^13
  input signed [11:0] c3, // 969 / 2^11
  input signed [14:0] c4, // 8465 / 2^14
  input signed [12:0] c5, // 1109 / 2^12
  input signed [14:0] c6, // -1525 / 2^14
  input signed [14:0] c7, // -5331 / 2^14
  input signed [13:0] c8, // -4045 / 2^13
  input signed [14:0] c9, // 5967 / 2^14
  input signed [14:0] c10, // -3789 / 2^14
  input signed [12:0] x,
  output signed [15:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  reg signed [15:0] y4;
  wire signed [28:0] p0; // 223 / 2^14
  assign p0 = x0 * c0;
  wire signed [29:0] r0 = p0 + 30'sd64;
  wire signed [20:0] t0 = r0 >>> 7;
  wire signed [28:0] p1; // 1377 / 2^14
  assign p1 = x1 * c1;
  wire signed [29:0] r1 = p1 + 30'sd64;
  wire signed [20:0] t1 = r1 >>> 7;
  wire signed [27:0] p2; // 2389 / 2^13
  assign p2 = x2 * c2;
  wire signed [28:0] r2 = p2 + 29'sd32;
  wire signed [20:0] t2 = r2 >>> 6;
  wire signed [25:0] p3; // 969 / 2^11
  assign p3 = x3 * c3;
  wire signed [26:0] r3 = p3 + 27'sd8;
  wire signed [20:0] t3 = r3 >>> 4;
  wire signed [28:0] p4; // 8465 / 2^14
  assign p4 = x4 * c4;
  wire signed [29:0] r4 = p4 + 30'sd64;
  wire signed [20:0] t4 = r4 >>> 7;
  wire signed [26:0] p5; // 1109 / 2^12
  assign p5 = x5 * c5;
  wire signed [27:0] r5 = p5 + 28'sd16;
  wire signed [20:0] t5 = r5 >>> 5;
  wire signed [31:0] p6; // -1525 / 2^14
  assign p6 = y0 * c6;
  wire signed [32:0] r6 = p6 + 33'sd256;
  wire signed [20:0] t6 = r6 >>> 9;
  wire signed [31:0] p7; // -5331 / 2^14
  assign p7 = y1 * c7;
  wire signed [32:0] r7 = p7 + 33'sd256;
  wire signed [20:0] t7 = r7 >>> 9;
  wire signed [30:0] p8; // -4045 / 2^13
  assign p8 = y2 * c8;
  wire signed [31:0] r8 = p8 + 32'sd128;
  wire signed [20:0] t8 = r8 >>> 8;
  wire signed [31:0] p9; // 5967 / 2^14
  assign p9 = y3 * c9;
  wire signed [32:0] r9 = p9 + 33'sd256;
  wire signed [20:0] t9 = r9 >>> 9;
  wire signed [31:0] p10; // -3789 / 2^14
  assign p10 = y4 * c10;
  wire signed [32:0] r10 = p10 + 33'sd256;
  wire signed [20:0] t10 = r10 >>> 9;
  wire signed [20:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10;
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
