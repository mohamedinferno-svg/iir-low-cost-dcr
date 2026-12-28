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
  assign p0 = x0 * 3'sd1;
  wire signed [23:0] e_0 = p0;
  wire signed [23:0] t0 = e_0 <<< 6;
  wire signed [20:0] p2; // -7 / 2^4
  assign p2 = x2 * -6'sd7;
  wire signed [23:0] e_2 = p2;
  wire signed [23:0] t2 = e_2 <<< 2;
  wire signed [19:0] p4; // -5 / 2^3
  assign p4 = x4 * -5'sd5;
  wire signed [23:0] e_4 = p4;
  wire signed [23:0] t4 = e_4 <<< 3;
  wire signed [21:0] p6; // 11 / 2^5
  assign p6 = x6 * 7'sd11;
  wire signed [23:0] e_6 = p6;
  wire signed [23:0] t6 = e_6 <<< 1;
  wire signed [26:0] p8; // 49 / 2^6
  assign p8 = y1 * 8'sd49;
  wire signed [27:0] r8 = p8 + 28'sd1;
  wire signed [23:0] t8 = r8 >>> 1;
  wire signed [25:0] p10; // 27 / 2^5
  assign p10 = y3 * 7'sd27;
  wire signed [23:0] e_10 = p10;
  wire signed [23:0] t10 = e_10 <<< 0;
  wire signed [25:0] p12; // -21 / 2^5
  assign p12 = y5 * -7'sd21;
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
