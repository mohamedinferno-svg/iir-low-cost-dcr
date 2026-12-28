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
  wire signed [27:0] p0; // 9 / 2^11
  wire signed [27:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 3);
  wire signed [28:0] r0 = p0 + 29'sd32;
  wire signed [20:0] t0 = r0 >>> 6;
  wire signed [27:0] p1; // 87 / 2^11
  wire signed [27:0] e1 = x1;
  assign p1 = (e1 <<< 7) - (e1 <<< 0) - (e1 <<< 3) - (e1 <<< 5);
  wire signed [28:0] r1 = p1 + 29'sd32;
  wire signed [20:0] t1 = r1 >>> 6;
  wire signed [27:0] p2; // 347 / 2^11
  wire signed [27:0] e2 = x2;
  assign p2 = (e2 <<< 9) - (e2 <<< 0) - (e2 <<< 2) - (e2 <<< 5) - (e2 <<< 7);
  wire signed [28:0] r2 = p2 + 29'sd32;
  wire signed [20:0] t2 = r2 >>> 6;
  wire signed [29:0] p3; // 3073 / 2^13
  wire signed [29:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 12) - (e3 <<< 10);
  wire signed [30:0] r3 = p3 + 31'sd128;
  wire signed [20:0] t3 = r3 >>> 8;
  wire signed [29:0] p4; // 4359 / 2^13
  wire signed [29:0] e4 = x4;
  assign p4 = (e4 <<< 3) + (e4 <<< 8) + (e4 <<< 12) - (e4 <<< 0);
  wire signed [30:0] r4 = p4 + 31'sd128;
  wire signed [20:0] t4 = r4 >>> 8;
  wire signed [28:0] p5; // 1915 / 2^12
  wire signed [28:0] e5 = x5;
  assign p5 = (e5 <<< 11) - (e5 <<< 0) - (e5 <<< 2) - (e5 <<< 7);
  wire signed [29:0] r5 = p5 + 30'sd64;
  wire signed [20:0] t5 = r5 >>> 7;
  wire signed [29:0] p6; // 1857 / 2^13
  wire signed [29:0] e6 = x6;
  assign p6 = (e6 <<< 0) + (e6 <<< 6) + (e6 <<< 11) - (e6 <<< 8);
  wire signed [30:0] r6 = p6 + 31'sd128;
  wire signed [20:0] t6 = r6 >>> 8;
  wire signed [29:0] p7; // 335 / 2^13
  wire signed [29:0] e7 = x7;
  assign p7 = (e7 <<< 4) + (e7 <<< 6) + (e7 <<< 8) - (e7 <<< 0);
  wire signed [30:0] r7 = p7 + 31'sd128;
  wire signed [20:0] t7 = r7 >>> 8;
  wire signed [28:0] p8; // -445 / 2^12
  wire signed [28:0] e8 = y0;
  assign p8 = (e8 <<< 2) + (e8 <<< 6) - (e8 <<< 0) - (e8 <<< 9);
  wire signed [29:0] r8 = p8 + 30'sd32;
  wire signed [20:0] t8 = r8 >>> 6;
  wire signed [27:0] p9; // -753 / 2^11
  wire signed [27:0] e9 = y1;
  assign p9 = (e9 <<< 4) + (e9 <<< 8) - (e9 <<< 0) - (e9 <<< 10);
  wire signed [28:0] r9 = p9 + 29'sd16;
  wire signed [20:0] t9 = r9 >>> 5;
  wire signed [29:0] p10; // -2917 / 2^13
  wire signed [29:0] e10 = y2;
  assign p10 = (e10 <<< 5) + (e10 <<< 7) + (e10 <<< 10) - (e10 <<< 0) - (e10 <<< 2) - (e10 <<< 12);
  wire signed [30:0] r10 = p10 + 31'sd64;
  wire signed [20:0] t10 = r10 >>> 7;
  wire signed [27:0] p11; // -187 / 2^11
  wire signed [27:0] e11 = y3;
  assign p11 = (e11 <<< 0) + (e11 <<< 2) + (e11 <<< 6) - (e11 <<< 8);
  wire signed [28:0] r11 = p11 + 29'sd16;
  wire signed [20:0] t11 = r11 >>> 5;
  wire signed [27:0] p12; // 413 / 2^11
  wire signed [27:0] e12 = y4;
  assign p12 = (e12 <<< 0) + (e12 <<< 5) + (e12 <<< 9) - (e12 <<< 2) - (e12 <<< 7);
  wire signed [28:0] r12 = p12 + 29'sd16;
  wire signed [20:0] t12 = r12 >>> 5;
  wire signed [28:0] p13; // -845 / 2^12
  wire signed [28:0] e13 = y5;
  assign p13 = (e13 <<< 2) + (e13 <<< 8) - (e13 <<< 0) - (e13 <<< 4) - (e13 <<< 6) - (e13 <<< 10);
  wire signed [29:0] r13 = p13 + 30'sd32;
  wire signed [20:0] t13 = r13 >>> 6;
  wire signed [29:0] p14; // 679 / 2^13
  wire signed [29:0] e14 = y6;
  assign p14 = (e14 <<< 3) + (e14 <<< 5) + (e14 <<< 7) + (e14 <<< 9) - (e14 <<< 0);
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
