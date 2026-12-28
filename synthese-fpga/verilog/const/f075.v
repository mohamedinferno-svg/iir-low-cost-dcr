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
  wire signed [28:0] p2; // -819 / 2^11
  assign p2 = x2 * -13'sd819;
  wire signed [29:0] r2 = p2 + 30'sd16;
  wire signed [24:0] t2 = r2 >>> 5;
  wire signed [28:0] p4; // -1331 / 2^11
  assign p4 = x4 * -13'sd1331;
  wire signed [29:0] r4 = p4 + 30'sd16;
  wire signed [24:0] t4 = r4 >>> 5;
  wire signed [26:0] p6; // 133 / 2^9
  assign p6 = x6 * 11'sd133;
  wire signed [27:0] r6 = p6 + 28'sd4;
  wire signed [24:0] t6 = r6 >>> 3;
  wire signed [31:0] p8; // 1577 / 2^11
  assign p8 = y1 * 13'sd1577;
  wire signed [32:0] r8 = p8 + 33'sd16;
  wire signed [24:0] t8 = r8 >>> 5;
  wire signed [29:0] p10; // 435 / 2^9
  assign p10 = y3 * 11'sd435;
  wire signed [30:0] r10 = p10 + 31'sd4;
  wire signed [24:0] t10 = r10 >>> 3;
  wire signed [27:0] p12; // -83 / 2^7
  assign p12 = y5 * -9'sd83;
  wire signed [28:0] r12 = p12 + 29'sd1;
  wire signed [24:0] t12 = r12 >>> 1;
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
