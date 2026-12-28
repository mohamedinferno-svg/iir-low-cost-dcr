// x : 14 bits dont 6 de fraction ; y : 17 bits dont 8 de fraction ; accumulateur : 14 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [16:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] x3;
  reg signed [13:0] x4;
  reg signed [13:0] x5;
  reg signed [13:0] x6;
  reg signed [16:0] y0;
  reg signed [16:0] y1;
  reg signed [16:0] y2;
  reg signed [16:0] y3;
  reg signed [16:0] y4;
  reg signed [16:0] y5;
  wire signed [25:0] p0; // 37 / 2^10
  assign p0 = x0 * 12'sd37;
  wire signed [26:0] r0 = p0 + 27'sd2;
  wire signed [22:0] t0 = r0 >>> 2;
  wire signed [25:0] p1; // 25 / 2^10
  assign p1 = x1 * 12'sd25;
  wire signed [26:0] r1 = p1 + 27'sd2;
  wire signed [22:0] t1 = r1 >>> 2;
  wire signed [22:0] p2; // 9 / 2^7
  assign p2 = x2 * 9'sd9;
  wire signed [22:0] e_2 = p2;
  wire signed [22:0] t2 = e_2 <<< 1;
  wire signed [25:0] p3; // 55 / 2^10
  assign p3 = x3 * 12'sd55;
  wire signed [26:0] r3 = p3 + 27'sd2;
  wire signed [22:0] t3 = r3 >>> 2;
  wire signed [19:0] p4; // 1 / 2^4
  assign p4 = x4 * 6'sd1;
  wire signed [22:0] e_4 = p4;
  wire signed [22:0] t4 = e_4 <<< 4;
  wire signed [23:0] p5; // 7 / 2^8
  assign p5 = x5 * 10'sd7;
  wire signed [22:0] e_5 = p5;
  wire signed [22:0] t5 = e_5 <<< 0;
  wire signed [25:0] p6; // 27 / 2^10
  assign p6 = x6 * 12'sd27;
  wire signed [26:0] r6 = p6 + 27'sd2;
  wire signed [22:0] t6 = r6 >>> 2;
  wire signed [27:0] p7; // 321 / 2^7
  assign p7 = y0 * 11'sd321;
  wire signed [28:0] r7 = p7 + 29'sd1;
  wire signed [22:0] t7 = r7 >>> 1;
  wire signed [22:0] p8; // -15 / 2^2
  assign p8 = y1 * -6'sd15;
  wire signed [22:0] e_8 = p8;
  wire signed [22:0] t8 = e_8 <<< 4;
  wire signed [25:0] p9; // 107 / 2^5
  assign p9 = y2 * 9'sd107;
  wire signed [22:0] e_9 = p9;
  wire signed [22:0] t9 = e_9 <<< 1;
  wire signed [30:0] p10; // -4045 / 2^11
  assign p10 = y3 * -14'sd4045;
  wire signed [31:0] r10 = p10 + 32'sd16;
  wire signed [22:0] t10 = r10 >>> 5;
  wire signed [22:0] p11; // 11 / 2^4
  assign p11 = y4 * 6'sd11;
  wire signed [22:0] e_11 = p11;
  wire signed [22:0] t11 = e_11 <<< 2;
  wire signed [30:0] p12; // -477 / 2^12
  assign p12 = y5 * -14'sd477;
  wire signed [31:0] r12 = p12 + 32'sd32;
  wire signed [22:0] t12 = r12 >>> 6;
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
