// x : 13 bits dont 5 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 8 bits de fraction
module filtre (
  input clk, input rst,
  input signed [12:0] x,
  output signed [13:0] y
);
  reg signed [12:0] x0;
  reg signed [12:0] x1;
  reg signed [12:0] x2;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  wire signed [17:0] p1; // 5 / 2^2
  assign p1 = x1 * 5'sd5;
  wire signed [16:0] e_1 = p1;
  wire signed [16:0] t1 = e_1 <<< 1;
  wire signed [16:0] p2; // -1 / 2^2
  assign p2 = x2 * -4'sd1;
  wire signed [16:0] e_2 = p2;
  wire signed [16:0] t2 = e_2 <<< 1;
  wire signed [24:0] p3; // 153 / 2^9
  assign p3 = y0 * 11'sd153;
  wire signed [25:0] r3 = p3 + 26'sd32;
  wire signed [16:0] t3 = r3 >>> 6;
  wire signed [22:0] p4; // -51 / 2^7
  assign p4 = y1 * -9'sd51;
  wire signed [23:0] r4 = p4 + 24'sd8;
  wire signed [16:0] t4 = r4 >>> 4;
  wire signed [16:0] s = t1 + t2 + t3 + t4;
  wire signed [16:0] sr = s + 17'sd4;
  wire signed [13:0] yn = sr >>> 3;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      x1 <= 0;
      x2 <= 0;
      y0 <= 0;
      y1 <= 0;
    end else begin
      x0 <= x;
      x1 <= x0;
      x2 <= x1;
      y0 <= yn;
      y1 <= y0;
    end
endmodule
