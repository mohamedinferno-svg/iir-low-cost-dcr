// x : 15 bits dont 7 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 13 bits de fraction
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
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  reg signed [15:0] y4;
  reg signed [15:0] y5;
  wire signed [29:0] p0; // 267 / 2^13
  wire signed [29:0] e0 = x0;
  assign p0 = (e0 <<< 4) + (e0 <<< 8) - (e0 <<< 0) - (e0 <<< 2);
  wire signed [30:0] r0 = p0 + 31'sd64;
  wire signed [21:0] t0 = r0 >>> 7;
  wire signed [29:0] p1; // 777 / 2^13
  wire signed [29:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 3) + (e1 <<< 10) - (e1 <<< 8);
  wire signed [30:0] r1 = p1 + 31'sd64;
  wire signed [21:0] t1 = r1 >>> 7;
  wire signed [29:0] p2; // 1361 / 2^13
  wire signed [29:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 4) + (e2 <<< 6) + (e2 <<< 8) + (e2 <<< 10);
  wire signed [30:0] r2 = p2 + 31'sd64;
  wire signed [21:0] t2 = r2 >>> 7;
  wire signed [29:0] p3; // 1697 / 2^13
  wire signed [29:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 5) + (e3 <<< 7) + (e3 <<< 11) - (e3 <<< 9);
  wire signed [30:0] r3 = p3 + 31'sd64;
  wire signed [21:0] t3 = r3 >>> 7;
  wire signed [26:0] p4; // 267 / 2^10
  wire signed [26:0] e4 = x4;
  assign p4 = (e4 <<< 4) + (e4 <<< 8) - (e4 <<< 0) - (e4 <<< 2);
  wire signed [27:0] r4 = p4 + 28'sd8;
  wire signed [21:0] t4 = r4 >>> 4;
  wire signed [29:0] p5; // 1317 / 2^13
  wire signed [29:0] e5 = x5;
  assign p5 = (e5 <<< 0) + (e5 <<< 2) + (e5 <<< 5) + (e5 <<< 8) + (e5 <<< 10);
  wire signed [30:0] r5 = p5 + 31'sd64;
  wire signed [21:0] t5 = r5 >>> 7;
  wire signed [27:0] p6; // 303 / 2^11
  wire signed [27:0] e6 = x6;
  assign p6 = (e6 <<< 6) + (e6 <<< 8) - (e6 <<< 0) - (e6 <<< 4);
  wire signed [28:0] r6 = p6 + 29'sd16;
  wire signed [21:0] t6 = r6 >>> 5;
  wire signed [30:0] p7; // 6321 / 2^13
  wire signed [30:0] e7 = y0;
  assign p7 = (e7 <<< 0) + (e7 <<< 8) + (e7 <<< 13) - (e7 <<< 4) - (e7 <<< 6) - (e7 <<< 11);
  wire signed [31:0] r7 = p7 + 32'sd64;
  wire signed [21:0] t7 = r7 >>> 7;
  wire signed [29:0] p8; // -3589 / 2^12
  wire signed [29:0] e8 = y1;
  assign p8 = (e8 <<< 9) - (e8 <<< 0) - (e8 <<< 2) - (e8 <<< 12);
  wire signed [30:0] r8 = p8 + 31'sd32;
  wire signed [21:0] t8 = r8 >>> 6;
  wire signed [29:0] p9; // 1359 / 2^12
  wire signed [29:0] e9 = y2;
  assign p9 = (e9 <<< 4) + (e9 <<< 6) + (e9 <<< 8) + (e9 <<< 10) - (e9 <<< 0);
  wire signed [30:0] r9 = p9 + 31'sd32;
  wire signed [21:0] t9 = r9 >>> 6;
  wire signed [29:0] p10; // -1761 / 2^12
  wire signed [29:0] e10 = y3;
  assign p10 = (e10 <<< 5) + (e10 <<< 8) - (e10 <<< 0) - (e10 <<< 11);
  wire signed [30:0] r10 = p10 + 31'sd32;
  wire signed [21:0] t10 = r10 >>> 6;
  wire signed [30:0] p11; // 1501 / 2^13
  wire signed [30:0] e11 = y4;
  assign p11 = (e11 <<< 0) + (e11 <<< 11) - (e11 <<< 2) - (e11 <<< 5) - (e11 <<< 9);
  wire signed [31:0] r11 = p11 + 32'sd64;
  wire signed [21:0] t11 = r11 >>> 7;
  wire signed [30:0] p12; // -229 / 2^13
  wire signed [30:0] e12 = y5;
  assign p12 = (e12 <<< 5) - (e12 <<< 0) - (e12 <<< 2) - (e12 <<< 8);
  wire signed [31:0] r12 = p12 + 32'sd64;
  wire signed [21:0] t12 = r12 >>> 7;
  wire signed [21:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12;
  wire signed [21:0] sr = s + 22'sd32;
  wire signed [15:0] yn = sr >>> 6;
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
