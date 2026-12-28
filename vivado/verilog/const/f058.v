// x : 16 bits dont 8 de fraction ; y : 16 bits dont 7 de fraction ; accumulateur : 11 bits de fraction
module filtre (
  input clk, input rst,
  input signed [15:0] x,
  output signed [15:0] y
);
  reg signed [15:0] x0;
  reg signed [15:0] x1;
  reg signed [15:0] x2;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  wire signed [20:0] p1; // 5 / 2^2
  assign p1 = x1 * 5'sd5;
  wire signed [19:0] e_1 = p1;
  wire signed [19:0] t1 = e_1 <<< 1;
  wire signed [19:0] p2; // -1 / 2^2
  assign p2 = x2 * -4'sd1;
  wire signed [19:0] e_2 = p2;
  wire signed [19:0] t2 = e_2 <<< 1;
  wire signed [27:0] p3; // 307 / 2^10
  assign p3 = y0 * 12'sd307;
  wire signed [28:0] r3 = p3 + 29'sd32;
  wire signed [19:0] t3 = r3 >>> 6;
  wire signed [28:0] p4; // -819 / 2^11
  assign p4 = y1 * -13'sd819;
  wire signed [29:0] r4 = p4 + 30'sd64;
  wire signed [19:0] t4 = r4 >>> 7;
  wire signed [19:0] s = t1 + t2 + t3 + t4;
  wire signed [19:0] sr = s + 20'sd8;
  wire signed [15:0] yn = sr >>> 4;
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
