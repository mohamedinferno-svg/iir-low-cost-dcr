// x : 13 bits dont 5 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [13:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  reg signed [13:0] y2;
  reg signed [13:0] y3;
  reg signed [13:0] y4;
  wire signed [21:0] p0; // 13 / 2^7
  wire signed [21:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 4) - (e0 <<< 2);
  wire signed [22:0] r0 = p0 + 23'sd2;
  wire signed [18:0] t0 = r0 >>> 2;
  wire signed [23:0] p1; // 223 / 2^9
  wire signed [23:0] e1 = x1;
  assign p1 = (e1 <<< 8) - (e1 <<< 0) - (e1 <<< 5);
  wire signed [24:0] r1 = p1 + 25'sd8;
  wire signed [18:0] t1 = r1 >>> 4;
  wire signed [21:0] p2; // 73 / 2^7
  wire signed [21:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 3) + (e2 <<< 6);
  wire signed [22:0] r2 = p2 + 23'sd2;
  wire signed [18:0] t2 = r2 >>> 2;
  wire signed [20:0] p3; // 9 / 2^6
  wire signed [20:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 3);
  wire signed [21:0] r3 = p3 + 22'sd1;
  wire signed [18:0] t3 = r3 >>> 1;
  wire signed [22:0] p4; // -63 / 2^8
  wire signed [22:0] e4 = x4;
  assign p4 = (e4 <<< 0) - (e4 <<< 6);
  wire signed [23:0] r4 = p4 + 24'sd4;
  wire signed [18:0] t4 = r4 >>> 3;
  wire signed [22:0] p5; // -37 / 2^8
  wire signed [22:0] e5 = x5;
  assign p5 = - (e5 <<< 0) - (e5 <<< 2) - (e5 <<< 5);
  wire signed [23:0] r5 = p5 + 24'sd4;
  wire signed [18:0] t5 = r5 >>> 3;
  wire signed [22:0] p6; // -3 / 2^7
  wire signed [22:0] e6 = y0;
  assign p6 = (e6 <<< 0) - (e6 <<< 2);
  wire signed [23:0] r6 = p6 + 24'sd2;
  wire signed [18:0] t6 = r6 >>> 2;
  wire signed [24:0] p7; // -85 / 2^9
  wire signed [24:0] e7 = y1;
  assign p7 = - (e7 <<< 0) - (e7 <<< 2) - (e7 <<< 4) - (e7 <<< 6);
  wire signed [25:0] r7 = p7 + 26'sd8;
  wire signed [18:0] t7 = r7 >>> 4;
  wire signed [25:0] p8; // 213 / 2^10
  wire signed [25:0] e8 = y2;
  assign p8 = (e8 <<< 0) + (e8 <<< 2) + (e8 <<< 4) + (e8 <<< 8) - (e8 <<< 6);
  wire signed [26:0] r8 = p8 + 27'sd16;
  wire signed [18:0] t8 = r8 >>> 5;
  wire signed [20:0] p9; // 5 / 2^5
  wire signed [20:0] e9 = y3;
  assign p9 = (e9 <<< 0) + (e9 <<< 2);
  wire signed [18:0] e_9 = p9;
  wire signed [18:0] t9 = e_9 <<< 0;
  wire signed [20:0] p10; // -1 / 2^5
  wire signed [20:0] e10 = y4;
  assign p10 = - (e10 <<< 0);
  wire signed [18:0] e_10 = p10;
  wire signed [18:0] t10 = e_10 <<< 0;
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
