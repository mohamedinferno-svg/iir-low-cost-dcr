// x : 14 bits dont 6 de fraction ; y : 17 bits dont 7 de fraction ; accumulateur : 10 bits de fraction
module filtre (
  input clk, input rst,
  input signed [13:0] x,
  output signed [16:0] y
);
  reg signed [13:0] x0;
  reg signed [16:0] y0;
  wire signed [19:0] p0; // -5 / 2^4
  wire signed [19:0] e0 = x0;
  assign p0 = - (e0 <<< 0) - (e0 <<< 2);
  wire signed [19:0] e_0 = p0;
  wire signed [19:0] t0 = e_0 <<< 0;
  wire signed [23:0] p1; // 29 / 2^5
  wire signed [23:0] e1 = y0;
  assign p1 = (e1 <<< 0) + (e1 <<< 5) - (e1 <<< 2);
  wire signed [24:0] r1 = p1 + 25'sd2;
  wire signed [19:0] t1 = r1 >>> 2;
  wire signed [19:0] s = t0 + t1;
  wire signed [19:0] sr = s + 20'sd4;
  wire signed [16:0] yn = sr >>> 3;
  assign y = y0;
  always @(posedge clk)
    if (rst) begin
      x0 <= 0;
      y0 <= 0;
    end else begin
      x0 <= x;
      y0 <= yn;
    end
endmodule
