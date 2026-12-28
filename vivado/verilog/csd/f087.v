// x : 15 bits dont 7 de fraction ; y : 17 bits dont 8 de fraction ; accumulateur : 13 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] x,
  output signed [16:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [14:0] x2;
  reg signed [14:0] x3;
  reg signed [14:0] x4;
  reg signed [14:0] x5;
  reg signed [16:0] y0;
  reg signed [16:0] y1;
  reg signed [16:0] y2;
  reg signed [16:0] y3;
  reg signed [16:0] y4;
  wire signed [28:0] p0; // 49 / 2^12
  wire signed [28:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 6) - (e0 <<< 4);
  wire signed [29:0] r0 = p0 + 30'sd32;
  wire signed [21:0] t0 = r0 >>> 6;
  wire signed [28:0] p1; // 347 / 2^12
  wire signed [28:0] e1 = x1;
  assign p1 = (e1 <<< 9) - (e1 <<< 0) - (e1 <<< 2) - (e1 <<< 5) - (e1 <<< 7);
  wire signed [29:0] r1 = p1 + 30'sd32;
  wire signed [21:0] t1 = r1 >>> 6;
  wire signed [29:0] p2; // 2205 / 2^13
  wire signed [29:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 5) + (e2 <<< 7) + (e2 <<< 11) - (e2 <<< 2);
  wire signed [30:0] r2 = p2 + 31'sd64;
  wire signed [21:0] t2 = r2 >>> 7;
  wire signed [29:0] p3; // 3669 / 2^13
  wire signed [29:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 2) + (e3 <<< 4) + (e3 <<< 6) + (e3 <<< 12) - (e3 <<< 9);
  wire signed [30:0] r3 = p3 + 31'sd64;
  wire signed [21:0] t3 = r3 >>> 7;
  wire signed [28:0] p4; // 1867 / 2^12
  wire signed [28:0] e4 = x4;
  assign p4 = (e4 <<< 4) + (e4 <<< 6) + (e4 <<< 11) - (e4 <<< 0) - (e4 <<< 2) - (e4 <<< 8);
  wire signed [29:0] r4 = p4 + 30'sd32;
  wire signed [21:0] t4 = r4 >>> 6;
  wire signed [29:0] p5; // 2067 / 2^13
  wire signed [29:0] e5 = x5;
  assign p5 = (e5 <<< 2) + (e5 <<< 4) + (e5 <<< 11) - (e5 <<< 0);
  wire signed [30:0] r5 = p5 + 31'sd64;
  wire signed [21:0] t5 = r5 >>> 7;
  wire signed [28:0] p6; // 131 / 2^10
  wire signed [28:0] e6 = y0;
  assign p6 = (e6 <<< 2) + (e6 <<< 7) - (e6 <<< 0);
  wire signed [29:0] r6 = p6 + 30'sd16;
  wire signed [21:0] t6 = r6 >>> 5;
  wire signed [29:0] p7; // -1215 / 2^11
  wire signed [29:0] e7 = y1;
  assign p7 = (e7 <<< 0) + (e7 <<< 6) - (e7 <<< 8) - (e7 <<< 10);
  wire signed [30:0] r7 = p7 + 31'sd32;
  wire signed [21:0] t7 = r7 >>> 6;
  wire signed [31:0] p8; // -1339 / 2^13
  wire signed [31:0] e8 = y2;
  assign p8 = (e8 <<< 0) + (e8 <<< 2) - (e8 <<< 6) - (e8 <<< 8) - (e8 <<< 10);
  wire signed [32:0] r8 = p8 + 33'sd128;
  wire signed [21:0] t8 = r8 >>> 8;
  wire signed [27:0] p9; // 79 / 2^9
  wire signed [27:0] e9 = y3;
  assign p9 = (e9 <<< 4) + (e9 <<< 6) - (e9 <<< 0);
  wire signed [28:0] r9 = p9 + 29'sd8;
  wire signed [21:0] t9 = r9 >>> 4;
  wire signed [31:0] p10; // -1151 / 2^13
  wire signed [31:0] e10 = y4;
  assign p10 = (e10 <<< 0) - (e10 <<< 7) - (e10 <<< 10);
  wire signed [32:0] r10 = p10 + 33'sd128;
  wire signed [21:0] t10 = r10 >>> 8;
  wire signed [21:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10;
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
