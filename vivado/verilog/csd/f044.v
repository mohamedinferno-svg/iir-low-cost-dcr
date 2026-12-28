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
  wire signed [21:0] p0; // 7 / 2^6
  wire signed [21:0] e0 = x0;
  assign p0 = (e0 <<< 3) - (e0 <<< 0);
  wire signed [22:0] r0 = p0 + 23'sd2;
  wire signed [18:0] t0 = r0 >>> 2;
  wire signed [22:0] p1; // 69 / 2^7
  wire signed [22:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 2) + (e1 <<< 6);
  wire signed [23:0] r1 = p1 + 24'sd4;
  wire signed [18:0] t1 = r1 >>> 3;
  wire signed [23:0] p2; // 139 / 2^7
  wire signed [23:0] e2 = x2;
  assign p2 = (e2 <<< 4) + (e2 <<< 7) - (e2 <<< 0) - (e2 <<< 2);
  wire signed [24:0] r2 = p2 + 25'sd4;
  wire signed [18:0] t2 = r2 >>> 3;
  wire signed [23:0] p3; // 139 / 2^7
  wire signed [23:0] e3 = x3;
  assign p3 = (e3 <<< 4) + (e3 <<< 7) - (e3 <<< 0) - (e3 <<< 2);
  wire signed [24:0] r3 = p3 + 25'sd4;
  wire signed [18:0] t3 = r3 >>> 3;
  wire signed [21:0] p4; // 35 / 2^6
  wire signed [21:0] e4 = x4;
  assign p4 = (e4 <<< 2) + (e4 <<< 5) - (e4 <<< 0);
  wire signed [22:0] r4 = p4 + 23'sd2;
  wire signed [18:0] t4 = r4 >>> 2;
  wire signed [21:0] p5; // 7 / 2^6
  wire signed [21:0] e5 = x5;
  assign p5 = (e5 <<< 3) - (e5 <<< 0);
  wire signed [22:0] r5 = p5 + 23'sd2;
  wire signed [18:0] t5 = r5 >>> 2;
  wire signed [21:0] p6; // -63 / 2^6
  wire signed [21:0] e6 = y0;
  assign p6 = (e6 <<< 0) - (e6 <<< 6);
  wire signed [22:0] r6 = p6 + 23'sd1;
  wire signed [18:0] t6 = r6 >>> 1;
  wire signed [22:0] p7; // -125 / 2^7
  wire signed [22:0] e7 = y1;
  assign p7 = (e7 <<< 2) - (e7 <<< 0) - (e7 <<< 7);
  wire signed [23:0] r7 = p7 + 24'sd2;
  wire signed [18:0] t7 = r7 >>> 2;
  wire signed [22:0] p8; // -49 / 2^7
  wire signed [22:0] e8 = y2;
  assign p8 = (e8 <<< 4) - (e8 <<< 0) - (e8 <<< 6);
  wire signed [23:0] r8 = p8 + 24'sd2;
  wire signed [18:0] t8 = r8 >>> 2;
  wire signed [21:0] p9; // -7 / 2^6
  wire signed [21:0] e9 = y3;
  assign p9 = (e9 <<< 0) - (e9 <<< 3);
  wire signed [22:0] r9 = p9 + 23'sd1;
  wire signed [18:0] t9 = r9 >>> 1;
  wire signed [22:0] p10; // -1 / 2^7
  wire signed [22:0] e10 = y4;
  assign p10 = - (e10 <<< 0);
  wire signed [23:0] r10 = p10 + 24'sd2;
  wire signed [18:0] t10 = r10 >>> 2;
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
