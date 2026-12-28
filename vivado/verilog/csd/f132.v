// x : 13 bits dont 5 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 12 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [15:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [12:0] x3;
  reg signed [12:0] x4;
  reg signed [12:0] x5;
  reg signed [12:0] x6;
  reg signed [12:0] x7;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  reg signed [15:0] y2;
  reg signed [15:0] y3;
  reg signed [15:0] y4;
  reg signed [15:0] y5;
  reg signed [15:0] y6;
  wire signed [19:0] p0; // 3 / 2^5
  wire signed [19:0] e0 = x0;
  assign p0 = (e0 <<< 2) - (e0 <<< 0);
  wire signed [20:0] e_0 = p0;
  wire signed [20:0] t0 = e_0 <<< 2;
  wire signed [18:0] p1; // -7 / 2^4
  wire signed [18:0] e1 = x1;
  assign p1 = (e1 <<< 0) - (e1 <<< 3);
  wire signed [20:0] e_1 = p1;
  wire signed [20:0] t1 = e_1 <<< 3;
  wire signed [15:0] p2; // 1 / 2^0
  wire signed [15:0] e2 = x2;
  assign p2 = (e2 <<< 0);
  wire signed [20:0] e_2 = p2;
  wire signed [20:0] t2 = e_2 <<< 7;
  wire signed [19:0] p3; // -23 / 2^4
  wire signed [19:0] e3 = x3;
  assign p3 = (e3 <<< 0) + (e3 <<< 3) - (e3 <<< 5);
  wire signed [20:0] e_3 = p3;
  wire signed [20:0] t3 = e_3 <<< 3;
  wire signed [18:0] p4; // 11 / 2^3
  wire signed [18:0] e4 = x4;
  assign p4 = (e4 <<< 4) - (e4 <<< 0) - (e4 <<< 2);
  wire signed [20:0] e_4 = p4;
  wire signed [20:0] t4 = e_4 <<< 4;
  wire signed [17:0] p5; // -7 / 2^3
  wire signed [17:0] e5 = x5;
  assign p5 = (e5 <<< 0) - (e5 <<< 3);
  wire signed [20:0] e_5 = p5;
  wire signed [20:0] t5 = e_5 <<< 4;
  wire signed [19:0] p6; // 11 / 2^5
  wire signed [19:0] e6 = x6;
  assign p6 = (e6 <<< 4) - (e6 <<< 0) - (e6 <<< 2);
  wire signed [20:0] e_6 = p6;
  wire signed [20:0] t6 = e_6 <<< 2;
  wire signed [18:0] p7; // -1 / 2^4
  wire signed [18:0] e7 = x7;
  assign p7 = - (e7 <<< 0);
  wire signed [20:0] e_7 = p7;
  wire signed [20:0] t7 = e_7 <<< 3;
  wire signed [24:0] p8; // 71 / 2^6
  wire signed [24:0] e8 = y0;
  assign p8 = (e8 <<< 3) + (e8 <<< 6) - (e8 <<< 0);
  wire signed [25:0] r8 = p8 + 26'sd1;
  wire signed [20:0] t8 = r8 >>> 1;
  wire signed [19:0] p9; // -3 / 2^1
  wire signed [19:0] e9 = y1;
  assign p9 = (e9 <<< 0) - (e9 <<< 2);
  wire signed [20:0] e_9 = p9;
  wire signed [20:0] t9 = e_9 <<< 4;
  wire signed [20:0] p10; // 5 / 2^2
  wire signed [20:0] e10 = y2;
  assign p10 = (e10 <<< 0) + (e10 <<< 2);
  wire signed [20:0] e_10 = p10;
  wire signed [20:0] t10 = e_10 <<< 3;
  wire signed [18:0] p11; // -1 / 2^1
  wire signed [18:0] e11 = y3;
  assign p11 = - (e11 <<< 0);
  wire signed [20:0] e_11 = p11;
  wire signed [20:0] t11 = e_11 <<< 4;
  wire signed [20:0] p12; // 3 / 2^3
  wire signed [20:0] e12 = y4;
  assign p12 = (e12 <<< 2) - (e12 <<< 0);
  wire signed [20:0] e_12 = p12;
  wire signed [20:0] t12 = e_12 <<< 2;
  wire signed [20:0] s = t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 + t11 + t12;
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
