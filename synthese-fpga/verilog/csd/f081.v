// x : 14 bits dont 6 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [13:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [13:0] x5;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  reg signed [13:0] y2;
  reg signed [13:0] y3;
  reg signed [13:0] y4;
  wire signed [28:0] p0; // 97 / 2^13
  wire signed [28:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 7) - (e0 <<< 5);
  wire signed [29:0] r0 = p0 + 30'sd256;
  wire signed [18:0] t0 = r0 >>> 9;
  wire signed [28:0] p1; // 579 / 2^13
  wire signed [28:0] e1 = x1;
  assign p1 = (e1 <<< 2) + (e1 <<< 6) + (e1 <<< 9) - (e1 <<< 0);
  wire signed [29:0] r1 = p1 + 30'sd256;
  wire signed [18:0] t1 = r1 >>> 9;
  wire signed [26:0] p2; // 419 / 2^11
  wire signed [26:0] e2 = x2;
  assign p2 = (e2 <<< 2) + (e2 <<< 5) + (e2 <<< 9) - (e2 <<< 0) - (e2 <<< 7);
  wire signed [27:0] r2 = p2 + 28'sd64;
  wire signed [18:0] t2 = r2 >>> 7;
  wire signed [28:0] p3; // 2645 / 2^13
  wire signed [28:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 2) + (e3 <<< 4) + (e3 <<< 6) + (e3 <<< 9) + (e3 <<< 11);
  wire signed [29:0] r3 = p3 + 30'sd256;
  wire signed [18:0] t3 = r3 >>> 9;
  wire signed [26:0] p4; // 613 / 2^11
  wire signed [26:0] e4 = x4;
  assign p4 = (e4 <<< 0) + (e4 <<< 2) + (e4 <<< 7) + (e4 <<< 9) - (e4 <<< 5);
  wire signed [27:0] r4 = p4 + 28'sd64;
  wire signed [18:0] t4 = r4 >>> 7;
  wire signed [28:0] p5; // 1181 / 2^13
  wire signed [28:0] e5 = x5;
  assign p5 = (e5 <<< 0) + (e5 <<< 5) + (e5 <<< 7) + (e5 <<< 10) - (e5 <<< 2);
  wire signed [29:0] r5 = p5 + 30'sd256;
  wire signed [18:0] t5 = r5 >>> 9;
  wire signed [27:0] p6; // 1533 / 2^12
  wire signed [27:0] e6 = y0;
  assign p6 = (e6 <<< 0) + (e6 <<< 11) - (e6 <<< 2) - (e6 <<< 9);
  wire signed [28:0] r6 = p6 + 29'sd64;
  wire signed [18:0] t6 = r6 >>> 7;
  wire signed [28:0] p7; // -1963 / 2^13
  wire signed [28:0] e7 = y1;
  assign p7 = (e7 <<< 0) + (e7 <<< 2) + (e7 <<< 4) + (e7 <<< 6) - (e7 <<< 11);
  wire signed [29:0] r7 = p7 + 30'sd128;
  wire signed [18:0] t7 = r7 >>> 8;
  wire signed [26:0] p8; // -645 / 2^11
  wire signed [26:0] e8 = y2;
  assign p8 = - (e8 <<< 0) - (e8 <<< 2) - (e8 <<< 7) - (e8 <<< 9);
  wire signed [27:0] r8 = p8 + 28'sd32;
  wire signed [18:0] t8 = r8 >>> 6;
  wire signed [28:0] p9; // 1459 / 2^13
  wire signed [28:0] e9 = y3;
  assign p9 = (e9 <<< 2) + (e9 <<< 11) - (e9 <<< 0) - (e9 <<< 4) - (e9 <<< 6) - (e9 <<< 9);
  wire signed [29:0] r9 = p9 + 30'sd128;
  wire signed [18:0] t9 = r9 >>> 8;
  wire signed [27:0] p10; // -159 / 2^12
  wire signed [27:0] e10 = y4;
  assign p10 = (e10 <<< 0) - (e10 <<< 5) - (e10 <<< 7);
  wire signed [28:0] r10 = p10 + 29'sd64;
  wire signed [18:0] t10 = r10 >>> 7;
  wire signed [18:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10;
  wire signed [18:0] sr = s + 19'sd16;
  wire signed [13:0] yn = sr >>> 5;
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
