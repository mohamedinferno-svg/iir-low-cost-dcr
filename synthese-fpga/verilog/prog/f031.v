// x : 15 bits dont 7 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [10:0] c0, // 111 / 2^10
  input signed [12:0] c1, // 1845 / 2^12
  input signed [8:0] c2, // 173 / 2^8
  input signed [12:0] c3, // 1663 / 2^12
  input signed [11:0] c4, // 93 / 2^11
  input signed [12:0] c5, // -585 / 2^12
  input signed [11:0] c6, // -1229 / 2^11
  input signed [11:0] c7, // 229 / 2^11
  input signed [11:0] c8, // -147 / 2^11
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
  assign p0 = x0 * c0;
  wire signed [27:0] r0 = p0 + 28'sd32;
  wire signed [19:0] t0 = r0 >>> 6;
  wire signed [28:0] p1; // 1845 / 2^12
  assign p1 = x1 * c1;
  wire signed [29:0] r1 = p1 + 30'sd128;
  wire signed [19:0] t1 = r1 >>> 8;
  wire signed [24:0] p2; // 173 / 2^8
  assign p2 = x2 * c2;
  wire signed [25:0] r2 = p2 + 26'sd8;
  wire signed [19:0] t2 = r2 >>> 4;
  wire signed [28:0] p3; // 1663 / 2^12
  assign p3 = x3 * c3;
  wire signed [29:0] r3 = p3 + 30'sd128;
  wire signed [19:0] t3 = r3 >>> 8;
  wire signed [27:0] p4; // 93 / 2^11
  assign p4 = x4 * c4;
  wire signed [28:0] r4 = p4 + 29'sd64;
  wire signed [19:0] t4 = r4 >>> 7;
  wire signed [28:0] p5; // -585 / 2^12
  assign p5 = y0 * c5;
  wire signed [29:0] r5 = p5 + 30'sd64;
  wire signed [19:0] t5 = r5 >>> 7;
  wire signed [27:0] p6; // -1229 / 2^11
  assign p6 = y1 * c6;
  wire signed [28:0] r6 = p6 + 29'sd32;
  wire signed [19:0] t6 = r6 >>> 6;
  wire signed [27:0] p7; // 229 / 2^11
  assign p7 = y2 * c7;
  wire signed [28:0] r7 = p7 + 29'sd32;
  wire signed [19:0] t7 = r7 >>> 6;
  wire signed [27:0] p8; // -147 / 2^11
  assign p8 = y3 * c8;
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
