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
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  reg signed [13:0] y2;
  reg signed [13:0] y3;
  wire signed [27:0] p0; // 451 / 2^12
  assign p0 = x0 * 14'sd451;
  wire signed [28:0] r0 = p0 + 29'sd128;
  wire signed [18:0] t0 = r0 >>> 8;
  wire signed [23:0] p1; // 109 / 2^8
  assign p1 = x1 * 10'sd109;
  wire signed [24:0] r1 = p1 + 25'sd8;
  wire signed [18:0] t1 = r1 >>> 4;
  wire signed [19:0] p2; // 9 / 2^4
  assign p2 = x2 * 6'sd9;
  wire signed [18:0] e_2 = p2;
  wire signed [18:0] t2 = e_2 <<< 0;
  wire signed [22:0] p3; // 25 / 2^7
  assign p3 = x3 * 9'sd25;
  wire signed [23:0] r3 = p3 + 24'sd4;
  wire signed [18:0] t3 = r3 >>> 3;
  wire signed [18:0] p4; // -1 / 2^3
  assign p4 = x4 * -5'sd1;
  wire signed [18:0] e_4 = p4;
  wire signed [18:0] t4 = e_4 <<< 1;
  wire signed [19:0] p5; // 1 / 2^4
  assign p5 = y0 * 6'sd1;
  wire signed [18:0] e_5 = p5;
  wire signed [18:0] t5 = e_5 <<< 1;
  wire signed [24:0] p6; // -201 / 2^9
  assign p6 = y1 * -11'sd201;
  wire signed [25:0] r6 = p6 + 26'sd8;
  wire signed [18:0] t6 = r6 >>> 4;
  wire signed [27:0] p7; // 681 / 2^12
  assign p7 = y2 * 14'sd681;
  wire signed [28:0] r7 = p7 + 29'sd64;
  wire signed [18:0] t7 = r7 >>> 7;
  wire signed [18:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7;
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
