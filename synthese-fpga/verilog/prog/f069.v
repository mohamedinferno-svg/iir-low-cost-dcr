// x : 17 bits dont 9 de fraction ; y : 20 bits dont 9 de fraction ; accumulateur : 14 bits de fraction
module filtre (
  input clk, input rst,
  input signed [16:0] c0, // 32925 / 2^15
  input signed [13:0] c1, // 6381 / 2^13
  input signed [14:0] c2, // 8053 / 2^14
  input signed [13:0] c3, // 27 / 2^13
  input signed [13:0] c4, // -1329 / 2^13
  input signed [15:0] c5, // -4445 / 2^15
  input signed [15:0] c6, // -4901 / 2^15
  input signed [12:0] c7, // -3189 / 2^12
  input signed [14:0] c8, // -2207 / 2^14
  input signed [15:0] c9, // 8431 / 2^15
  input signed [14:0] c10, // 11225 / 2^14
  input signed [13:0] c11, // 3503 / 2^13
  input signed [15:0] c12, // 9207 / 2^15
  input signed [16:0] x,
  output signed [19:0] y
);
  reg signed [16:0] x0;
  reg signed [16:0] x1;
  reg signed [16:0] x2;
  reg signed [16:0] x3;
  reg signed [16:0] x4;
  reg signed [16:0] x5;
  reg signed [16:0] x6;
  reg signed [19:0] y0;
  reg signed [19:0] y1;
  reg signed [19:0] y2;
  reg signed [19:0] y3;
  reg signed [19:0] y4;
  reg signed [19:0] y5;
  wire signed [34:0] p0; // 32925 / 2^15
  assign p0 = x0 * c0;
  wire signed [35:0] r0 = p0 + 36'sd512;
  wire signed [24:0] t0 = r0 >>> 10;
  wire signed [31:0] p1; // 6381 / 2^13
  assign p1 = x1 * c1;
  wire signed [32:0] r1 = p1 + 33'sd128;
  wire signed [24:0] t1 = r1 >>> 8;
  wire signed [32:0] p2; // 8053 / 2^14
  assign p2 = x2 * c2;
  wire signed [33:0] r2 = p2 + 34'sd256;
  wire signed [24:0] t2 = r2 >>> 9;
  wire signed [31:0] p3; // 27 / 2^13
  assign p3 = x3 * c3;
  wire signed [32:0] r3 = p3 + 33'sd128;
  wire signed [24:0] t3 = r3 >>> 8;
  wire signed [31:0] p4; // -1329 / 2^13
  assign p4 = x4 * c4;
  wire signed [32:0] r4 = p4 + 33'sd128;
  wire signed [24:0] t4 = r4 >>> 8;
  wire signed [33:0] p5; // -4445 / 2^15
  assign p5 = x5 * c5;
  wire signed [34:0] r5 = p5 + 35'sd512;
  wire signed [24:0] t5 = r5 >>> 10;
  wire signed [33:0] p6; // -4901 / 2^15
  assign p6 = x6 * c6;
  wire signed [34:0] r6 = p6 + 35'sd512;
  wire signed [24:0] t6 = r6 >>> 10;
  wire signed [33:0] p7; // -3189 / 2^12
  assign p7 = y0 * c7;
  wire signed [34:0] r7 = p7 + 35'sd64;
  wire signed [24:0] t7 = r7 >>> 7;
  wire signed [35:0] p8; // -2207 / 2^14
  assign p8 = y1 * c8;
  wire signed [36:0] r8 = p8 + 37'sd256;
  wire signed [24:0] t8 = r8 >>> 9;
  wire signed [36:0] p9; // 8431 / 2^15
  assign p9 = y2 * c9;
  wire signed [37:0] r9 = p9 + 38'sd512;
  wire signed [24:0] t9 = r9 >>> 10;
  wire signed [35:0] p10; // 11225 / 2^14
  assign p10 = y3 * c10;
  wire signed [36:0] r10 = p10 + 37'sd256;
  wire signed [24:0] t10 = r10 >>> 9;
  wire signed [34:0] p11; // 3503 / 2^13
  assign p11 = y4 * c11;
  wire signed [35:0] r11 = p11 + 36'sd128;
  wire signed [24:0] t11 = r11 >>> 8;
  wire signed [36:0] p12; // 9207 / 2^15
  assign p12 = y5 * c12;
  wire signed [37:0] r12 = p12 + 38'sd512;
  wire signed [24:0] t12 = r12 >>> 10;
  wire signed [24:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12;
  wire signed [24:0] sr = s + 25'sd16;
  wire signed [19:0] yn = sr >>> 5;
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
