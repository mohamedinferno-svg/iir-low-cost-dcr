// x : 15 bits dont 7 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 12 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] x,
  output signed [14:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [14:0] x2;
  reg signed [14:0] x3;
  reg signed [14:0] x4;
  reg signed [14:0] x5;
  reg signed [14:0] x6;
  reg signed [14:0] x7;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  reg signed [14:0] y4;
  reg signed [14:0] y5;
  reg signed [14:0] y6;
  wire signed [29:0] p0; // 873 / 2^13
  assign p0 = x0 * 15'sd873;
  wire signed [30:0] r0 = p0 + 31'sd128;
  wire signed [20:0] t0 = r0 >>> 8;
  wire signed [29:0] p1; // -2983 / 2^13
  assign p1 = x1 * -15'sd2983;
  wire signed [30:0] r1 = p1 + 31'sd128;
  wire signed [20:0] t1 = r1 >>> 8;
  wire signed [28:0] p2; // 2097 / 2^12
  assign p2 = x2 * 14'sd2097;
  wire signed [29:0] r2 = p2 + 30'sd64;
  wire signed [20:0] t2 = r2 >>> 7;
  wire signed [30:0] p3; // -4719 / 2^14
  assign p3 = x3 * -16'sd4719;
  wire signed [31:0] r3 = p3 + 32'sd256;
  wire signed [20:0] t3 = r3 >>> 9;
  wire signed [30:0] p4; // -2909 / 2^14
  assign p4 = x4 * -16'sd2909;
  wire signed [31:0] r4 = p4 + 32'sd256;
  wire signed [20:0] t4 = r4 >>> 9;
  wire signed [30:0] p5; // 7285 / 2^14
  assign p5 = x5 * 16'sd7285;
  wire signed [31:0] r5 = p5 + 32'sd256;
  wire signed [20:0] t5 = r5 >>> 9;
  wire signed [28:0] p6; // -1097 / 2^12
  assign p6 = x6 * -14'sd1097;
  wire signed [29:0] r6 = p6 + 30'sd64;
  wire signed [20:0] t6 = r6 >>> 7;
  wire signed [25:0] p7; // 19 / 2^9
  assign p7 = x7 * 11'sd19;
  wire signed [26:0] r7 = p7 + 27'sd8;
  wire signed [20:0] t7 = r7 >>> 4;
  wire signed [29:0] p8; // 1133 / 2^13
  assign p8 = y0 * 15'sd1133;
  wire signed [30:0] r8 = p8 + 31'sd64;
  wire signed [20:0] t8 = r8 >>> 7;
  wire signed [28:0] p9; // 559 / 2^12
  assign p9 = y1 * 14'sd559;
  wire signed [29:0] r9 = p9 + 30'sd32;
  wire signed [20:0] t9 = r9 >>> 6;
  wire signed [30:0] p10; // 1479 / 2^14
  assign p10 = y2 * 16'sd1479;
  wire signed [31:0] r10 = p10 + 32'sd128;
  wire signed [20:0] t10 = r10 >>> 8;
  wire signed [29:0] p11; // 5335 / 2^13
  assign p11 = y3 * 15'sd5335;
  wire signed [30:0] r11 = p11 + 31'sd64;
  wire signed [20:0] t11 = r11 >>> 7;
  wire signed [30:0] p12; // -755 / 2^14
  assign p12 = y4 * -16'sd755;
  wire signed [31:0] r12 = p12 + 32'sd128;
  wire signed [20:0] t12 = r12 >>> 8;
  wire signed [26:0] p13; // -49 / 2^10
  assign p13 = y5 * -12'sd49;
  wire signed [27:0] r13 = p13 + 28'sd8;
  wire signed [20:0] t13 = r13 >>> 4;
  wire signed [29:0] p14; // -847 / 2^13
  assign p14 = y6 * -15'sd847;
  wire signed [30:0] r14 = p14 + 31'sd64;
  wire signed [20:0] t14 = r14 >>> 7;
  wire signed [20:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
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
