// x : 14 bits dont 6 de fraction ; y : 17 bits dont 8 de fraction ; accumulateur : 14 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [16:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [13:0] x5;
  reg signed [13:0] x6;
  reg signed [16:0] y0;
  reg signed [16:0] y1;
  reg signed [16:0] y2;
  reg signed [16:0] y3;
  reg signed [16:0] y4;
  reg signed [16:0] y5;
  wire signed [27:0] p0; // 151 / 2^12
  assign p0 = x0 * 14'sd151;
  wire signed [28:0] r0 = p0 + 29'sd8;
  wire signed [22:0] t0 = r0 >>> 4;
  wire signed [27:0] p1; // 89 / 2^12
  assign p1 = x1 * 14'sd89;
  wire signed [28:0] r1 = p1 + 29'sd8;
  wire signed [22:0] t1 = r1 >>> 4;
  wire signed [27:0] p2; // 293 / 2^12
  assign p2 = x2 * 14'sd293;
  wire signed [28:0] r2 = p2 + 29'sd8;
  wire signed [22:0] t2 = r2 >>> 4;
  wire signed [26:0] p3; // 105 / 2^11
  assign p3 = x3 * 13'sd105;
  wire signed [27:0] r3 = p3 + 28'sd4;
  wire signed [22:0] t3 = r3 >>> 3;
  wire signed [27:0] p4; // 241 / 2^12
  assign p4 = x4 * 14'sd241;
  wire signed [28:0] r4 = p4 + 29'sd8;
  wire signed [22:0] t4 = r4 >>> 4;
  wire signed [25:0] p5; // 29 / 2^10
  assign p5 = x5 * 12'sd29;
  wire signed [26:0] r5 = p5 + 27'sd2;
  wire signed [22:0] t5 = r5 >>> 2;
  wire signed [26:0] p6; // 47 / 2^11
  assign p6 = x6 * 13'sd47;
  wire signed [27:0] r6 = p6 + 28'sd4;
  wire signed [22:0] t6 = r6 >>> 3;
  wire signed [32:0] p7; // 10365 / 2^12
  assign p7 = y0 * 16'sd10365;
  wire signed [33:0] r7 = p7 + 34'sd32;
  wire signed [22:0] t7 = r7 >>> 6;
  wire signed [32:0] p8; // -15541 / 2^12
  assign p8 = y1 * -16'sd15541;
  wire signed [33:0] r8 = p8 + 34'sd32;
  wire signed [22:0] t8 = r8 >>> 6;
  wire signed [31:0] p9; // 6961 / 2^11
  assign p9 = y2 * 15'sd6961;
  wire signed [32:0] r9 = p9 + 33'sd16;
  wire signed [22:0] t9 = r9 >>> 5;
  wire signed [31:0] p10; // -4119 / 2^11
  assign p10 = y3 * -15'sd4119;
  wire signed [32:0] r10 = p10 + 33'sd16;
  wire signed [22:0] t10 = r10 >>> 5;
  wire signed [29:0] p11; // 1439 / 2^11
  assign p11 = y4 * 13'sd1439;
  wire signed [30:0] r11 = p11 + 31'sd16;
  wire signed [22:0] t11 = r11 >>> 5;
  wire signed [30:0] p12; // -487 / 2^12
  assign p12 = y5 * -14'sd487;
  wire signed [31:0] r12 = p12 + 32'sd32;
  wire signed [22:0] t12 = r12 >>> 6;
  wire signed [22:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12;
  wire signed [22:0] sr = s + 23'sd32;
  wire signed [16:0] yn = sr >>> 6;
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
