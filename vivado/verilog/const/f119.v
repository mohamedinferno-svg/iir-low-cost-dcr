// x : 16 bits dont 8 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 13 bits de fraction
module filtre (
  input clk, input rst,
  input signed [15:0] x,
  output signed [15:0] y
);
  reg signed [15:0] x0;
  reg signed [15:0] x1;
  reg signed [15:0] x2;
  reg signed [15:0] x3;
  reg signed [15:0] x4;
  reg signed [15:0] x5;
  reg signed [15:0] x6;
  reg signed [15:0] x7;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  reg signed [15:0] y4;
  reg signed [15:0] y5;
  reg signed [15:0] y6;
  wire signed [30:0] p0; // -37 / 2^13
  assign p0 = x0 * -15'sd37;
  wire signed [31:0] r0 = p0 + 32'sd128;
  wire signed [21:0] t0 = r0 >>> 8;
  wire signed [30:0] p1; // 35 / 2^13
  assign p1 = x1 * 15'sd35;
  wire signed [31:0] r1 = p1 + 32'sd128;
  wire signed [21:0] t1 = r1 >>> 8;
  wire signed [30:0] p2; // 103 / 2^13
  assign p2 = x2 * 15'sd103;
  wire signed [31:0] r2 = p2 + 32'sd128;
  wire signed [21:0] t2 = r2 >>> 8;
  wire signed [29:0] p3; // 371 / 2^12
  assign p3 = x3 * 14'sd371;
  wire signed [30:0] r3 = p3 + 31'sd64;
  wire signed [21:0] t3 = r3 >>> 7;
  wire signed [30:0] p4; // 877 / 2^13
  assign p4 = x4 * 15'sd877;
  wire signed [31:0] r4 = p4 + 32'sd128;
  wire signed [21:0] t4 = r4 >>> 8;
  wire signed [28:0] p5; // 481 / 2^11
  assign p5 = x5 * 13'sd481;
  wire signed [29:0] r5 = p5 + 30'sd32;
  wire signed [21:0] t5 = r5 >>> 6;
  wire signed [29:0] p6; // 991 / 2^12
  assign p6 = x6 * 14'sd991;
  wire signed [30:0] r6 = p6 + 31'sd64;
  wire signed [21:0] t6 = r6 >>> 7;
  wire signed [29:0] p7; // 927 / 2^12
  assign p7 = x7 * 14'sd927;
  wire signed [30:0] r7 = p7 + 31'sd64;
  wire signed [21:0] t7 = r7 >>> 7;
  wire signed [26:0] p8; // 299 / 2^9
  assign p8 = y0 * 11'sd299;
  wire signed [27:0] r8 = p8 + 28'sd4;
  wire signed [21:0] t8 = r8 >>> 3;
  wire signed [23:0] p9; // -29 / 2^6
  assign p9 = y1 * -8'sd29;
  wire signed [21:0] e_9 = p9;
  wire signed [21:0] t9 = e_9 <<< 0;
  wire signed [30:0] p10; // 357 / 2^13
  assign p10 = y2 * 15'sd357;
  wire signed [31:0] r10 = p10 + 32'sd64;
  wire signed [21:0] t10 = r10 >>> 7;
  wire signed [30:0] p11; // -3413 / 2^13
  assign p11 = y3 * -15'sd3413;
  wire signed [31:0] r11 = p11 + 32'sd64;
  wire signed [21:0] t11 = r11 >>> 7;
  wire signed [30:0] p12; // 4205 / 2^13
  assign p12 = y4 * 15'sd4205;
  wire signed [31:0] r12 = p12 + 32'sd64;
  wire signed [21:0] t12 = r12 >>> 7;
  wire signed [27:0] p13; // -257 / 2^10
  assign p13 = y5 * -12'sd257;
  wire signed [28:0] r13 = p13 + 29'sd8;
  wire signed [21:0] t13 = r13 >>> 4;
  wire signed [30:0] p14; // -85 / 2^13
  assign p14 = y6 * -15'sd85;
  wire signed [31:0] r14 = p14 + 32'sd64;
  wire signed [21:0] t14 = r14 >>> 7;
  wire signed [21:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
  wire signed [21:0] sr = s + 22'sd32;
  wire signed [15:0] yn = sr >>> 6;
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
      x7 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
      y4 <= 0;
      y5 <= 0;
      y6 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      x5 <= x4;
      x6 <= x5;
      x7 <= x6;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
      y4 <= y3;
      y5 <= y4;
      y6 <= y5;
    end
endmodule
