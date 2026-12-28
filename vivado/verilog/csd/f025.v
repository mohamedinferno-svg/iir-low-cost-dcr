// x : 14 bits dont 6 de fraction ; y : 15 bits dont 5 de fraction ; accumulateur : 9 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [14:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  wire signed [16:0] p0; // 1 / 2^0
  wire signed [16:0] e0 = x0;
  assign p0 = (e0 <<< 0);
  wire signed [18:0] e_0 = p0;
  wire signed [18:0] t0 = e_0 <<< 3;
  wire signed [22:0] p1; // -115 / 2^7
  wire signed [22:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 4) - (e1 <<< 2) - (e1 <<< 7);
  wire signed [23:0] r1 = p1 + 24'sd8;
  wire signed [18:0] t1 = r1 >>> 4;
  wire signed [19:0] p2; // 13 / 2^4
  wire signed [19:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 4) - (e2 <<< 2);
  wire signed [20:0] r2 = p2 + 21'sd1;
  wire signed [18:0] t2 = r2 >>> 1;
  wire signed [22:0] p3; // -93 / 2^7
  wire signed [22:0] e3 = x3;
  assign p3 = (e3 <<< 2) + (e3 <<< 5) - (e3 <<< 0) - (e3 <<< 7);
  wire signed [23:0] r3 = p3 + 24'sd8;
  wire signed [18:0] t3 = r3 >>> 4;
  wire signed [24:0] p4; // -11 / 2^8
  wire signed [24:0] e4 = y0;
  assign p4 = (e4 <<< 0) + (e4 <<< 2) - (e4 <<< 4);
  wire signed [25:0] r4 = p4 + 26'sd8;
  wire signed [18:0] t4 = r4 >>> 4;
  wire signed [21:0] p5; // -9 / 2^5
  wire signed [21:0] e5 = y1;
  assign p5 = - (e5 <<< 0) - (e5 <<< 3);
  wire signed [22:0] r5 = p5 + 23'sd1;
  wire signed [18:0] t5 = r5 >>> 1;
  wire signed [24:0] p6; // 53 / 2^8
  wire signed [24:0] e6 = y2;
  assign p6 = (e6 <<< 0) + (e6 <<< 2) + (e6 <<< 6) - (e6 <<< 4);
  wire signed [25:0] r6 = p6 + 26'sd8;
  wire signed [18:0] t6 = r6 >>> 4;
  wire signed [22:0] p7; // -9 / 2^6
  wire signed [22:0] e7 = y3;
  assign p7 = - (e7 <<< 0) - (e7 <<< 3);
  wire signed [23:0] r7 = p7 + 24'sd2;
  wire signed [18:0] t7 = r7 >>> 2;
  wire signed [18:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7;
  wire signed [18:0] sr = s + 19'sd8;
  wire signed [14:0] yn = sr >>> 4;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      x3 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
    end
endmodule
