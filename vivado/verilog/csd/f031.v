// x : 15 bits dont 7 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] x,
  output signed [14:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [14:0] x2;
  reg signed [14:0] x3;
  reg signed [14:0] x4;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  wire signed [26:0] p0; // 111 / 2^10
  wire signed [26:0] e0 = x0;
  assign p0 = (e0 <<< 7) - (e0 <<< 0) - (e0 <<< 4);
  wire signed [27:0] r0 = p0 + 28'sd32;
  wire signed [19:0] t0 = r0 >>> 6;
  wire signed [28:0] p1; // 1845 / 2^12
  wire signed [28:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 2) + (e1 <<< 6) + (e1 <<< 11) - (e1 <<< 4) - (e1 <<< 8);
  wire signed [29:0] r1 = p1 + 30'sd128;
  wire signed [19:0] t1 = r1 >>> 8;
  wire signed [24:0] p2; // 173 / 2^8
  wire signed [24:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 8) - (e2 <<< 2) - (e2 <<< 4) - (e2 <<< 6);
  wire signed [25:0] r2 = p2 + 26'sd8;
  wire signed [19:0] t2 = r2 >>> 4;
  wire signed [28:0] p3; // 1663 / 2^12
  wire signed [28:0] e3 = x3;
  assign p3 = (e3 <<< 7) + (e3 <<< 11) - (e3 <<< 0) - (e3 <<< 9);
  wire signed [29:0] r3 = p3 + 30'sd128;
  wire signed [19:0] t3 = r3 >>> 8;
  wire signed [27:0] p4; // 93 / 2^11
  wire signed [27:0] e4 = x4;
  assign p4 = (e4 <<< 0) + (e4 <<< 7) - (e4 <<< 2) - (e4 <<< 5);
  wire signed [28:0] r4 = p4 + 29'sd64;
  wire signed [19:0] t4 = r4 >>> 7;
  wire signed [28:0] p5; // -585 / 2^12
  wire signed [28:0] e5 = y0;
  assign p5 = - (e5 <<< 0) - (e5 <<< 3) - (e5 <<< 6) - (e5 <<< 9);
  wire signed [29:0] r5 = p5 + 30'sd64;
  wire signed [19:0] t5 = r5 >>> 7;
  wire signed [27:0] p6; // -1229 / 2^11
  wire signed [27:0] e6 = y1;
  assign p6 = (e6 <<< 2) + (e6 <<< 6) - (e6 <<< 0) - (e6 <<< 4) - (e6 <<< 8) - (e6 <<< 10);
  wire signed [28:0] r6 = p6 + 29'sd32;
  wire signed [19:0] t6 = r6 >>> 6;
  wire signed [27:0] p7; // 229 / 2^11
  wire signed [27:0] e7 = y2;
  assign p7 = (e7 <<< 0) + (e7 <<< 2) + (e7 <<< 8) - (e7 <<< 5);
  wire signed [28:0] r7 = p7 + 29'sd32;
  wire signed [19:0] t7 = r7 >>> 6;
  wire signed [27:0] p8; // -147 / 2^11
  wire signed [27:0] e8 = y3;
  assign p8 = (e8 <<< 0) - (e8 <<< 2) - (e8 <<< 4) - (e8 <<< 7);
  wire signed [28:0] r8 = p8 + 29'sd32;
  wire signed [19:0] t8 = r8 >>> 6;
  wire signed [19:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8;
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
