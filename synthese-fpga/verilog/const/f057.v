// x : 14 bits dont 6 de fraction ; y : 16 bits dont 6 de fraction ; accumulateur : 9 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [15:0] y
);
  reg signed [13:0] x0;
  reg signed [15:0] y0;
  reg signed [15:0] y1;
  wire signed [16:0] p0; // 1 / 2^0
  assign p0 = x0 * 3'sd1;
  wire signed [18:0] e_0 = p0;
  wire signed [18:0] t0 = e_0 <<< 3;
  wire signed [26:0] p1; // 307 / 2^8
  assign p1 = y0 * 11'sd307;
  wire signed [27:0] r1 = p1 + 28'sd16;
  wire signed [18:0] t1 = r1 >>> 5;
  wire signed [26:0] p2; // -307 / 2^9
  assign p2 = y1 * -11'sd307;
  wire signed [27:0] r2 = p2 + 28'sd32;
  wire signed [18:0] t2 = r2 >>> 6;
  wire signed [18:0] s = t0 + t1 + t2;
  wire signed [18:0] sr = s + 19'sd4;
  wire signed [15:0] yn = sr >>> 3;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      y0 <= 0;
      y1 <= 0;
    end else begin
      x0 <= x;
      y0 <= yn;
      y1 <= y0;
    end
endmodule
