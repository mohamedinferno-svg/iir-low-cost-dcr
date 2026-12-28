// x : 14 bits dont 6 de fraction ; y : 16 bits dont 6 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [15:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  wire signed [28:0] p0; // 4097 / 2^12
  wire signed [28:0] e0 = x0;
  assign p0 = (e0 <<< 0) + (e0 <<< 12);
  wire signed [29:0] r0 = p0 + 30'sd128;
  wire signed [19:0] t0 = r0 >>> 8;
  wire signed [28:0] p1; // -7381 / 2^13
  wire signed [28:0] e1 = x1;
  assign p1 = (e1 <<< 6) + (e1 <<< 10) - (e1 <<< 0) - (e1 <<< 2) - (e1 <<< 4) - (e1 <<< 8) - (e1 <<< 13);
  wire signed [29:0] r1 = p1 + 30'sd256;
  wire signed [19:0] t1 = r1 >>> 9;
  wire signed [28:0] p2; // 6639 / 2^13
  wire signed [28:0] e2 = x2;
  assign p2 = (e2 <<< 9) + (e2 <<< 13) - (e2 <<< 0) - (e2 <<< 4) - (e2 <<< 11);
  wire signed [29:0] r2 = p2 + 30'sd256;
  wire signed [19:0] t2 = r2 >>> 9;
  wire signed [28:0] p3; // -5979 / 2^13
  wire signed [28:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 2) + (e3 <<< 5) + (e3 <<< 7) + (e3 <<< 11) - (e3 <<< 13);
  wire signed [29:0] r3 = p3 + 30'sd256;
  wire signed [19:0] t3 = r3 >>> 9;
  wire signed [24:0] p4; // -5 / 2^7
  wire signed [24:0] e4 = y0;
  assign p4 = - (e4 <<< 0) - (e4 <<< 2);
  wire signed [25:0] r4 = p4 + 26'sd4;
  wire signed [19:0] t4 = r4 >>> 3;
  wire signed [28:0] p5; // -567 / 2^11
  wire signed [28:0] e5 = y1;
  assign p5 = (e5 <<< 0) + (e5 <<< 3) - (e5 <<< 6) - (e5 <<< 9);
  wire signed [29:0] r5 = p5 + 30'sd64;
  wire signed [19:0] t5 = r5 >>> 7;
  wire signed [30:0] p6; // 1727 / 2^13
  wire signed [30:0] e6 = y2;
  assign p6 = (e6 <<< 11) - (e6 <<< 0) - (e6 <<< 6) - (e6 <<< 8);
  wire signed [31:0] r6 = p6 + 32'sd256;
  wire signed [19:0] t6 = r6 >>> 9;
  wire signed [30:0] p7; // -1145 / 2^13
  wire signed [30:0] e7 = y3;
  assign p7 = (e7 <<< 3) - (e7 <<< 0) - (e7 <<< 7) - (e7 <<< 10);
  wire signed [31:0] r7 = p7 + 32'sd256;
  wire signed [19:0] t7 = r7 >>> 9;
  wire signed [19:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7;
  wire signed [19:0] sr = s + 20'sd8;
  wire signed [15:0] yn = sr >>> 4;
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
