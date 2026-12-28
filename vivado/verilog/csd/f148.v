// x : 14 bits dont 6 de fraction ; y : 17 bits dont 8 de fraction ; accumulateur : 14 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [16:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [13:0] x5;
  reg signed [13:0] x6;
  reg signed [16:0] y0;
  reg signed [16:0] y1;
  reg signed [16:0] y2;
  reg signed [16:0] y3;
  reg signed [16:0] y4;
  reg signed [16:0] y5;
  wire signed [27:0] p0; // 151 / 2^12
  wire signed [27:0] e0 = x0;
  assign p0 = (e0 <<< 5) + (e0 <<< 7) - (e0 <<< 0) - (e0 <<< 3);
  wire signed [28:0] r0 = p0 + 29'sd8;
  wire signed [22:0] t0 = r0 >>> 4;
  wire signed [27:0] p1; // 89 / 2^12
  wire signed [27:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 7) - (e1 <<< 3) - (e1 <<< 5);
  wire signed [28:0] r1 = p1 + 29'sd8;
  wire signed [22:0] t1 = r1 >>> 4;
  wire signed [27:0] p2; // 293 / 2^12
  wire signed [27:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 2) + (e2 <<< 5) + (e2 <<< 8);
  wire signed [28:0] r2 = p2 + 29'sd8;
  wire signed [22:0] t2 = r2 >>> 4;
  wire signed [26:0] p3; // 105 / 2^11
  wire signed [26:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 3) + (e3 <<< 7) - (e3 <<< 5);
  wire signed [27:0] r3 = p3 + 28'sd4;
  wire signed [22:0] t3 = r3 >>> 3;
  wire signed [27:0] p4; // 241 / 2^12
  wire signed [27:0] e4 = x4;
  assign p4 = (e4 <<< 0) + (e4 <<< 8) - (e4 <<< 4);
  wire signed [28:0] r4 = p4 + 29'sd8;
  wire signed [22:0] t4 = r4 >>> 4;
  wire signed [25:0] p5; // 29 / 2^10
  wire signed [25:0] e5 = x5;
  assign p5 = (e5 <<< 0) + (e5 <<< 5) - (e5 <<< 2);
  wire signed [26:0] r5 = p5 + 27'sd2;
  wire signed [22:0] t5 = r5 >>> 2;
  wire signed [26:0] p6; // 47 / 2^11
  wire signed [26:0] e6 = x6;
  assign p6 = (e6 <<< 6) - (e6 <<< 0) - (e6 <<< 4);
  wire signed [27:0] r6 = p6 + 28'sd4;
  wire signed [22:0] t6 = r6 >>> 3;
  wire signed [32:0] p7; // 10365 / 2^12
  wire signed [32:0] e7 = y0;
  assign p7 = (e7 <<< 0) + (e7 <<< 7) + (e7 <<< 11) + (e7 <<< 13) - (e7 <<< 2);
  wire signed [33:0] r7 = p7 + 34'sd32;
  wire signed [22:0] t7 = r7 >>> 6;
  wire signed [32:0] p8; // -15541 / 2^12
  wire signed [32:0] e8 = y1;
  assign p8 = (e8 <<< 4) + (e8 <<< 6) + (e8 <<< 10) - (e8 <<< 0) - (e8 <<< 2) - (e8 <<< 8) - (e8 <<< 14);
  wire signed [33:0] r8 = p8 + 34'sd32;
  wire signed [22:0] t8 = r8 >>> 6;
  wire signed [31:0] p9; // 6961 / 2^11
  wire signed [31:0] e9 = y2;
  assign p9 = (e9 <<< 0) + (e9 <<< 6) + (e9 <<< 13) - (e9 <<< 4) - (e9 <<< 8) - (e9 <<< 10);
  wire signed [32:0] r9 = p9 + 33'sd16;
  wire signed [22:0] t9 = r9 >>> 5;
  wire signed [31:0] p10; // -4119 / 2^11
  wire signed [31:0] e10 = y3;
  assign p10 = (e10 <<< 0) + (e10 <<< 3) - (e10 <<< 5) - (e10 <<< 12);
  wire signed [32:0] r10 = p10 + 33'sd16;
  wire signed [22:0] t10 = r10 >>> 5;
  wire signed [29:0] p11; // 1439 / 2^11
  wire signed [29:0] e11 = y4;
  assign p11 = (e11 <<< 5) + (e11 <<< 11) - (e11 <<< 0) - (e11 <<< 7) - (e11 <<< 9);
  wire signed [30:0] r11 = p11 + 31'sd16;
  wire signed [22:0] t11 = r11 >>> 5;
  wire signed [30:0] p12; // -487 / 2^12
  wire signed [30:0] e12 = y5;
  assign p12 = (e12 <<< 0) + (e12 <<< 5) - (e12 <<< 3) - (e12 <<< 9);
  wire signed [31:0] r12 = p12 + 32'sd32;
  wire signed [22:0] t12 = r12 >>> 6;
  wire signed [22:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12;
  wire signed [22:0] sr = s + 23'sd32;
  wire signed [16:0] yn = sr >>> 6;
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
