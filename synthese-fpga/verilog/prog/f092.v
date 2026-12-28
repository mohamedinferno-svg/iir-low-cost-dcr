// x : 14 bits dont 6 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [7:0] c0, // 1 / 2^7
  input signed [9:0] c1, // 47 / 2^9
  input signed [6:0] c2, // 19 / 2^6
  input signed [7:0] c3, // 61 / 2^7
  input signed [1:0] c4, // 1 / 2^1
  input signed [10:0] c5, // 269 / 2^10
  input signed [12:0] c6, // -21 / 2^12
  input signed [6:0] c7, // -31 / 2^6
  input signed [12:0] c8, // -1005 / 2^12
  input signed [11:0] c9, // 343 / 2^11
  input signed [11:0] c10, // -199 / 2^11
  input signed [13:0] x,
  output signed [15:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [13:0] x5;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  reg signed [15:0] y4;
  wire signed [22:0] p0; // 1 / 2^7
  assign p0 = x0 * c0;
  wire signed [23:0] r0 = p0 + 24'sd2;
  wire signed [19:0] t0 = r0 >>> 2;
  wire signed [24:0] p1; // 47 / 2^9
  assign p1 = x1 * c1;
  wire signed [25:0] r1 = p1 + 26'sd8;
  wire signed [19:0] t1 = r1 >>> 4;
  wire signed [21:0] p2; // 19 / 2^6
  assign p2 = x2 * c2;
  wire signed [22:0] r2 = p2 + 23'sd1;
  wire signed [19:0] t2 = r2 >>> 1;
  wire signed [22:0] p3; // 61 / 2^7
  assign p3 = x3 * c3;
  wire signed [23:0] r3 = p3 + 24'sd2;
  wire signed [19:0] t3 = r3 >>> 2;
  wire signed [16:0] p4; // 1 / 2^1
  assign p4 = x4 * c4;
  wire signed [19:0] e_4 = p4;
  wire signed [19:0] t4 = e_4 <<< 4;
  wire signed [25:0] p5; // 269 / 2^10
  assign p5 = x5 * c5;
  wire signed [26:0] r5 = p5 + 27'sd16;
  wire signed [19:0] t5 = r5 >>> 5;
  wire signed [29:0] p6; // -21 / 2^12
  assign p6 = y0 * c6;
  wire signed [30:0] r6 = p6 + 31'sd128;
  wire signed [19:0] t6 = r6 >>> 8;
  wire signed [23:0] p7; // -31 / 2^6
  assign p7 = y1 * c7;
  wire signed [24:0] r7 = p7 + 25'sd2;
  wire signed [19:0] t7 = r7 >>> 2;
  wire signed [29:0] p8; // -1005 / 2^12
  assign p8 = y2 * c8;
  wire signed [30:0] r8 = p8 + 31'sd128;
  wire signed [19:0] t8 = r8 >>> 8;
  wire signed [28:0] p9; // 343 / 2^11
  assign p9 = y3 * c9;
  wire signed [29:0] r9 = p9 + 30'sd64;
  wire signed [19:0] t9 = r9 >>> 7;
  wire signed [28:0] p10; // -199 / 2^11
  assign p10 = y4 * c10;
  wire signed [29:0] r10 = p10 + 30'sd64;
  wire signed [19:0] t10 = r10 >>> 7;
  wire signed [19:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10;
  wire signed [19:0] sr = s + 20'sd8;
  wire signed [15:0] yn = sr >>> 4;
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
