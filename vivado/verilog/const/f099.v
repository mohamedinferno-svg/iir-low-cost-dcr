// x : 13 bits dont 5 de fraction ; y : 15 bits dont 6 de fraction ; accumulateur : 12 bits de fraction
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
  wire signed [21:0] p0; // 1 / 2^7
  assign p0 = x0 * 9'sd1;
  wire signed [20:0] e_0 = p0;
  wire signed [20:0] t0 = e_0 <<< 0;
  wire signed [21:0] p1; // 5 / 2^7
  assign p1 = x1 * 9'sd5;
  wire signed [20:0] e_1 = p1;
  wire signed [20:0] t1 = e_1 <<< 0;
  wire signed [17:0] p2; // 1 / 2^3
  assign p2 = x2 * 5'sd1;
  wire signed [20:0] e_2 = p2;
  wire signed [20:0] t2 = e_2 <<< 4;
  wire signed [21:0] p3; // 31 / 2^7
  assign p3 = x3 * 9'sd31;
  wire signed [20:0] e_3 = p3;
  wire signed [20:0] t3 = e_3 <<< 0;
  wire signed [21:0] p4; // 37 / 2^7
  assign p4 = x4 * 9'sd37;
  wire signed [20:0] e_4 = p4;
  wire signed [20:0] t4 = e_4 <<< 0;
  wire signed [20:0] p5; // 13 / 2^6
  assign p5 = x5 * 8'sd13;
  wire signed [20:0] e_5 = p5;
  wire signed [20:0] t5 = e_5 <<< 1;
  wire signed [19:0] p6; // 3 / 2^5
  assign p6 = x6 * 7'sd3;
  wire signed [20:0] e_6 = p6;
  wire signed [20:0] t6 = e_6 <<< 2;
  wire signed [20:0] p7; // 1 / 2^6
  assign p7 = x7 * 8'sd1;
  wire signed [20:0] e_7 = p7;
  wire signed [20:0] t7 = e_7 <<< 1;
  wire signed [23:0] p8; // 125 / 2^7
  assign p8 = y0 * 9'sd125;
  wire signed [24:0] r8 = p8 + 25'sd1;
  wire signed [20:0] t8 = r8 >>> 1;
  wire signed [24:0] p9; // -187 / 2^7
  assign p9 = y1 * -10'sd187;
  wire signed [25:0] r9 = p9 + 26'sd1;
  wire signed [20:0] t9 = r9 >>> 1;
  wire signed [22:0] p10; // 55 / 2^6
  assign p10 = y2 * 8'sd55;
  wire signed [20:0] e_10 = p10;
  wire signed [20:0] t10 = e_10 <<< 0;
  wire signed [22:0] p11; // -33 / 2^6
  assign p11 = y3 * -8'sd33;
  wire signed [20:0] e_11 = p11;
  wire signed [20:0] t11 = e_11 <<< 0;
  wire signed [22:0] p12; // 11 / 2^6
  assign p12 = y4 * 8'sd11;
  wire signed [20:0] e_12 = p12;
  wire signed [20:0] t12 = e_12 <<< 0;
  wire signed [23:0] p13; // -5 / 2^7
  assign p13 = y5 * -9'sd5;
  wire signed [24:0] r13 = p13 + 25'sd1;
  wire signed [20:0] t13 = r13 >>> 1;
  wire signed [23:0] p14; // 1 / 2^7
  assign p14 = y6 * 9'sd1;
  wire signed [24:0] r14 = p14 + 25'sd1;
  wire signed [20:0] t14 = r14 >>> 1;
  wire signed [20:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12 + t13 + t14;
  wire signed [20:0] sr = s + 21'sd32;
  wire signed [14:0] yn = sr >>> 6;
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
