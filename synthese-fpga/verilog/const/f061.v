// x : 14 bits dont 6 de fraction ; y : 14 bits dont 5 de fraction ; accumulateur : 9 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [13:0] y
);
  reg signed [13:0] x0;
  reg signed [13:0] x1;
  reg signed [13:0] x2;
  reg signed [13:0] y0;
  reg signed [13:0] y1;
  wire signed [18:0] p1; // 5 / 2^2
  assign p1 = x1 * 5'sd5;
  wire signed [17:0] e_1 = p1;
  wire signed [17:0] t1 = e_1 <<< 1;
  wire signed [17:0] p2; // -1 / 2^2
  assign p2 = x2 * -4'sd1;
  wire signed [17:0] e_2 = p2;
  wire signed [17:0] t2 = e_2 <<< 1;
  wire signed [23:0] p3; // 77 / 2^8
  assign p3 = y0 * 10'sd77;
  wire signed [24:0] r3 = p3 + 25'sd8;
  wire signed [17:0] t3 = r3 >>> 4;
  wire signed [25:0] p4; // -409 / 2^10
  assign p4 = y1 * -12'sd409;
  wire signed [26:0] r4 = p4 + 27'sd32;
  wire signed [17:0] t4 = r4 >>> 6;
  wire signed [17:0] s = t1 + t2 + t3 + t4;
  wire signed [17:0] sr = s + 18'sd8;
  wire signed [13:0] yn = sr >>> 4;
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
