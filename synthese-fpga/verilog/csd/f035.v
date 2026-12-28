// x : 14 bits dont 6 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 12 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [15:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  wire signed [27:0] p0; // 443 / 2^12
  wire signed [27:0] e0 = x0;
  assign p0 = (e0 <<< 9) - (e0 <<< 0) - (e0 <<< 2) - (e0 <<< 6);
  wire signed [28:0] r0 = p0 + 29'sd32;
  wire signed [20:0] t0 = r0 >>> 6;
  wire signed [21:0] p1; // 23 / 2^6
  wire signed [21:0] e1 = x1;
  assign p1 = (e1 <<< 5) - (e1 <<< 0) - (e1 <<< 3);
  wire signed [20:0] e_1 = p1;
  wire signed [20:0] t1 = e_1 <<< 0;
  wire signed [27:0] p2; // 1141 / 2^12
  wire signed [27:0] e2 = x2;
  assign p2 = (e2 <<< 0) + (e2 <<< 2) + (e2 <<< 7) + (e2 <<< 10) - (e2 <<< 4);
  wire signed [28:0] r2 = p2 + 29'sd32;
  wire signed [20:0] t2 = r2 >>> 6;
  wire signed [27:0] p3; // -819 / 2^12
  wire signed [27:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 4) + (e3 <<< 8) - (e3 <<< 2) - (e3 <<< 6) - (e3 <<< 10);
  wire signed [28:0] r3 = p3 + 29'sd32;
  wire signed [20:0] t3 = r3 >>> 6;
  wire signed [27:0] p4; // -1361 / 2^12
  wire signed [27:0] e4 = x4;
  assign p4 = - (e4 <<< 0) - (e4 <<< 4) - (e4 <<< 6) - (e4 <<< 8) - (e4 <<< 10);
  wire signed [28:0] r4 = p4 + 29'sd32;
  wire signed [20:0] t4 = r4 >>> 6;
  wire signed [29:0] p5; // 2885 / 2^12
  wire signed [29:0] e5 = y0;
  assign p5 = (e5 <<< 0) + (e5 <<< 2) + (e5 <<< 6) + (e5 <<< 12) - (e5 <<< 8) - (e5 <<< 10);
  wire signed [30:0] r5 = p5 + 31'sd64;
  wire signed [20:0] t5 = r5 >>> 7;
  wire signed [27:0] p6; // -365 / 2^10
  wire signed [27:0] e6 = y1;
  assign p6 = (e6 <<< 2) + (e6 <<< 4) + (e6 <<< 7) - (e6 <<< 0) - (e6 <<< 9);
  wire signed [28:0] r6 = p6 + 29'sd16;
  wire signed [20:0] t6 = r6 >>> 5;
  wire signed [29:0] p7; // 2083 / 2^12
  wire signed [29:0] e7 = y2;
  assign p7 = (e7 <<< 2) + (e7 <<< 5) + (e7 <<< 11) - (e7 <<< 0);
  wire signed [30:0] r7 = p7 + 31'sd64;
  wire signed [20:0] t7 = r7 >>> 7;
  wire signed [28:0] p8; // -153 / 2^11
  wire signed [28:0] e8 = y3;
  assign p8 = (e8 <<< 3) - (e8 <<< 0) - (e8 <<< 5) - (e8 <<< 7);
  wire signed [29:0] r8 = p8 + 30'sd32;
  wire signed [20:0] t8 = r8 >>> 6;
  wire signed [20:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8;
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
