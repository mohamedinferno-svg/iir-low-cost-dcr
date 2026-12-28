// x : 15 bits dont 7 de fraction ; y : 17 bits dont 8 de fraction ; accumulateur : 14 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] x,
  output signed [16:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [14:0] x2;
  reg signed [14:0] x3;
  reg signed [14:0] x4;
  reg signed [14:0] x5;
  reg signed [14:0] x6;
  reg signed [16:0] y0;
  reg signed [16:0] y1;
  reg signed [16:0] y2;
  reg signed [16:0] y3;
  reg signed [16:0] y4;
  reg signed [16:0] y5;
  wire signed [23:0] p0; // 5 / 2^7
  assign p0 = x0 * 9'sd5;
  wire signed [22:0] e_0 = p0;
  wire signed [22:0] t0 = e_0 <<< 0;
  wire signed [23:0] p1; // 3 / 2^7
  assign p1 = x1 * 9'sd3;
  wire signed [22:0] e_1 = p1;
  wire signed [22:0] t1 = e_1 <<< 0;
  wire signed [20:0] p2; // 1 / 2^4
  assign p2 = x2 * 6'sd1;
  wire signed [22:0] e_2 = p2;
  wire signed [22:0] t2 = e_2 <<< 3;
  wire signed [20:0] p3; // 1 / 2^4
  assign p3 = x3 * 6'sd1;
  wire signed [22:0] e_3 = p3;
  wire signed [22:0] t3 = e_3 <<< 3;
  wire signed [22:0] p4; // 3 / 2^6
  assign p4 = x4 * 8'sd3;
  wire signed [22:0] e_4 = p4;
  wire signed [22:0] t4 = e_4 <<< 1;
  wire signed [23:0] p5; // 5 / 2^7
  assign p5 = x5 * 9'sd5;
  wire signed [22:0] e_5 = p5;
  wire signed [22:0] t5 = e_5 <<< 0;
  wire signed [23:0] p6; // 3 / 2^7
  assign p6 = x6 * 9'sd3;
  wire signed [22:0] e_6 = p6;
  wire signed [22:0] t6 = e_6 <<< 0;
  wire signed [25:0] p7; // 81 / 2^5
  assign p7 = y0 * 9'sd81;
  wire signed [22:0] e_7 = p7;
  wire signed [22:0] t7 = e_7 <<< 1;
  wire signed [26:0] p8; // -243 / 2^6
  assign p8 = y1 * -10'sd243;
  wire signed [22:0] e_8 = p8;
  wire signed [22:0] t8 = e_8 <<< 0;
  wire signed [27:0] p9; // 435 / 2^7
  assign p9 = y2 * 11'sd435;
  wire signed [28:0] r9 = p9 + 29'sd1;
  wire signed [22:0] t9 = r9 >>> 1;
  wire signed [27:0] p10; // -257 / 2^7
  assign p10 = y3 * -11'sd257;
  wire signed [28:0] r10 = p10 + 29'sd1;
  wire signed [22:0] t10 = r10 >>> 1;
  wire signed [24:0] p11; // 45 / 2^6
  assign p11 = y4 * 8'sd45;
  wire signed [22:0] e_11 = p11;
  wire signed [22:0] t11 = e_11 <<< 0;
  wire signed [25:0] p12; // -15 / 2^7
  assign p12 = y5 * -9'sd15;
  wire signed [26:0] r12 = p12 + 27'sd1;
  wire signed [22:0] t12 = r12 >>> 1;
  wire signed [22:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12;
  wire signed [22:0] sr = s + 23'sd32;
  wire signed [16:0] yn = sr >>> 6;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      x3 <= 0;
      x4 <= 0;
      x5 <= 0;
      x6 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
      y4 <= 0;
      y5 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      x5 <= x4;
      x6 <= x5;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
      y4 <= y3;
      y5 <= y4;
    end
endmodule
