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
  assign p0 = x0 * 15'sd4097;
  wire signed [29:0] r0 = p0 + 30'sd128;
  wire signed [19:0] t0 = r0 >>> 8;
  wire signed [28:0] p1; // -7381 / 2^13
  assign p1 = x1 * -15'sd7381;
  wire signed [29:0] r1 = p1 + 30'sd256;
  wire signed [19:0] t1 = r1 >>> 9;
  wire signed [28:0] p2; // 6639 / 2^13
  assign p2 = x2 * 15'sd6639;
  wire signed [29:0] r2 = p2 + 30'sd256;
  wire signed [19:0] t2 = r2 >>> 9;
  wire signed [28:0] p3; // -5979 / 2^13
  assign p3 = x3 * -15'sd5979;
  wire signed [29:0] r3 = p3 + 30'sd256;
  wire signed [19:0] t3 = r3 >>> 9;
  wire signed [24:0] p4; // -5 / 2^7
  assign p4 = y0 * -9'sd5;
  wire signed [25:0] r4 = p4 + 26'sd4;
  wire signed [19:0] t4 = r4 >>> 3;
  wire signed [28:0] p5; // -567 / 2^11
  assign p5 = y1 * -13'sd567;
  wire signed [29:0] r5 = p5 + 30'sd64;
  wire signed [19:0] t5 = r5 >>> 7;
  wire signed [30:0] p6; // 1727 / 2^13
  assign p6 = y2 * 15'sd1727;
  wire signed [31:0] r6 = p6 + 32'sd256;
  wire signed [19:0] t6 = r6 >>> 9;
  wire signed [30:0] p7; // -1145 / 2^13
  assign p7 = y3 * -15'sd1145;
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
