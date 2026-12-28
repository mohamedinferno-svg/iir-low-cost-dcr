// x : 15 bits dont 7 de fraction ; y : 19 bits dont 8 de fraction ; accumulateur : 13 bits de fraction
module filtre (
  input clk, input rst,
  input signed [14:0] x,
  output signed [18:0] y
);
  reg signed [14:0] x0;
  reg signed [14:0] x1;
  reg signed [14:0] x2;
  reg signed [14:0] x3;
  reg signed [14:0] x4;
  reg signed [14:0] x5;
  reg signed [14:0] x6;
  reg signed [18:0] y0;
  reg signed [18:0] y1;
  reg signed [18:0] y2;
  reg signed [18:0] y3;
  reg signed [18:0] y4;
  reg signed [18:0] y5;
  wire signed [17:0] p0; // 1 / 2^0
  wire signed [17:0] e0 = x0;
  assign p0 = (e0 <<< 0);
  wire signed [23:0] e_0 = p0;
  wire signed [23:0] t0 = e_0 <<< 6;
  wire signed [20:0] p2; // -7 / 2^4
  wire signed [20:0] e2 = x2;
  assign p2 = (e2 <<< 0) - (e2 <<< 3);
  wire signed [23:0] e_2 = p2;
  wire signed [23:0] t2 = e_2 <<< 2;
  wire signed [19:0] p4; // -5 / 2^3
  wire signed [19:0] e4 = x4;
  assign p4 = - (e4 <<< 0) - (e4 <<< 2);
  wire signed [23:0] e_4 = p4;
  wire signed [23:0] t4 = e_4 <<< 3;
  wire signed [21:0] p6; // 11 / 2^5
  wire signed [21:0] e6 = x6;
  assign p6 = (e6 <<< 4) - (e6 <<< 0) - (e6 <<< 2);
  wire signed [23:0] e_6 = p6;
  wire signed [23:0] t6 = e_6 <<< 1;
  wire signed [26:0] p8; // 49 / 2^6
  wire signed [26:0] e8 = y1;
  assign p8 = (e8 <<< 0) + (e8 <<< 6) - (e8 <<< 4);
  wire signed [27:0] r8 = p8 + 28'sd1;
  wire signed [23:0] t8 = r8 >>> 1;
  wire signed [25:0] p10; // 27 / 2^5
  wire signed [25:0] e10 = y3;
  assign p10 = (e10 <<< 5) - (e10 <<< 0) - (e10 <<< 2);
  wire signed [23:0] e_10 = p10;
  wire signed [23:0] t10 = e_10 <<< 0;
  wire signed [25:0] p12; // -21 / 2^5
  wire signed [25:0] e12 = y5;
  assign p12 = - (e12 <<< 0) - (e12 <<< 2) - (e12 <<< 4);
  wire signed [23:0] e_12 = p12;
  wire signed [23:0] t12 = e_12 <<< 0;
  wire signed [23:0] s = t0 + t2 + t4 + t6 + t8 + t10 + t12;
  wire signed [23:0] sr = s + 24'sd16;
  wire signed [18:0] yn = sr >>> 5;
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
