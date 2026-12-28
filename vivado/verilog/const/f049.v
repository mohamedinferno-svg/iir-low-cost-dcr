// x : 14 bits dont 6 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [13:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [13:0] x5;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  reg signed [13:0] y2;
  reg signed [13:0] y3;
  reg signed [13:0] y4;
  wire signed [20:0] p0; // 3 / 2^5
  assign p0 = x0 * 7'sd3;
  wire signed [21:0] r0 = p0 + 22'sd1;
  wire signed [18:0] t0 = r0 >>> 1;
  wire signed [20:0] p1; // 17 / 2^5
  assign p1 = x1 * 7'sd17;
  wire signed [21:0] r1 = p1 + 22'sd1;
  wire signed [18:0] t1 = r1 >>> 1;
  wire signed [21:0] p2; // 35 / 2^5
  assign p2 = x2 * 8'sd35;
  wire signed [22:0] r2 = p2 + 23'sd1;
  wire signed [18:0] t2 = r2 >>> 1;
  wire signed [21:0] p3; // 35 / 2^5
  assign p3 = x3 * 8'sd35;
  wire signed [22:0] r3 = p3 + 23'sd1;
  wire signed [18:0] t3 = r3 >>> 1;
  wire signed [20:0] p4; // 17 / 2^5
  assign p4 = x4 * 7'sd17;
  wire signed [21:0] r4 = p4 + 22'sd1;
  wire signed [18:0] t4 = r4 >>> 1;
  wire signed [20:0] p5; // 3 / 2^5
  assign p5 = x5 * 7'sd3;
  wire signed [21:0] r5 = p5 + 22'sd1;
  wire signed [18:0] t5 = r5 >>> 1;
  wire signed [16:0] p6; // -1 / 2^0
  assign p6 = y0 * -3'sd1;
  wire signed [18:0] e_6 = p6;
  wire signed [18:0] t6 = e_6 <<< 5;
  wire signed [20:0] p7; // -31 / 2^5
  assign p7 = y1 * -7'sd31;
  wire signed [18:0] e_7 = p7;
  wire signed [18:0] t7 = e_7 <<< 0;
  wire signed [18:0] p8; // -3 / 2^3
  assign p8 = y2 * -5'sd3;
  wire signed [18:0] e_8 = p8;
  wire signed [18:0] t8 = e_8 <<< 2;
  wire signed [18:0] p9; // -1 / 2^3
  assign p9 = y3 * -5'sd1;
  wire signed [18:0] e_9 = p9;
  wire signed [18:0] t9 = e_9 <<< 2;
  wire signed [18:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9;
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
