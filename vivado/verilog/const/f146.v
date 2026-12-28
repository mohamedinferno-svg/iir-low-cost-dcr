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
  reg signed [14:0] y0;
  reg signed [14:0] y1;
  reg signed [14:0] y2;
  reg signed [14:0] y3;
  reg signed [14:0] y4;
  reg signed [14:0] y5;
  wire signed [23:0] p0; // 19 / 2^9
  assign p0 = x0 * 11'sd19;
  wire signed [24:0] r0 = p0 + 25'sd4;
  wire signed [19:0] t0 = r0 >>> 3;
  wire signed [27:0] p1; // 1017 / 2^13
  assign p1 = x1 * 15'sd1017;
  wire signed [28:0] r1 = p1 + 29'sd64;
  wire signed [19:0] t1 = r1 >>> 7;
  wire signed [25:0] p2; // 421 / 2^11
  assign p2 = x2 * 13'sd421;
  wire signed [26:0] r2 = p2 + 27'sd16;
  wire signed [19:0] t2 = r2 >>> 5;
  wire signed [20:0] p3; // 17 / 2^6
  assign p3 = x3 * 8'sd17;
  wire signed [19:0] e_3 = p3;
  wire signed [19:0] t3 = e_3 <<< 0;
  wire signed [20:0] p4; // 19 / 2^6
  assign p4 = x4 * 8'sd19;
  wire signed [19:0] e_4 = p4;
  wire signed [19:0] t4 = e_4 <<< 0;
  wire signed [24:0] p5; // 243 / 2^10
  assign p5 = x5 * 12'sd243;
  wire signed [25:0] r5 = p5 + 26'sd8;
  wire signed [19:0] t5 = r5 >>> 4;
  wire signed [26:0] p6; // 601 / 2^12
  assign p6 = x6 * 14'sd601;
  wire signed [27:0] r6 = p6 + 28'sd32;
  wire signed [19:0] t6 = r6 >>> 6;
  wire signed [24:0] p7; // 85 / 2^8
  assign p7 = y0 * 10'sd85;
  wire signed [25:0] r7 = p7 + 26'sd4;
  wire signed [19:0] t7 = r7 >>> 3;
  wire signed [22:0] p8; // -19 / 2^6
  assign p8 = y1 * -8'sd19;
  wire signed [23:0] r8 = p8 + 24'sd1;
  wire signed [19:0] t8 = r8 >>> 1;
  wire signed [22:0] p9; // -9 / 2^6
  assign p9 = y2 * -8'sd9;
  wire signed [23:0] r9 = p9 + 24'sd1;
  wire signed [19:0] t9 = r9 >>> 1;
  wire signed [22:0] p10; // -11 / 2^6
  assign p10 = y3 * -8'sd11;
  wire signed [23:0] r10 = p10 + 24'sd1;
  wire signed [19:0] t10 = r10 >>> 1;
  wire signed [23:0] p11; // 1 / 2^7
  assign p11 = y4 * 9'sd1;
  wire signed [24:0] r11 = p11 + 25'sd2;
  wire signed [19:0] t11 = r11 >>> 2;
  wire signed [29:0] p12; // 665 / 2^13
  assign p12 = y5 * 15'sd665;
  wire signed [30:0] r12 = p12 + 31'sd128;
  wire signed [19:0] t12 = r12 >>> 8;
  wire signed [19:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12;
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
