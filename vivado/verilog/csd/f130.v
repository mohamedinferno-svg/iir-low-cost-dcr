// x : 15 bits dont 7 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 11 bits de fraction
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
  wire signed [30:0] p0; // 1725 / 2^14
  wire signed [30:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 11) - (e0 <<< 2) - (e0 <<< 6) - (e0 <<< 8);
  wire signed [31:0] r0 = p0 + 32'sd512;
  wire signed [19:0] t0 = r0 >>> 10;
  wire signed [30:0] p1; // -6381 / 2^14
  wire signed [30:0] e1 = x1;
  assign p1 = (e1 <<< 2) + (e1 <<< 4) + (e1 <<< 11) - (e1 <<< 0) - (e1 <<< 8) - (e1 <<< 13);
  wire signed [31:0] r1 = p1 + 32'sd512;
  wire signed [19:0] t1 = r1 >>> 10;
  wire signed [30:0] p2; // 10525 / 2^14
  wire signed [30:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 5) + (e2 <<< 8) + (e2 <<< 11) + (e2 <<< 13) - (e2 <<< 2);
  wire signed [31:0] r2 = p2 + 32'sd512;
  wire signed [19:0] t2 = r2 >>> 10;
  wire signed [30:0] p3; // -8443 / 2^14
  wire signed [30:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 2) - (e3 <<< 8) - (e3 <<< 13);
  wire signed [31:0] r3 = p3 + 32'sd512;
  wire signed [19:0] t3 = r3 >>> 10;
  wire signed [29:0] p4; // 47 / 2^13
  wire signed [29:0] e4 = x4;
  assign p4 = (e4 <<< 6) - (e4 <<< 0) - (e4 <<< 4);
  wire signed [30:0] r4 = p4 + 31'sd256;
  wire signed [19:0] t4 = r4 >>> 9;
  wire signed [30:0] p5; // 6949 / 2^14
  wire signed [30:0] e5 = x5;
  assign p5 = (e5 <<< 0) + (e5 <<< 2) + (e5 <<< 5) + (e5 <<< 13) - (e5 <<< 8) - (e5 <<< 10);
  wire signed [31:0] r5 = p5 + 32'sd512;
  wire signed [19:0] t5 = r5 >>> 10;
  wire signed [30:0] p6; // -6897 / 2^14
  wire signed [30:0] e6 = x6;
  assign p6 = (e6 <<< 4) + (e6 <<< 8) + (e6 <<< 10) - (e6 <<< 0) - (e6 <<< 13);
  wire signed [31:0] r6 = p6 + 32'sd512;
  wire signed [19:0] t6 = r6 >>> 10;
  wire signed [30:0] p7; // 2519 / 2^14
  wire signed [30:0] e7 = x7;
  assign p7 = (e7 <<< 9) + (e7 <<< 11) - (e7 <<< 0) - (e7 <<< 3) - (e7 <<< 5);
  wire signed [31:0] r7 = p7 + 32'sd512;
  wire signed [19:0] t7 = r7 >>> 10;
  wire signed [28:0] p8; // 1679 / 2^12
  wire signed [28:0] e8 = y0;
  assign p8 = (e8 <<< 4) + (e8 <<< 7) + (e8 <<< 11) - (e8 <<< 0) - (e8 <<< 9);
  wire signed [29:0] r8 = p8 + 30'sd64;
  wire signed [19:0] t8 = r8 >>> 7;
  wire signed [29:0] p9; // -1473 / 2^13
  wire signed [29:0] e9 = y1;
  assign p9 = (e9 <<< 6) + (e9 <<< 9) - (e9 <<< 0) - (e9 <<< 11);
  wire signed [30:0] r9 = p9 + 31'sd128;
  wire signed [19:0] t9 = r9 >>> 8;
  wire signed [30:0] p10; // -595 / 2^14
  wire signed [30:0] e10 = y2;
  assign p10 = (e10 <<< 0) - (e10 <<< 2) - (e10 <<< 4) - (e10 <<< 6) - (e10 <<< 9);
  wire signed [31:0] r10 = p10 + 32'sd256;
  wire signed [19:0] t10 = r10 >>> 9;
  wire signed [27:0] p11; // 1105 / 2^11
  wire signed [27:0] e11 = y3;
  assign p11 = (e11 <<< 0) + (e11 <<< 4) + (e11 <<< 6) + (e11 <<< 10);
  wire signed [28:0] r11 = p11 + 29'sd32;
  wire signed [19:0] t11 = r11 >>> 6;
  wire signed [30:0] p12; // -4319 / 2^14
  wire signed [30:0] e12 = y4;
  assign p12 = (e12 <<< 0) + (e12 <<< 5) - (e12 <<< 8) - (e12 <<< 12);
  wire signed [31:0] r12 = p12 + 32'sd256;
  wire signed [19:0] t12 = r12 >>> 9;
  wire signed [30:0] p13; // 129 / 2^14
  wire signed [30:0] e13 = y5;
  assign p13 = (e13 <<< 0) + (e13 <<< 7);
  wire signed [31:0] r13 = p13 + 32'sd256;
  wire signed [19:0] t13 = r13 >>> 9;
  wire signed [29:0] p14; // -801 / 2^13
  wire signed [29:0] e14 = y6;
  assign p14 = (e14 <<< 8) - (e14 <<< 0) - (e14 <<< 5) - (e14 <<< 10);
  wire signed [30:0] r14 = p14 + 31'sd128;
  wire signed [19:0] t14 = r14 >>> 8;
  wire signed [19:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
  wire signed [19:0] sr = s + 20'sd16;
  wire signed [14:0] yn = sr >>> 5;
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
