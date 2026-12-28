// x : 16 bits dont 8 de fraction ; y : 19 bits dont 8 de fraction ; accumulateur : 13 bits de fraction
module filtre (
  input clk, input rst,
  input signed [15:0] x,
  output signed [18:0] y
);
  reg signed [15:0] x0;
  reg signed [15:0] x1;
  reg signed [15:0] x2;
  reg signed [15:0] x3;
  reg signed [15:0] x4;
  reg signed [15:0] x5;
  reg signed [15:0] x6;
  reg signed [18:0] y0;
  reg signed [18:0] y1;
  reg signed [18:0] y2;
  reg signed [18:0] y3;
  reg signed [18:0] y4;
  reg signed [18:0] y5;
  wire signed [29:0] p0; // 3999 / 2^12
  wire signed [29:0] e0 = x0;
  assign p0 = (e0 <<< 5) + (e0 <<< 12) - (e0 <<< 0) - (e0 <<< 7);
  wire signed [30:0] r0 = p0 + 31'sd64;
  wire signed [23:0] t0 = r0 >>> 7;
  wire signed [26:0] p1; // 63 / 2^9
  wire signed [26:0] e1 = x1;
  assign p1 = (e1 <<< 6) - (e1 <<< 0);
  wire signed [27:0] r1 = p1 + 28'sd8;
  wire signed [23:0] t1 = r1 >>> 4;
  wire signed [31:0] p2; // 4011 / 2^14
  wire signed [31:0] e2 = x2;
  assign p2 = (e2 <<< 12) - (e2 <<< 0) - (e2 <<< 2) - (e2 <<< 4) - (e2 <<< 6);
  wire signed [32:0] r2 = p2 + 33'sd256;
  wire signed [23:0] t2 = r2 >>> 9;
  wire signed [30:0] p3; // -861 / 2^13
  wire signed [30:0] e3 = x3;
  assign p3 = (e3 <<< 2) + (e3 <<< 5) + (e3 <<< 7) - (e3 <<< 0) - (e3 <<< 10);
  wire signed [31:0] r3 = p3 + 32'sd128;
  wire signed [23:0] t3 = r3 >>> 8;
  wire signed [27:0] p4; // -67 / 2^10
  wire signed [27:0] e4 = x4;
  assign p4 = (e4 <<< 0) - (e4 <<< 2) - (e4 <<< 6);
  wire signed [28:0] r4 = p4 + 29'sd16;
  wire signed [23:0] t4 = r4 >>> 5;
  wire signed [27:0] p5; // 67 / 2^10
  wire signed [27:0] e5 = x5;
  assign p5 = (e5 <<< 2) + (e5 <<< 6) - (e5 <<< 0);
  wire signed [28:0] r5 = p5 + 29'sd16;
  wire signed [23:0] t5 = r5 >>> 5;
  wire signed [31:0] p6; // -2067 / 2^14
  wire signed [31:0] e6 = x6;
  assign p6 = (e6 <<< 0) - (e6 <<< 2) - (e6 <<< 4) - (e6 <<< 11);
  wire signed [32:0] r6 = p6 + 33'sd256;
  wire signed [23:0] t6 = r6 >>> 9;
  wire signed [31:0] p7; // -309 / 2^11
  wire signed [31:0] e7 = y0;
  assign p7 = (e7 <<< 4) - (e7 <<< 0) - (e7 <<< 2) - (e7 <<< 6) - (e7 <<< 8);
  wire signed [32:0] r7 = p7 + 33'sd32;
  wire signed [23:0] t7 = r7 >>> 6;
  wire signed [29:0] p8; // 59 / 2^9
  wire signed [29:0] e8 = y1;
  assign p8 = (e8 <<< 6) - (e8 <<< 0) - (e8 <<< 2);
  wire signed [30:0] r8 = p8 + 31'sd8;
  wire signed [23:0] t8 = r8 >>> 4;
  wire signed [34:0] p9; // 2179 / 2^14
  wire signed [34:0] e9 = y2;
  assign p9 = (e9 <<< 2) + (e9 <<< 7) + (e9 <<< 11) - (e9 <<< 0);
  wire signed [35:0] r9 = p9 + 36'sd256;
  wire signed [23:0] t9 = r9 >>> 9;
  wire signed [34:0] p10; // 8765 / 2^14
  wire signed [34:0] e10 = y3;
  assign p10 = (e10 <<< 0) + (e10 <<< 6) + (e10 <<< 9) + (e10 <<< 13) - (e10 <<< 2);
  wire signed [35:0] r10 = p10 + 36'sd256;
  wire signed [23:0] t10 = r10 >>> 9;
  wire signed [31:0] p11; // -17 / 2^11
  wire signed [31:0] e11 = y4;
  assign p11 = - (e11 <<< 0) - (e11 <<< 4);
  wire signed [32:0] r11 = p11 + 33'sd32;
  wire signed [23:0] t11 = r11 >>> 6;
  wire signed [31:0] p12; // 387 / 2^11
  wire signed [31:0] e12 = y5;
  assign p12 = (e12 <<< 2) + (e12 <<< 9) - (e12 <<< 0) - (e12 <<< 7);
  wire signed [32:0] r12 = p12 + 33'sd32;
  wire signed [23:0] t12 = r12 >>> 6;
  wire signed [23:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12;
  wire signed [23:0] sr = s + 24'sd16;
  wire signed [18:0] yn = sr >>> 5;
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
