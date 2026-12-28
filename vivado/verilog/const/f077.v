// x : 16 bits dont 8 de fraction ; y : 19 bits dont 8 de fraction ; accumulateur : 14 bits de fraction
module filtre (
  input clk, input rst,
  input signed [15:0] x,
  output signed [18:0] y
);
  reg signed [15:0] x0;
  reg signed [15:0] x1;
  reg signed [15:0] x2;
  reg signed [15:0] x3;
  reg signed [15:0] x4;
  reg signed [15:0] x5;
  reg signed [15:0] x6;
  reg signed [18:0] y0;
  reg signed [18:0] y1;
  reg signed [18:0] y2;
  reg signed [18:0] y3;
  reg signed [18:0] y4;
  reg signed [18:0] y5;
  wire signed [18:0] p0; // 1 / 2^0
  assign p0 = x0 * 3'sd1;
  wire signed [24:0] e_0 = p0;
  wire signed [24:0] t0 = e_0 <<< 6;
  wire signed [22:0] p2; // -13 / 2^5
  assign p2 = x2 * -7'sd13;
  wire signed [24:0] e_2 = p2;
  wire signed [24:0] t2 = e_2 <<< 1;
  wire signed [22:0] p4; // -21 / 2^5
  assign p4 = x4 * -7'sd21;
  wire signed [24:0] e_4 = p4;
  wire signed [24:0] t4 = e_4 <<< 1;
  wire signed [23:0] p6; // 17 / 2^6
  assign p6 = x6 * 8'sd17;
  wire signed [24:0] e_6 = p6;
  wire signed [24:0] t6 = e_6 <<< 0;
  wire signed [31:0] p8; // 1591 / 2^11
  assign p8 = y1 * 13'sd1591;
  wire signed [32:0] r8 = p8 + 33'sd16;
  wire signed [24:0] t8 = r8 >>> 5;
  wire signed [27:0] p10; // 109 / 2^7
  assign p10 = y3 * 9'sd109;
  wire signed [28:0] r10 = p10 + 29'sd1;
  wire signed [24:0] t10 = r10 >>> 1;
  wire signed [25:0] p12; // -21 / 2^5
  assign p12 = y5 * -7'sd21;
  wire signed [24:0] e_12 = p12;
  wire signed [24:0] t12 = e_12 <<< 1;
  wire signed [24:0] s = t0 + t2 + t4 + t6 + t8 + t10 + t12;
  wire signed [24:0] sr = s + 25'sd32;
  wire signed [18:0] yn = sr >>> 6;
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
