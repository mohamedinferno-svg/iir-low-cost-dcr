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
  wire signed [29:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 3) + (e0 <<< 10) - (e0 <<< 5) - (e0 <<< 7);
  wire signed [30:0] r0 = p0 + 31'sd128;
  wire signed [20:0] t0 = r0 >>> 8;
  wire signed [29:0] p1; // -2983 / 2^13
  wire signed [29:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 7) + (e1 <<< 10) - (e1 <<< 3) - (e1 <<< 5) - (e1 <<< 12);
  wire signed [30:0] r1 = p1 + 31'sd128;
  wire signed [20:0] t1 = r1 >>> 8;
  wire signed [28:0] p2; // 2097 / 2^12
  wire signed [28:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 6) + (e2 <<< 11) - (e2 <<< 4);
  wire signed [29:0] r2 = p2 + 30'sd64;
  wire signed [20:0] t2 = r2 >>> 7;
  wire signed [30:0] p3; // -4719 / 2^14
  wire signed [30:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 4) - (e3 <<< 7) - (e3 <<< 9) - (e3 <<< 12);
  wire signed [31:0] r3 = p3 + 32'sd256;
  wire signed [20:0] t3 = r3 >>> 9;
  wire signed [30:0] p4; // -2909 / 2^14
  wire signed [30:0] e4 = x4;
  assign p4 = (e4 <<< 2) + (e4 <<< 5) + (e4 <<< 7) + (e4 <<< 10) - (e4 <<< 0) - (e4 <<< 12);
  wire signed [31:0] r4 = p4 + 32'sd256;
  wire signed [20:0] t4 = r4 >>> 9;
  wire signed [30:0] p5; // 7285 / 2^14
  wire signed [30:0] e5 = x5;
  assign p5 = (e5 <<< 0) + (e5 <<< 2) + (e5 <<< 7) + (e5 <<< 13) - (e5 <<< 4) - (e5 <<< 10);
  wire signed [31:0] r5 = p5 + 32'sd256;
  wire signed [20:0] t5 = r5 >>> 9;
  wire signed [28:0] p6; // -1097 / 2^12
  wire signed [28:0] e6 = x6;
  assign p6 = - (e6 <<< 0) - (e6 <<< 3) - (e6 <<< 6) - (e6 <<< 10);
  wire signed [29:0] r6 = p6 + 30'sd64;
  wire signed [20:0] t6 = r6 >>> 7;
  wire signed [25:0] p7; // 19 / 2^9
  wire signed [25:0] e7 = x7;
  assign p7 = (e7 <<< 2) + (e7 <<< 4) - (e7 <<< 0);
  wire signed [26:0] r7 = p7 + 27'sd8;
  wire signed [20:0] t7 = r7 >>> 4;
  wire signed [29:0] p8; // 1133 / 2^13
  wire signed [29:0] e8 = y0;
  assign p8 = (e8 <<< 0) + (e8 <<< 7) + (e8 <<< 10) - (e8 <<< 2) - (e8 <<< 4);
  wire signed [30:0] r8 = p8 + 31'sd64;
  wire signed [20:0] t8 = r8 >>> 7;
  wire signed [28:0] p9; // 559 / 2^12
  wire signed [28:0] e9 = y1;
  assign p9 = (e9 <<< 6) + (e9 <<< 9) - (e9 <<< 0) - (e9 <<< 4);
  wire signed [29:0] r9 = p9 + 30'sd32;
  wire signed [20:0] t9 = r9 >>> 6;
  wire signed [30:0] p10; // 1479 / 2^14
  wire signed [30:0] e10 = y2;
  assign p10 = (e10 <<< 3) + (e10 <<< 11) - (e10 <<< 0) - (e10 <<< 6) - (e10 <<< 9);
  wire signed [31:0] r10 = p10 + 32'sd128;
  wire signed [20:0] t10 = r10 >>> 8;
  wire signed [29:0] p11; // 5335 / 2^13
  wire signed [29:0] e11 = y3;
  assign p11 = (e11 <<< 8) + (e11 <<< 10) + (e11 <<< 12) - (e11 <<< 0) - (e11 <<< 3) - (e11 <<< 5);
  wire signed [30:0] r11 = p11 + 31'sd64;
  wire signed [20:0] t11 = r11 >>> 7;
  wire signed [30:0] p12; // -755 / 2^14
  wire signed [30:0] e12 = y4;
  assign p12 = (e12 <<< 0) + (e12 <<< 4) + (e12 <<< 8) - (e12 <<< 2) - (e12 <<< 10);
  wire signed [31:0] r12 = p12 + 32'sd128;
  wire signed [20:0] t12 = r12 >>> 8;
  wire signed [26:0] p13; // -49 / 2^10
  wire signed [26:0] e13 = y5;
  assign p13 = (e13 <<< 4) - (e13 <<< 0) - (e13 <<< 6);
  wire signed [27:0] r13 = p13 + 28'sd8;
  wire signed [20:0] t13 = r13 >>> 4;
  wire signed [29:0] p14; // -847 / 2^13
  wire signed [29:0] e14 = y6;
  assign p14 = (e14 <<< 0) + (e14 <<< 8) - (e14 <<< 4) - (e14 <<< 6) - (e14 <<< 10);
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
