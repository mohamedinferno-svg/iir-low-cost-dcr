// x : 13 bits dont 5 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [14:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  reg signed [14:0] y4;
  wire signed [24:0] p0; // 11 / 2^10
  wire signed [24:0] e0 = x0;
  assign p0 = (e0 <<< 4) - (e0 <<< 0) - (e0 <<< 2);
  wire signed [25:0] r0 = p0 + 26'sd8;
  wire signed [19:0] t0 = r0 >>> 4;
  wire signed [23:0] p1; // 31 / 2^9
  wire signed [23:0] e1 = x1;
  assign p1 = (e1 <<< 5) - (e1 <<< 0);
  wire signed [24:0] r1 = p1 + 25'sd4;
  wire signed [19:0] t1 = r1 >>> 3;
  wire signed [21:0] p2; // 19 / 2^7
  wire signed [21:0] e2 = x2;
  assign p2 = (e2 <<< 2) + (e2 <<< 4) - (e2 <<< 0);
  wire signed [22:0] r2 = p2 + 23'sd1;
  wire signed [19:0] t2 = r2 >>> 1;
  wire signed [23:0] p3; // 97 / 2^9
  wire signed [23:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 7) - (e3 <<< 5);
  wire signed [24:0] r3 = p3 + 25'sd4;
  wire signed [19:0] t3 = r3 >>> 3;
  wire signed [24:0] p4; // 131 / 2^10
  wire signed [24:0] e4 = x4;
  assign p4 = (e4 <<< 2) + (e4 <<< 7) - (e4 <<< 0);
  wire signed [25:0] r4 = p4 + 26'sd8;
  wire signed [19:0] t4 = r4 >>> 4;
  wire signed [23:0] p5; // 21 / 2^9
  wire signed [23:0] e5 = x5;
  assign p5 = (e5 <<< 0) + (e5 <<< 2) + (e5 <<< 4);
  wire signed [24:0] r5 = p5 + 25'sd4;
  wire signed [19:0] t5 = r5 >>> 3;
  wire signed [27:0] p6; // 1315 / 2^10
  wire signed [27:0] e6 = y0;
  assign p6 = (e6 <<< 2) + (e6 <<< 5) + (e6 <<< 8) + (e6 <<< 10) - (e6 <<< 0);
  wire signed [28:0] r6 = p6 + 29'sd16;
  wire signed [19:0] t6 = r6 >>> 5;
  wire signed [27:0] p7; // -1407 / 2^10
  wire signed [27:0] e7 = y1;
  assign p7 = (e7 <<< 0) + (e7 <<< 7) + (e7 <<< 9) - (e7 <<< 11);
  wire signed [28:0] r7 = p7 + 29'sd16;
  wire signed [19:0] t7 = r7 >>> 5;
  wire signed [25:0] p8; // 375 / 2^9
  wire signed [25:0] e8 = y2;
  assign p8 = (e8 <<< 9) - (e8 <<< 0) - (e8 <<< 3) - (e8 <<< 7);
  wire signed [26:0] r8 = p8 + 27'sd8;
  wire signed [19:0] t8 = r8 >>> 4;
  wire signed [26:0] p9; // -267 / 2^10
  wire signed [26:0] e9 = y3;
  assign p9 = (e9 <<< 0) + (e9 <<< 2) - (e9 <<< 4) - (e9 <<< 8);
  wire signed [27:0] r9 = p9 + 28'sd16;
  wire signed [19:0] t9 = r9 >>> 5;
  wire signed [25:0] p10; // 21 / 2^9
  wire signed [25:0] e10 = y4;
  assign p10 = (e10 <<< 0) + (e10 <<< 2) + (e10 <<< 4);
  wire signed [26:0] r10 = p10 + 27'sd8;
  wire signed [19:0] t10 = r10 >>> 4;
  wire signed [19:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10;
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
