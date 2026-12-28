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
  wire signed [24:0] p0; // 19 / 2^9
  assign p0 = x0 * 11'sd19;
  wire signed [25:0] r0 = p0 + 26'sd1;
  wire signed [22:0] t0 = r0 >>> 1;
  wire signed [24:0] p1; // 11 / 2^9
  assign p1 = x1 * 11'sd11;
  wire signed [25:0] r1 = p1 + 26'sd1;
  wire signed [22:0] t1 = r1 >>> 1;
  wire signed [26:0] p2; // 147 / 2^11
  assign p2 = x2 * 13'sd147;
  wire signed [27:0] r2 = p2 + 28'sd4;
  wire signed [22:0] t2 = r2 >>> 3;
  wire signed [23:0] p3; // 13 / 2^8
  assign p3 = x3 * 10'sd13;
  wire signed [22:0] e_3 = p3;
  wire signed [22:0] t3 = e_3 <<< 0;
  wire signed [25:0] p4; // 61 / 2^10
  assign p4 = x4 * 12'sd61;
  wire signed [26:0] r4 = p4 + 27'sd2;
  wire signed [22:0] t4 = r4 >>> 2;
  wire signed [23:0] p5; // 7 / 2^8
  assign p5 = x5 * 10'sd7;
  wire signed [22:0] e_5 = p5;
  wire signed [22:0] t5 = e_5 <<< 0;
  wire signed [22:0] p6; // 3 / 2^7
  assign p6 = x6 * 9'sd3;
  wire signed [22:0] e_6 = p6;
  wire signed [22:0] t6 = e_6 <<< 1;
  wire signed [25:0] p7; // 81 / 2^5
  assign p7 = y0 * 9'sd81;
  wire signed [22:0] e_7 = p7;
  wire signed [22:0] t7 = e_7 <<< 1;
  wire signed [31:0] p8; // -7771 / 2^11
  assign p8 = y1 * -15'sd7771;
  wire signed [32:0] r8 = p8 + 33'sd16;
  wire signed [22:0] t8 = r8 >>> 5;
  wire signed [27:0] p9; // 435 / 2^7
  assign p9 = y2 * 11'sd435;
  wire signed [28:0] r9 = p9 + 29'sd1;
  wire signed [22:0] t9 = r9 >>> 1;
  wire signed [30:0] p10; // -2059 / 2^10
  assign p10 = y3 * -14'sd2059;
  wire signed [31:0] r10 = p10 + 32'sd8;
  wire signed [22:0] t10 = r10 >>> 4;
  wire signed [29:0] p11; // 1439 / 2^11
  assign p11 = y4 * 13'sd1439;
  wire signed [30:0] r11 = p11 + 31'sd16;
  wire signed [22:0] t11 = r11 >>> 5;
  wire signed [27:0] p12; // -61 / 2^9
  assign p12 = y5 * -11'sd61;
  wire signed [28:0] r12 = p12 + 29'sd4;
  wire signed [22:0] t12 = r12 >>> 3;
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
