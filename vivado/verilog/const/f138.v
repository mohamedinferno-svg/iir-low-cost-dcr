// x : 13 bits dont 5 de fraction ; y : 17 bits dont 8 de fraction ; accumulateur : 13 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [16:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [12:0] x6;
  reg signed [12:0] x7;
  reg signed [16:0] y0;
  reg signed [16:0] y1;
  reg signed [16:0] y2;
  reg signed [16:0] y3;
  reg signed [16:0] y4;
  reg signed [16:0] y5;
  reg signed [16:0] y6;
  wire signed [25:0] p0; // 217 / 2^11
  assign p0 = x0 * 13'sd217;
  wire signed [26:0] r0 = p0 + 27'sd4;
  wire signed [21:0] t0 = r0 >>> 3;
  wire signed [22:0] p1; // -103 / 2^8
  assign p1 = x1 * -10'sd103;
  wire signed [21:0] e_1 = p1;
  wire signed [21:0] t1 = e_1 <<< 0;
  wire signed [25:0] p2; // 1737 / 2^11
  assign p2 = x2 * 13'sd1737;
  wire signed [26:0] r2 = p2 + 27'sd4;
  wire signed [21:0] t2 = r2 >>> 3;
  wire signed [23:0] p3; // -297 / 2^8
  assign p3 = x3 * -11'sd297;
  wire signed [21:0] e_3 = p3;
  wire signed [21:0] t3 = e_3 <<< 0;
  wire signed [25:0] p4; // 1129 / 2^10
  assign p4 = x4 * 13'sd1129;
  wire signed [26:0] r4 = p4 + 27'sd2;
  wire signed [21:0] t4 = r4 >>> 2;
  wire signed [25:0] p5; // -1481 / 2^11
  assign p5 = x5 * -13'sd1481;
  wire signed [26:0] r5 = p5 + 27'sd4;
  wire signed [21:0] t5 = r5 >>> 3;
  wire signed [24:0] p6; // 313 / 2^10
  assign p6 = x6 * 12'sd313;
  wire signed [25:0] r6 = p6 + 26'sd2;
  wire signed [21:0] t6 = r6 >>> 2;
  wire signed [25:0] p7; // -139 / 2^11
  assign p7 = x7 * -13'sd139;
  wire signed [26:0] r7 = p7 + 27'sd4;
  wire signed [21:0] t7 = r7 >>> 3;
  wire signed [29:0] p8; // 1073 / 2^11
  assign p8 = y0 * 13'sd1073;
  wire signed [30:0] r8 = p8 + 31'sd32;
  wire signed [21:0] t8 = r8 >>> 6;
  wire signed [30:0] p9; // -3517 / 2^11
  assign p9 = y1 * -14'sd3517;
  wire signed [31:0] r9 = p9 + 32'sd32;
  wire signed [21:0] t9 = r9 >>> 6;
  wire signed [28:0] p10; // 479 / 2^10
  assign p10 = y2 * 12'sd479;
  wire signed [29:0] r10 = p10 + 30'sd16;
  wire signed [21:0] t10 = r10 >>> 5;
  wire signed [28:0] p11; // -861 / 2^10
  assign p11 = y3 * -12'sd861;
  wire signed [29:0] r11 = p11 + 30'sd16;
  wire signed [21:0] t11 = r11 >>> 5;
  wire signed [29:0] p12; // 111 / 2^11
  assign p12 = y4 * 13'sd111;
  wire signed [30:0] r12 = p12 + 31'sd32;
  wire signed [21:0] t12 = r12 >>> 6;
  wire signed [29:0] p13; // -241 / 2^11
  assign p13 = y5 * -13'sd241;
  wire signed [30:0] r13 = p13 + 31'sd32;
  wire signed [21:0] t13 = r13 >>> 6;
  wire signed [28:0] p14; // -9 / 2^10
  assign p14 = y6 * -12'sd9;
  wire signed [29:0] r14 = p14 + 30'sd16;
  wire signed [21:0] t14 = r14 >>> 5;
  wire signed [21:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
  wire signed [21:0] sr = s + 22'sd16;
  wire signed [16:0] yn = sr >>> 5;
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
