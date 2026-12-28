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
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  reg signed [13:0] y2;
  reg signed [13:0] y3;
  wire signed [20:0] p0; // 7 / 2^6
  wire signed [20:0] e0 = x0;
  assign p0 = (e0 <<< 3) - (e0 <<< 0);
  wire signed [21:0] r0 = p0 + 22'sd1;
  wire signed [18:0] t0 = r0 >>> 1;
  wire signed [22:0] p1; // 127 / 2^8
  wire signed [22:0] e1 = x1;
  assign p1 = (e1 <<< 7) - (e1 <<< 0);
  wire signed [23:0] r1 = p1 + 24'sd4;
  wire signed [18:0] t1 = r1 >>> 3;
  wire signed [23:0] p2; // 445 / 2^9
  wire signed [23:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 9) - (e2 <<< 2) - (e2 <<< 6);
  wire signed [24:0] r2 = p2 + 25'sd8;
  wire signed [18:0] t2 = r2 >>> 4;
  wire signed [21:0] p3; // 89 / 2^7
  wire signed [21:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 7) - (e3 <<< 3) - (e3 <<< 5);
  wire signed [22:0] r3 = p3 + 23'sd2;
  wire signed [18:0] t3 = r3 >>> 2;
  wire signed [24:0] p4; // 223 / 2^10
  wire signed [24:0] e4 = x4;
  assign p4 = (e4 <<< 8) - (e4 <<< 0) - (e4 <<< 5);
  wire signed [25:0] r4 = p4 + 26'sd16;
  wire signed [18:0] t4 = r4 >>> 5;
  wire signed [19:0] p5; // -9 / 2^4
  wire signed [19:0] e5 = y0;
  assign p5 = - (e5 <<< 0) - (e5 <<< 3);
  wire signed [18:0] e_5 = p5;
  wire signed [18:0] t5 = e_5 <<< 1;
  wire signed [19:0] p6; // -11 / 2^4
  wire signed [19:0] e6 = y1;
  assign p6 = (e6 <<< 0) + (e6 <<< 2) - (e6 <<< 4);
  wire signed [18:0] e_6 = p6;
  wire signed [18:0] t6 = e_6 <<< 1;
  wire signed [20:0] p7; // -3 / 2^5
  wire signed [20:0] e7 = y2;
  assign p7 = (e7 <<< 0) - (e7 <<< 2);
  wire signed [18:0] e_7 = p7;
  wire signed [18:0] t7 = e_7 <<< 0;
  wire signed [21:0] p8; // -3 / 2^6
  wire signed [21:0] e8 = y3;
  assign p8 = (e8 <<< 0) - (e8 <<< 2);
  wire signed [22:0] r8 = p8 + 23'sd1;
  wire signed [18:0] t8 = r8 >>> 1;
  wire signed [18:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8;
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
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
    end
endmodule
