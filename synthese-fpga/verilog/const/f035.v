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
  assign p0 = x0 * 14'sd443;
  wire signed [28:0] r0 = p0 + 29'sd32;
  wire signed [20:0] t0 = r0 >>> 6;
  wire signed [21:0] p1; // 23 / 2^6
  assign p1 = x1 * 8'sd23;
  wire signed [20:0] e_1 = p1;
  wire signed [20:0] t1 = e_1 <<< 0;
  wire signed [27:0] p2; // 1141 / 2^12
  assign p2 = x2 * 14'sd1141;
  wire signed [28:0] r2 = p2 + 29'sd32;
  wire signed [20:0] t2 = r2 >>> 6;
  wire signed [27:0] p3; // -819 / 2^12
  assign p3 = x3 * -14'sd819;
  wire signed [28:0] r3 = p3 + 29'sd32;
  wire signed [20:0] t3 = r3 >>> 6;
  wire signed [27:0] p4; // -1361 / 2^12
  assign p4 = x4 * -14'sd1361;
  wire signed [28:0] r4 = p4 + 29'sd32;
  wire signed [20:0] t4 = r4 >>> 6;
  wire signed [29:0] p5; // 2885 / 2^12
  assign p5 = y0 * 14'sd2885;
  wire signed [30:0] r5 = p5 + 31'sd64;
  wire signed [20:0] t5 = r5 >>> 7;
  wire signed [27:0] p6; // -365 / 2^10
  assign p6 = y1 * -12'sd365;
  wire signed [28:0] r6 = p6 + 29'sd16;
  wire signed [20:0] t6 = r6 >>> 5;
  wire signed [29:0] p7; // 2083 / 2^12
  assign p7 = y2 * 14'sd2083;
  wire signed [30:0] r7 = p7 + 31'sd64;
  wire signed [20:0] t7 = r7 >>> 7;
  wire signed [28:0] p8; // -153 / 2^11
  assign p8 = y3 * -13'sd153;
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
