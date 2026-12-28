// x : 15 bits dont 7 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 12 bits de fraction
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
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  reg signed [15:0] y4;
  wire signed [28:0] p0; // 445 / 2^12
  wire signed [28:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 9) - (e0 <<< 2) - (e0 <<< 6);
  wire signed [29:0] r0 = p0 + 30'sd64;
  wire signed [20:0] t0 = r0 >>> 7;
  wire signed [26:0] p1; // 473 / 2^10
  wire signed [26:0] e1 = x1;
  assign p1 = (e1 <<< 0) + (e1 <<< 9) - (e1 <<< 3) - (e1 <<< 5);
  wire signed [27:0] r1 = p1 + 28'sd16;
  wire signed [20:0] t1 = r1 >>> 5;
  wire signed [28:0] p2; // 2811 / 2^12
  wire signed [28:0] e2 = x2;
  assign p2 = (e2 <<< 12) - (e2 <<< 0) - (e2 <<< 2) - (e2 <<< 8) - (e2 <<< 10);
  wire signed [29:0] r2 = p2 + 30'sd64;
  wire signed [20:0] t2 = r2 >>> 7;
  wire signed [25:0] p3; // 161 / 2^9
  wire signed [25:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 5) + (e3 <<< 7);
  wire signed [26:0] r3 = p3 + 27'sd8;
  wire signed [20:0] t3 = r3 >>> 4;
  wire signed [27:0] p4; // -325 / 2^11
  wire signed [27:0] e4 = x4;
  assign p4 = - (e4 <<< 0) - (e4 <<< 2) - (e4 <<< 6) - (e4 <<< 8);
  wire signed [28:0] r4 = p4 + 29'sd32;
  wire signed [20:0] t4 = r4 >>> 6;
  wire signed [28:0] p5; // -641 / 2^12
  wire signed [28:0] e5 = x5;
  assign p5 = - (e5 <<< 0) - (e5 <<< 7) - (e5 <<< 9);
  wire signed [29:0] r5 = p5 + 30'sd64;
  wire signed [20:0] t5 = r5 >>> 7;
  wire signed [29:0] p6; // -1003 / 2^12
  wire signed [29:0] e6 = y0;
  assign p6 = (e6 <<< 0) + (e6 <<< 2) + (e6 <<< 4) - (e6 <<< 10);
  wire signed [30:0] r6 = p6 + 31'sd64;
  wire signed [20:0] t6 = r6 >>> 7;
  wire signed [25:0] p7; // -71 / 2^8
  wire signed [25:0] e7 = y1;
  assign p7 = (e7 <<< 0) - (e7 <<< 3) - (e7 <<< 6);
  wire signed [26:0] r7 = p7 + 27'sd4;
  wire signed [20:0] t7 = r7 >>> 3;
  wire signed [29:0] p8; // 669 / 2^12
  wire signed [29:0] e8 = y2;
  assign p8 = (e8 <<< 0) + (e8 <<< 5) + (e8 <<< 7) + (e8 <<< 9) - (e8 <<< 2);
  wire signed [30:0] r8 = p8 + 31'sd64;
  wire signed [20:0] t8 = r8 >>> 7;
  wire signed [29:0] p9; // 401 / 2^12
  wire signed [29:0] e9 = y3;
  assign p9 = (e9 <<< 0) + (e9 <<< 4) + (e9 <<< 9) - (e9 <<< 7);
  wire signed [30:0] r9 = p9 + 31'sd64;
  wire signed [20:0] t9 = r9 >>> 7;
  wire signed [29:0] p10; // -5 / 2^12
  wire signed [29:0] e10 = y4;
  assign p10 = - (e10 <<< 0) - (e10 <<< 2);
  wire signed [30:0] r10 = p10 + 31'sd64;
  wire signed [20:0] t10 = r10 >>> 7;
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
