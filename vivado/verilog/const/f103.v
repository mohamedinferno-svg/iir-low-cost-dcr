// x : 13 bits dont 5 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [14:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [12:0] x6;
  reg signed [12:0] x7;
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  reg signed [14:0] y4;
  reg signed [14:0] y5;
  reg signed [14:0] y6;
  wire signed [20:0] p0; // 1 / 2^6
  assign p0 = x0 * 8'sd1;
  wire signed [19:0] e_0 = p0;
  wire signed [19:0] t0 = e_0 <<< 0;
  wire signed [26:0] p1; // 175 / 2^12
  assign p1 = x1 * 14'sd175;
  wire signed [27:0] r1 = p1 + 28'sd32;
  wire signed [19:0] t1 = r1 >>> 6;
  wire signed [26:0] p2; // 673 / 2^12
  assign p2 = x2 * 14'sd673;
  wire signed [27:0] r2 = p2 + 28'sd32;
  wire signed [19:0] t2 = r2 >>> 6;
  wire signed [20:0] p3; // 23 / 2^6
  assign p3 = x3 * 8'sd23;
  wire signed [19:0] e_3 = p3;
  wire signed [19:0] t3 = e_3 <<< 0;
  wire signed [23:0] p4; // 241 / 2^9
  assign p4 = x4 * 11'sd241;
  wire signed [24:0] r4 = p4 + 25'sd4;
  wire signed [19:0] t4 = r4 >>> 3;
  wire signed [26:0] p5; // 1475 / 2^12
  assign p5 = x5 * 14'sd1475;
  wire signed [27:0] r5 = p5 + 28'sd32;
  wire signed [19:0] t5 = r5 >>> 6;
  wire signed [25:0] p6; // 175 / 2^11
  assign p6 = x6 * 13'sd175;
  wire signed [26:0] r6 = p6 + 27'sd16;
  wire signed [19:0] t6 = r6 >>> 5;
  wire signed [23:0] p7; // -31 / 2^9
  assign p7 = x7 * -11'sd31;
  wire signed [24:0] r7 = p7 + 25'sd4;
  wire signed [19:0] t7 = r7 >>> 3;
  wire signed [20:0] p8; // -1 / 2^4
  assign p8 = y0 * -6'sd1;
  wire signed [19:0] e_8 = p8;
  wire signed [19:0] t8 = e_8 <<< 1;
  wire signed [24:0] p9; // -31 / 2^8
  assign p9 = y1 * -10'sd31;
  wire signed [25:0] r9 = p9 + 26'sd4;
  wire signed [19:0] t9 = r9 >>> 3;
  wire signed [26:0] p10; // -375 / 2^10
  assign p10 = y2 * -12'sd375;
  wire signed [27:0] r10 = p10 + 28'sd16;
  wire signed [19:0] t10 = r10 >>> 5;
  wire signed [25:0] p11; // 39 / 2^9
  assign p11 = y3 * 11'sd39;
  wire signed [26:0] r11 = p11 + 27'sd8;
  wire signed [19:0] t11 = r11 >>> 4;
  wire signed [22:0] p12; // 5 / 2^6
  assign p12 = y4 * 8'sd5;
  wire signed [23:0] r12 = p12 + 24'sd1;
  wire signed [19:0] t12 = r12 >>> 1;
  wire signed [22:0] p13; // -3 / 2^6
  assign p13 = y5 * -8'sd3;
  wire signed [23:0] r13 = p13 + 24'sd1;
  wire signed [19:0] t13 = r13 >>> 1;
  wire signed [25:0] p14; // -15 / 2^9
  assign p14 = y6 * -11'sd15;
  wire signed [26:0] r14 = p14 + 27'sd8;
  wire signed [19:0] t14 = r14 >>> 4;
  wire signed [19:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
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
      x5 <= 0;
      x6 <= 0;
      x7 <= 0;
      y0 <= 0;
      y1 <= 0;
      y2 <= 0;
      y3 <= 0;
      y4 <= 0;
      y5 <= 0;
      y6 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      x3 <= x2;
      x4 <= x3;
      x5 <= x4;
      x6 <= x5;
      x7 <= x6;
      y0 <= yn;
      y1 <= y0;
      y2 <= y1;
      y3 <= y2;
      y4 <= y3;
      y5 <= y4;
      y6 <= y5;
    end
endmodule
