// x : 13 bits dont 5 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 12 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [15:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  reg signed [15:0] y4;
  wire signed [28:0] p0; // 223 / 2^14
  wire signed [28:0] e0 = x0;
  assign p0 = (e0 <<< 8) - (e0 <<< 0) - (e0 <<< 5);
  wire signed [29:0] r0 = p0 + 30'sd64;
  wire signed [20:0] t0 = r0 >>> 7;
  wire signed [28:0] p1; // 1377 / 2^14
  wire signed [28:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 11) - (e1 <<< 5) - (e1 <<< 7) - (e1 <<< 9);
  wire signed [29:0] r1 = p1 + 30'sd64;
  wire signed [20:0] t1 = r1 >>> 7;
  wire signed [27:0] p2; // 2389 / 2^13
  wire signed [27:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 2) + (e2 <<< 4) + (e2 <<< 6) + (e2 <<< 8) + (e2 <<< 11);
  wire signed [28:0] r2 = p2 + 29'sd32;
  wire signed [20:0] t2 = r2 >>> 6;
  wire signed [25:0] p3; // 969 / 2^11
  wire signed [25:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 3) + (e3 <<< 10) - (e3 <<< 6);
  wire signed [26:0] r3 = p3 + 27'sd8;
  wire signed [20:0] t3 = r3 >>> 4;
  wire signed [28:0] p4; // 8465 / 2^14
  wire signed [28:0] e4 = x4;
  assign p4 = (e4 <<< 0) + (e4 <<< 4) + (e4 <<< 8) + (e4 <<< 13);
  wire signed [29:0] r4 = p4 + 30'sd64;
  wire signed [20:0] t4 = r4 >>> 7;
  wire signed [26:0] p5; // 1109 / 2^12
  wire signed [26:0] e5 = x5;
  assign p5 = (e5 <<< 0) + (e5 <<< 2) + (e5 <<< 4) + (e5 <<< 6) + (e5 <<< 10);
  wire signed [27:0] r5 = p5 + 28'sd16;
  wire signed [20:0] t5 = r5 >>> 5;
  wire signed [31:0] p6; // -1525 / 2^14
  wire signed [31:0] e6 = y0;
  assign p6 = (e6 <<< 4) + (e6 <<< 9) - (e6 <<< 0) - (e6 <<< 2) - (e6 <<< 11);
  wire signed [32:0] r6 = p6 + 33'sd256;
  wire signed [20:0] t6 = r6 >>> 9;
  wire signed [31:0] p7; // -5331 / 2^14
  wire signed [31:0] e7 = y1;
  assign p7 = (e7 <<< 0) + (e7 <<< 6) - (e7 <<< 2) - (e7 <<< 4) - (e7 <<< 8) - (e7 <<< 10) - (e7 <<< 12);
  wire signed [32:0] r7 = p7 + 33'sd256;
  wire signed [20:0] t7 = r7 >>> 9;
  wire signed [30:0] p8; // -4045 / 2^13
  wire signed [30:0] e8 = y2;
  assign p8 = (e8 <<< 2) + (e8 <<< 6) - (e8 <<< 0) - (e8 <<< 4) - (e8 <<< 12);
  wire signed [31:0] r8 = p8 + 32'sd128;
  wire signed [20:0] t8 = r8 >>> 8;
  wire signed [31:0] p9; // 5967 / 2^14
  wire signed [31:0] e9 = y3;
  assign p9 = (e9 <<< 4) + (e9 <<< 6) + (e9 <<< 13) - (e9 <<< 0) - (e9 <<< 8) - (e9 <<< 11);
  wire signed [32:0] r9 = p9 + 33'sd256;
  wire signed [20:0] t9 = r9 >>> 9;
  wire signed [31:0] p10; // -3789 / 2^14
  wire signed [31:0] e10 = y4;
  assign p10 = (e10 <<< 2) + (e10 <<< 6) + (e10 <<< 8) - (e10 <<< 0) - (e10 <<< 4) - (e10 <<< 12);
  wire signed [32:0] r10 = p10 + 33'sd256;
  wire signed [20:0] t10 = r10 >>> 9;
  wire signed [20:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10;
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
