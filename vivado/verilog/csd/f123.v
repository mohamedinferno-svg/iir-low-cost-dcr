// x : 15 bits dont 7 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 12 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] x,
  output signed [15:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [14:0] x2;
  reg signed [14:0] x3;
  reg signed [14:0] x4;
  reg signed [14:0] x5;
  reg signed [14:0] x6;
  reg signed [14:0] x7;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  reg signed [15:0] y4;
  reg signed [15:0] y5;
  reg signed [15:0] y6;
  wire signed [29:0] p0; // 43 / 2^13
  wire signed [29:0] e0 = x0;
  assign p0 = (e0 <<< 6) - (e0 <<< 0) - (e0 <<< 2) - (e0 <<< 4);
  wire signed [30:0] r0 = p0 + 31'sd128;
  wire signed [20:0] t0 = r0 >>> 8;
  wire signed [29:0] p1; // 73 / 2^13
  wire signed [29:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 3) + (e1 <<< 6);
  wire signed [30:0] r1 = p1 + 31'sd128;
  wire signed [20:0] t1 = r1 >>> 8;
  wire signed [27:0] p2; // 15 / 2^11
  wire signed [27:0] e2 = x2;
  assign p2 = (e2 <<< 4) - (e2 <<< 0);
  wire signed [28:0] r2 = p2 + 29'sd32;
  wire signed [20:0] t2 = r2 >>> 6;
  wire signed [29:0] p3; // 741 / 2^13
  wire signed [29:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 2) + (e3 <<< 10) - (e3 <<< 5) - (e3 <<< 8);
  wire signed [30:0] r3 = p3 + 31'sd128;
  wire signed [20:0] t3 = r3 >>> 8;
  wire signed [23:0] p4; // 17 / 2^7
  wire signed [23:0] e4 = x4;
  assign p4 = (e4 <<< 0) + (e4 <<< 4);
  wire signed [24:0] r4 = p4 + 25'sd2;
  wire signed [20:0] t4 = r4 >>> 2;
  wire signed [29:0] p5; // 1559 / 2^13
  wire signed [29:0] e5 = x5;
  assign p5 = (e5 <<< 5) + (e5 <<< 11) - (e5 <<< 0) - (e5 <<< 3) - (e5 <<< 9);
  wire signed [30:0] r5 = p5 + 31'sd128;
  wire signed [20:0] t5 = r5 >>> 8;
  wire signed [30:0] p6; // 3863 / 2^14
  wire signed [30:0] e6 = x6;
  assign p6 = (e6 <<< 5) + (e6 <<< 12) - (e6 <<< 0) - (e6 <<< 3) - (e6 <<< 8);
  wire signed [31:0] r6 = p6 + 32'sd256;
  wire signed [20:0] t6 = r6 >>> 9;
  wire signed [28:0] p7; // 803 / 2^12
  wire signed [28:0] e7 = x7;
  assign p7 = (e7 <<< 2) + (e7 <<< 5) + (e7 <<< 10) - (e7 <<< 0) - (e7 <<< 8);
  wire signed [29:0] r7 = p7 + 30'sd64;
  wire signed [20:0] t7 = r7 >>> 7;
  wire signed [29:0] p8; // 2559 / 2^12
  wire signed [29:0] e8 = y0;
  assign p8 = (e8 <<< 9) + (e8 <<< 11) - (e8 <<< 0);
  wire signed [30:0] r8 = p8 + 31'sd64;
  wire signed [20:0] t8 = r8 >>> 7;
  wire signed [31:0] p9; // -4153 / 2^14
  wire signed [31:0] e9 = y1;
  assign p9 = (e9 <<< 3) - (e9 <<< 0) - (e9 <<< 6) - (e9 <<< 12);
  wire signed [32:0] r9 = p9 + 33'sd256;
  wire signed [20:0] t9 = r9 >>> 9;
  wire signed [30:0] p10; // -3667 / 2^13
  wire signed [30:0] e10 = y2;
  assign p10 = (e10 <<< 0) + (e10 <<< 9) - (e10 <<< 2) - (e10 <<< 4) - (e10 <<< 6) - (e10 <<< 12);
  wire signed [31:0] r10 = p10 + 32'sd128;
  wire signed [20:0] t10 = r10 >>> 8;
  wire signed [30:0] p11; // 495 / 2^13
  wire signed [30:0] e11 = y3;
  assign p11 = (e11 <<< 9) - (e11 <<< 0) - (e11 <<< 4);
  wire signed [31:0] r11 = p11 + 32'sd128;
  wire signed [20:0] t11 = r11 >>> 8;
  wire signed [31:0] p12; // 6637 / 2^14
  wire signed [31:0] e12 = y4;
  assign p12 = (e12 <<< 0) + (e12 <<< 9) + (e12 <<< 13) - (e12 <<< 2) - (e12 <<< 4) - (e12 <<< 11);
  wire signed [32:0] r12 = p12 + 33'sd256;
  wire signed [20:0] t12 = r12 >>> 9;
  wire signed [31:0] p13; // -6927 / 2^14
  wire signed [31:0] e13 = y5;
  assign p13 = (e13 <<< 0) + (e13 <<< 8) + (e13 <<< 10) - (e13 <<< 4) - (e13 <<< 13);
  wire signed [32:0] r13 = p13 + 33'sd256;
  wire signed [20:0] t13 = r13 >>> 9;
  wire signed [29:0] p14; // 541 / 2^12
  wire signed [29:0] e14 = y6;
  assign p14 = (e14 <<< 0) + (e14 <<< 5) + (e14 <<< 9) - (e14 <<< 2);
  wire signed [30:0] r14 = p14 + 31'sd64;
  wire signed [20:0] t14 = r14 >>> 7;
  wire signed [20:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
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
