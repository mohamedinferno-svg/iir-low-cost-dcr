// x : 14 bits dont 6 de fraction ; y : 18 bits dont 9 de fraction ; accumulateur : 15 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [17:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [13:0] x5;
  reg signed [13:0] x6;
  reg signed [13:0] x7;
  reg signed [17:0] y0;
  reg signed [17:0] y1;
  reg signed [17:0] y2;
  reg signed [17:0] y3;
  reg signed [17:0] y4;
  reg signed [17:0] y5;
  reg signed [17:0] y6;
  wire signed [25:0] p1; // 3 / 2^10
  assign p1 = x1 * 12'sd3;
  wire signed [26:0] r1 = p1 + 27'sd1;
  wire signed [23:0] t1 = r1 >>> 1;
  wire signed [24:0] p2; // 7 / 2^9
  assign p2 = x2 * 11'sd7;
  wire signed [23:0] e_2 = p2;
  wire signed [23:0] t2 = e_2 <<< 0;
  wire signed [26:0] p3; // 63 / 2^11
  assign p3 = x3 * 13'sd63;
  wire signed [27:0] r3 = p3 + 28'sd2;
  wire signed [23:0] t3 = r3 >>> 2;
  wire signed [21:0] p4; // 3 / 2^6
  assign p4 = x4 * 8'sd3;
  wire signed [23:0] e_4 = p4;
  wire signed [23:0] t4 = e_4 <<< 3;
  wire signed [23:0] p5; // 19 / 2^8
  assign p5 = x5 * 10'sd19;
  wire signed [23:0] e_5 = p5;
  wire signed [23:0] t5 = e_5 <<< 1;
  wire signed [23:0] p6; // 7 / 2^8
  assign p6 = x6 * 10'sd7;
  wire signed [23:0] e_6 = p6;
  wire signed [23:0] t6 = e_6 <<< 1;
  wire signed [25:0] p7; // 49 / 2^10
  assign p7 = x7 * 12'sd49;
  wire signed [26:0] r7 = p7 + 27'sd1;
  wire signed [23:0] t7 = r7 >>> 1;
  wire signed [27:0] p8; // 181 / 2^6
  assign p8 = y0 * 10'sd181;
  wire signed [23:0] e_8 = p8;
  wire signed [23:0] t8 = e_8 <<< 0;
  wire signed [32:0] p9; // -5057 / 2^10
  assign p9 = y1 * -15'sd5057;
  wire signed [33:0] r9 = p9 + 34'sd8;
  wire signed [23:0] t9 = r9 >>> 4;
  wire signed [32:0] p10; // 5699 / 2^10
  assign p10 = y2 * 15'sd5699;
  wire signed [33:0] r10 = p10 + 34'sd8;
  wire signed [23:0] t10 = r10 >>> 4;
  wire signed [31:0] p11; // -2259 / 2^9
  assign p11 = y3 * -14'sd2259;
  wire signed [32:0] r11 = p11 + 33'sd4;
  wire signed [23:0] t11 = r11 >>> 3;
  wire signed [27:0] p12; // 153 / 2^6
  assign p12 = y4 * 10'sd153;
  wire signed [23:0] e_12 = p12;
  wire signed [23:0] t12 = e_12 <<< 0;
  wire signed [29:0] p13; // -845 / 2^10
  assign p13 = y5 * -12'sd845;
  wire signed [30:0] r13 = p13 + 31'sd8;
  wire signed [23:0] t13 = r13 >>> 4;
  wire signed [29:0] p14; // 145 / 2^10
  assign p14 = y6 * 12'sd145;
  wire signed [30:0] r14 = p14 + 31'sd8;
  wire signed [23:0] t14 = r14 >>> 4;
  wire signed [23:0] s = t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
  wire signed [23:0] sr = s + 24'sd32;
  wire signed [17:0] yn = sr >>> 6;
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
